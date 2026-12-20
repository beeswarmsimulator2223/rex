-- Script path: game:GetService("CorePackages").Packages._Index.RoduxPresence.RoduxPresence.Reducer
-- Decompile time: 0.63 ms

local byUserId = require(script.Presence.byUserId)
local byGameId = require(script.Presence.byGameId)
local byGameInstanceId = require(script.Presence.byGameInstanceId)
local byPlaceId = require(script.Presence.byPlaceId)

return function(a1) -- Line: 6; upvalues: byUserId (val), byGameInstanceId (val), byGameId (val), byPlaceId (val)
    return function(a1_2, a2)
        -- Line: 7
        -- upvalues: byUserId (upval), a1 (val), byGameInstanceId (upval), byGameId (upval), byPlaceId (upval)
        local v1 = a1_2 or {byUserId = {}, byGameInstanceId = {}, byGameId = {}, byPlaceId = {}}
        return {
            byUserId = byUserId(a1)(v1.byUserId, a2),
            byGameInstanceId = byGameInstanceId(a1)(v1, a2),
            byGameId = byGameId(a1)(v1, a2),
            byPlaceId = byPlaceId(a1)(v1, a2),
        }
    end
end