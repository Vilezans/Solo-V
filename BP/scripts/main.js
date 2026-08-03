import { world, system } from "@minecraft/server";
const T = 5;          
const D = 10;         
let t = 0;           
const p = new Map();  
function q(id) {
    if (!p.has(id)) {
        p.set(id, {
            s: false,   
            g: true,    
            j: 0,       
            k: -100,     
            h: 0,        
            o: new Map()
        });
    }
}
function r(player, tag) {
    let data = p.get(player.id);
    if (data) {
        let expireTick = t + T;
        data.o.set(tag, expireTick);
        player.addTag(tag);
    }
}
function e(player) {
    let data = p.get(player.id);
    if (data) {
        let toRemove = [];
        for (let [tag, expireTick] of data.o) {
            if (expireTick <= t) toRemove.push(tag);
        }
        for (let tag of toRemove) {
            data.o.delete(tag);
            player.removeTag(tag);
        }
    }
}
function u(player) {
    let data = p.get(player.id);
    if (!data) return;
    let { s: wasSneaking, g: wasGrounded, j: jumpTick, k: lastSneakTick, h: lastRotation } = data;
    let isSneaking = player.isSneaking;
    if (isSneaking) {
        r(player, "sneak");
        if (!wasSneaking) {
            let diff = t - lastSneakTick;
            if (diff <= D) r(player, "double_sneak");
            data.k = t;
        }
    }
    data.s = isSneaking;
    let onGround = player.isOnGround;
    let velocity = player.getVelocity();
    if (!onGround && wasGrounded && velocity.y > 0) {
        r(player, "jump");
        data.j = t;
    }
    data.g = onGround;
    let rotation = player.getRotation().x;
    if (rotation > 45) r(player, "look_down");
    if (rotation < -45) r(player, "look_up");
    data.h = rotation;
    if (player.isSprinting) r(player, "sprint");
    e(player);
}
function init() {
    if (world.afterEvents && world.afterEvents.itemUse) {
        world.afterEvents.itemUse.subscribe(ev => {
            let player = ev.source;
            if (player.typeId === "minecraft:player") {
                q(player.id);
                r(player, "use");
            }
        });
    }
    if (world.afterEvents && world.afterEvents.playerSwingArm) {
        world.afterEvents.playerSwingArm.subscribe(ev => {
            let player = ev.player;
            if (player.typeId === "minecraft:player") {
                q(player.id);
                r(player, "punch");
            }
        });
    }
}
system.run(init);
system.runInterval(() => {
    t++;
    for (let player of world.getAllPlayers()) {
        q(player.id);
        u(player);
    }
}, 1);
const jumpState = new Map(),
      jumpedOnce = new Map(),
      cooldown = new Map(),
      doubleJumpUsed = new Map();
const JUMP_BOOST = 1,
      COOLDOWN_TICKS = 20,
      SLOW_FALL_DURATION = 13;
system.runInterval(() => {
    for (const player of world.getPlayers()) {
        const wasJumping = jumpState.get(player.id) ?? false;
        const isJumping = player.isJumping;
        const onGround = player.isOnGround;
        if (onGround) {
            jumpedOnce.set(player.id, false);
            doubleJumpUsed.set(player.id, false);
        }
        let cd = Math.max((cooldown.get(player.id) ?? 0) - 1, 0);
        cooldown.set(player.id, cd);
        if (!onGround && isJumping && !wasJumping) {
            if (!jumpedOnce.get(player.id)) {
                jumpedOnce.set(player.id, true);
            } else if (cd === 0 && !doubleJumpUsed.get(player.id)) {
                player.applyImpulse({ x: 0, y: JUMP_BOOST, z: 0 });
                try { player.addEffect("minecraft:slow_falling", SLOW_FALL_DURATION, { amplifier: 0, showParticles: false }); } catch {}
                try { player.playAnimation("animation.player.dj"); } catch {}
                doubleJumpUsed.set(player.id, true);
                cooldown.set(player.id, COOLDOWN_TICKS);
                try { player.dimension.playSound("vz.dj", player.location, { volume: 0.7, pitch: 1.0 }); } catch {}
                try { player.dimension.spawnParticle("vz:double_jump", player.location); } catch {}
            }
        }
        jumpState.set(player.id, isJumping);
    }
}, 1);
const dashCooldown = new Map(),
      DASH_COOLDOWN = 20,
      DASH_IMPULSE = 1.8,
      FRAME_DURATION = 5;
function dash(player) {
    const rotation = player.getRotation();
    const yaw = rotation.y * Math.PI / 180;
    const dx = -Math.sin(yaw);
    const dz = Math.cos(yaw);
    player.applyImpulse({ x: dx * DASH_IMPULSE, y: 0, z: dz * DASH_IMPULSE });
    const data = p.get(player.id);
    if (data) {
        const expire = t + FRAME_DURATION;
        data.o.set("iframe", expire);
        player.addTag("iframe");
    }
    try { player.playAnimation("animation.player.roll"); } catch {}
    try { player.dimension.playSound("vz.dash", player.location, { volume: 0.7, pitch: 1.0 }); } catch {}
    try { player.runCommand("camerashake add @s 4 0.1 rotational"); } catch {}
    try { player.dimension.spawnParticle("vz:dash", player.location); } catch {}

    dashCooldown.set(player.id, t + DASH_COOLDOWN);
}
system.runInterval(() => {
    for (const player of world.getPlayers()) {
        if (player.hasTag("double_sneak")) {
            const lastDash = dashCooldown.get(player.id) ?? 0;
            if (t >= lastDash) {
                dash(player);
                const data = p.get(player.id);
                if (data) {
                    data.o.delete("double_sneak");
                    player.removeTag("double_sneak");
                }
            }
        }
    }
}, 1);
world.afterEvents.entityHurt.subscribe((hit) => {
    const attacker = hit.damageSource.damagingEntity;
    const damaged = hit.hurtEntity;
    const cause = hit.damageSource.cause;
    if (!attacker || attacker.typeId !== "minecraft:player") return;
    if (cause !== "entityAttack") return;
    const tagName = `hit:${attacker.name}`;
    damaged.addTag(tagName);
    system.runTimeout(() => {
        if (damaged.isValid) {
            damaged.removeTag(tagName);
        }
    }, 20);
});

import "./mana.js";
import "./dummy.js";

const UPWARD_IMPULSE = 0.03;        
const SPEED_MULTIPLIER = 0.2;       
const PARTICLE_ID = "vz:aguarun";     
const PARTICLE_OFFSET = { x: 0, y: -0.5, z: 0 }; 
system.runInterval(() => {
    for (const player of world.getPlayers()) {
        if (player.hasTag("water_walking") && player.hasTag("sprint") && player.isInWater) {
            const viewDir = player.getViewDirection();
            player.applyImpulse({
                x: viewDir.x * SPEED_MULTIPLIER,
                y: UPWARD_IMPULSE,
                z: viewDir.z * SPEED_MULTIPLIER
            });
            const pos = player.location;
            player.dimension.spawnParticle(
                PARTICLE_ID,
                {
                    x: pos.x + PARTICLE_OFFSET.x,
                    y: pos.y + PARTICLE_OFFSET.y,
                    z: pos.z + PARTICLE_OFFSET.z
                }
            );
        }
    }
}, 1); 

world.afterEvents.playerSpawn.subscribe((event) => {

    if (!event.initialSpawn) return;

    const player = event.player;


    system.run(() => {
        player.runCommand("function system/joined");
    });
});