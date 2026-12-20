-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NavigationRodux.NavigationRodux.TestHelpers.TestUtils
-- Decompile time: 4.58 ms

local NavigationRodux = script:FindFirstAncestor("NavigationRodux")
local Parent = NavigationRodux.Parent
local Navigation = require(Parent.Navigation)
local getCurrentRouteState = Navigation.getCurrentRouteState
local RoactNavigation = require(Parent.RoactNavigation)
local Actions = RoactNavigation.Actions
local StackActions = RoactNavigation.StackActions
local AppPage = require(Parent.RobloxAppEnums).AppPage
local Constants = require(NavigationRodux.Constants)

require(NavigationRodux.types)

local getLegacyRouteFromRoactNavigationState = (require(NavigationRodux.Utils)).getLegacyRouteFromRoactNavigationState
local createMockStackState = Navigation.TestUtils.createMockStackState
local createMockScreenState = Navigation.TestUtils.createMockScreenState

local function createMockReducerStateFromRouteState(a1)
    -- Line: 28
    -- upvalues: getLegacyRouteFromRoactNavigationState (val), getCurrentRouteState (val)
    return {
        lockNavigationActions = false,
        backNavigationDisableCounter = 0,
        history = {(getLegacyRouteFromRoactNavigationState(a1))},
        currentRoute = getCurrentRouteState({state = a1}),
        roactNavigationState = a1,
    }
end

local function createMockRouteStateFromPages(a1)
    -- Line: 41
    -- upvalues: createMockScreenState (val), createMockStackState (val)
    -- types: a1: table
    local v1 = {}

    for i, j in a1 do
        table.insert(v1, (createMockScreenState(j.name, j)))
    end

    return createMockStackState("StackRouterRoot", v1)
end

local u36 = {
    [AppPage.Home] = true,
    [AppPage.Games] = true,
    [AppPage.Moments] = true,
    [AppPage.AvatarExperienceRoot] = true,
    [AppPage.Chat] = true,
    [AppPage.More] = true,
}

local function navigateToRoute(a1, a2)
    -- Line: 67
    -- upvalues: Actions (val), u36 (val), Constants (val), StackActions (val)
    -- types: a2: table
    local v1, v2
    local v3 = {}
    local v4 = nil
    local v5 = nil

    for i, j in a2, v4, v5 do
        v1 = if typeof(j) ~= "string" then j else {routeName = j}
        v2 = Actions.navigate(v1)

        if u36[v1.routeName] then
            v2 = Actions.navigate({
                routeName = Constants.TempRnSwitchNavigatorName,
                action = v2,
                key = Constants.TempRnSwitchNavigatorName,
            })
        end

        table.insert(v3, v2)
    end

    a1.dispatch(
        StackActions.reset({index = #v3, actions = v3})
    )
end

return {
    createMockReducerStateFromRouteState = createMockReducerStateFromRouteState,
    createMockRouteStateFromPages = createMockRouteStateFromPages,
    createMockNavigationState = function(...)
        -- Line: 49
        -- upvalues: createMockRouteStateFromPages (val), createMockReducerStateFromRouteState (val)
        local v1 = {}

        for i, j in {...} do
            table.insert(
                v1,
                {name = j}
            )
        end

        return (createMockReducerStateFromRouteState((createMockRouteStateFromPages(v1))))
    end,
    resetNavigation = function(a1, a2) -- Line: 87; upvalues: navigateToRoute (val); types: a2: table?
        a1.notifyEvents()

        if a2 ~= nil and #a2 ~= 0 then
            navigateToRoute(a1, a2)
            a1.notifyEvents()

            return
        end

        a1.dispatch({type = "RESET_NAVIGATION_FOR_TESTING_ONLY__DO_NOT_USE_IN_PRODUCTION"})
    end,
    createMockStackState = createMockStackState,
    createMockSwitchState = Navigation.TestUtils.createMockSwitchState,
    createMockScreenState = createMockScreenState,
}