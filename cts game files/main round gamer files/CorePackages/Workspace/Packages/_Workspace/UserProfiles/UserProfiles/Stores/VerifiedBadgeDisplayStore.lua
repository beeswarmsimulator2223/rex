-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserProfiles.UserProfiles.Stores.VerifiedBadgeDisplayStore
-- Decompile time: 15.59 ms

local Parent = (script:FindFirstAncestor("UserProfiles")).Parent
local Signals = require(Parent.Signals)
local createSignal = Signals.createSignal
local createComputed = Signals.createComputed
local UserProfileStore = require(script.Parent.UserProfileStore)
local u16 = {}
local u18 = UserProfileStore.get()

local function getOrCreateUserSignal(a1) -- Line: 22; upvalues: u16 (ref), createSignal (val); types: a1: number
    if not u16[a1] then
        local v1, v2 = createSignal(false)
        u16[a1] = {getter = v1, setter = v2}
    end

    return u16[a1]
end

local function hasUserVerifiedBadge(a1, a2) -- Line: 35; upvalues: u18 (val); types: a1: number
    local success, err = pcall(
        u18.fetchNamesByUserIds({(tostring(a1))}),
        a2
    )

    if not success then
        err = {status = "failed", data = {}}
    end

    if err.status == "success" and #err.data > 0 and err.data[1].getIsVerified then
        return err.data[1].getIsVerified(a2)
    end

    return false
end

local u25 = {}

function u25.setBadgeVisibility(a1, a2)
    -- Line: 30
    -- upvalues: u16 (ref), createSignal (val)
    -- types: a1: number, a2: boolean
    if not u16[a1] then
        local v1, v2 = createSignal(false)
        u16[a1] = {getter = v1, setter = v2}
    end

    u16[a1].setter(a2)
end

function u25.getBadgeVisibilitySignal(a1)
    -- Line: 51
    -- upvalues: u16 (ref), createSignal (val), createComputed (val), hasUserVerifiedBadge (val)
    -- types: a1: number
    if not u16[a1] then
        local v1, v2 = createSignal(false)
        u16[a1] = {getter = v1, setter = v2}
    end

    local u11 = u16[a1]

    return createComputed(function(a1_2) -- Line: 54; upvalues: hasUserVerifiedBadge (upval), a1 (val), u11 (val)
        local v1 = hasUserVerifiedBadge(a1, a1_2)
        local v2 = u11.getter(a1_2)

        return v1 and v2
    end)
end

function u25.isBadgeVisible(a1)
    -- Line: 61
    -- upvalues: hasUserVerifiedBadge (val), u16 (ref), createSignal (val)
    -- types: a1: number
    local v1
    local v2 = hasUserVerifiedBadge(a1, false)

    if not u16[a1] then
        local v3
        v1, v3 = createSignal(false)
        u16[a1] = {getter = v1, setter = v3}
    end

    v1 = u16[a1].getter(false)

    return v2 and v1
end

function u25.reset() -- Line: 69; upvalues: u16 (ref)
    u16 = {}
end

return {
    get = function() -- Line: 81; upvalues: u25 (val)
        return u25
    end,
}