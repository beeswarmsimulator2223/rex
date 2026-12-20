-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RobloxAppNavigation.RobloxAppNavigation.NavigationCommands
-- Decompile time: 4.76 ms

local Parent = script:FindFirstAncestor("RobloxAppNavigation").Parent
local RoactNavigation = require(Parent.RoactNavigation)
local AppNavigationRegistry = require(script.Parent.AppNavigationRegistry)
local SharedFlags = require(Parent.SharedFlags)
local FFlagSignalsNavPendingLock = SharedFlags.FFlagSignalsNavPendingLock
local FFlagSignalsNavHomeFlowBegin = SharedFlags.FFlagSignalsNavHomeFlowBegin
local HomePageLoadTracker = if not FFlagSignalsNavHomeFlowBegin then
    nil
else
    require(Parent.HomePageLoadTracker).HomePageLoadTracker
local Home = require(Parent.RobloxAppEnums).AppPage.Home
local trackStart = require(Parent.TimeToInteractiveTracker).TimeToInteractiveTracker.trackStart

local function isNavigationLocked(a1)
    -- Line: 40
    -- upvalues: FFlagSignalsNavPendingLock (val), AppNavigationRegistry (val)
    -- types: a1: boolean?
    if FFlagSignalsNavPendingLock then
        return not a1 and AppNavigationRegistry.isNavigationLocked(false)
    end

    return not a1 and AppNavigationRegistry.get().getIsNavigating(false)
end

local function beginHomeVisitIfHome(a1)
    -- Line: 48
    -- upvalues: Home (val), HomePageLoadTracker (val)
    -- types: a1: table?
    if a1 and a1.routeName == Home then
        HomePageLoadTracker.beginVisit()
    end
end

