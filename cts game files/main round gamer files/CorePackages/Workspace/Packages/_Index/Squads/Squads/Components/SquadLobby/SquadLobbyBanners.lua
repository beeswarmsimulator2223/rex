-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Components.SquadLobby.SquadLobbyBanners
-- Decompile time: 17.97 ms

local GuiService = game:GetService("GuiService")
local HttpService = game:GetService("HttpService")
local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local CrossExperience = require(Parent.CrossExperience)
local CrossExperienceVoice = require(Parent.CrossExperienceVoice)
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local VoiceChat = require(Parent.VoiceChat)
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local dependencies = require(Squads.dependencies)
local React = dependencies.React
local Foundation = dependencies.Foundation
local SharedFlags = dependencies.SharedFlags
local default = CrossExperienceVoice.CrossExperienceVoiceManager.default
local VoiceStatus = CrossExperience.Utils.VoiceStatus
local VoiceStatusChanged = CrossExperience.Actions.VoiceStatusChanged
local useVoiceStatus = CrossExperienceVoice.Hooks.useVoiceStatus
local useLocalization = dependencies.Hooks.useLocalization
local useDispatch = dependencies.Hooks.useDispatch
local useTokens = Foundation.Hooks.useTokens
local useNavigation = dependencies.useNavigation
local GetFFlagEnableCrossExpVoice = SharedFlags.GetFFlagEnableCrossExpVoice
local useCurrentSquadId = require(Parent.SquadsCore.Hooks).useCurrentSquadId
local useCurrentSquadParentChannelId = require(Parent.SquadsCore.Hooks).useCurrentSquadParentChannelId
local useStore = dependencies.Hooks.useStore
local SquadPromptType = require(Parent.SquadsCore.Enums).SquadPromptType
local SquadExternalContractContext = require(Parent.SquadsCore.SquadExternalContractProvider).SquadExternalContractContext
local getFFlagEnableCrossExpVoiceMemoryCheck = SharedFlags.getFFlagEnableCrossExpVoiceMemoryCheck
local FFlagEnableVoiceEuConsentPrompt = SharedFlags.FFlagEnableVoiceEuConsentPrompt
local FFlagSquadsEnableFoundationTestIds = require(Squads.Flags.FFlagSquadsEnableFoundationTestIds)
local useIsAnyOtherUserPartyVoiceEligible = require(Squads.Hooks.useIsAnyOtherUserPartyVoiceEligible)
local useIsLocalPlayerPartyVoiceEligible = require(Parent.SquadsCore.Hooks).useIsLocalPlayerPartyVoiceEligible
local useIsCurrentSquadPartyVoiceEligible = require(Parent.SquadsCore.Hooks).useIsCurrentSquadPartyVoiceEligible
local SQUAD_VOICE_EU_MODAL_CONSENT_GIVEN_KEY = require(Parent.SquadsCore.Constants).SQUAD_VOICE_EU_MODAL_CONSENT_GIVEN_KEY
local SQUAD_VOICE_EU_MODAL_SEEN_KEY = require(Parent.SquadsCore.Constants).SQUAD_VOICE_EU_MODAL_SEEN_KEY
local getTableAppStorageKey = require(Parent.SquadsCore.appStorageAccess).getTableAppStorageKey
local displayEuConsentPrompt = require(Parent.SquadsCore.displayEuConsentPrompt)
local u121 = game:DefineFastString("PartyVoiceBannerErrorUserNotEligibleURL", "")
local u127 = game:DefineFastFlag("DisallowSquadLobbyBannersInlineButtons", false)
local u133 = game:DefineFastFlag("DisablePartyVoiceEligibilityBanner", false)

function openWebview(a1, a2)
    -- Line: 69
    -- upvalues: HttpService (val), GuiService (val)
    -- types: a1: string, a2: string
    GuiService:BroadcastNotification(
        HttpService:JSONEncode({
            presentationStyle = 0,
            visible = true,
            title = if not game:GetEngineFeature("SetWebViewTitle") then nil else a1,
            url = a2,
        }),
        20
    )
end

