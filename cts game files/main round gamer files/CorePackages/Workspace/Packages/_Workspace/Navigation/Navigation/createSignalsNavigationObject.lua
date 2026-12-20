-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Navigation.Navigation.createSignalsNavigationObject
-- Decompile time: 6.52 ms

local Parent = script.Parent.Parent
local RoactNavigation = require(Parent.RoactNavigation)
local getNavigation = RoactNavigation.getNavigation
local Actions = RoactNavigation.Actions
local Events = RoactNavigation.Events
local Signals = require(Parent.Signals)
local createSignal = Signals.createSignal
local createComputed = Signals.createComputed
local SignalsExperimental = require(Parent.SignalsExperimental)
local FFlagSignalsNavP2NavigationPrimitives = require(Parent.SharedFlags).FFlagSignalsNavP2NavigationPrimitives
local __DEV__ = _G.__DEV__

if not __DEV__ then
    __DEV__ = _G.__TESTEZ_RUNNING_TEST__
end

require(script.Parent.types)

local function makeEvent(a1, a2, a3) -- Line: 30; upvalues: Events (val)
    return table.freeze({type = Events.Action, action = a1, state = a2, lastState = a3})
end

return function(a1)
    -- Line: 39
    -- upvalues: createSignal (val), FFlagSignalsNavP2NavigationPrimitives (val), Actions (val), Events (val)
    -- upvalues: __DEV__ (val), SignalsExperimental (val), createComputed (val), getNavigation (val)
    local u1 = {}
    local u2 = {}
    local v1, u6 = createSignal(false)

    local function notifySubscribers(a1) -- Line: 44; upvalues: u1 (val)
        for i in u1 do
            task.spawn(i, a1)
        end
    end

    local u11, u12 = createSignal(function()
        -- Line: 61
        -- upvalues: Actions (upval), a1 (val), Events (upval), u2 (ref)
        local v1 = Actions.init()
        local v2 = a1.getStateForAction(v1)
        local v3 = table.freeze({type = Events.Action, action = v1, state = v2})

        table.insert(u2, v3)

        return v2
    end)

    local function dispatch(a1_2)
        -- Line: 69
        -- upvalues: __DEV__ (upval), FFlagSignalsNavP2NavigationPrimitives (upval), u6 (val), u12 (val), a1 (val)
        -- upvalues: Actions (upval), u11 (val), Events (upval), u1 (val), u2 (ref), SignalsExperimental (upval)
        if __DEV__ and a1_2.type == "RESET_NAVIGATION_FOR_TESTING_ONLY__DO_NOT_USE_IN_PRODUCTION" then
            if FFlagSignalsNavP2NavigationPrimitives then
                u6(false)
            end

            u12((a1.getStateForAction(Actions.init())))

            return true
        end

        local v1 = u11(false)
        local v2 = a1.getStateForAction(a1_2, v1)
        local u25 = v2 or v1
        local v3 = table.freeze({type = Events.Action, action = a1_2, state = u25, lastState = v1})

        if v2 ~= nil and u25 ~= v1 then
            table.insert(u2, v3)

            if not FFlagSignalsNavP2NavigationPrimitives then
                u12(u25)
            else
                SignalsExperimental.batch(function() -- Line: 90; upvalues: u6 (upval), u12 (upval), u25 (val)
                    u6(true)
                    u12(u25)
                end)
            end

            return true
        end

        for i in u1 do
            task.spawn(i, v3)
        end

        return v2 == nil
    end

    local function u14() -- Line: 100
        return nil
    end

    local v2 = createComputed(function(a1_2)
        -- Line: 104
        -- upvalues: u11 (val), getNavigation (upval), a1 (val), dispatch (val), u1 (val), u14 (ref)
        return getNavigation(
            a1,
            u11(a1_2),
            dispatch,
            u1,
            function(a1, a2) -- Line: 106
                return a2
            end,
            function() -- Line: 108; upvalues: u14 (upval)
                return u14()
            end
        )
    end)
    u14 = v2

    return {
        dispatch = dispatch,
        notifyEvents = function() -- Line: 50; upvalues: FFlagSignalsNavP2NavigationPrimitives (upval), u6 (val), u2 (ref), u1 (val)
            if FFlagSignalsNavP2NavigationPrimitives then
                u6(false)
            end

            local v1 = u2
            u2 = {}
            local v2 = nil
            local v3 = nil

            for i, j in v1, v2, v3 do
                for k in u1 do
                    task.spawn(k, j)
                end
            end
        end,
        getState = u11,
        getNavigation = v2,
        getIsNavigating = v1,
    }
end