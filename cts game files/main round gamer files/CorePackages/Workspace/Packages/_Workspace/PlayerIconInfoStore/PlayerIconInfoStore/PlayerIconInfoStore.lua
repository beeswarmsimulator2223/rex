-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerIconInfoStore.PlayerIconInfoStore.PlayerIconInfoStore
-- Decompile time: 6.35 ms

local Parent = script.Parent.Parent
local createSignal = require(Parent.Signals).createSignal
local u7 = {}

local function createDefaultPlayerIconInfo(a1) -- Line: 25; types: a1: number
    local v1 = {}
    local v2 = false

    if game.CreatorType == Enum.CreatorType.User then
        v2 = a1 == game.CreatorId
    end

    v1.isPlaceOwner = v2

    return v1
end

local function getOrCreatePlayerSignal(a1) -- Line: 33; upvalues: u7 (ref), createSignal (val); types: a1: number
    if not u7[a1] then
        local v1
        local v2 = {}
        local v3 = false

        if game.CreatorType == Enum.CreatorType.User then
            v3 = a1 == game.CreatorId
        end

        v2.isPlaceOwner = v3
        v1, v2 = createSignal(v2)
        u7[a1] = {getter = v1, setter = v2}
    end

    return u7[a1]
end

return {
    getPlayerIconInfoReactive = function(a1) -- Line: 41; upvalues: u7 (ref), createSignal (val); types: a1: number
        if not u7[a1] then
            local v1
            local v2 = {}
            local v3 = false

            if game.CreatorType == Enum.CreatorType.User then
                v3 = a1 == game.CreatorId
            end

            v2.isPlaceOwner = v3
            v1, v2 = createSignal(v2)
            u7[a1] = {getter = v1, setter = v2}
        end

        return u7[a1].getter
    end,
    setPlayerIconInfo = function(a1, a2) -- Line: 46; upvalues: u7 (ref), createSignal (val); types: a1: number, a2: table
        if not u7[a1] then
            local v1
            local v2 = {}
            local v3 = false

            if game.CreatorType == Enum.CreatorType.User then
                v3 = a1 == game.CreatorId
            end

            v2.isPlaceOwner = v3
            v1, v2 = createSignal(v2)
            u7[a1] = {getter = v1, setter = v2}
        end

        u7[a1].setter(a2)
    end,
    addPlayer = function(a1) -- Line: 51; upvalues: u7 (ref), createSignal (val); types: a1: number
        local v1

        if not u7[a1] then
            local v2 = {}
            local v3 = false

            if game.CreatorType == Enum.CreatorType.User then
                v3 = a1 == game.CreatorId
            end

            v2.isPlaceOwner = v3
            v1, v2 = createSignal(v2)
            u7[a1] = {getter = v1, setter = v2}
        end

        v1 = u7[a1]
    end,
    removePlayer = function(a1) -- Line: 56; upvalues: u7 (ref); types: a1: number
        u7[a1] = nil
    end,
    cleanUp = function() -- Line: 60; upvalues: u7 (ref)
        u7 = {}
    end,
}