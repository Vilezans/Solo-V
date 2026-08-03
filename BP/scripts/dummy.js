import { world, system } from "@minecraft/server";

// Configurações
const DUMMY_ID = "vz:dummy";
const DPS_RADIUS = 100;
const MAX_HEALTH = 900;

// Mapa para armazenar dados de dano por entidade
const damageData = new Map();

// Função para limpar dados antigos
function cleanupDamageData() {
    const now = Date.now();
    for (let [entityId, data] of damageData.entries()) {
        if (now - data.lastUpdate > 5000) {
            damageData.delete(entityId);
        }
    }
}

// Função para restaurar a vida do dummy (regeneração infinita)
function regenerateDummy(dummy) {
    try {
        const health = dummy.getComponent("minecraft:health");
        if (health && health.currentValue < MAX_HEALTH) {
            health.setCurrentValue(MAX_HEALTH);
        }
    } catch (e) {
        // Ignora erros silenciosamente
    }
}

// Função para atualizar o DPS e enviar para action bar
function updateDPS(dummy, damageAmount) {
    const now = Date.now();
    const entityId = dummy.id;
    let data = damageData.get(entityId);
    if (!data) {
        data = { totalDamage: 0, lastUpdate: now, damageLog: [] };
        damageData.set(entityId, data);
    }

    // Adiciona o dano ao log
    data.damageLog.push({ amount: damageAmount, timestamp: now });
    data.totalDamage += damageAmount;
    data.lastUpdate = now;

    // Remove danos antigos (últimos 2 segundos)
    data.damageLog = data.damageLog.filter(log => now - log.timestamp <= 2000);
    
    // Calcula o DPS atual
    let currentDPS = 0;
    if (data.damageLog.length > 0) {
        const totalRecentDamage = data.damageLog.reduce((sum, log) => sum + log.amount, 0);
        currentDPS = totalRecentDamage / 2; // Divide por 2 segundos para obter DPS
    }

    // Formata o DPS para exibição
    const dpsString = currentDPS.toFixed(1);
    
    // Encontra jogadores no raio e exibe na action bar
    const players = world.getPlayers();
    for (const player of players) {
        const distance = Math.hypot(
            player.location.x - dummy.location.x,
            player.location.y - dummy.location.y,
            player.location.z - dummy.location.z
        );
        if (distance <= DPS_RADIUS) {
            player.onScreenDisplay.setActionBar(`DPS: ${dpsString}`);
        }
    }
}

// Evento para quando uma entidade é danificada
world.afterEvents.entityHurt.subscribe((event) => {
    const { hurtEntity, damage } = event;
    if (hurtEntity.typeId === DUMMY_ID) {
        // Primeiro processa o dano (DPS)
        updateDPS(hurtEntity, damage);
        
        // Depois regenera a vida imediatamente (após o dano ser aplicado)
        system.runTimeout(() => {
            regenerateDummy(hurtEntity);
        }, 1); // Timeout mínimo para garantir que o dano já foi registrado
    }
});

// Regeneração periódica como segurança extra (a cada 5 segundos)
system.runInterval(() => {
    const dummies = Array.from(world.getDimension("overworld").getEntities({ type: DUMMY_ID }));
    for (const dummy of dummies) {
        regenerateDummy(dummy);
    }
}, 100); // 100 ticks = 5 segundos

// Limpeza periódica a cada 30 segundos (600 ticks)
system.runInterval(() => {
    cleanupDamageData();
}, 600);