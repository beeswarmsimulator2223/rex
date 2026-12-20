-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Utils.navigateToGroupPage
-- Decompile time: 4.19 ms

local Parent = script:FindFirstAncestor("ProfilePlatform").Parent
local NavigationRodux = require(Parent.NavigationRodux)
local RoactNavigation = require(Parent.RoactNavigation)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local FFlagSignalsNavP2NavigationPrimitives = require(Parent.SharedFlags).FFlagSignalsNavP2NavigationPrimitives
local NavigationCommands = if not FFlagSignalsNavP2NavigationPrimitives then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands

local function homeAction() -- Line: 12; upvalues: NavigationRodux (val), RoactNavigation (val), AppPage (val)
    local TempRnSwitchNavigatorName = NavigationRodux.Constants.TempRnSwitchNavigatorName
    return RoactNavigation.Actions.navigate({
        routeName = TempRnSwitchNavigatorName,
        key = TempRnSwitchNavigatorName,
        action = RoactNavigation.Actions.navigate({routeName = AppPage.Home, key = AppPage.Home}),
    })
end

return function(a1, a2)
    -- Line: 22
    -- upvalues: FFlagSignalsNavP2NavigationPrimitives (val), NavigationCommands (val), AppPage (val), homeAction (val)
    -- upvalues: NavigationRodux (val), RoactNavigation (val)
    -- types: a2: function
    if FFlagSignalsNavP2NavigationPrimitives then
        NavigationCommands.resetStack(
            {
                {routeName = AppPage.Home, key = AppPage.Home},
                NavigationCommands.fromLegacyPage(a1),
            },
            {
                wrapAction = function(a1, a2) -- Line: 28; upvalues: AppPage (upval), homeAction (upval)
                    if a2.routeName == AppPage.Home then
                        return (homeAction())
                    end

                    return nil
                end,
            }
        )
        return
    end

    a2(
        NavigationRodux.Thunks.RNAdapterThunk.new(
            "NavigateToCommunityPage",
            function(a1_2, a2)
                -- Line: 35
                -- upvalues: a1 (val), NavigationRodux (upval), RoactNavigation (upval), homeAction (upval)
                -- upvalues: AppPage (upval)
                if a1_2:getState().Navigation.lockNavigationActions then
                    return
                end

                local v1 = {detail = a1.detail, extraProps = a1.extraProps}
                a1_2:dispatch((NavigationRodux.Thunks.SetNavigationLocked(true)))

                a2(
                    RoactNavigation.StackActions.reset({
                        index = 2,
                        actions = {
                            homeAction(),
                            (RoactNavigation.Actions.navigate({routeName = AppPage.Groups, params = v1})),
                        },
                    })
                )
            end
        )
    )
end