-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Utils.resetForSquadLobbyForCompactMode
-- Decompile time: 0.96 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local RoactNavigation = require(Parent.RoactNavigation)
local EnumScreens = require(AppChat.EnumScreens)

return function(a1, a2, a3) -- Line: 9; upvalues: RoactNavigation (val), EnumScreens (val); types: a2: string
    a1.reset(
        {
            RoactNavigation.Actions.navigate({routeName = EnumScreens.ChatLanding}),
            RoactNavigation.Actions.navigate({routeName = EnumScreens.ChatConversation, params = {conversationId = a2}}),
            (RoactNavigation.Actions.navigate({
                routeName = EnumScreens.SquadLobby,
                params = {conversationId = a2, extraParams = a3},
            })),
        },
        3
    )
end