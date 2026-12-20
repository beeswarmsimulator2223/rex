-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Stores.AvatarLastEquippedStateStore.avatarLastEquippedStateStore
-- Decompile time: 0.90 ms

local u0 = nil
local u1 = false
local u2 = true

return {
    getAvatarLastEquippedState = function() -- Line: 25; upvalues: u0 (ref)
        return u0
    end,
    setAvatarLastEquippedState = function(a1) -- Line: 29; upvalues: u0 (ref); types: a1: table
        u0 = a1
    end,
    getChangedLayeredMakeupSorting = function() -- Line: 33; upvalues: u1 (ref)
        return u1
    end,
    setChangedLayeredMakeupSorting = function(a1) -- Line: 37; upvalues: u1 (ref); types: a1: boolean
        u1 = a1
    end,
    getShouldRevertLastEquippedState = function() -- Line: 41; upvalues: u2 (ref)
        return u2
    end,
    setShouldRevertLastEquippedState = function(a1) -- Line: 45; upvalues: u2 (ref); types: a1: boolean
        u2 = a1
    end,
}