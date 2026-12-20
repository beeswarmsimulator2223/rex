-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.ChatLandingModal.ChatLandingModalContainer
-- Decompile time: 51.43 ms

local HttpService = game:GetService("HttpService")
local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent

require(AppChat.types)

local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local LuaAppNavigationContext = require(AppChat.LuaAppNavigationContext)
local getDeepValue2 = require(AppChat.Utils.getDeepValue2)
local memo = React.memo
local useAnalytics = require(AppChat.Analytics.useAnalytics)
local useCallback = React.useCallback
local useContext = React.useContext
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useEffect = React.useEffect
local useEffectOnMount = require(Parent.RoactUtils).Hooks.useEffectOnMount
local useIsInExperience = require(AppChat.Hooks.useIsInExperience)
local useNavigation = require(Parent.Navigation).useNavigation
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useState = React.useState
local useRef = React.useRef
local useIsGuiInChatVisible = require(AppChat.Hooks.useIsGuiInChatVisible)
local useRecordModalSeenWithDelay = require(AppChat.Hooks.useRecordModalSeenWithDelay)
local ChatLandingModalTelemetry = require(script.Parent.ChatLandingModalTelemetry)
local ChatLandingTelemetryEvents = require(AppChat.Components.ChatLanding.ChatLandingTelemetryEvents)
local ChatLandingTelemetryLayer = require(AppChat.Telemetry.Layers.ChatLandingTelemetryLayer)
local ModalTelemetry = require(AppChat.Components.ModalTelemetry)
local useTelemetry = require(AppChat.Telemetry.useTelemetry)
local Enum_2 = require(Parent.UIBlox).App.Button.Enum
local SocialUpsell = require(Parent.SocialUpsell)
local AccessResponseEnum = require(Parent.AmpUpsell).AmpEnums.AccessResponseEnum
local AppChatNetworking = require(Parent.AppChatNetworking)
local ChatLandingModalVariant = AppChatNetworking.Constants.ChatLandingModalVariant
local AppPage = require(Parent.RobloxAppEnums).AppPage
local NavigateBack = require(Parent.NavigationRodux).Thunks.NavigateBack
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local refreshAllUnfilteredThreadsDetails = require(AppChat.Conversations.Thunks.refreshAllUnfilteredThreadsDetails)
local UnfilteredThreadsAMPFeatureName = require(AppChat.Components.UnfilteredThreadsAMPFeatureName)
local OpenTcLearnMoreLink = require(AppChat.Conversations.Thunks.OpenTcLearnMoreLink)
local ModalConfiguration = require(AppChat.Models.ModalConfiguration)
local AppChatFAEBanner = require(AppChat.Components.FaeBanner.AppChatFAEBanner)
local FIntAppChatModalSeenImpressionDelayMs = require(AppChat.Flags.FIntAppChatModalSeenImpressionDelayMs)
local FFlagAppChatLandingModalTelemetry = require(AppChat.Flags.FFlagAppChatLandingModalTelemetry)
local FFlagDebugAppChatFae = require(AppChat.Flags.FFlagDebugAppChatFae)
local FFlagAppChatUseSignalsForModals = require(AppChat.Flags.FFlagAppChatUseSignalsForModals)
local GetModalsStore = if not FFlagAppChatUseSignalsForModals then
    nil
else
    require(AppChat.Stores.GetModalsStore)
local useSignalState = if not FFlagAppChatUseSignalsForModals then
    nil
else
    require(Parent.SignalsReact).useSignalState
local FStringCanAccessTrustedContactsAmpFeature = require(Parent.SharedFlags).FStringCanAccessTrustedContactsAmpFeature
local FStringCanAccessTrustedContactsAmpNameSpace = require(Parent.SharedFlags).FStringCanAccessTrustedContactsAmpNameSpace
local FFlagDebugAEGIS1AppChatBanner = require(AppChat.Flags.FFlagDebugAEGIS1AppChatBanner)
local SocialExperiments = require(Parent.SocialExperiments)
local FFlagTestDeviceForFAEUpsell = require(Parent.SocialExperiments).FFlagTestDeviceForFAEUpsell
local deviceMeetsRequirementsForFAE = SocialExperiments.deviceMeetsRequirementsForFAE
local GetAgeVerifiedChangedSignal = SocialUpsell.Signals.GetAgeVerifiedChangedSignal
local ChatLandingModal = require(script.Parent.ChatLandingModal)
local u221 = {
    fully_eligible_ftux = true,
    party_only_ftux = true,
    phone_verify = true,
    [ChatLandingModalVariant.AgeAssuranceUpsell] = true,
}
local u230 = {fully_eligible_ftux = "ChatLandingUnfilteredThreadsFtux", phone_verify = "ChatLandingPvUpsell"}

