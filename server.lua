-- server.lua (rp_welcome_rheinland)
-- Nur minimal, könnte später Discord-Webhook Logs enthalten
RegisterNetEvent('rp_welcome:logJoin')
AddEventHandler('rp_welcome:logJoin', function()
    local src = source
    print(('[rp_welcome] Spieler eingereist: %s'):format(GetPlayerName(src)))
end)
