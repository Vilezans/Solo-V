import { world, system } from "@minecraft/server";

const SNEAK_TICKS_REQUIRED = 10;
const PARTICLE_DEFAULT = "vz:mana";
const PARTICLE_TAG_MAP = { "mana_vermelha": "vz:mana_vermelha" };
const HIDE_DISPLAY_TAGS = ["menu"];

const playerStates = new Map();
let objectivesReady = false;

const getScore = (p, id) => world.scoreboard.getObjective(id)?.getScore(p.scoreboardIdentity) ?? 0;
const setScore = (p, id, v) => world.scoreboard.getObjective(id)?.setScore(p.scoreboardIdentity, v);
const emitParticle = (p, type) => p.dimension.spawnParticle(type, { x: p.location.x, y: p.location.y + 0.1, z: p.location.z });
const getParticle = p => Object.entries(PARTICLE_TAG_MAP).find(([tag]) => p.hasTag(tag))?.[1] ?? PARTICLE_DEFAULT;

system.run(() => {
    if (!objectivesReady) {
        [
            ["mana", "Mana"],
            ["manamax", "Mana Máximo"]
        ].forEach(([id, displayName]) => {
            if (!world.scoreboard.getObjective(id)) {
                world.scoreboard.addObjective(id, displayName);
            }
        });
        objectivesReady = true;
    }
});


system.runInterval(() => {
    for (const player of world.getPlayers()) {
        const id = player.id;
        let state = playerStates.get(id);
        if (!state) state = { sneakingTicks: 0, isRecharging: false };

        if (!player.isSneaking) {
            state.sneakingTicks = 0;
            state.isRecharging = false;
            playerStates.set(id, state);
            continue;
        }

        if (!state.isRecharging) {
            if (++state.sneakingTicks >= SNEAK_TICKS_REQUIRED) {
                state.isRecharging = true;
                state.sneakingTicks = 0;
            }
        } else {
            const current = getScore(player, "mana");
            const max = getScore(player, "manamax");
            if (current < max) {
                setScore(player, "mana", current + 1);
                emitParticle(player, getParticle(player));
            } else {
                state.isRecharging = false;
            }
        }
        playerStates.set(id, state);
    }
}, 1);


world.afterEvents.playerLeave.subscribe(({ playerId }) => playerStates.delete(playerId));

/*
*system.runInterval(() => {
*    for (const p of world.getPlayers()) {
*        if (!p.hasTag("monarca_sombras")) p.resetLevel();
*    }
*}, 1);
*
*system.runInterval(() => {
*    for (const player of world.getPlayers()) {
*        let hide = false;
*        for (const tag of HIDE_DISPLAY_TAGS) {
*            if (player.hasTag(tag)) { hide = true; break; }
*        }
*        if (hide) continue;
*
*        const hp = player.getComponent("health");
*        const currentHealth = hp.currentValue;
*        const maxHealth = hp.effectiveMax;
*        const life = Math.round((currentHealth / maxHealth) * 10);
*
*        const manaCurrent = getScore(player, "mana");
*        const manaMax = getScore(player, "manamax") || 100;
*        const manaBar = Math.round((manaCurrent / manaMax) * 10);
*
*
*        const spacer = "\n".repeat(50);
*        player.onScreenDisplay.setTitle({
*            rawtext: [
*                { text: spacer },
*                { text: `\nmana${manaBar}` },
*                { text: `\nvida${life}` }
*            ]
*        });
*
*    
*        player.onScreenDisplay.setActionBar(
*            `\n\n\n\n\n\n\n\n\n\n\n\n${Math.floor(currentHealth)}/${Math.floor(maxHealth)}                                          ${manaCurrent}/${manaMax}`
*        );
*    }
*}, 20); 
*/

const BAR_MAX_FRAME = 70;
const TRANSITION_TICKS = 6;
const TITLE_REFRESH_TICKS = 20;

const MANA_COLOR_TAGS = [
    ["mana_vermelha", "vermelha"],
    ["mana_roxa", "roxa"],
    ["mana_azul", "azul"]
];

const statusBarStates = new Map();
let statusBarTick = 0;

function clamp(value, min, max) {
    return Math.max(min, Math.min(max, value));
}

function valueToFrame(current, maximum) {
    if (!Number.isFinite(current) || !Number.isFinite(maximum) || maximum <= 0) {
        return 0;
    }

    return clamp(
        Math.round((current / maximum) * BAR_MAX_FRAME),
        0,
        BAR_MAX_FRAME
    );
}

function getManaColor(player) {
    for (const [tag, color] of MANA_COLOR_TAGS) {
        if (player.hasTag(tag)) return color;
    }

    return "azul";
}

