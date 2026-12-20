-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NavigationRodux.NavigationRodux.Utils
-- Decompile time: 4.47 ms

local getTabNavigatorState
local NavigationRodux = script:FindFirstAncestor("NavigationRodux")
local Parent = NavigationRodux.Parent
local Cryo = require(Parent.Cryo)
local getActiveRoutes = (require(Parent.Navigation)).getActiveRoutes
local AppPage = (require(Parent.RobloxAppEnums)).AppPage
local FFlagAppIaHomeSubTab = (require(Parent.SharedFlags)).FFlagAppIaHomeSubTab

require(NavigationRodux.types)

local Constants = require(NavigationRodux.Constants)

local function legacyRouteFilter(a1) -- Line: 21; upvalues: Constants (val)
    local v1 = false

    if a1.routeName ~= Constants.TempRnSwitchNavigatorName then
        v1 = a1.key ~= "StackRouterRoot"
    end

    return v1
end

local function getLegacyPageFromRoactNavigationRoute(a1) -- Line: 25; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1.params or {},
        {name = a1.routeName, rnKey = a1.key}
    )
end

function getTabNavigatorState(a1) -- Line: 59; upvalues: Constants (val), getTabNavigatorState (val)
    if a1.routeName == Constants.TempRnSwitchNavigatorName then
        return a1
    end

    local v1 = a1.routes[a1.index]

    if v1.routes then
        return getTabNavigatorState(v1)
    end

    return nil
end

return {
    getLegacyPageFromRoactNavigationRoute = getLegacyPageFromRoactNavigationRoute,
    getLegacyRouteFromRoactNavigationState = function(a1)
        -- Line: 32
        -- upvalues: Cryo (val), getActiveRoutes (val), legacyRouteFilter (val)
        -- upvalues: getLegacyPageFromRoactNavigationRoute (val)
        return Cryo.List.map(Cryo.List.filter(getActiveRoutes(a1), legacyRouteFilter), getLegacyPageFromRoactNavigationRoute)
    end,
    getLegacyHistoryFromRoactNavigationState = function(a1)
        -- Line: 39
        -- upvalues: Constants (val), FFlagAppIaHomeSubTab (val), getLegacyPageFromRoactNavigationRoute (val)
        -- upvalues: Cryo (val)
        local join, v1, v2, v3
        local v4 = {}

        for i = 1, a1.index do
            v1 = a1.routes[i]

            if v1.routes and v1.routeName == Constants.TempRnSwitchNavigatorName then
                v1 = v1.routes[v1.index]
            end

            if FFlagAppIaHomeSubTab
                and v1.routes
                and v1.routeName == Constants.HomeContainerName then
                v1 = v1.routes[v1.index]
            end

            v2 = getLegacyPageFromRoactNavigationRoute(v1)
            join = Cryo.List.join
            v3 = v4[i - 1] or {}
            v4[i] = (join(
                v3,
                {v2}
            ))
        end

        return v4
    end,
    getCurrentTabName = function(a1) -- Line: 72; upvalues: Constants (val), getTabNavigatorState (val), AppPage (val)
        local v1

        if a1.routeName ~= Constants.TempRnSwitchNavigatorName then
            local v2 = a1.routes[a1.index]
            v1 = if not v2.routes then nil else getTabNavigatorState(v2)
        else
            v1 = a1
        end

        if v1 ~= nil then
            return v1.routes[v1.index].routeName
        end

        return AppPage.None
    end,
}