return memo(function(a1)
    -- Line: 84
    -- upvalues: useDispatch (val), useAnalytics (val), useContext (val), LuaAppNavigationContext (val)
    -- upvalues: useNavigation (val), useState (val), useIsInExperience (val), FFlagAppChatUseSignalsForModals (val)
    -- upvalues: useSignalState (val), GetModalsStore (val), ModalConfiguration (val), useSelector (val)
    -- upvalues: getDeepValue2 (val), u230 (val), u221 (val), ChatLandingModalVariant (val), useTelemetry (val)
    -- upvalues: ChatLandingTelemetryLayer (val), useEffectOnMount (val), FFlagAppChatLandingModalTelemetry (val)
    -- upvalues: ChatLandingTelemetryEvents (val), useEffect (val), ChatLandingModalTelemetry (val), useCallback (val)
    -- upvalues: AppPage (val), UnfilteredThreadsAMPFeatureName (val), FFlagSignalsNavP3Dispatch (val)
    -- upvalues: NavigationCommands (val), NavigateBack (val), AccessResponseEnum (val)
    -- upvalues: refreshAllUnfilteredThreadsDetails (val), NavigateDown (val), HttpService (val)
    -- upvalues: FStringCanAccessTrustedContactsAmpFeature (val), FStringCanAccessTrustedContactsAmpNameSpace (val)
    -- upvalues: ModalTelemetry (val), FFlagDebugAppChatFae (val), FFlagDebugAEGIS1AppChatBanner (val)
    -- upvalues: OpenTcLearnMoreLink (val), AppChatNetworking (val), Cryo (val), React (val), useRef (val)
    -- upvalues: useIsGuiInChatVisible (val), useRecordModalSeenWithDelay (val)
    -- upvalues: FIntAppChatModalSeenImpressionDelayMs (val), FFlagTestDeviceForFAEUpsell (val)
    -- upvalues: deviceMeetsRequirementsForFAE (val), AppChatFAEBanner (val), ChatLandingModal (val), Enum_2 (val)
    -- upvalues: GetAgeVerifiedChangedSignal (val)
    local additional_content, u66, v1, v2, v3
    local u2 = useDispatch()
    local u4 = useAnalytics()
    local u7 = useContext(LuaAppNavigationContext)
    local u9 = useNavigation()
    local u12, u13 = useState({})
    local u15 = useIsInExperience()
    local modal_variant = (if not FFlagAppChatUseSignalsForModals then useSelector(function(a1) -- Line: 97; upvalues: ModalConfiguration (upval), getDeepValue2 (upval)
        local default = ModalConfiguration.default
        return getDeepValue2(a1, "ChatAppReducer.Modals.chatLandingModal") or default
    end) else useSignalState(GetModalsStore(false).getChatLandingModal) or ModalConfiguration.defaultChatLandingModal).modal_variant
    local u37 = getDeepValue2(v3, "modal_layout.id")
    local v4 = getDeepValue2(v3, "modal_layout.seen_record_action")
    local u45 = getDeepValue2(v3, "modal_layout.dismissed_record_action")
    local v5 = getDeepValue2(v3, "modal_layout.buttons")
    local v6 = v5 and v5[1]
    local u54 = u230[modal_variant]

    if u221[modal_variant] then
        u66 = not u12[modal_variant]
    else
        u66 = false

        if modal_variant == ChatLandingModalVariant.ChatLandingAgeVerifiedCommsUpsellModal then
            u66 = not u12[modal_variant]
        end
    end

    local u70 = useTelemetry(ChatLandingTelemetryLayer.Context)
    useEffectOnMount(function()
        -- Line: 115
        -- upvalues: u4 (val), u54 (val), u66 (val), FFlagAppChatLandingModalTelemetry (upval), u70 (val)
        -- upvalues: ChatLandingTelemetryEvents (upval)
        if u4 and u54 and u66 then
            u4.fireAnalyticsEvent((("%*Rendered"):format(u54)))
        end

        if FFlagAppChatLandingModalTelemetry and u54 and u66 then
            u70.emit(
                ChatLandingTelemetryEvents[("%*Rendered"):format(u54)],
                {}
            )
        end
    end)

    local v7 = {modal_variant, u66}
    useEffect(
        function()
            -- Line: 123
            -- upvalues: u66 (val), modal_variant (val), ChatLandingModalVariant (upval), u70 (val)
            -- upvalues: ChatLandingModalTelemetry (upval)
            if u66 and modal_variant == ChatLandingModalVariant.AgeAssuranceUpsell then
                u70.emit(
                    ChatLandingModalTelemetry.Events.FaeModalShown,
                    {}
                )
            end

            if u66 then
                u70.emit(
                    ChatLandingModalTelemetry.Events.ModalRendered,
                    {modalVariant = modal_variant}
                )
            end
        end,
        v7
    )

    v7 = {u2, u15, u4, u54, if not FFlagAppChatLandingModalTelemetry then false else u70}
    local v8 = useCallback(
        function()
            -- Line: 135
            -- upvalues: u4 (val), u54 (val), FFlagAppChatLandingModalTelemetry (upval), u70 (val)
            -- upvalues: ChatLandingTelemetryEvents (upval), AppPage (upval), UnfilteredThreadsAMPFeatureName (upval)
            -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), u2 (val), NavigateBack (upval)
            -- upvalues: AccessResponseEnum (upval), refreshAllUnfilteredThreadsDetails (upval), u15 (val)
            -- upvalues: NavigateDown (upval)
            if u4 and u54 then
                local v1 = u54
                u4.fireAnalyticsEvent((("%*ContinueClicked"):format(v1)))
            end

            if FFlagAppChatLandingModalTelemetry and u54 then
                u70.emit(
                    ChatLandingTelemetryEvents[("%*ContinueClicked"):format(u54)],
                    {}
                )
            end

            local v2 = {
                name = AppPage.AmpWizardContainer,
                extraProps = {
                    featureName = UnfilteredThreadsAMPFeatureName,
                    completionCallback = function(a1, a2)
                        -- Line: 146
                        -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), u2 (upval)
                        -- upvalues: NavigateBack (upval), AccessResponseEnum (upval), u4 (upval), u54 (upval)
                        -- upvalues: FFlagAppChatLandingModalTelemetry (upval), u70 (upval)
                        -- upvalues: ChatLandingTelemetryEvents (upval), refreshAllUnfilteredThreadsDetails (upval)
                        -- upvalues: u15 (upval)
                        local v1

                        if not FFlagSignalsNavP3Dispatch then
                            u2(NavigateBack(true))
                        else
                            NavigationCommands.back(true)
                        end

                        if a1 ~= AccessResponseEnum.Granted then
                            if u4 and u54 then
                                v1 = u54
                                u4.fireAnalyticsEvent((("%*Failed"):format(v1)))
                            end

                            if FFlagAppChatLandingModalTelemetry and u54 then
                                u70.emit(
                                    ChatLandingTelemetryEvents[("%*Failed"):format(u54)],
                                    {}
                                )
                            end

                            return
                        end

                        if u4 and u54 then
                            v1 = u54
                            u4.fireAnalyticsEvent((("%*Succeeded"):format(v1)))
                        end

                        if FFlagAppChatLandingModalTelemetry and u54 then
                            u70.emit(
                                ChatLandingTelemetryEvents[("%*Succeeded"):format(u54)],
                                {}
                            )
                        end

                        u2(refreshAllUnfilteredThreadsDetails(nil, u15))
                    end,
                },
            }

            if FFlagSignalsNavP3Dispatch then
                NavigationCommands.down(NavigationCommands.fromLegacyPage(v2))
                return
            end

            u2(NavigateDown(v2))
        end,
        v7
    )
    local v9 = {u2, u15, u70, modal_variant}
    local v10 = useCallback(
        function()
            -- Line: 187
            -- upvalues: HttpService (upval), u70 (val), ChatLandingModalTelemetry (upval), AppPage (upval)
            -- upvalues: FStringCanAccessTrustedContactsAmpFeature (upval)
            -- upvalues: FStringCanAccessTrustedContactsAmpNameSpace (upval), FFlagSignalsNavP3Dispatch (upval)
            -- upvalues: NavigationCommands (upval), u2 (val), NavigateBack (upval), AccessResponseEnum (upval)
            -- upvalues: modal_variant (val), ModalTelemetry (upval), refreshAllUnfilteredThreadsDetails (upval)
            -- upvalues: u15 (val), FFlagDebugAppChatFae (upval), FFlagDebugAEGIS1AppChatBanner (upval)
            -- upvalues: NavigateDown (upval)
            local v1 = HttpService:GenerateGUID(false)
            u70.emit(
                ChatLandingModalTelemetry.Events.TelemetryFaeButtonClick,
                {state = v1, btn = ChatLandingModalTelemetry.Constants.ConfirmFaeBtn}
            )

            local v2 = {
                name = AppPage.AmpWizardContainer,
                extraProps = {
                    featureName = FStringCanAccessTrustedContactsAmpFeature,
                    entryPointEventCtx = ChatLandingModalTelemetry.Constants.EventStreamCtx,
                    metadata = {sessionId = v1},
                    nameSpace = FStringCanAccessTrustedContactsAmpNameSpace,
                    completionCallback = function(a1, a2)
                        -- Line: 202
                        -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), u2 (upval)
                        -- upvalues: NavigateBack (upval), AccessResponseEnum (upval), u70 (upval)
                        -- upvalues: ChatLandingModalTelemetry (upval), modal_variant (upval), ModalTelemetry (upval)
                        -- upvalues: refreshAllUnfilteredThreadsDetails (upval), u15 (upval)
                        -- upvalues: FFlagDebugAppChatFae (upval), FFlagDebugAEGIS1AppChatBanner (upval)
                        if not FFlagSignalsNavP3Dispatch then
                            u2(NavigateBack(true))
                        else
                            NavigationCommands.back(true)
                        end

                        if a1 ~= AccessResponseEnum.Granted then
                            u70.emit(
                                ChatLandingModalTelemetry.Events.ModalActionResult,
                                {
                                    modalVariant = modal_variant,
                                    action = ModalTelemetry.Enums.ModalActions.PrimaryCta,
                                    actionResult = ModalTelemetry.Enums.ModalActionResults.Failure,
                                }
                            )
                        else
                            u70.emit(
                                ChatLandingModalTelemetry.Events.ModalActionResult,
                                {
                                    modalVariant = modal_variant,
                                    action = ModalTelemetry.Enums.ModalActions.PrimaryCta,
                                    actionResult = ModalTelemetry.Enums.ModalActionResults.Success,
                                }
                            )

                            u2(refreshAllUnfilteredThreadsDetails(nil, u15))
                        end

                        if FFlagDebugAppChatFae or FFlagDebugAEGIS1AppChatBanner then
                            u2({type = "DEBUG_DismissChatLandingModal"})
                        end
                    end,
                },
            }

            if FFlagSignalsNavP3Dispatch then
                NavigationCommands.down(NavigationCommands.fromLegacyPage(v2))
                return
            end

            u2(NavigateDown(v2))
        end,
        v9
    )
    local v11 = {u7, u4, u9, u54, if not FFlagAppChatLandingModalTelemetry then false else u70}
    v7 = useCallback(
        function()
            -- Line: 245
            -- upvalues: u4 (val), u54 (val), FFlagAppChatLandingModalTelemetry (upval), u70 (val)
            -- upvalues: ChatLandingTelemetryEvents (upval), u9 (val), u7 (val)
            if u4 and u54 then
                u4.fireAnalyticsEvent((("%*LearnMoreClicked"):format(u54)))
            end

            if FFlagAppChatLandingModalTelemetry and u54 then
                u70.emit(
                    ChatLandingTelemetryEvents[("%*LearnMoreClicked"):format(u54)],
                    {}
                )
            end

            u7.navigateToUnfilteredThreadsLearnMore(if not u9 then nil else u9.navigate)
        end,
        v11
    )
    local v12 = {u2}
    v9 = useCallback(
        function() -- Line: 263; upvalues: u2 (val), OpenTcLearnMoreLink (upval)
            u2(OpenTcLearnMoreLink())
        end,
        v12
    )
    local v13 = {u12, u13, u2, u4, u54, u45, modal_variant, u37, u70}
    v11 = useCallback(
        function()
            -- Line: 267
            -- upvalues: u4 (val), u54 (val), FFlagAppChatLandingModalTelemetry (upval), u70 (val)
            -- upvalues: ChatLandingTelemetryEvents (upval), modal_variant (val), ChatLandingModalVariant (upval)
            -- upvalues: ChatLandingModalTelemetry (upval), HttpService (upval), ModalTelemetry (upval), u2 (val)
            -- upvalues: AppChatNetworking (upval), u45 (val), u37 (val), FFlagDebugAppChatFae (upval)
            -- upvalues: FFlagDebugAEGIS1AppChatBanner (upval), u13 (val), Cryo (upval), u12 (val)
            if u4 and u54 then
                u4.fireAnalyticsEvent((("%*Dismissed"):format(u54)))
            end

            if FFlagAppChatLandingModalTelemetry and u54 then
                u70.emit(
                    ChatLandingTelemetryEvents[("%*Dismissed"):format(u54)],
                    {}
                )
            end

            if modal_variant == ChatLandingModalVariant.AgeAssuranceUpsell then
                u70.emit(
                    ChatLandingModalTelemetry.Events.TelemetryFaeButtonClick,
                    {
                        state = HttpService:GenerateGUID(false),
                        btn = ChatLandingModalTelemetry.Constants.CancelFaeBtn,
                    }
                )
            end

            u70.emit(
                ChatLandingModalTelemetry.Events.ModalAction,
                {
                    modalVariant = modal_variant,
                    action = ModalTelemetry.Enums.ModalActions.Dismiss,
                }
            )

            u2(AppChatNetworking.rodux.RecordModalSequenceResponse.API(u45, "chat_landing_modal", u37)):catch(function(a1)
                -- Line: 290
                warn("Error in ChatLandingModalContainer -> RecordModalSequenceResponse dismissed: " .. tostring(a1), a1)
            end)

            if FFlagDebugAppChatFae and modal_variant == ChatLandingModalVariant.AgeAssuranceUpsell then
                u2({type = "DEBUG_DismissChatLandingModal"})
                return
            end

            if FFlagDebugAEGIS1AppChatBanner
                and modal_variant == ChatLandingModalVariant.ChatLandingAgeVerifiedCommsTimedModal then
                u2({type = "DEBUG_DismissChatLandingModal"})
                return
            end

            u13(
                Cryo.Dictionary.join(
                    u12,
                    {[modal_variant] = true}
                )
            )
        end,
        v13
    )
    v12 = {[ChatLandingModalVariant.AgeAssuranceUpsell] = v9}
    local u209 = v12[modal_variant]
    local v14 = {u209, u70, modal_variant}
    local u216 = useCallback(
        function(...)
            -- Line: 330
            -- upvalues: u70 (val), ChatLandingModalTelemetry (upval), modal_variant (val), ModalTelemetry (upval)
            -- upvalues: u209 (val)
            u70.emit(
                ChatLandingModalTelemetry.Events.ModalAction,
                {
                    modalVariant = modal_variant,
                    action = ModalTelemetry.Enums.ModalActions.InlineCta,
                }
            )

            u209(...)
        end,
        v14
    )

    if not v3 or not v3.modal_layout or not v3.modal_layout.body then
        additional_content = {}
    else
        additional_content = v3.modal_layout.body.additional_content

        if not additional_content then
            additional_content = {}
        end
    end

    local v15 = {additional_content, u209, u216}
    v14 = React.useMemo(
        function()
            -- Line: 343
            -- upvalues: Cryo (upval), additional_content (val), AppChatNetworking (upval), u216 (val)
            return Cryo.List.map(
                additional_content,
                function(a1) -- Line: 344; upvalues: AppChatNetworking (upval), u216 (upval)
                    local v1 = {type = a1.type, text = a1.text}

                    if a1.type == AppChatNetworking.Constants.ModalContentType.Link then
                        v1.onActivated = u216
                    end

                    return v1
                end
            )
        end,
        v15
    )
    local v16 = {
        phone_verify = v8,
        fully_eligible_ftux = v7,
        [ChatLandingModalVariant.AgeAssuranceUpsell] = v10,
    }
    local u255 = v16[modal_variant]
    local v17 = {u255, u70, modal_variant}
    local v18 = useCallback(
        function(...)
            -- Line: 362
            -- upvalues: u70 (val), ChatLandingModalTelemetry (upval), modal_variant (val), ModalTelemetry (upval)
            -- upvalues: u255 (val)
            u70.emit(
                ChatLandingModalTelemetry.Events.ModalAction,
                {
                    modalVariant = modal_variant,
                    action = ModalTelemetry.Enums.ModalActions.PrimaryCta,
                }
            )

            u255(...)
        end,
        v17
    )
    local v19 = useRef(nil)
    local v20 = {
        modalSequence = "chat_landing_modal",
        modalId = u37,
        actionToRecord = v4,
        delayMs = FIntAppChatModalSeenImpressionDelayMs,
        canRecordAction = (useIsGuiInChatVisible(
            v19,
            {v19.current, u66}
        )) and u66,
    }

    useRecordModalSeenWithDelay(v20)

    if not FFlagDebugAppChatFae then
        function v1() -- Line: 386
        end
    else
        local v21 = {u2}
        v1 = React.useCallback(
            function() -- Line: 381; upvalues: u2 (val)
                u2({type = "DEBUG_ShowAppChatFaeUpsell"})
            end,
            v21
        )
    end

    if not FFlagDebugAEGIS1AppChatBanner then
        v20 = nil
    else
        local v22 = {u2}
        v20 = React.useCallback(
            function() -- Line: 389; upvalues: u2 (val)
                u2({type = "DEBUG_ShowChatLandingAgeVerifiedTimedModal"})
            end,
            v22
        )
    end

    if FFlagTestDeviceForFAEUpsell and not deviceMeetsRequirementsForFAE() then
        return nil
    end

    if u66 then
        if modal_variant == ChatLandingModalVariant.ChatLandingAgeVerifiedCommsUpsellModal then
            return React.createElement(
                AppChatFAEBanner,
                {modalConfiguration = v3, onDismiss = v11}
            )
        end

        local createElement_2 = React.createElement
        v2 = {
            titleLabelText = getDeepValue2(v3, "modal_layout.label.text"),
            titleText = getDeepValue2(v3, "modal_layout.header.text"),
            bodyText = getDeepValue2(v3, "modal_layout.body.text"),
            additionalContent = v14,
            actionText = v6 and v6.text,
        }
        local Secondary = if modal_variant ~= "fully_eligible_ftux" then
            Enum_2.ButtonType.PrimarySystem
        else
            Enum_2.ButtonType.Secondary
        v2.buttonType = Secondary
        v2.onActivated = v18
        v2.onDismissed = v11
        v2.hideActionButton = not v6 or not u255
        v2.ref = v19

        return createElement_2(ChatLandingModal, v2)
    end

    if modal_variant ~= "none" and modal_variant ~= nil and not u221[modal_variant] then
        warn("Unsupported ChatLandingModal variant: " .. modal_variant)
    end

    if not FFlagDebugAEGIS1AppChatBanner then
        if FFlagDebugAppChatFae then
            return React.createElement(
                "TextButton",
                {
                    Text = "DEBUG Show FAE Upsell",
                    Size = UDim2.new(0, 200, 0, 50),
                    [React.Event.Activated] = v1,
                }
            )
        end

        return nil
    end

    local createElement_3 = React.createElement
    v2 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 200)}
    local v23 = {
        Layout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                SortOrder = Enum.SortOrder.Name,
                Padding = UDim.new(0, 10),
            }
        ),
        Btn1 = React.createElement(
            "TextButton",
            {
                Text = "DEBUG Show Chat Landing Age Verfication Timed Modal",
                Size = UDim2.new(0, 200, 0, 50),
                [React.Event.Activated] = v20,
            }
        ),
    }
    local createElement_6 = React.createElement
    local v24 = {Text = "DEBUG Fire Age Verified event", Size = UDim2.new(0, 200, 0, 50)}

    v24[React.Event.Activated] = function() -- Line: 448; upvalues: GetAgeVerifiedChangedSignal (upval)
        GetAgeVerifiedChangedSignal():fire()
    end

    v23.Btn2 = createElement_6("TextButton", v24)

    return createElement_3("Frame", v2, v23)
end)