function shouldHideStatusBars(player) {
    for (const tag of HIDE_DISPLAY_TAGS) {
        if (player.hasTag(tag)) return true;
    }

    return false;
}

function createStatusBarState(lifeTarget, manaTarget, cooldownCurrent) {
    return {

        lifeDisplayed: lifeTarget,
        lifeTarget,
        lifeStep: 1,

        manaDisplayed: manaTarget,
        manaTarget,
        manaStep: 1,

        // O maior valor observado no começo do ciclo representa 100%.
        cooldownMaximum: cooldownCurrent,
        cooldownPrevious: cooldownCurrent,
        cooldownExpectedNext: cooldownCurrent,
        loadingFrame: cooldownCurrent > 0 ? BAR_MAX_FRAME : 0,

        lastTitle: "",
        lastRefreshTick: -TITLE_REFRESH_TICKS,
        hidden: false
    };
}

function updateTransitionTarget(state, property, newTarget) {
    const targetProperty = `${property}Target`;
    const displayedProperty = `${property}Displayed`;
    const stepProperty = `${property}Step`;

    if (state[targetProperty] === newTarget) return;

    state[targetProperty] = newTarget;

    const distance = Math.abs(
        state[targetProperty] - state[displayedProperty]
    );


    state[stepProperty] = Math.max(
        1,
        Math.ceil(distance / TRANSITION_TICKS)
    );
}

function moveTowards(current, target, step) {
    if (current < target) return Math.min(current + step, target);
    if (current > target) return Math.max(current - step, target);
    return current;
}

function updateDisplayedFrames(state) {
    state.lifeDisplayed = moveTowards(
        state.lifeDisplayed,
        state.lifeTarget,
        state.lifeStep
    );

    state.manaDisplayed = moveTowards(
        state.manaDisplayed,
        state.manaTarget,
        state.manaStep
    );
}

function updateCooldownLoading(state, cooldownCurrent) {
    // Um aumento significa que o jogador recebeu um cooldown novo ou adicional.
    if (
        cooldownCurrent > state.cooldownExpectedNext ||
        (cooldownCurrent > 0 && state.cooldownMaximum <= 0)
    ) {
        state.cooldownMaximum = cooldownCurrent;
    }

    if (cooldownCurrent <= 0) {
        state.cooldownMaximum = 0;
        state.cooldownPrevious = 0;
        state.cooldownExpectedNext = 0;
        state.loadingFrame = 0;
        return;
    }

    const maximum = Math.max(1, state.cooldownMaximum);

    // ceil mantém pelo menos o quadro 1 enquanto ainda resta um tick.
    state.loadingFrame = clamp(
        Math.ceil((cooldownCurrent / maximum) * BAR_MAX_FRAME),
        1,
        BAR_MAX_FRAME
    );

    state.cooldownPrevious = cooldownCurrent;
    state.cooldownExpectedNext = Math.max(0, cooldownCurrent - 1);
}

function sendStatusBarsTitle(player, state, manaColor) {
    const spacer = "\n".repeat(50);

    const statusText =
        `vida:${state.lifeDisplayed}` +
        `mana:${state.manaDisplayed}` +
        `loading:${state.loadingFrame}` +
        `mana_cor:${manaColor}`;

    const titleText = spacer + statusText;

    const needsRefresh =
        statusBarTick - state.lastRefreshTick >= TITLE_REFRESH_TICKS;


    if (titleText === state.lastTitle && !needsRefresh) return;

    player.onScreenDisplay.setTitle({
        rawtext: [{ text: titleText }]
    });

    state.lastTitle = titleText;
    state.lastRefreshTick = statusBarTick;
}

system.runInterval(() => {
    for (const player of world.getPlayers()) {
        if (!player.hasTag("monarca_sombras")) {
            player.resetLevel();
        }
    }
}, 1);

