-- client.lua (rp_welcome_rheinland)
local shown = false

-- zeigt UI mit Sound
local function showWelcome()
    SetNuiFocus(true, true)
    SendNUIMessage({ action = 'open' })
    -- Begrüßungston abspielen
    PlaySoundFrontend(-1, "CHECKPOINT_NORMAL", "HUD_MINI_GAME_SOUNDSET", true)
    TriggerServerEvent('rp_welcome:logJoin')
end

-- erster Spawn
AddEventHandler('playerSpawned', function()
    if not shown then
        showWelcome()
        shown = true
    end
end)

-- Framework Events abfangen
RegisterNetEvent('esx:playerLoaded')
AddEventHandler('esx:playerLoaded', function()
    if not shown then showWelcome(); shown = true end
end)

RegisterNetEvent('QBCore:Client:OnPlayerLoaded')
AddEventHandler('QBCore:Client:OnPlayerLoaded', function()
    if not shown then showWelcome(); shown = true end
end)

-- NUI Callbacks
RegisterNUICallback('close', function(_, cb)
    SetNuiFocus(false, false)
    cb('ok')
end)