local function u135(a1)
    -- Line: 82
    -- upvalues: useTokens (val), u127 (val), React (val), Foundation (val), FFlagSquadsEnableFoundationTestIds (val)
    -- types: a1: table
    local v1
    local u2 = useTokens()
    local isButtonInline = a1.isButtonInline and not u127
    local useMemo = React.useMemo
    local v2 = {a1.label, a1.sublabels, a1.testId}
    local v3 = useMemo(
        function()
            -- Line: 86
            -- upvalues: React (upval), Foundation (upval), u2 (val), a1 (val)
            -- upvalues: FFlagSquadsEnableFoundationTestIds (upval)
            local v1 = {
                React.createElement(
                    Foundation.Text,
                    {
                        LayoutOrder = 1,
                        TextWrapped = true,
                        AutomaticSize = Enum.AutomaticSize.XY,
                        backgroundStyle = u2.Color.None,
                        colorstyle = u2.Color.Content.Emphasis,
                        fontStyle = u2.Typography.BodySmall,
                        Text = a1.label,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextYAlignment = Enum.TextYAlignment.Center,
                        TextTruncate = Enum.TextTruncate.None,
                        testId = if not FFlagSquadsEnableFoundationTestIds then
                            nil
                        else
                            ("%*--label"):format(a1.testId),
                    }
                ),
            }

            if a1.sublabels then
                for i, v in ipairs(a1.sublabels) do
                    if v and v ~= "" then
                        table.insert(
                            v1,
                            (React.createElement(
                                Foundation.Text,
                                {
                                    TextWrapped = true,
                                    RichText = true,
                                    AutomaticSize = Enum.AutomaticSize.XY,
                                    backgroundStyle = u2.Color.None,
                                    colorstyle = u2.Color.Content.Emphasis,
                                    fontStyle = u2.Typography.BodySmall,
                                    LayoutOrder = i + 1,
                                    Text = v,
                                    TextXAlignment = Enum.TextXAlignment.Left,
                                    TextYAlignment = Enum.TextYAlignment.Center,
                                    TextTruncate = Enum.TextTruncate.None,
                                    testId = if not FFlagSquadsEnableFoundationTestIds then
                                        nil
                                    else
                                        ("%*--sublabel-%*"):format(a1.testId, i),
                                }
                            ))
                        )
                    end
                end
            end

            return v1
        end,
        v2
    )
    local createElement = React.createElement
    local v4 = {
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.fromScale(1, 0),
        BackgroundColor3 = u2.Color.Surface.Surface_200.Color3,
        BackgroundTransparency = u2.Color.Surface.Surface_200.Transparency,
        LayoutOrder = a1.LayoutOrder,
    }
    local v5 = {
        UICorner = React.createElement(
            "UICorner",
            {CornerRadius = UDim.new(0, u2.Radius.Small)}
        ),
    }
    v5.UIPadding = React.createElement(
        "UIPadding",
        {
            PaddingLeft = UDim.new(0, u2.Gap.XLarge),
            PaddingRight = UDim.new(0, u2.Gap.XLarge),
            PaddingTop = UDim.new(0, u2.Gap.Medium),
            PaddingBottom = UDim.new(0, u2.Gap.Medium),
        }
    )
    local createElement_4 = React.createElement
    local v6 = {
        FillDirection = if not isButtonInline then
            Enum.FillDirection.Vertical
        else
            Enum.FillDirection.Horizontal,
    }
    local v7 = if not isButtonInline then
        UDim.new(0, u2.Gap.Medium)
    else
        UDim.new(0, u2.Gap.XSmall)
    v6.Padding = v7
    v6.SortOrder = Enum.SortOrder.LayoutOrder
    v6.VerticalAlignment = Enum.VerticalAlignment.Top
    v6.Wraps = not isButtonInline
    v6.HorizontalFlex = if not isButtonInline then
        Enum.UIFlexAlignment.Fill
    else
        Enum.UIFlexAlignment.SpaceBetween
    v6.VerticalFlex = if not isButtonInline then
        Enum.UIFlexAlignment.None
    else
        Enum.UIFlexAlignment.Fill
    v5.UIListLayout = createElement_4("UIListLayout", v6)
    v5.TextFrame = React.createElement(
        Foundation.View,
        {tag = "col auto-xy gap-small wrap", LayoutOrder = 1, testId = a1.testId},
        v3
    )

    if not a1.onActivated or not isButtonInline then
        v1 = nil
    else
        v1 = React.createElement(
            Foundation.Button,
            {
                LayoutOrder = 2,
                AutomaticSize = Enum.AutomaticSize.Y,
                text = a1.buttonLabel,
                variant = Foundation.Enums.ButtonVariant.Link,
                onActivated = a1.onActivated,
                testId = if not FFlagSquadsEnableFoundationTestIds then nil else ("%*--button"):format(a1.testId),
            }
        )
    end

    v5.InlineButton = v1

    if not a1.onActivated or isButtonInline then
        v1 = nil
    else
        v1 = React.createElement(
            Foundation.Button,
            {
                LayoutOrder = 2,
                text = a1.buttonLabel,
                variant = Foundation.Enums.ButtonVariant.Standard,
                size = Foundation.Enums.ButtonSize.Small,
                onActivated = a1.onActivated,
                fillBehavior = Foundation.Enums.FillBehavior.Fill,
                testId = if not FFlagSquadsEnableFoundationTestIds then nil else ("%*--button"):format(a1.testId),
            }
        )
    end

    v5.BottomButton = v1

    return createElement("Frame", v4, v5)
