-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.App.AppChatToastManagerUA
-- Decompile time: 7.91 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatToastEventReceiver = require(AppChat.Components.EventReceivers.AppChatToastEventReceiver)
local EnteredChatFromEntryPoint = require(AppChat.Actions.EnteredChatFromEntryPoint)
local NavigateIntoChat = require(AppChat.Conversations.Thunks.NavigateIntoChat)
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local SocialCommon = require(Parent.SocialCommon)
local OverlayHost = require(AppChat.Components.OSA.OverlayHost)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch

function AppChatToastManagerUA()
    -- Line: 16
    -- upvalues: useDispatch (val), React (val), NavigateIntoChat (val), EnteredChatFromEntryPoint (val)
    -- upvalues: SocialCommon (val), AppChatToastEventReceiver (val), OverlayHost (val)
    local u1 = useDispatch()
    return React.createElement(
        React.Fragment,
        nil,
        {
            ToastEventReceiver = React.createElement(
                AppChatToastEventReceiver,
                {
                    navigateToChat = React.useCallback(
                        function(a1)
                            -- Line: 19
                            -- upvalues: u1 (val), NavigateIntoChat (upval), EnteredChatFromEntryPoint (upval)
                            -- upvalues: SocialCommon (upval)
                            -- types: a1: string
                            u1(
                                NavigateIntoChat(
                                    {conversationId = a1},
                                    true
                                )
                            )

                            u1(EnteredChatFromEntryPoint(SocialCommon.Enums.ChatEntryPointNames.ToastUniversalApp))
                        end,
                        {u1}
                    ),
                }
            ),
            OverlayHost = React.createElement(OverlayHost),
        }
    )
end

return AppChatToastManagerUA