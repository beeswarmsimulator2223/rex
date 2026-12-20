-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatMute.ChatMute.createMutedUsersStore
-- Decompile time: 1.53 ms

local Parent = (script:FindFirstAncestor("ChatMute")).Parent
local createSignal = require(Parent.Signals).createSignal

return function() -- Line: 22; upvalues: createSignal (val)
    local u2, u3 = createSignal({})
    local u6, u7 = createSignal({})
    local u10, u11 = createSignal({})

    return {
        getMutedUsernames = u2,
        getMutedDisplayNames = u6,
        getMutedUserIds = u10,
        muteGlobalUsername = function(a1) -- Line: 27; upvalues: u2 (val), u3 (val); types: a1: string
            local v1 = string.lower(a1)
            local v2 = table.clone(u2(false))
            v2[v1] = true

            u3(v2)
        end,
        unmuteGlobalUsername = function(a1) -- Line: 34; upvalues: u2 (val), u3 (val); types: a1: string
            local v1 = string.lower(a1)
            local v2 = table.clone(u2(false))
            v2[v1] = nil

            u3(v2)
        end,
        muteGlobalDisplayName = function(a1) -- Line: 41; upvalues: u6 (val), u7 (val); types: a1: string
            local v1 = string.lower(a1)
            local v2 = table.clone(u6(false))
            v2[v1] = true

            u7(v2)
        end,
        unmuteGlobalDisplayName = function(a1) -- Line: 48; upvalues: u6 (val), u7 (val); types: a1: string
            local v1 = string.lower(a1)
            local v2 = table.clone(u6(false))
            v2[v1] = nil

            u7(v2)
        end,
        isUsernameMuted = function(a1) -- Line: 55; upvalues: u2 (val); types: a1: string
            return (u2(false))[string.lower(a1)] == true
        end,
        isDisplayNameMuted = function(a1) -- Line: 59; upvalues: u6 (val); types: a1: string
            return (u6(false))[string.lower(a1)] == true
        end,
        muteGlobalUserId = function(a1) -- Line: 63; upvalues: u10 (val), u11 (val)
            local v1 = tostring(a1)
            local v2 = table.clone(u10(false))
            v2[v1] = true

            u11(v2)
        end,
        unmuteGlobalUserId = function(a1) -- Line: 70; upvalues: u10 (val), u11 (val)
            local v1 = tostring(a1)
            local v2 = table.clone(u10(false))
            v2[v1] = nil

            u11(v2)
        end,
        isUserIdMuted = function(a1) -- Line: 77; upvalues: u10 (val)
            return (u10(false))[tostring(a1)] == true
        end,
    }
end