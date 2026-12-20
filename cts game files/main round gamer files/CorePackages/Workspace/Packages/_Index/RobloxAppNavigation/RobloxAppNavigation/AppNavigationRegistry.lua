-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RobloxAppNavigation.RobloxAppNavigation.AppNavigationRegistry
-- Decompile time: 1.37 ms

local Parent = script:FindFirstAncestor("RobloxAppNavigation").Parent
require(Parent.Navigation)
require(Parent.Signals)

local u12 = nil
local u13 = false
local u14 = {}

function u14.dispatch() -- Line: 18; upvalues: u13 (ref)
    if not u13 then
        u13 = true
        print("AppNavigationRegistry: not registered. This is expected in tests that aren't testing navigation. If you *are* testing navigation, please ensure AppNavigation.lua has been required.")
    end

    return false
end

function u14.getIsNavigating() -- Line: 25
    return false
end

return {
    register = function(a1) -- Line: 30; upvalues: u12 (ref)
        assert(u12 == nil, "Attempted to double-register AppNavigation")

        u12 = a1
    end,
    get = function() -- Line: 35; upvalues: u12 (ref), u14 (val)
        return u12 or u14
    end,
    isRegistered = function() -- Line: 42; upvalues: u12 (ref)
        return u12 ~= nil
    end,
    isNavigationLocked = function(a1) -- Line: 47; upvalues: u12 (ref), u14 (val)
        local v1 = u12 or u14
        local getIsPending = v1.getIsPending
        local v2 = v1.getIsNavigating(a1)

        if not v2 then
            v2 = false

            if getIsPending ~= nil then
                v2 = getIsPending(a1)
            end
        end

        return v2
    end,
    _resetForTest = function() -- Line: 53; upvalues: u12 (ref)
        u12 = nil
    end,
}