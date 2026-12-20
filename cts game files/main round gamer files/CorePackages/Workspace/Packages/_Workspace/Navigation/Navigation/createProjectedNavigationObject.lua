-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Navigation.Navigation.createProjectedNavigationObject
-- Decompile time: 9.32 ms

local Parent = script.Parent.Parent
local RoactNavigation = require(Parent.RoactNavigation)
local getNavigation = RoactNavigation.getNavigation
local Actions = RoactNavigation.Actions
local Signals = require(Parent.Signals)
local createSignal = Signals.createSignal
local createComputed = Signals.createComputed
local SignalsExperimental = require(Parent.SignalsExperimental)

require(script.Parent.types)

local SharedFlags = require(Parent.SharedFlags)
local FFlagSignalsNavPendingLock = SharedFlags.FFlagSignalsNavPendingLock
local __DEV__ = _G.__DEV__

if not __DEV__ then
    __DEV__ = _G.__TESTEZ_RUNNING_TEST__
end

local u31 = SharedFlags.FIntSignalsNavPendingLockFailsafeMs / 1000

return function(a1, a2)
    -- Line: 62
    -- upvalues: createSignal (val), Actions (val), u31 (val), FFlagSignalsNavPendingLock (val)
    -- upvalues: SignalsExperimental (val), __DEV__ (val), createComputed (val), getNavigation (val)
    -- types: a2: table?
    local onPendingFailsafeRelease = if a2 == nil then nil else a2.onPendingFailsafeRelease
    local u4 = {}
    local v1, u8 = createSignal(false)
    local u12, u13 = createSignal(function() -- Line: 71; upvalues: a1 (val), Actions (upval)
        return (a1.getStateForAction(Actions.init()))
    end)
    local u14 = nil
    local u15 = {}
    local v2, u19 = createSignal(false)
    local u20 = {}

    local function markPending(a1)
        -- Line: 95
        -- upvalues: u20 (val), u19 (val), u31 (upval), onPendingFailsafeRelease (val)
        local u1 = {committed = false}
        u1.pendingSince = os.clock()
        u20[a1] = u1

        u19(true)

        task.delay(
            u31,
            function()
                -- Line: 99
                -- upvalues: u20 (upval), a1 (val), u1 (val), u19 (upval), onPendingFailsafeRelease (upval)
                if u20[a1] == u1 then
                    if a1 == nil then
                        table.clear(u20)
                        u19(next(u20) ~= nil)
                    elseif u20[a1] ~= nil then
                        u20[a1] = nil
                        u19(next(u20) ~= nil)
                    end

                    if onPendingFailsafeRelease ~= nil then
                        onPendingFailsafeRelease(a1, u1.committed, u1.pendingSince)
                    end
                end
            end
        )
    end

    local function dispatch(a1_2)
        -- Line: 152
        -- upvalues: __DEV__ (upval), SignalsExperimental (upval), u13 (val), a1 (val), Actions (upval), u8 (val)
        -- upvalues: FFlagSignalsNavPendingLock (upval), u20 (val), u19 (val), u14 (ref), u12 (val), u15 (ref)
        -- upvalues: markPending (val)
        if __DEV__ and a1_2.type == "RESET_NAVIGATION_FOR_TESTING_ONLY__DO_NOT_USE_IN_PRODUCTION" then
            SignalsExperimental.batch(function()
                -- Line: 154
                -- upvalues: u13 (upval), a1 (upval), Actions (upval), u8 (upval), FFlagSignalsNavPendingLock (upval)
                -- upvalues: u20 (upval), u19 (upval)
                u13((a1.getStateForAction(Actions.init())))
                u8(false)

                if FFlagSignalsNavPendingLock then
                    table.clear(u20)
                    u19(next(u20) ~= nil)
                end
            end)
            return true
        end

        if u14 == nil then
            local v1 = u12(false)
            local v2 = a1.getStateForAction(a1_2, v1)

            if v2 ~= nil and v2 ~= v1 then
                u13(v2)
            end

            table.insert(u15, a1_2)

            return true
        end

        if not FFlagSignalsNavPendingLock then
            u14(a1_2)
            return true
        end

        markPending(a1_2)

        local u31 = false
        task.defer(function() -- Line: 178; upvalues: u31 (ref), a1_2 (val), u20 (upval), u19 (upval)
            if not u31 then
                if a1_2 == nil then
                    table.clear(u20)
                    u19(next(u20) ~= nil)
                elseif u20[a1_2] ~= nil then
                    u20[a1_2] = nil
                    u19(next(u20) ~= nil)
                end
            end
        end)

        u14(a1_2)

        u31 = true

        return true
    end

    local function u30() -- Line: 198
        return nil
    end

    local v3 = createComputed(function(a1_2)
        -- Line: 201
        -- upvalues: u12 (val), getNavigation (upval), a1 (val), dispatch (val), u4 (val), u30 (ref)
        return getNavigation(
            a1,
            u12(a1_2),
            dispatch,
            u4,
            function(a1, a2) -- Line: 203
                return a2
            end,
            function() -- Line: 205; upvalues: u30 (upval)
                return u30()
            end
        )
    end)
    u30 = v3

    return {
        dispatch = dispatch,
        notifyEvents = function() -- Line: 193
        end,
        getState = u12,
        getNavigation = v3,
        getIsNavigating = v1,
        getIsPending = v2,
        update = function(a1) -- Line: 137; upvalues: SignalsExperimental (upval), u13 (val), u8 (val)
            if a1 == nil then
                return
            end

            SignalsExperimental.batch(function() -- Line: 141; upvalues: u13 (upval), a1 (val), u8 (upval)
                u13(a1)
                u8(a1.isTransitioning == true)
            end)
        end,
        setDispatch = function(a1) -- Line: 116; upvalues: u14 (ref), u15 (ref); types: a1: function
            u14 = a1
            local v1 = #u15

            if v1 > 0 then
                v1 = u15
                u15 = {}

                for i, j in v1 do
                    a1(j)
                end
            end
        end,
        clearDispatch = function() -- Line: 127; upvalues: u14 (ref), FFlagSignalsNavPendingLock (upval), u20 (val), u19 (val)
            u14 = nil

            if FFlagSignalsNavPendingLock then
                table.clear(u20)
                u19(next(u20) ~= nil)
            end
        end,
        clearPending = function(a1) -- Line: 84; upvalues: u20 (val), u19 (val)
            if a1 == nil then
                table.clear(u20)
                u19(next(u20) ~= nil)

                return
            end

            if u20[a1] == nil then
                return
            end

            u20[a1] = nil
            u19(next(u20) ~= nil)
        end,
        markPendingCommitted = function(a1) -- Line: 109; upvalues: u20 (val)
            local v1 = u20[a1]

            if v1 ~= nil then
                v1.committed = true
            end
        end,
    }
end