return {
    back = function(a1)
        -- Line: 82
        -- upvalues: FFlagSignalsNavPendingLock (val), AppNavigationRegistry (val), RoactNavigation (val)
        -- types: a1: boolean?
        if if not FFlagSignalsNavPendingLock then
            not a1 and AppNavigationRegistry.get().getIsNavigating(false)
        else
            not a1 and AppNavigationRegistry.isNavigationLocked(false) then
            return
        end

        AppNavigationRegistry.get().dispatch(RoactNavigation.Actions.back())
    end,
    down = function(a1, a2)
        -- Line: 89
        -- upvalues: FFlagSignalsNavPendingLock (val), AppNavigationRegistry (val), trackStart (val)
        -- upvalues: FFlagSignalsNavHomeFlowBegin (val), Home (val), HomePageLoadTracker (val), RoactNavigation (val)
        -- types: a1: table, a2: boolean?
        if if not FFlagSignalsNavPendingLock then
            not a2 and AppNavigationRegistry.get().getIsNavigating(false)
        else
            not a2 and AppNavigationRegistry.isNavigationLocked(false) then
            return
        end

        if trackStart then
            trackStart("NavigateTo_" .. a1.routeName, true)
        end

        if FFlagSignalsNavHomeFlowBegin and a1 and a1.routeName == Home then
            HomePageLoadTracker.beginVisit()
        end

        AppNavigationRegistry.get().dispatch(RoactNavigation.StackActions.push(a1))
    end,
    to = function(a1, a2)
        -- Line: 102
        -- upvalues: FFlagSignalsNavPendingLock (val), AppNavigationRegistry (val), trackStart (val)
        -- upvalues: FFlagSignalsNavHomeFlowBegin (val), Home (val), HomePageLoadTracker (val), RoactNavigation (val)
        -- types: a1: table, a2: boolean?
        if if not FFlagSignalsNavPendingLock then
            not a2 and AppNavigationRegistry.get().getIsNavigating(false)
        else
            not a2 and AppNavigationRegistry.isNavigationLocked(false) then
            return
        end

        if trackStart then
            trackStart("NavigateTo_" .. a1.routeName, true)
        end

        if FFlagSignalsNavHomeFlowBegin and a1 and a1.routeName == Home then
            HomePageLoadTracker.beginVisit()
        end

        AppNavigationRegistry.get().dispatch(RoactNavigation.Actions.navigate(a1))
    end,
    sideways = function(a1, a2)
        -- Line: 115
        -- upvalues: FFlagSignalsNavPendingLock (val), AppNavigationRegistry (val), trackStart (val)
        -- upvalues: FFlagSignalsNavHomeFlowBegin (val), Home (val), HomePageLoadTracker (val), RoactNavigation (val)
        -- types: a1: table, a2: boolean?
        if if not FFlagSignalsNavPendingLock then
            not a2 and AppNavigationRegistry.get().getIsNavigating(false)
        else
            not a2 and AppNavigationRegistry.isNavigationLocked(false) then
            return
        end

        if trackStart then
            trackStart("NavigateTo_" .. a1.routeName, true)
        end

        if FFlagSignalsNavHomeFlowBegin and a1 and a1.routeName == Home then
            HomePageLoadTracker.beginVisit()
        end

        AppNavigationRegistry.get().dispatch(RoactNavigation.Actions.navigate(a1))
    end,
    fromWebView = function(a1, a2)
        -- Line: 128
        -- upvalues: FFlagSignalsNavPendingLock (val), AppNavigationRegistry (val), trackStart (val)
        -- upvalues: FFlagSignalsNavHomeFlowBegin (val), Home (val), HomePageLoadTracker (val), RoactNavigation (val)
        -- types: a1: table, a2: boolean?
        if if not FFlagSignalsNavPendingLock then
            not a2 and AppNavigationRegistry.get().getIsNavigating(false)
        else
            not a2 and AppNavigationRegistry.isNavigationLocked(false) then
            return
        end

        if trackStart then
            trackStart("NavigateTo_" .. a1.routeName, true)
        end

        if FFlagSignalsNavHomeFlowBegin and a1 and a1.routeName == Home then
            HomePageLoadTracker.beginVisit()
        end

        AppNavigationRegistry.get().dispatch(RoactNavigation.StackActions.replace(a1))
    end,
    resetStack = function(a1, a2, a3)
        -- Line: 145
        -- upvalues: FFlagSignalsNavPendingLock (val), AppNavigationRegistry (val), RoactNavigation (val)
        -- upvalues: trackStart (val), FFlagSignalsNavHomeFlowBegin (val), Home (val), HomePageLoadTracker (val)
        -- types: a1: table, a2: table?, a3: boolean?
        local v1

        if if not FFlagSignalsNavPendingLock then
            not a3 and AppNavigationRegistry.get().getIsNavigating(false)
        else
            not a3 and AppNavigationRegistry.isNavigationLocked(false) then
            return
        end

        local v2 = {}
        local wrapAction = if not a2 then nil else a2.wrapAction
        local v3 = a1
        local v4 = nil
        local v5 = nil
        local v6 = a1

        for i, j in v3, v4, v5 do
            v1 = RoactNavigation.Actions.navigate(j)

            if wrapAction then
                v1 = wrapAction(v1, j) or v1
            end

            table.insert(v2, v1)
        end

        if trackStart then
            v3 = v6[#v6]

            if v3 then
                trackStart("NavigateTo_" .. v3.routeName, true)
            end
        end

        if FFlagSignalsNavHomeFlowBegin then
            v3 = v6[#v6]

            if v3 and v3.routeName == Home then
                HomePageLoadTracker.beginVisit()
            end
        end

        ;(AppNavigationRegistry.get()).dispatch(
            RoactNavigation.StackActions.reset({index = #v2, actions = v2})
        )
    end,
    fromLegacyPage = function(a1) -- Line: 65; types: a1: table
        local v1 = nil
        local v2 = nil
        local v3 = nil
        local v4 = a1

        for i, j in a1, v2, v3 do
            if i ~= "name" and i ~= "rnKey" and i ~= "key" then
                if v1 == nil then
                    v1 = {}
                end

                v1[i] = j
            end
        end

        local v5 = {routeName = v4.name, params = v1}
        local rnKey = v4.rnKey or v4.key
        v5.key = rnKey

        return v5
    end,
}