end

local function u136(a1)
    -- Line: 186
    -- upvalues: useLocalUserId (val), useDispatch (val), React (val), SquadExternalContractContext (val)
    -- upvalues: getTableAppStorageKey (val), SQUAD_VOICE_EU_MODAL_SEEN_KEY (val)
    -- upvalues: SQUAD_VOICE_EU_MODAL_CONSENT_GIVEN_KEY (val), HttpService (val), default (val), u135 (val)
    -- upvalues: FFlagSquadsEnableFoundationTestIds (val), displayEuConsentPrompt (val)
    -- types: a1: table
    local u2 = useLocalUserId()
    local u4 = useDispatch()
    local u8 = React.useContext(SquadExternalContractContext)
    local v1, u13 = React.useState(false)
    local u16 = getTableAppStorageKey(SQUAD_VOICE_EU_MODAL_SEEN_KEY)
    local u19 = getTableAppStorageKey(SQUAD_VOICE_EU_MODAL_CONSENT_GIVEN_KEY)
    local useEffect = React.useEffect
    local v2 = {HttpService:JSONEncode(u16), (HttpService:JSONEncode(u19))}

    useEffect(
        function() -- Line: 195; upvalues: u16 (val), u2 (val), u19 (val), u13 (val)
            if u16[tostring(u2)] and not u19[tostring(u2)] then
                u13(true)
            end
        end,
        v2
    )

    React.useEffect(
        function() -- Line: 202; upvalues: default (upval), u13 (val)
            local u6 = default.VoiceEuModalConsented.Event:Connect(function() -- Line: 203; upvalues: u13 (upval)
                u13(false)
            end)
            local u13_2 = default.VoiceEuModalRefused.Event:Connect(function() -- Line: 208; upvalues: u13 (upval)
                u13(true)
            end)

            return function() -- Line: 212; upvalues: u6 (val), u13_2 (val)
                u6:Disconnect()
                u13_2:Disconnect()
            end
        end,
        {}
    )

    if v1 then
        return (React.createElement(
            u135,
            {
                label = "Give consent to the voice recording policy in order to access voice chat.",
                buttonLabel = "Connect",
                isButtonInline = true,
                LayoutOrder = a1.LayoutOrder,
                testId = if not FFlagSquadsEnableFoundationTestIds then nil else "--social-squad-lobby-banner-eu-consent",
                onActivated = function()
                    -- Line: 225
                    -- upvalues: u4 (val), displayEuConsentPrompt (upval), u8 (val), u2 (val), u16 (val), u19 (val)
                    u4(displayEuConsentPrompt(u8.setSquadPrompt, tostring(u2), u16, u19))
                end,
            }
        ))
    end

    return nil
end

