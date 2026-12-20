-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialReducerAdaptors.SocialReducerAdaptors.presenceActionAdaptor
-- Decompile time: 1.14 ms

local SocialReducerAdaptors = script:FindFirstAncestor("SocialReducerAdaptors")
local llama = require(SocialReducerAdaptors.dependencies).llama

return function(a1) -- Line: 17; upvalues: llama (val)
    local function u1(a1_2) -- Line: 18; upvalues: a1 (val), llama (upval); types: a1_2: table
        local new = a1.Models.Presence.new
        local join = llama.Dictionary.join
        local v1 = {
            presence = llama.None,
            userPresenceType = (table.find(
                {"OFFLINE", "ONLINE", "IN_GAME", "IN_STUDIO"},
                a1_2.presence
            ) or 1) - 1,
            gameInstanceId = llama.None,
            gameId = a1_2.gameInstanceId,
        }
        v1.lastOnline = DateTime.now()
            and DateTime.fromUnixTimestamp(a1_2.lastOnline or 0):ToIsoDate()
            or "1970-01-01T00:00:00Z"
        v1.type = llama.None

        return a1.Actions.ReceivedUserPresence((new(join(a1_2, v1))))
    end

    return {
        ReceivedUserPresence = function(a1) -- Line: 45; upvalues: u1 (val); types: a1: table
            if a1.payload then
                return {a1}
            end

            return {u1(a1)}
        end,
    }
end