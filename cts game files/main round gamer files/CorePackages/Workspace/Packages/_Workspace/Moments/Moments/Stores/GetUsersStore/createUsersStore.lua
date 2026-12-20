-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Stores.GetUsersStore.createUsersStore
-- Decompile time: 7.06 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Signals = require(Parent.Signals)
local Cryo = require(Parent.Cryo)
local createSignal = Signals.createSignal
local createComputed = Signals.createComputed

return function() -- Line: 31; upvalues: createSignal (val), createComputed (val), Cryo (val)
    local u2, u3 = createSignal({})
    local u4 = {}
    local u5 = {}

    return {
        getUsersByUserId = u2,
        getUserProfile = function(a1) -- Line: 37; upvalues: u4 (val), createComputed (upval), u2 (val), u5 (val); types: a1: string
            if u4[a1] == nil then
                u4[a1] = (createComputed(function(a1_2) -- Line: 39; upvalues: u2 (upval), a1 (val), u5 (upval)
                    return (u2(a1_2))[a1] or u5
                end))
            end

            return u4[a1]
        end,
        updateUsername = function(a1, a2) -- Line: 46; upvalues: u2 (val), u3 (val), Cryo (upval); types: a1: number, a2: string
            local v1 = tostring(a1)
            local v2 = u2(false)
            local v3 = v2[v1] or {}
            local union = Cryo.Dictionary.union
            local v4 = {}
            v4[v1] = (Cryo.Dictionary.union(
                v3,
                {username = a2}
            ))

            u3((union(v2, v4)))
        end,
        updateAvatar = function(a1, a2) -- Line: 57; upvalues: u2 (val), u3 (val), Cryo (upval); types: a1: number, a2: string
            local v1 = tostring(a1)
            local v2 = u2(false)
            local v3 = v2[v1] or {}
            local union = Cryo.Dictionary.union
            local v4 = {}
            v4[v1] = (Cryo.Dictionary.union(
                v3,
                {avatarThumbnailUri = a2}
            ))

            u3((union(v2, v4)))
        end,
        updateMomentsCount = function(a1, a2) -- Line: 68; upvalues: u2 (val), u3 (val), Cryo (upval); types: a1: number, a2: number
            local v1 = tostring(a1)
            local v2 = u2(false)
            local v3 = v2[v1] or {}
            local union = Cryo.Dictionary.union
            local v4 = {}
            v4[v1] = (Cryo.Dictionary.union(
                v3,
                {momentsCount = a2}
            ))

            u3((union(v2, v4)))
        end,
        invalidateMomentsCount = function(a1) -- Line: 79; upvalues: u2 (val), u3 (val), Cryo (upval); types: a1: number
            local v1 = tostring(a1)
            local v2 = u2(false)
            local v3 = v2[v1]

            if not v3 then
                return
            end

            local union = Cryo.Dictionary.union
            local v4 = {}
            v4[v1] = (Cryo.Dictionary.join(
                v3,
                {momentsCount = Cryo.None}
            ))

            u3((union(v2, v4)))
        end,
        updateUserInfo = function(a1, a2, a3)
            -- Line: 93
            -- upvalues: u2 (val), u3 (val), Cryo (upval)
            -- types: a1: number, a2: string, a3: boolean
            local v1 = tostring(a1)
            local v2 = u2(false)
            local v3 = v2[v1] or {}
            local union = Cryo.Dictionary.union
            local v4 = {}
            v4[v1] = (Cryo.Dictionary.union(
                v3,
                {displayName = a2, hasVerifiedBadge = a3}
            ))

            u3((union(v2, v4)))
        end,
    }
end