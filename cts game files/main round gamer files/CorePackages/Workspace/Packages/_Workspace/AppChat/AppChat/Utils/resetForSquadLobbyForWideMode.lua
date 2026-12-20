-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Utils.resetForSquadLobbyForWideMode
-- Decompile time: 1.88 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local RoactNavigation = require(Parent.RoactNavigation)
local EnumScreens = require(AppChat.EnumScreens)

return function(a1, a2, a3) -- Line: 9; upvalues: EnumScreens (val), RoactNavigation (val); types: a2: string
    a1.navigate(
        EnumScreens.ChatLanding,
        nil,
        RoactNavigation.StackActions.reset({
            index = 2,
            actions = {
                RoactNavigation.Actions.navigate({routeName = EnumScreens.ChatConversation, params = {conversationId = a2}}),
                (RoactNavigation.Actions.navigate({
                    routeName = EnumScreens.SquadLobby,
                    params = {conversationId = a2, extraParams = a3},
                })),
            },
        })
    )
end