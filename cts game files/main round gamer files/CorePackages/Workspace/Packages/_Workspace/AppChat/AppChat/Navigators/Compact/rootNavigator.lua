-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Navigators.Compact.rootNavigator
-- Decompile time: 1.99 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Roact = require(Parent.Roact)
local RoactNavigation = require(Parent.RoactNavigation)
local EnumScreens = require(AppChat.EnumScreens)
local ToastScreen = require(AppChat.Components.Toast.ToastScreen)
local FFlagAppChatDisableAbsorbInputSelectable = require(AppChat.Flags.FFlagAppChatDisableAbsorbInputSelectable)
local chatLandingWithDialogsNavigator = require(script.Parent.chatLandingWithDialogsNavigator)
local v1 = Roact.Component:extend("ChatLandingWithDialogsNavigatorConnector")
v1.router = chatLandingWithDialogsNavigator.router

function v1.render(a1) -- Line: 17; upvalues: Roact (val), chatLandingWithDialogsNavigator (val)
    return Roact.createElement(chatLandingWithDialogsNavigator, a1.props)
end

return RoactNavigation.createRobloxStackNavigator(
    {
        {ChatLandingWithDialogs = v1},
        {
            [EnumScreens.RoactChatToast] = {
                screen = ToastScreen,
                navigationOptions = {overlayEnabled = true, overlayTransparency = 1, absorbInput = false},
            },
        },
    },
    {
        defaultNavigationOptions = if not FFlagAppChatDisableAbsorbInputSelectable then nil else {absorbInputSelectable = false},
        mode = RoactNavigation.StackPresentationStyle.Overlay,
    }
)