local function u137(a1)
    -- Line: 239
    -- upvalues: useDispatch (val), useStore (val), React (val), SquadExternalContractContext (val)
    -- upvalues: useCurrentSquadId (val), useVoiceStatus (val), CrossExperience (val), VoiceStatus (val)
    -- upvalues: useLocalization (val), VoiceStatusChanged (val), default (val)
    -- upvalues: getFFlagEnableCrossExpVoiceMemoryCheck (val), SquadPromptType (val), u135 (val)
    -- upvalues: FFlagSquadsEnableFoundationTestIds (val)
    -- types: a1: table
    local u2 = useDispatch()
    local u4 = useStore()
    local u8 = React.useContext(SquadExternalContractContext)
    local u11 = useCurrentSquadId() or ""
    local u13 = useVoiceStatus()
    local u19 = u13 == CrossExperience.Constants.VOICE_STATUS.ERROR_JOIN_FEASIBILITY_CHECK_FAILED
    local v1 = VoiceStatus.isVoiceRetriableErrorByGameJoin(u13)
        or VoiceStatus.isVoiceRetriableErrorByVoiceJoin(u13)
    local v2 = useLocalization({
        errorText = "Feature.Squads.Label.VoiceErrorGeneral",
        errorButton = "Feature.Squads.Action.VoiceErrorGeneral",
    })
    local v3 = {u13, u11, u19}
    local v4 = React.useCallback(
        function()
            -- Line: 254
            -- upvalues: u2 (val), VoiceStatusChanged (upval), CrossExperience (upval), default (upval), u11 (val)
            -- upvalues: getFFlagEnableCrossExpVoiceMemoryCheck (upval), u19 (val), u8 (val), u4 (val)
            -- upvalues: SquadPromptType (upval), VoiceStatus (upval), u13 (val)
            local function u0(a1)
                -- Line: 255
                -- upvalues: u2 (upval), VoiceStatusChanged (upval), CrossExperience (upval), default (upval)
                -- upvalues: u11 (upval)
                -- types: a1: boolean?
                u2(
                    VoiceStatusChanged({status = CrossExperience.Constants.VOICE_STATUS.RCC_CONNECTING})
                )

                default:join({force = true, partyId = u11, shouldIgnoreMemoryWarning = a1})
            end

            if getFFlagEnableCrossExpVoiceMemoryCheck() and u19 then
                if default:performJoinFeasibilityCheck() then
                    u0()
                    return
                end

                u8.setSquadPrompt(
                    u4,
                    {
                        hideCancelButton = false,
                        promptType = SquadPromptType.ConnectVoiceWithLowMemory,
                        onConfirm = function() -- Line: 276
                        end,
                        onCancel = function() -- Line: 277; upvalues: u0 (val)
                            u0(true)
                        end,
                    }
                )

                return
            end

            if not VoiceStatus.isVoiceRetriableErrorByGameJoin(u13) then
                if VoiceStatus.isVoiceRetriableErrorByVoiceJoin(u13) then
                    default:rejoinVoice()
                end

                return
            end

            if getFFlagEnableCrossExpVoiceMemoryCheck() then
                u0()
                return
            end

            u2(
                VoiceStatusChanged({status = CrossExperience.Constants.VOICE_STATUS.RCC_CONNECTING})
            )

            default:join({force = true, partyId = u11})
        end,
        v3
    )

    if getFFlagEnableCrossExpVoiceMemoryCheck() and u19 or v1 then
        return (React.createElement(
            u135,
            {
                isButtonInline = true,
                LayoutOrder = a1.LayoutOrder,
                label = v2.errorText,
                buttonLabel = v2.errorButton,
                onActivated = if u11 == "" then nil else v4,
                testId = if not FFlagSquadsEnableFoundationTestIds then nil else "--social-squad-lobby-banner-voice-error",
            }
        ))
    end

    return nil
end