system.runInterval(() => {
    statusBarTick++;

    const onlinePlayerIds = new Set();

    for (const player of world.getPlayers()) {
        onlinePlayerIds.add(player.id);

        const hp = player.getComponent("health");
        if (!hp) continue;

        const currentHealth = Number(hp.currentValue ?? 0);
        const maxHealth = Number(hp.effectiveMax ?? 0);

        const manaCurrentRaw = Number(getScore(player, "mana") ?? 0);
        const manaMaxRaw = Number(getScore(player, "manamax") ?? 100);

        const manaMax =
            Number.isFinite(manaMaxRaw) && manaMaxRaw > 0
                ? manaMaxRaw
                : 100;

        const manaCurrent = clamp(
            Number.isFinite(manaCurrentRaw) ? manaCurrentRaw : 0,
            0,
            manaMax
        );

        const lifeTarget = valueToFrame(currentHealth, maxHealth);
        const manaTarget = valueToFrame(manaCurrent, manaMax);
        const cooldownCurrent = Math.max(
            0,
            Math.floor(Number(getScore(player, "cooldown") ?? 0))
        );

        let state = statusBarStates.get(player.id);

        if (!state) {
            state = createStatusBarState(
                lifeTarget,
                manaTarget,
                cooldownCurrent
            );
            statusBarStates.set(player.id, state);
        }

        updateCooldownLoading(state, cooldownCurrent);

        // O score cooldown é apenas observado aqui. A function externa é
        // responsável por criá-lo e reduzi-lo em um ponto por tick.

        if (shouldHideStatusBars(player)) {
            if (!state.hidden) {
                const spacer = "\n".repeat(50);

                player.onScreenDisplay.setTitle({
                    rawtext: [{ text: spacer + "barras_reset" }]
                });

                state.hidden = true;
                state.lastTitle = "";
            }

            continue;
        }

        if (state.hidden) {

            state.lifeDisplayed = lifeTarget;
            state.lifeTarget = lifeTarget;
            state.manaDisplayed = manaTarget;
            state.manaTarget = manaTarget;
            state.lastTitle = "";
            state.lastRefreshTick = -TITLE_REFRESH_TICKS;
            state.hidden = false;
        }

        updateTransitionTarget(state, "life", lifeTarget);
        updateTransitionTarget(state, "mana", manaTarget);
        updateDisplayedFrames(state);

        const manaColor = getManaColor(player);
        sendStatusBarsTitle(player, state, manaColor);

        if (statusBarTick % 20 === 0) {
            player.onScreenDisplay.setActionBar(
                `\n\n\n\n\n\n\n\n\n\n` +
                `${Math.floor(currentHealth)}/${Math.floor(maxHealth)}` +
                `                                      ` +
                `${Math.floor(manaCurrent)}/${Math.floor(manaMax)}`
            );
        }
    }


    for (const playerId of statusBarStates.keys()) {
        if (!onlinePlayerIds.has(playerId)) {
            statusBarStates.delete(playerId);
        }
    }
}, 1);


const RADIUS = 5;

system.runInterval(() => {
    for (const player of world.getAllPlayers()) {

        const dimension = player.dimension;
        const pos = player.location;

        let foundCampfire = false;

        const px = Math.floor(pos.x);
        const py = Math.floor(pos.y);
        const pz = Math.floor(pos.z);

        outer:
        for (let x = -RADIUS; x <= RADIUS; x++) {
            for (let y = -RADIUS; y <= RADIUS; y++) {
                for (let z = -RADIUS; z <= RADIUS; z++) {

                    const block = dimension.getBlock({
                        x: px + x,
                        y: py + y,
                        z: pz + z
                    });

                    if (!block) continue;

                    const id = block.typeId;

                    if (
                        id === "minecraft:campfire" ||
                        id === "minecraft:soul_campfire"
                    ) {
                        foundCampfire = true;
                        break outer;
                    }
                }
            }
        }

        if (foundCampfire) {
            player.addEffect(
                "regeneration",
                20, // 1 segundo
                {
                    amplifier: 2, 
                    showParticles: false
                }
            );
        }
    }
}, 20); 

/*
const MUSIC_TAG = "menu";
const MUSIC_ID = "music.menu";
const MUSIC_DURATION_TICKS = 2880;

const musicState = new Map();

system.runInterval(() => {
    const onlinePlayers = new Set();

    for (const player of world.getPlayers()) {
        onlinePlayers.add(player.id);

        let state = musicState.get(player.id);


        if (!player.hasTag(MUSIC_TAG)) {
            if (state) {
                try {
                    player.runCommand(`stopsound @s ${MUSIC_ID}`);
                } catch {}

                musicState.delete(player.id);
            }

            continue;
        }


        if (!state) {
            state = {
                remainingTicks: 0
            };

            musicState.set(player.id, state);
        }

        if (state.remainingTicks > 0) {
            state.remainingTicks--;
        }


        if (state.remainingTicks === 0) {
            try {
                player.playSound(MUSIC_ID, {
                    volume: 1,
                    pitch: 1
                });

                state.remainingTicks = MUSIC_DURATION_TICKS;
            } catch {
     
                state.remainingTicks = 20;
            }
        }
    }


    for (const playerId of musicState.keys()) {
        if (!onlinePlayers.has(playerId)) {
            musicState.delete(playerId);
        }
    }
}, 1);
*/