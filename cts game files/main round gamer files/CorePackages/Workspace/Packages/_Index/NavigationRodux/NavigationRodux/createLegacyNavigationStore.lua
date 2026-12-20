-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NavigationRodux.NavigationRodux.createLegacyNavigationStore
-- Decompile time: 9.70 ms

local NavigationRodux = script:FindFirstAncestor("NavigationRodux")
local Parent = NavigationRodux.Parent
local Cryo = require(Parent.Cryo)
local tutils = require(Parent.tutils)
local Navigation = require(Parent.Navigation)
local getCurrentRouteState = Navigation.getCurrentRouteState
local getCurrentNavigationState = Navigation.getCurrentNavigationState
local Signals = require(Parent.Signals)
local SharedFlags = require(Parent.SharedFlags)
local FFlagAppIaHomeSubTab = SharedFlags.FFlagAppIaHomeSubTab
local FFlagSignalsNavProjected = SharedFlags.FFlagSignalsNavProjected
local FFlagSignalsNavP3Final = SharedFlags.FFlagSignalsNavP3Final
local FFlagSignalsNavP2NavigationPrimitives = SharedFlags.FFlagSignalsNavP2NavigationPrimitives
local Constants = require(NavigationRodux.Constants)

require(NavigationRodux.types)

local Utils = require(script.Parent.Utils)
local getLegacyPageFromRoactNavigationRoute = Utils.getLegacyPageFromRoactNavigationRoute
local getLegacyRouteFromRoactNavigationState = Utils.getLegacyRouteFromRoactNavigationState

local function legacyPageEqual(a1, a2) -- Line: 36; upvalues: tutils (val)
    return tutils.shallowEqual(a1, a2)
end

local function legacyRouteEqual(a1, a2) -- Line: 40; upvalues: tutils (val)
    if a1 == a2 then
        return true
    end

    if a1 ~= nil and a2 ~= nil and #a1 == #a2 then
        local v1 = #a1

        for i = 1, v1 do
            if not tutils.shallowEqual(a1[i], a2[i]) then
                return false
            end
        end

        return true
    end

    return false
end

local function legacyHistoryEqual(a1, a2) -- Line: 55; upvalues: legacyRouteEqual (val)
    if a1 == a2 then
        return true
    end

    if a1 ~= nil and a2 ~= nil and #a1 == #a2 then
        local v1 = #a1

        for i = 1, v1 do
            if not legacyRouteEqual(a1[i], a2[i]) then
                return false
            end
        end

        return true
    end

    return false
end

local function routeStateEqual(a1, a2) -- Line: 70; upvalues: tutils (val)
    if a1 == a2 then
        return true
    end

    if type(a1) == "table" and type(a2) == "table" then
        local v1 = false

        if a1.routeName == a2.routeName then
            v1 = false

            if a1.key == a2.key then
                v1 = tutils.shallowEqual(
                    a1.params or {},
                    a2.params or {}
                )
            end
        end

        return v1
    end

    return false
end