local function u138(a1)
    -- Line: 318
    -- upvalues: useIsCurrentSquadPartyVoiceEligible (val), useIsLocalPlayerPartyVoiceEligible (val)
    -- upvalues: useIsAnyOtherUserPartyVoiceEligible (val), useLocalization (val), useAppPolicy (val), React (val)
    -- upvalues: u121 (val), u135 (val), FFlagSquadsEnableFoundationTestIds (val)
    -- types: a1: table
    local v1 = useIsCurrentSquadPartyVoiceEligible()
    local v2 = useIsLocalPlayerPartyVoiceEligible()
    local v3 = useIsAnyOtherUserPartyVoiceEligible()
    local u9 = useLocalization({
        errorText = "Feature.Squads.Label.VoiceErrorUserIneligible",
        errorButton = "Feature.Squads.Action.VoiceErrorUserIneligible",
    })
    local v4 = useAppPolicy(function(a1) -- Line: 326
        return a1.getWebViewSupport()
    end)
    local useCallback = React.useCallback
    local v5 = {u9.errorButton}
    local v6 = useCallback(
        function() -- Line: 334; upvalues: u121 (upval), u9 (val)
            if u121 ~= "" then
                openWebview(u9.errorButton, u121)
            end
        end,
        v5
    )

    if not v1 or v2 or not v3 then
        return nil
    end

    local createElement = React.createElement
    local v7 = {
        isButtonInline = false,
        LayoutOrder = a1.LayoutOrder,
        label = u9.errorText,
        buttonLabel = u9.errorButton,
    }
    v7.onActivated = if not v4 then nil else if u121 == "" then nil else v6
    v7.testId = if not FFlagSquadsEnableFoundationTestIds then
        nil
    else
        "--social-squad-lobby-banner-user-voice-ineligible"

    return createElement(u135, v7)
end

local function u139(a1)
    -- Line: 358
    -- upvalues: useVoiceStatus (val), useCurrentSquadId (val), React (val), VoiceChat (val), useAppPolicy (val)
    -- upvalues: useLocalization (val), VoiceStatus (val), u135 (val), FFlagSquadsEnableFoundationTestIds (val)
    -- types: a1: table
    local v1 = useVoiceStatus()
    local v2 = useCurrentSquadId() or ""
    local u10 = React.useMemo(
        function() -- Line: 361; upvalues: VoiceChat (upval)
            return VoiceChat.Utils.GetSettingsAppAvailable()
        end,
        {}
    )
    local u13 = useAppPolicy(function(a1) -- Line: 365
        return a1
    end)
    local v3 = {u13, u10}
    local v4 = {u13, u10}
    v3 = useLocalization({
        errorText = "Feature.SettingsHub.Prompt.Subtitle.AllowMicrophoneAccess",
        errorButton = "Feature.SettingsHub.Action.OpenSettings",
        errorSubtext1 = React.useMemo(
            function() -- Line: 369; upvalues: u10 (val), u13 (val)
                local v1 = if not u10 then
                    u13.getMicSettingsDirectionsLocaleKey()
                else
                    u13.getMicSettingsDeeplinkDirectionsLocaleKey()
                return v1 or nil
            end,
            v3
        ),
        errorSubtext2 = React.useMemo(
            function() -- Line: 377; upvalues: u13 (val)
                if u13.getRequiresAppRestartOnMicAccessChange() then
                    return "Feature.SettingsHub.Prompt.RestartOnMicAccessChange"
                end

                return nil
            end,
            v4
        ),
    })
    v4 = VoiceStatus.isMicPermissionsError(v1)
    local v5 = React.useCallback(
        function() -- Line: 395; upvalues: VoiceChat (upval)
            pcall(function() -- Line: 396; upvalues: VoiceChat (upval)
                VoiceChat.Utils.SwitchToMicrophoneSettings()
            end)
        end,
        {}
    )

    if not v4 then
        return nil
    end

    local createElement = React.createElement
    local v6 = {isButtonInline = true, LayoutOrder = a1.LayoutOrder, label = v3.errorText}
    v6.sublabels = {v3.errorSubtext1, v3.errorSubtext2}
    v6.buttonLabel = v3.errorButton
    v6.onActivated = if v2 == "" then nil else if not u10 then nil else v5
    v6.testId = if not FFlagSquadsEnableFoundationTestIds then
        nil
    else
        "--social-squad-lobby-banner-mic-permissions"

    return (createElement(u135, v6))
end

