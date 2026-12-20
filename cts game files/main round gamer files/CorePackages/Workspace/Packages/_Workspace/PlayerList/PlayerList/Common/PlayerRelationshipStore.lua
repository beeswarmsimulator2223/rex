-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Common.PlayerRelationshipStore
-- Decompile time: 3.64 ms

local Parent = script.Parent.Parent.Parent
local createSignal = require(Parent.Signals).createSignal
local u8 = {}

local function defaultRelationship() -- Line: 18
    return {isBlocked = false, isFollowing = false}
end

local function getOrCreate(a1) -- Line: 26; upvalues: u8 (ref), createSignal (val); types: a1: number
    if not u8[a1] then
        local v1, v2 = createSignal({isBlocked = false, isFollowing = false})
        u8[a1] = {getter = v1, setter = v2}
    end

    return u8[a1]
end

return {
    getPlayerRelationshipReactive = function(a1) -- Line: 34; upvalues: u8 (ref), createSignal (val); types: a1: number
        if not u8[a1] then
            local v1, v2 = createSignal({isBlocked = false, isFollowing = false})
            u8[a1] = {getter = v1, setter = v2}
        end

        return u8[a1].getter
    end,
    patchPlayerRelationship = function(a1, a2) -- Line: 44; upvalues: u8 (ref), createSignal (val); types: a1: number, a2: table
        local v1, v2

        if not u8[a1] then
            v1, v2 = createSignal({isBlocked = false, isFollowing = false})
            u8[a1] = {getter = v1, setter = v2}
        end

        local v3 = u8[a1]
        v1 = v3.getter(false)
        v2 = {}
        local isBlocked = if a2.isBlocked == nil then v1.isBlocked else a2.isBlocked
        v2.isBlocked = isBlocked
        local friendStatus = if a2.friendStatus == nil then v1.friendStatus else a2.friendStatus
        v2.friendStatus = friendStatus
        local isFollowing = if a2.isFollowing == nil then v1.isFollowing else a2.isFollowing
        v2.isFollowing = isFollowing

        v3.setter(v2)
    end,
    removePlayer = function(a1) -- Line: 55; upvalues: u8 (ref); types: a1: number
        u8[a1] = nil
    end,
    cleanUp = function() -- Line: 59; upvalues: u8 (ref)
        u8 = {}
    end,
}