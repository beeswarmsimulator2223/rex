-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.App.AppChatToastManagerInExp
-- Decompile time: 1.95 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatToastEventReceiver = require(AppChat.Components.EventReceivers.AppChatToastEventReceiver)
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local GetFFlagAppChatInExpToastSnoozeMenuDismissFix = (require(Parent.SharedFlags)).GetFFlagAppChatInExpToastSnoozeMenuDismissFix
local FriendsSurfaceVisibility = (require(Parent.ExpChatShared)).FriendsSurfaceVisibility
local u28 = {hideAllChatToasts = false, isAppChatVisible = false}

function AppChatToastManagerInExp(a1)
    -- Line: 25
    -- upvalues: Cryo (val), u28 (val), SignalsReact (val), FriendsSurfaceVisibility (val), React (val)
    -- upvalues: AppChatToastEventReceiver (val), GetFFlagAppChatInExpToastSnoozeMenuDismissFix (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.join(u28, a1)
    return React.createElement(
        AppChatToastEventReceiver,
        {
            isInExperience = true,
            navigateToChat = React.useCallback(
                function(a1) -- Line: 30; upvalues: u6 (val); types: a1: string
                    u6.navigateToChat(a1)
                end,
                {u6.navigateToChat}
            ),
            hideAllChatToasts = if not GetFFlagAppChatInExpToastSnoozeMenuDismissFix() then u6.hideAllChatToasts else nil,
            isAppChatVisible = if not GetFFlagAppChatInExpToastSnoozeMenuDismissFix() then nil else u6.isAppChatVisible,
            visibleFriendsConversationId = SignalsReact.useSignalState(FriendsSurfaceVisibility.getVisibleConversationId),
        }
    )
end

return AppChatToastManagerInExp