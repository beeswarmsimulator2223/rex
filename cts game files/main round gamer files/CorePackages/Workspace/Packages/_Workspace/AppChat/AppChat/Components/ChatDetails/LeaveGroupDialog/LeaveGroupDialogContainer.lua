-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatDetails.LeaveGroupDialog.LeaveGroupDialogContainer
-- Decompile time: 9.13 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local SocialLibraries = require(AppChat.SocialLibraries)

require(AppChat.types)

local AppChatNetworking = require(Parent.AppChatNetworking)
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local memo = React.memo
local useCallback = React.useCallback
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useEffectOnMount = require(Parent.RoactUtils).Hooks.useEffectOnMount
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useState = React.useState
local useTelemetry = require(AppChat.Telemetry.useTelemetry)
local ChatDetailsTelemetryEvents = require(AppChat.Components.ChatDetails.ChatDetailsTelemetryEvents)
local ChatDialogTelemetryLayer = require(AppChat.Telemetry.Layers.ChatDialogTelemetryLayer)
local ResponseIndicator = SocialLibraries.Components.ResponseIndicator
local LeaveGroupDialog = require(script.Parent.LeaveGroupDialog)
local RemovedConversation = require(AppChat.Conversations.Actions.RemovedConversation)
local GetFFlagIsSquadEnabled = require(Parent.SharedFlags).GetFFlagIsSquadEnabled
local u76 = {
    isRooted = false,
    titleKey = "Feature.Chat.Heading.LeaveGroup",
    cancelKey = "Feature.Chat.Action.Stay",
    confirmKey = "Feature.Chat.Action.Leave",
    failureTitleKey = "Feature.Chat.Heading.FailedToLeaveGroup",
    failureButtonKey = "Feature.Chat.Action.Confirm",
}

function u76.onModalClose() -- Line: 48
end

function u76.onLeaveSuccess() -- Line: 49
end

u76.bodyKey = if not GetFFlagIsSquadEnabled() then
    "Feature.Chat.Message.LeaveGroup"
else
    "Feature.Chat.Message.LeaveGroup.V2"
u76.failureBodyKey = if not GetFFlagIsSquadEnabled() then
    "Feature.Chat.Message.FailedToLeaveGroup"
else
    "Feature.Chat.Message.FailedToLeaveGroup.V2"

function LeaveGroupDialogContainer(a1)
    -- Line: 66
    -- upvalues: Cryo (val), u76 (val), useState (val), useTelemetry (val), ChatDialogTelemetryLayer (val)
    -- upvalues: useEffectOnMount (val), ChatDetailsTelemetryEvents (val), useDispatch (val), useCallback (val)
    -- upvalues: AppChatNetworking (val), useSelector (val), GetFFlagIsSquadEnabled (val), RemovedConversation (val)
    -- upvalues: useLocalization (val), React (val), LeaveGroupDialog (val), ResponseIndicator (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.join(u76, a1)
    local v1, u10 = useState(true)
    local v2, u14 = useState(false)
    local v3, u18 = useState(false)
    local u22 = useTelemetry(ChatDialogTelemetryLayer.Context)

    useEffectOnMount(function() -- Line: 73; upvalues: u22 (val), ChatDetailsTelemetryEvents (upval)
        u22.emit(
            ChatDetailsTelemetryEvents.LeaveGroupDialogRendered,
            {}
        )
    end)

    local u27 = useDispatch()
    local v4 = {u27}
    local u32 = useCallback(
        function(a1, a2) -- Line: 78; upvalues: u27 (val), AppChatNetworking (upval)
            return u27(AppChatNetworking.rodux.RemoveUserFromConversation.API(a2, a1))
        end,
        v4
    )
    local u35 = useSelector(function(a1) -- Line: 82; upvalues: u6 (val), GetFFlagIsSquadEnabled (upval)
        local v1 = a1.ChatAppReducer.Conversations[u6.conversationId] or {}
        return {
            localUserId = a1.LocalUserId,
            conversationTitle = v1.title,
            hasGroupUp = if not GetFFlagIsSquadEnabled() then nil else v1.hasGroupUp,
        }
    end)

    return React.createElement(
        "Frame",
        {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
        {
            LeaveGroupDialog = v1
                and React.createElement(
                    LeaveGroupDialog,
                    Cryo.Dictionary.join(
                        u6,
                        useLocalization({
                            titleText = u6.titleKey,
                            cancelText = u6.cancelKey,
                            confirmText = u6.confirmKey,
                            bodyText = u6.bodyKey,
                            failureTitleText = u6.failureTitleKey,
                            failureBodyText = {
                                u6.failureBodyKey,
                                CONVERSATION_TITLE = u35.conversationTitle,
                            },
                            failureButtonText = u6.failureButtonKey,
                        }),
                        u35,
                        {
                            onActivated = useCallback(
                                function()
                                    -- Line: 96
                                    -- upvalues: u14 (val), u10 (val), u22 (val), ChatDetailsTelemetryEvents (upval)
                                    -- upvalues: u6 (val), u32 (val), u35 (val), u27 (val), RemovedConversation (upval)
                                    -- upvalues: u18 (val)
                                    u14(true)
                                    u10(false)

                                    u22.emit(
                                        ChatDetailsTelemetryEvents.LeaveGroupDialogLeaveClicked,
                                        {}
                                    )

                                    if u6.conversationId then
                                        ((u32(u35.localUserId, u6.conversationId)):andThen(function()
                                            -- Line: 103
                                            -- upvalues: u6 (upval), u27 (upval), RemovedConversation (upval)
                                            if u6.isRooted then
                                                u27(RemovedConversation(u6.conversationId))
                                            end

                                            u6.onModalClose()
                                            u6.onLeaveSuccess()
                                        end)):catch(function()
                                            -- Line: 110
                                            -- upvalues: u14 (upval), u10 (upval), u18 (upval)
                                            u14(false)
                                            u10(true)
                                            u18(true)
                                        end)
                                    end

                                    return true
                                end,
                                {
                                    u35.localUserId,
                                    u35.hasGroupUp,
                                    u6.conversationId,
                                    u6.isRooted,
                                    u6.onModalClose,
                                    u6.onLeaveSuccess,
                                    u27,
                                    u32,
                                    u22,
                                }
                            ),
                            displayFailed = v3,
                            onModalClose = useCallback(
                                function(...)
                                    -- Line: 130
                                    -- upvalues: u22 (val), ChatDetailsTelemetryEvents (upval), u6 (val)
                                    u22.emit(
                                        ChatDetailsTelemetryEvents.LeaveGroupDialogStayClicked,
                                        {}
                                    )

                                    u6.onModalClose(...)
                                end,
                                {u6.onModalClose, u6.conversationId, u22}
                            ),
                        }
                    )
                ),
            ResponseIndicator = v2
                and React.createElement(
                    ResponseIndicator,
                    {soakAreaTransparency = 0.8, soakAreaColor3 = Color3.fromRGB(25, 25, 25)}
                ),
        }
    )
end

return memo(LeaveGroupDialogContainer)