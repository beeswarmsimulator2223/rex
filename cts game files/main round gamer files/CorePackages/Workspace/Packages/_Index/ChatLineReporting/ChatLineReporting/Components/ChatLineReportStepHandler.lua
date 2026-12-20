-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatLineReporting.ChatLineReporting.Components.ChatLineReportStepHandler
-- Decompile time: 15.90 ms

local ChatLineReporting = script:FindFirstAncestor("ChatLineReporting")
local Players = game:GetService("Players")
local Parent = ChatLineReporting.Parent
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local FocusRoot = FocusNavigationUtils.FocusRoot
local InputHandlers = require(Parent.InputHandlers)
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local ReactOtter = require(Parent.ReactOtter)
local GuiService = game:GetService("GuiService")
local DefaultReportDialog = require(Parent.GenericAbuseReporting.DefaultReportDialog)
local NotificationModalsManager = require(Parent.NotificationModalsManager)
local useTokens = require(Parent.Foundation).Hooks.useTokens
local Images = require(Parent.UIBlox).App.ImageSet.Images
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Constants = require(ChatLineReporting.Common.Constants)
local AnalyticsReducer = require(ChatLineReporting.Common.AnalyticsReducer)
local ChatLineReportAnalytics = require(ChatLineReporting.Common.ChatLineReportAnalytics)
local buildReport = require(ChatLineReporting.Common.buildReport)
local isSystemMessage = require(ChatLineReporting.Common.isSystemMessage)
local ChatLineReportSelectionModalOld = require(ChatLineReporting.Components.ChatLineReportSelectionModalOld)
local ChatLineReportVerbatim = require(ChatLineReporting.Components.ChatLineReportVerbatim)
local ChatLineReportCompleteModal = require(ChatLineReporting.Components.ChatLineReportCompleteModal)
local ReportCategories = require(ChatLineReporting.Common.ReportCategories)
local EngineFeature = game:GetEngineFeature("SSUIMetaLua")
local FFlagEnableGlobalChatAbuseReporting = require(Parent.SharedFlags).FFlagEnableGlobalChatAbuseReporting
local FFlagGenericAbuseReportingGranularExports = require(Parent.SharedFlags).FFlagGenericAbuseReportingGranularExports
local FFlagEnableChatReportingTextChannelTag = (require(Parent.SharedFlags)).FFlagEnableChatReportingTextChannelTag
local u110 = {stiffness = 400, damping = 40, mass = 1}
local u111 = {}
u111[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u111[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack

return function(a1)
    -- Line: 54
    -- upvalues: React (val), Constants (val), AnalyticsReducer (val), GuiService (val), useLocalization (val)
    -- upvalues: useTokens (val), isSystemMessage (val), FFlagEnableGlobalChatAbuseReporting (val), EngineFeature (val)
    -- upvalues: ReactOtter (val), NotificationModalsManager (val), Images (val), u110 (val)
    -- upvalues: ChatLineReportAnalytics (val), FFlagEnableChatReportingTextChannelTag (val), buildReport (val)
    -- upvalues: Players (val), Cryo (val), ChatLineReportSelectionModalOld (val), DefaultReportDialog (val)
    -- upvalues: ChatLineReportVerbatim (val), FFlagGenericAbuseReportingGranularExports (val), ReportCategories (val)
    -- upvalues: ChatLineReportCompleteModal (val), FocusNavigationEventNameEnum (val), InputHandlers (val)
    -- upvalues: FocusRoot (val), u111 (val), FocusNavigableSurfaceIdentifierEnum (val)
    -- types: a1: table
    local v1
    local v2, u7 = React.useState(Constants.ReportSteps.SELECT)
    local u11, u12 = React.useState(nil)
    local u18, u19 = React.useReducer(AnalyticsReducer, Constants.AnalyticsInitialState)
    local u25, u26 = React.useState(not GuiService.MenuIsOpen)
    local u31, u32 = React.useState(GuiService.MenuIsOpen)
    local u36, u37 = React.useState(false)
    local u41, u42 = React.useState(nil)
    local v3, u47 = React.useState("")
    local u51 = useLocalization(Constants.ChatLineLocalizationKeys)
    local u60 = useLocalization({
        ChatToastTitleSuccess = {"Feature.ReportAbuse.Label.UserTextMuted", name = v3},
        ChatToastTitleError = {"Feature.ReportAbuse.Label.UserTextMutedError", name = v3},
        ChatToastDescriptionErrorDoesNotExist = {"Feature.ReportAbuse.Message.UserTextMutedErrorDoesNotExist", name = v3},
    })
    local u62 = useTokens()

    React.useEffect(
        function()
            -- Line: 78
            -- upvalues: u19 (val), Constants (upval), a1 (val), isSystemMessage (upval)
            -- upvalues: FFlagEnableGlobalChatAbuseReporting (upval), GuiService (upval), u32 (val), u26 (val)
            u19({
                type = Constants.AnalyticsActions.AccumulateForTimeSpent,
                accumulated_time_ms = workspace:GetServerTimeNow() * 1000,
            })

            u19({type = Constants.AnalyticsActions.SetPlaceId, place_id = game.PlaceId})

            local ViewportSize = game.Workspace.CurrentCamera.ViewportSize
            local v1 = {
                type = Constants.AnalyticsActions.SetViewportInformation,
                viewport_size_x = ViewportSize.X,
                viewport_size_y = ViewportSize.Y,
            }
            local v2 = false

            if ViewportSize.X < ViewportSize.Y then
                v2 = ViewportSize.X < 800
            end

            v1.is_portrait_mode = v2
            u19(v1)

            local v3 = 0
            v1 = 0

            for i, v in ipairs(a1.messages) do
                if not isSystemMessage(v) then
                    v3 = v3 + 1

                    if if not FFlagEnableGlobalChatAbuseReporting then
                        v.textChannel.Name ~= Constants.ChannelTypes.General
                    else
                        v.textChannel
                            and v.textChannel.Name ~= Constants.ChannelTypes.General then
                        v1 = v1 + 1
                    end
                end
            end

            u19({
                type = Constants.AnalyticsActions.SetChatHistoryInformation,
                selectable_chat_history_size = v3,
                total_chat_history_size = #a1.messages,
                num_non_general_channel_chats = v1,
            })

            local u72 = GuiService.MenuOpened:Connect(function() -- Line: 120; upvalues: u32 (upval), u26 (upval)
                u32(true)
                u26(false)
            end)
            local u78 = GuiService.MenuClosed:Connect(function() -- Line: 124; upvalues: u32 (upval), u26 (upval)
                u32(false)
                u26(true)
            end)

            return function() -- Line: 128; upvalues: u72 (val), u78 (val)
                u72:Disconnect()
                u78:Disconnect()
            end
        end,
        {}
    )

    local v4 = {u25}
    React.useEffect(
        function() -- Line: 135; upvalues: EngineFeature (upval), u25 (val)
            if EngineFeature then
                pcall(function() -- Line: 137; upvalues: u25 (upval)
                    local SafetyService = game:GetService("SafetyService")

                    if u25 then
                        SafetyService:ReportChatLineReportingOpen()
                        return
                    end

                    SafetyService:ReportChatLineReportingClose()
                end)
            end
        end,
        v4
    )

    local v5, u79 = ReactOtter.useAnimatedBinding(
        1,
        function()
            -- Line: 148
            -- upvalues: u25 (val), u36 (val), u41 (val), Constants (upval), NotificationModalsManager (upval)
            -- upvalues: Images (upval), u60 (val), u51 (val), u62 (val), a1 (val)
            if not u25 then
                if u36 then
                    local ChatToastDescriptionErrorSelf, SetUIBloxToast_2, v1

                    if not u41 then
                        if u41 then
                            SetUIBloxToast_2 = NotificationModalsManager.SetUIBloxToast
                            v1 = {
                                iconImage = Images[Constants.ToastIconImageError],
                                toastTitle = u60.ChatToastTitleError,
                            }
                            ChatToastDescriptionErrorSelf = if u41.key
                                ~= Constants.ErrorSelfMuteKey then
                                u60.ChatToastDescriptionErrorDoesNotExist
                            else
                                u51.ChatToastDescriptionErrorSelf
                            v1.toastSubtitle = ChatToastDescriptionErrorSelf
                            v1.sequenceNumber = DateTime.now().UnixTimestamp
                            v1.iconColorStyle = {
                                Transparency = 0,
                                Color = u62.Color.System.Warning.Color3,
                            }

                            SetUIBloxToast_2(v1)
                        end
                    elseif u41.key == Constants.SuccessfulMuteKey then
                        NotificationModalsManager.SetUIBloxToast({
                            iconImage = Images[Constants.ToastIconImageSuccess],
                            toastTitle = u60.ChatToastTitleSuccess,
                            toastSubtitle = u51.ChatToastDescriptionSuccess,
                            sequenceNumber = DateTime.now().UnixTimestamp,
                            iconColorStyle = {
                                Transparency = 0,
                                Color = u62.Color.System.Success.Color3,
                            },
                        })
                    elseif u41 then
                        SetUIBloxToast_2 = NotificationModalsManager.SetUIBloxToast
                        v1 = {
                            iconImage = Images[Constants.ToastIconImageError],
                            toastTitle = u60.ChatToastTitleError,
                        }
                        ChatToastDescriptionErrorSelf = if u41.key ~= Constants.ErrorSelfMuteKey then
                            u60.ChatToastDescriptionErrorDoesNotExist
                        else
                            u51.ChatToastDescriptionErrorSelf
                        v1.toastSubtitle = ChatToastDescriptionErrorSelf
                        v1.sequenceNumber = DateTime.now().UnixTimestamp
                        v1.iconColorStyle = {
                            Transparency = 0,
                            Color = u62.Color.System.Warning.Color3,
                        }

                        SetUIBloxToast_2(v1)
                    end
                end

                a1.unmount()
            end
        end
    )
    local v6 = {u25}
    local u85 = React.useMemo(
        function() -- Line: 184; upvalues: u25 (val)
            if u25 then
                return 0
            end

            return 1
        end,
        v6
    )
    local v7 = {u85}

    React.useEffect(
        function() -- Line: 188; upvalues: u79 (val), ReactOtter (upval), u85 (val), u110 (upval)
            u79(ReactOtter.spring(u85, u110))
        end,
        v7
    )

    local v8 = React.useCallback(function() -- Line: 193; upvalues: u11 (val), u7 (val), Constants (upval)
        if u11 ~= nil then
            u7(Constants.ReportSteps.SUBMIT)
        end
    end)
    local v9 = {u18}
    v6 = React.useCallback(
        function() -- Line: 199; upvalues: ChatLineReportAnalytics (upval), u18 (val), u26 (val)
            ChatLineReportAnalytics(u18, 2, false)
            u26(false)
        end,
        v9
    )
    v7 = React.useCallback(function() -- Line: 206; upvalues: u7 (val), Constants (upval), u12 (val)
        u7(Constants.ReportSteps.SELECT)
        u12(nil)
    end)
    local useCallback_4 = React.useCallback
    local v10 = {a1.messages, u11}
    v9 = useCallback_4(
        function(a1_2, a2)
            -- Line: 211
            -- upvalues: FFlagEnableChatReportingTextChannelTag (upval), buildReport (upval), Players (upval), u11 (val)
            -- upvalues: Cryo (upval), a1 (val), isSystemMessage (upval), u19 (val), Constants (upval), u7 (val)
            local u2 = {}
            local v1 = if not FFlagEnableChatReportingTextChannelTag then
                buildReport(Players.LocalPlayer.UserId, u11.userId, a1_2, a2, u11.messageId, u11.presetId, u11.presetChatVersion)
            else
                buildReport(Players.LocalPlayer.UserId, u11.userId, a1_2, a2, u11.messageId, u11.presetId, u11.presetChatVersion, if not u11.textChannel then nil else u11.textChannel.Name)

            Cryo.Dictionary.map(
                a1.messages,
                function(a1) -- Line: 238; upvalues: isSystemMessage (upval), u2 (val)
                    if not isSystemMessage(a1) then
                        u2[#u2 + 1] = {channel = a1.textChannel, messageId = a1.messageId}
                    end
                end
            )

            local v2 = {{channel = u11.textChannel, messageId = u11.messageId}}
            u19({
                type = Constants.AnalyticsActions.SetReasonSelection,
                reason_selection = a1_2,
            })

            u19({
                type = Constants.AnalyticsActions.SetCommentAdded,
                comment_added = #a2 > 0,
            })

            Players:ReportChatAbuse(u2, v2, v1)
            u7(Constants.ReportSteps.COMPLETE)

            return true
        end,
        v10
    )
    local v11 = {u18}
    local v12 = React.useCallback(
        function(a1)
            -- Line: 270
            -- upvalues: ChatLineReportAnalytics (upval), u18 (val), u42 (val), u47 (val), u37 (val), u26 (val)
            if not a1 then
                ChatLineReportAnalytics(u18, 1, false)
                u26(false)

                return
            end

            ChatLineReportAnalytics(u18, 1, true)
            u42(a1)
            u47(a1.args.RBX_NAME)
            u37(true)
            u26(false)
        end,
        v11
    )
    local v13 = {u18}
    v10 = React.useCallback(
        function() -- Line: 284; upvalues: ChatLineReportAnalytics (upval), u18 (val), u26 (val)
            ChatLineReportAnalytics(u18, 1, false)
            u26(false)
        end,
        v13
    )
    local u129 = if v2 ~= Constants.ReportSteps.COMPLETE then v6 else v10
    local createElement = React.createElement
    local v14 = {
        Active = v5:map(function(a1) -- Line: 294
            return a1 == 0
        end),
        AutoButtonColor = false,
        BorderSizePixel = 0,
        BackgroundTransparency = v5:map(function(a1) -- Line: 299; types: a1: number
            return a1 + 0.3
        end),
        BackgroundColor3 = Color3.fromHex("#000000"),
        Text = "",
        Selectable = false,
        Size = UDim2.new(1, 0, 1, 0),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        [React.Event.Activated] = u129,
        ["ZIndex"] = 10,
    }
    local v15 = {}
    local createElement_2 = React.createElement
    local v16 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
        Position = v5:map(function(a1) -- Line: 314; upvalues: u31 (val); types: a1: number
            if u31 then
                return UDim2.new(0, 0, -a1, 0)
            end

            return UDim2.new(0, 0, a1, 0)
        end),
    }
    local v17 = {}

    if v2 == Constants.ReportSteps.SELECT then
        v1 = React.createElement(
            ChatLineReportSelectionModalOld,
            {
                onContinue = v8,
                onBack = v6,
                messages = a1.messages,
                selectedMessage = u11,
                setSelectedMessage = u12,
                analyticsDispatch = u19,
            }
        )
    else
        local v18

        if v2 == Constants.ReportSteps.SUBMIT then
            local createElement_4 = React.createElement
            v18 = {
                analyticsContext = "ReportViaChatLine",
                topCustomComponent = React.createElement(
                    ChatLineReportVerbatim,
                    {selectedMessage = u11}
                ),
                onSubmitProps = {hasNextSteps = true, onProceedToNextStep = v9},
            }
            local SubmitDialogLocalizationKeys = if not FFlagGenericAbuseReportingGranularExports then
                Constants.GenericAbuseReportingLocalizationKeys
            else
                Constants.SubmitDialogLocalizationKeys
            v18.localizationKeys = SubmitDialogLocalizationKeys
            v18.onCloseProps = {hasPreviousSteps = true, onBackToPreviousStep = v7}
            v18.reportCategories = ReportCategories

            function v18.onBeforeSubmitAnalytics(a1) -- Line: 348
                return a1
            end

            v1 = createElement_4(DefaultReportDialog, v18)
        elseif v2 ~= Constants.ReportSteps.COMPLETE then
            v1 = nil
        else
            local createElement_6 = React.createElement
            v18 = {}
            local CompleteDialogLocalizationKeys = if not FFlagGenericAbuseReportingGranularExports then
                Constants.GenericAbuseReportingLocalizationKeys
            else
                Constants.CompleteDialogLocalizationKeys
            v18.localizationKeys = CompleteDialogLocalizationKeys
            v18.onDismiss = v12
            v18.selectedMessage = u11
            v1 = createElement_6(ChatLineReportCompleteModal, v18)
        end
    end

    v17.ChatLineReportStep = v1
    v15.Frame = createElement_2("Frame", v16, v17)

    return React.createElement(
        FocusRoot,
        {
            isAutoFocusRoot = true,
            isIsolated = true,
            eventHandlers = React.useMemo(
                function()
                    -- Line: 365
                    -- upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), u129 (val)
                    local v1 = {}
                    v1[FocusNavigationEventNameEnum.NavigateBack] = {
                        handler = InputHandlers.onRelease(function(a1) -- Line: 368; upvalues: u129 (upval)
                            u129()
                            a1:cancel()
                        end),
                    }

                    return v1
                end,
                {u129}
            ),
            eventMap = u111,
            surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
        },
        {ChatLineReportStepHandler = createElement("TextButton", v14, v15)}
    )
end