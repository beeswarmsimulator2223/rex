-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Navigators.Compact.getChatLandingStackNavigator
-- Decompile time: 1.63 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local RoactNavigation = require(Parent.RoactNavigation)
local chatLandingStackNavigatorScreens = require(script.Parent.chatLandingStackNavigatorScreens)
local FFlagAppChatDisableAbsorbInputSelectable = require(AppChat.Flags.FFlagAppChatDisableAbsorbInputSelectable)

local function instantTransitionConfig() -- Line: 10
    return {transitionSpec = {frequency = 1000000, dampingRatio = 1}}
end

return function(a1)
    -- Line: 19
    -- upvalues: RoactNavigation (val), chatLandingStackNavigatorScreens (val)
    -- upvalues: FFlagAppChatDisableAbsorbInputSelectable (val), instantTransitionConfig (val)
    return RoactNavigation.createRobloxStackNavigator(
        chatLandingStackNavigatorScreens,
        {
            defaultNavigationOptions = if not FFlagAppChatDisableAbsorbInputSelectable then nil else {absorbInputSelectable = false},
            transitionConfig = if not a1 then nil else instantTransitionConfig,
        }
    )
end