RegisterCommand('image_maker', function(source)
    if source == 0 then return end -- console has no player to gate/open a UI for

    if not exports['kora_core']:hasPermission(source, 'admin') then
        Kora.notify.send(source, { title = 'Image Maker', message = 'Admin permission required.', type = 'error' })
        return
    end

    TriggerClientEvent('kora_image_maker:client:open', source)
end, false)

TriggerClientEvent('chat:addSuggestion', -1, '/image_maker', 'Open the image maker tool (admin only)')

-- Client-side failures (model/entity/capture) have no server trace by default --
-- mirrored here so they show up without needing the player's own F8 console.
-- One-line client diagnostics (e.g. measured subject size), capped and admin-only.
local function clean(value, max)
    return (tostring(value):gsub('%c', ' '):sub(1, max))
end

local function isAdmin(src)
    return Kora.guard.rate(src, 'image_maker', 20, 10000) and exports['kora_core']:hasPermission(src, 'admin')
end

RegisterNetEvent('kora_image_maker:server:diag', function(message)
    local src = source
    if type(message) ~= 'string' or not isAdmin(src) then return end
    Kora.logging.info('client.diag', 'Client diagnostic', { playerId = src, message = clean(message, 300) })
end)

RegisterNetEvent('kora_image_maker:server:clientError', function(tag, ...)
    local src = source
    if not isAdmin(src) then return end
    local details = {}
    for index = 1, math.min(select('#', ...), 8) do details[index] = clean((select(index, ...)), 100) end
    Kora.logging.warn('client.error_reported', 'Client reported an error', {
        playerId = src,
        tag = clean(tag, 200),
        details = table.concat(details, ' '),
    })
end)
