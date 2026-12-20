-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.NotificationsCommon.NotificationsCommon.Stores.GetGameInvitesStatusStore.createGameInvitesStatusStore
-- Decompile time: 1.31 ms

local Parent = script:FindFirstAncestor("NotificationsCommon").Parent
require(Parent.Signals)

local createSessionScopedSignal = require(Parent.SignalsUtils).createSessionScopedSignal

return function() -- Line: 15; upvalues: createSessionScopedSignal (val)
    local v1, u3 = createSessionScopedSignal({})
    return {
        getGameInvitesStatus = v1,
        receivedUserInviteStatus = function(a1, a2) -- Line: 18; upvalues: u3 (val); types: a2: string
            local u4 = tostring(a1)
            u3(function(a1) -- Line: 20; upvalues: u4 (val), a2 (val); types: a1: table
                local v1 = table.clone(a1)
                v1[u4] = a2

                return v1
            end)
        end,
        reset = function() -- Line: 27; upvalues: u3 (val)
            u3({})
        end,
    }
end