-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatDetails.RemoveUserDialog.RemoveUserDialogContainer
-- Decompile time: 6.95 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local populateUserWithState = require(AppChat.Users.populateUserWithState)

require(AppChat.types)

local useProfileName = require(AppChat.Hooks.useProfileName)
local AppChatNetworking = require(Parent.AppChatNetworking)
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local memo = React.memo
local useCallback = React.useCallback
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useState = React.useState
local RemoveUserDialogLayout = require(script.Parent.RemoveUserDialogLayout)
local GetFFlagIsSquadEnabled = require(Parent.SharedFlags).GetFFlagIsSquadEnabled
local FFlagAppChatShowRemovedGroupMemberName = require(AppChat.Flags.FFlagAppChatShowRemovedGroupMemberName)
local u59 = {
    titleKey = "Feature.Chat.Action.RemoveUser",
    cancelTitleKey = "Feature.Chat.Action.Cancel",
    confirmationTitleKey = "Feature.Chat.Action.Remove",
    failureTitleKey = "Feature.Chat.Heading.FailedToRemoveUser",
    failureButtonKey = "Feature.Chat.Action.Confirm",
}

function u59.onModalClose() -- Line: 42
end

u59.messageKey = if not GetFFlagIsSquadEnabled() then
    "Feature.Chat.Message.RemoveUser"
else
    "Feature.Chat.Message.RemoveUser.V2"
u59.failureBodyKey = if not GetFFlagIsSquadEnabled() then
    "Feature.Chat.Message.FailedToRemoveUser"
else
    "Feature.Chat.Message.FailedToRemoveUser.V2"

function RemoveUserDialogContainer(a1)
    -- Line: 59
    -- upvalues: Cryo (val), u59 (val), useState (val), useDispatch (val), useCallback (val), AppChatNetworking (val)
    -- upvalues: FFlagAppChatShowRemovedGroupMemberName (val), useProfileName (val), useSelector (val)
    -- upvalues: populateUserWithState (val), useLocalization (val), React (val), RemoveUserDialogLayout (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.join(u59, a1)
    local v1, u10 = useState(true)
    local v2, u14 = useState(false)
    local v3, u18 = useState(false)
    local u20 = useDispatch()
    local v4 = {u20}
    local u25 = useCallback(
        function(a1, a2) -- Line: 66; upvalues: u20 (val), AppChatNetworking (upval)
            return u20(AppChatNetworking.rodux.RemoveUserFromConversation.API(a2, a1))
        end,
        v4
    )
    local combinedName = if not FFlagAppChatShowRemovedGroupMemberName then
        nil
    else
        useProfileName(u6.participantId).combinedName
    local u35 = if combinedName == nil then nil else {names = {combinedName = combinedName}}
    local v5 = useSelector(function(a1) -- Line: 75; upvalues: u6 (val), populateUserWithState (upval), u35 (val)
        local v1 = a1.ChatAppReducer.Conversations[u6.conversationId] or {}
        local v2 = a1.Users[u6.participantId]

        return {conversationTitle = v1.title, targetUser = populateUserWithState(a1, v2, u35)}
    end)

    return React.createElement(
        RemoveUserDialogLayout,
        Cryo.Dictionary.join(
            u6,
            useLocalization({
                failureTitleText = "Feature.Chat.Heading.FailedToRemoveUser",
                failureButtonText = "Feature.Chat.Action.Confirm",
                titleText = u6.titleKey,
                bodyText = {
                    if not FFlagAppChatShowRemovedGroupMemberName then
                        u6.messageKey
                    else
                        if v5.targetUser.displayName ~= "" then
                            u6.messageKey
                        else
                            "Feature.Squads.Description.RemoveFromChat",
                    USERNAME = v5.targetUser.displayName,
                },
                cancelText = u6.cancelTitleKey,
                confirmText = u6.confirmationTitleKey,
                failureBodyText = {
                    u6.failureBodyKey,
                    USERNAME = v5.targetUser.displayName,
                    CONVERSATION_TITLE = v5.conversationTitle,
                },
            }),
            v5,
            {
                onActivated = useCallback(
                    function() -- Line: 91; upvalues: u14 (val), u10 (val), u6 (val), u25 (val), u18 (val)
                        u14(true)
                        u10(false)

                        local conversationId = u6.conversationId

                        if conversationId then
                            ((u25(u6.participantId, conversationId)):andThen(function()
                                -- Line: 98
                                -- upvalues: u6 (upval)
                                u6.onModalClose()
                            end)):catch(function() -- Line: 101; upvalues: u14 (upval), u10 (upval), u18 (upval)
                                u14(false)
                                u10(true)
                                u18(true)
                            end)
                        end

                        return true
                    end,
                    {u6.participantId, u6.conversationId}
                ),
                displayFailed = v3,
                isModalVisible = v1,
                isLoading = v2,
            }
        )
    )
end

return memo(RemoveUserDialogContainer)