local function u140(a1)
    -- Line: 418
    -- upvalues: useNavigation (val), useCurrentSquadParentChannelId (val), useIsCurrentSquadPartyVoiceEligible (val)
    -- upvalues: useIsLocalPlayerPartyVoiceEligible (val), useLocalization (val), React (val), u135 (val)
    -- upvalues: FFlagSquadsEnableFoundationTestIds (val)
    -- types: a1: table
    local u2 = useNavigation()
    local u5 = useCurrentSquadParentChannelId() or ""
    local v1 = useIsCurrentSquadPartyVoiceEligible()
    local v2 = useIsLocalPlayerPartyVoiceEligible()
    local v3 = false

    if v1 == false then
        v3 = v2
    end

    local v4 = useLocalization({
        errorText = "Feature.Squads.Label.VoiceErrorPartyNotVoiceEligible",
        errorButton = "Feature.Squads.Action.VoiceErrorPartyNotVoiceEligible",
    })
    local v5 = {u5, u2}
    local v6 = React.useCallback(
        function() -- Line: 429; upvalues: u5 (val), u2 (val)
            if u5 ~= "" then
                pcall(function() -- Line: 431; upvalues: u2 (upval), u5 (upval)
                    u2.navigate(
                        "CreateUnfilteredChatPartialModal",
                        {conversationId = u5}
                    )
                end)
            end
        end,
        v5
    )

    if not v3 then
        return nil
    end

    return React.createElement(
        u135,
        {
            isButtonInline = false,
            LayoutOrder = a1.LayoutOrder,
            label = v4.errorText,
            buttonLabel = v4.errorButton,
            onActivated = v6,
            testId = if not FFlagSquadsEnableFoundationTestIds then
                nil
            else
                "--social-squad-lobby-banner-party-voice-ineligible",
        }
    )
end

return function(a1)
    -- Line: 459
    -- upvalues: useTokens (val), React (val), GetFFlagEnableCrossExpVoice (val), u137 (val), u133 (val), u140 (val)
    -- upvalues: u138 (val), u139 (val), FFlagEnableVoiceEuConsentPrompt (val), u136 (val)
    -- types: a1: table
    local v1 = useTokens()
    local useCallback = React.useCallback
    local v2 = {a1.onAbsoluteSizeChanged}
    local v3 = useCallback(
        function(a1_2) -- Line: 461; upvalues: a1 (val); types: a1_2: userdata?
            if a1_2 then
                a1.onAbsoluteSizeChanged(a1_2.AbsoluteSize)
            end
        end,
        v2
    )
    local createElement = React.createElement
    local v4 = {
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.fromScale(1, 0),
        BackgroundTransparency = 1,
        [React.Change.AbsoluteSize] = v3,
    }
    local v5 = {
        UIPadding = React.createElement(
            "UIPadding",
            {
                PaddingLeft = UDim.new(0, v1.Padding.XLarge),
                PaddingRight = UDim.new(0, v1.Padding.XLarge),
            }
        ),
    }
    v5.UIListLayout = React.createElement(
        "UIListLayout",
        {
            FillDirection = Enum.FillDirection.Vertical,
            SortOrder = Enum.SortOrder.LayoutOrder,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, v1.Gap.Medium),
        }
    )
    v5.VoiceErrorBanner = if not GetFFlagEnableCrossExpVoice() then
        nil
    else
        React.createElement(
            u137,
            {LayoutOrder = 1}
        )
    v5.PartyVoiceEligibilityBanner = if not GetFFlagEnableCrossExpVoice() or u133 then
        nil
    else
        React.createElement(
            u140,
            {LayoutOrder = 2}
        )
    v5.PartyVoiceUserEligibilityBanner = if not GetFFlagEnableCrossExpVoice() then
        nil
    else
        React.createElement(
            u138,
            {LayoutOrder = 3}
        )
    v5.VoiceMicPermissionsBanner = if not GetFFlagEnableCrossExpVoice() then
        nil
    else
        React.createElement(
            u139,
            {LayoutOrder = 4}
        )
    v5.VoiceEuModalConnectBanner = if not GetFFlagEnableCrossExpVoice()
        or not FFlagEnableVoiceEuConsentPrompt then
        nil
    else
        React.createElement(
            u136,
            {LayoutOrder = 5}
        )

    return createElement("Frame", v4, v5)
end