return function(a1)
    -- Line: 100
    -- upvalues: Signals (val), Constants (val), FFlagAppIaHomeSubTab (val), getLegacyPageFromRoactNavigationRoute (val)
    -- upvalues: Cryo (val), FFlagSignalsNavP3Final (val), legacyHistoryEqual (val)
    -- upvalues: getLegacyRouteFromRoactNavigationState (val), legacyRouteEqual (val), FFlagSignalsNavProjected (val)
    -- upvalues: getCurrentNavigationState (val), getCurrentRouteState (val), routeStateEqual (val)
    -- upvalues: legacyPageEqual (val), FFlagSignalsNavP2NavigationPrimitives (val)
    local v1 = if not FFlagSignalsNavP3Final then nil else legacyHistoryEqual
    local u10 = Signals.createComputed(
        function(a1_2)
            -- Line: 106
            -- upvalues: a1 (val), Constants (upval), FFlagAppIaHomeSubTab (upval)
            -- upvalues: getLegacyPageFromRoactNavigationRoute (upval), Cryo (upval)
            local v1, v2
            local v3 = {}
            local v4 = a1.getState(a1_2)
            local index = v4.index

            for i = 1, index do
                v1 = v4.routes[i]

                if v1.routes and v1.routeName == Constants.TempRnSwitchNavigatorName then
                    v1 = v1.routes[v1.index]
                end

                if FFlagAppIaHomeSubTab
                    and v1.routes
                    and v1.routeName == Constants.HomeContainerName then
                    v1 = v1.routes[v1.index]
                end

                v2 = getLegacyPageFromRoactNavigationRoute(v1)
                table.insert(
                    v3,
                    (Cryo.List.join(
                        v3[i - 1] or {},
                        {v2}
                    ))
                )
            end

            return v3
        end,
        v1
    )
    local v2 = if not FFlagSignalsNavP3Final then nil else legacyRouteEqual
    local u21 = Signals.createComputed(
        function(a1_2) -- Line: 132; upvalues: a1 (val), getLegacyRouteFromRoactNavigationState (upval)
            return getLegacyRouteFromRoactNavigationState((a1.getState(a1_2)))
        end,
        v2
    )
    local v3 = if not FFlagSignalsNavP3Final then nil else routeStateEqual
    local u32 = Signals.createComputed(
        function(a1_2)
            -- Line: 137
            -- upvalues: FFlagSignalsNavProjected (upval), a1 (val), getCurrentNavigationState (upval)
            -- upvalues: getCurrentRouteState (upval)
            if FFlagSignalsNavProjected then
                return (getCurrentNavigationState((a1.getState(a1_2))))
            end

            return (getCurrentRouteState((a1.getNavigation(a1_2))))
        end,
        v3
    )
    local v4 = if not FFlagSignalsNavP3Final then nil else legacyRouteEqual
    v2 = Signals.createComputed(
        function(a1) -- Line: 151; upvalues: u10 (val)
            local v1 = u10(a1)
            return v1[#v1]
        end,
        v4
    )
    local v5 = if not FFlagSignalsNavP3Final then nil else legacyPageEqual
    v3 = Signals.createComputed(
        function(a1) -- Line: 156; upvalues: u10 (val)
            local v1 = u10(a1)
            local v2 = v1[#v1]

            return v2[#v2]
        end,
        v5
    )
    local u62 = if not FFlagSignalsNavP2NavigationPrimitives then
        nil
    else
        Signals.createComputed(function(a1) -- Line: 163; upvalues: u10 (val)
            local v1 = u10(a1)
            local v2 = v1[#v1]

            return v2[#v2].name
        end)
    local u63 = {}
    local u66 = {}
    local v6 = if not FFlagSignalsNavP2NavigationPrimitives then
        nil
    else
        Signals.createComputed(function(a1) -- Line: 213; upvalues: u10 (val)
            local v1 = u10(a1)
            return v1[#v1][1].name
        end)
    local v7 = if not FFlagSignalsNavP2NavigationPrimitives then
        nil
    else
        Signals.createComputed(function(a1) -- Line: 221; upvalues: u10 (val)
            local v1 = u10(a1)
            return #v1[#v1] > 1
        end)
    local v8 = if not FFlagSignalsNavP2NavigationPrimitives then
        nil
    else
        Signals.createComputed(function(a1) -- Line: 229; upvalues: u10 (val)
            local v1 = u10(a1)
            return #v1[#v1]
        end)
    local v9 = if not FFlagSignalsNavP2NavigationPrimitives then
        nil
    else
        Signals.createComputed(function(a1) -- Line: 237; upvalues: u32 (val)
            return u32(a1).key or ""
        end)

    return {
        getHistory = u10,
        getCurrentRoute = u32,
        getCurrentLegacyRoute = v2,
        getCurrentPage = v3,
        getCurrentPageName = u62,
        getIsCurrentPageSignal = function(a1) -- Line: 174; upvalues: u63 (val), Signals (upval), u62 (val); types: a1: string
            local v1 = u63[a1]

            if v1 then
                return v1
            end

            local v2 = Signals.createComputed(function(a1_2) -- Line: 179; upvalues: u62 (upval), a1 (val)
                return (u62(a1_2)) == a1
            end)
            u63[a1] = v2

            return v2
        end,
        getRouteContainsPageSignal = function(a1) -- Line: 192; upvalues: u66 (val), Signals (upval), u21 (val); types: a1: string
            local v1 = u66[a1]

            if v1 then
                return v1
            end

            local v2 = Signals.createComputed(function(a1_2) -- Line: 197; upvalues: u21 (upval), a1 (val)
                local v1 = u21(a1_2)

                if v1 then
                    for i, j in v1 do
                        if j.name == a1 then
                            return true
                        end
                    end
                end

                return false
            end)
            u66[a1] = v2

            return v2
        end,
        getCurrentTabName = v6,
        getCanGoBack = v7,
        getRouteDepth = v8,
        getCurrentRouteKey = v9,
    }
end