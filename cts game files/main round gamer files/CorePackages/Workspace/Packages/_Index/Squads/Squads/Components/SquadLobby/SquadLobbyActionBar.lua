-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Components.SquadLobby.SquadLobbyActionBar
-- Decompile time: 41.41 ms

local Squads = script:FindFirstAncestor("Squads")
local AppStorageService = game:GetService("AppStorageService")
local CoreGui = game:GetService("CoreGui")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Parent = Squads.Parent

require(Parent.CrossExperience)

local CrossExperienceVoice = require(Parent.CrossExperienceVoice)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local RobloxAppSessionization = require(Parent.RobloxAppSessionization)
local SocialCommon = require(Parent.SocialCommon)
local UIBlox = require(Parent.UIBlox)
local VoiceChat = require(Parent.VoiceChat)
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local Constants = require(Squads.Common.Constants)
local dependencies = require(Squads.dependencies)
local SquadPartySheetActionEnum = require(Squads.Enums.SquadPartySheetActionEnum)
local FFlagSquadLobbyActionBarFixMicLevelRerender = require(Squads.Flags.FFlagSquadLobbyActionBarFixMicLevelRerender)
local SharedFlags = dependencies.SharedFlags
local SquadCoordinationExperienceJoinExperimentation = dependencies.SocialExperiments.SquadCoordinationExperienceJoinExperimentation
local SquadLobbySessionProvider = require(Parent.SquadsCore.SquadSessionProvider).SquadLobbySessionProvider
local SquadState = require(Parent.SquadsCore.Enums).SquadState
local leaveSquad = require(Parent.SquadsCore.Thunks).leaveSquad
local useCurrentSquadParentChannelId = require(Parent.SquadsCore.Hooks).useCurrentSquadParentChannelId
local useCurrentSquadSelector = dependencies.Hooks.useCurrentSquadSelector
local useDispatch = dependencies.Hooks.useDispatch
local useLocalization = dependencies.Hooks.useLocalization
local Badge = Foundation.Badge
local BadgeVariant = Foundation.Enums.BadgeVariant
local useTokens = Foundation.Hooks.useTokens
local useLastInputMethod = FocusNavigationUtils.useLastInputMethod
local ExternalEventConnection = RoactUtils.ExternalEventConnection
local EventNames = require(Parent.SquadsCore.EventNames)
local SquadExternalContractContext = require(Parent.SquadsCore.SquadExternalContractProvider).SquadExternalContractContext
local InputUtilities = SocialCommon.Utils.InputUtilities
local SessionType = RobloxAppSessionization.SessionType
local ControlState = UIBlox.Core.Control.Enum.ControlState
local withHoverTooltip = UIBlox.App.Dialog.TooltipV2.withHoverTooltip
local withTooltip = UIBlox.App.Dialog.TooltipV2.withTooltip
local useParticipant = CrossExperienceVoice.Hooks.useParticipant
local useParticipants = CrossExperienceVoice.Hooks.useParticipants
local useIsVoiceConnected = CrossExperienceVoice.Hooks.useIsVoiceConnected
local useIsVoiceFocused = CrossExperienceVoice.Hooks.useIsVoiceFocused
local useIsVoiceDisconnected = CrossExperienceVoice.Hooks.useIsVoiceDisconnected
local useBackgroundExperience = CrossExperienceVoice.Hooks.useBackgroundExperience
local useIsActiveParticipant = CrossExperienceVoice.Hooks.useIsActiveParticipant
local useIsParticipantMuted = CrossExperienceVoice.Hooks.useIsParticipantMuted
local useVoiceStatus = CrossExperienceVoice.Hooks.useVoiceStatus
local CrossExperienceVoiceManager = CrossExperienceVoice.CrossExperienceVoiceManager
local GetFFlagEnableCrossExpVoice = SharedFlags.GetFFlagEnableCrossExpVoice
local u169 = game:DefineFastFlag("EnableCrossExpVoiceDebug", false)
local FFlagSquadsEnableFoundationTestIds = require(Squads.Flags.FFlagSquadsEnableFoundationTestIds)
local EngineFeature = game:GetEngineFeature("AudioFocusManagement")
local u184 = game:DefineFastString("SquadExperiencePickerTooltipSeenStorageValue", "True")
local FFlagPartyDevAPIToRespectThirdPartySettingsEnabled = SharedFlags.FFlagPartyDevAPIToRespectThirdPartySettingsEnabled
local u189 = if not SquadCoordinationExperienceJoinExperimentation.getIsSearchIconOnExpPickerEnabled() then
    "size-600-600"
else
    "size-800-800"
local u190 = {
    ["icons/menu/platformChatOff"] = "speech-bubble-align-center",
    ["icons/common/play"] = "play-large",
    ["icons/common/search"] = "magnifying-glass",
    ["icons/navigation/close"] = "x",
    ["icons/controls/headphone"] = "headphones",
    ["icons/actions/truncationCollapse_small"] = "chevron-large-up",
    ["icons/status/player/developer"] = "hammer-code",
}
local u202 = if not SquadCoordinationExperienceJoinExperimentation.getIsSearchIconOnExpPickerEnabled() then
    "icons/common/play"
else
    "icons/common/search"

local function getTooltipWasShownFromAppStorage(a1) -- Line: 160; upvalues: AppStorageService (val), u184 (val)
    local success, err = pcall(function() -- Line: 161; upvalues: AppStorageService (upval), a1 (val)
        return AppStorageService:GetItem(a1)
    end)

    if success and err ~= nil then
        return err == u184
    end

    return false
end

local function setTooltipWasShownFromAppStorage(a1) -- Line: 172; upvalues: AppStorageService (val), u184 (val)
    pcall(function() -- Line: 173; upvalues: AppStorageService (upval), a1 (val), u184 (upval)
        AppStorageService:SetItem(a1, u184)
        AppStorageService:Flush()
    end)
end

local function u209(a1)
    -- Line: 179
    -- upvalues: React (val), ControlState (val), useTokens (val), useLastInputMethod (val)
    -- upvalues: SquadCoordinationExperienceJoinExperimentation (val), AppStorageService (val), u184 (val)
    -- upvalues: InputUtilities (val), CoreGui (val), ExternalEventConnection (val), UserInputService (val)
    -- upvalues: Foundation (val), withTooltip (val), withHoverTooltip (val)
    -- types: a1: table
    local u5, u6 = React.useBinding(ControlState.Initialize)
    local u8 = useTokens()
    local u10 = useLastInputMethod()
    local v1 = {headerText = a1.tooltipText}
    local u16, u17 = React.useState(false)
    local useEffect = React.useEffect
    local v2 = {
        a1.currentHoveredButton,
        a1.enableFirstTimeTooltip,
        a1.ftuxAppStorageKey,
        a1.showFtuxCustomConditionsMet,
        a1.triggerPointName,
    }

    useEffect(
        function()
            -- Line: 191
            -- upvalues: SquadCoordinationExperienceJoinExperimentation (upval), a1 (val), AppStorageService (upval)
            -- upvalues: u184 (upval), u17 (val)
            if SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() then
                if a1.enableFirstTimeTooltip and a1.showFtuxCustomConditionsMet then
                    if a1.currentHoveredButton ~= ""
                        and a1.currentHoveredButton ~= a1.triggerPointName then
                        if not a1.enableFirstTimeTooltip
                            or a1.currentHoveredButton ~= ""
                                and a1.currentHoveredButton ~= a1.triggerPointName then
                            u17(false)
                        end

                        return
                    end

                    local ftuxAppStorageKey = a1.ftuxAppStorageKey
                    local success, err = pcall(function()
                        -- Line: 161
                        -- upvalues: AppStorageService (upval), ftuxAppStorageKey (val)
                        return AppStorageService:GetItem(ftuxAppStorageKey)
                    end)

                    if not (if not success then false else if err ~= nil then err == u184 else false) then
                        local ftuxAppStorageKey_2 = a1.ftuxAppStorageKey
                        pcall(function()
                            -- Line: 173
                            -- upvalues: AppStorageService (upval), ftuxAppStorageKey_2 (val), u184 (upval)
                            AppStorageService:SetItem(ftuxAppStorageKey_2, u184)
                            AppStorageService:Flush()
                        end)

                        if a1.currentHoveredButton ~= "" then
                            return
                        end

                        u17(true)

                        return
                    end
                end

                if not a1.enableFirstTimeTooltip
                    or a1.currentHoveredButton ~= ""
                        and a1.currentHoveredButton ~= a1.triggerPointName then
                    u17(false)
                end
            end
        end,
        v2
    )

    v2 = {u10}
    local u33 = React.useCallback(
        function(a1) -- Line: 222; upvalues: InputUtilities (upval), u10 (val), u17 (val); types: a1: userdata
            if InputUtilities.isActivationInput(a1) or u10 == "Gamepad" then
                u17(false)
            end
        end,
        v2
    )
    local v3 = {
        DisplayOrder = 6,
        disabled = false,
        guiTarget = CoreGui,
        active = if not SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() then
            nil
        else
            u16,
        triggerPointName = a1.triggerPointName,
    }

    local function u45(a1_2, a2, a3)
        -- Line: 238
        -- upvalues: React (upval), ControlState (upval), SquadCoordinationExperienceJoinExperimentation (upval)
        -- upvalues: a1 (val), u5 (val), u6 (val), u16 (val), ExternalEventConnection (upval), UserInputService (upval)
        -- upvalues: u33 (val), Foundation (upval), u8 (val)
        -- types: a3: function?
        return React.createElement(
            "Frame",
            {
                AutomaticSize = a1.automaticSize,
                LayoutOrder = a1.layoutOrder,
                Size = UDim2.fromOffset(40, 40),
                BackgroundTransparency = 1,
                [React.Change.AbsolutePosition] = a1_2,
                [React.Change.AbsoluteSize] = a2,
            },
            {
                InputEndedConnection = if not SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled()
                    or not u16 then
                    nil
                else
                    React.createElement(
                        ExternalEventConnection,
                        {event = UserInputService.InputEnded, callback = u33}
                    ),
                React.createElement(
                    Foundation.View,
                    {
                        Size = UDim2.fromScale(1, 1),
                        backgroundStyle = a1.backgroundStyle,
                        cornerRadius = UDim.new(0, u8.Radius.Circle),
                        isDisabled = a1.isDisabled,
                        onActivated = if not SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() then
                            a1.onActivated
                        else
                            (React.useCallback(
                                function() -- Line: 256; upvalues: a1 (upval), u16 (upval)
                                    if a1.onActivated then
                                        a1.onActivated(u16)
                                    end
                                end,
                                {u16, a1.onActivated}
                            )),
                        onStateChanged = React.useCallback(
                            function(a1_2)
                                -- Line: 239
                                -- upvalues: ControlState (upval)
                                -- upvalues: SquadCoordinationExperienceJoinExperimentation (upval), a1 (upval)
                                -- upvalues: a3 (val), u5 (upval), u6 (upval)
                                local v1 = ControlState.fromRawValue(a1_2)

                                if SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() then
                                    if v1 == ControlState.Hover then
                                        a1.onHoverCalled(a1.triggerPointName)
                                    elseif v1 == ControlState.Default then
                                        a1.onHoverCalled("")
                                    end
                                end

                                if a3 then
                                    a3(u5:getValue(), v1)
                                end

                                u6(v1)
                            end,
                            {u5, a1.onHoverCalled, a1.triggerPointName, u6}
                        ),
                    },
                    a1.children
                ),
            }
        )
    end

    if SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() and u16 then
        return (withTooltip(
            v1,
            v3,
            function(a1) -- Line: 290; upvalues: u45 (val)
                return u45(a1, a1, nil)
            end
        ))
    end

    return (withHoverTooltip(
        v1,
        v3,
        function(a1, a2) -- Line: 294; upvalues: u45 (val)
            return u45(a1, a1, a2)
        end
    ))
end

local function tagToSize(a1) -- Line: 304
    return {["size-600-600"] = a1.Size.Size_600, ["size-800-800"] = a1.Size.Size_800}
end

local function renderStandardImage(a1, a2, a3, a4, a5)
    -- Line: 311
    -- upvalues: u190 (val), React (val), Foundation (val)
    -- types: a5: string?
    local v1 = u190[a2]

    if not v1 then
        return React.createElement(
            Foundation.Image,
            {
                Image = a2,
                tag = {
                    ["content-emphasis"] = not a1,
                    ["content-muted"] = a1,
                    ["anchor-center-center position-center-center " .. a3] = true,
                },
                testId = a5,
            }
        )
    end

    local v2 = {["size-600-600"] = a4.Size.Size_600, ["size-800-800"] = a4.Size.Size_800}
    local createElement = React.createElement
    local Icon = Foundation.Icon
    local v3 = {name = v1}
    local Muted = if not a1 then
        a4.Color.Content.Emphasis
    else
        a4.Color.Content.Muted
    v3.style = Muted
    local v4 = v2[a3] or v2["size-600-600"]
    v3.size = v4
    v3.AnchorPoint = Vector2.new(0.5, 0.5)
    v3.Position = UDim2.fromScale(0.5, 0.5)
    v3.testId = a5

    return createElement(Icon, v3)
end

local function getLoadingIndicatorIcon(a1, a2, a3, a4, a5)
    -- Line: 336
    -- upvalues: VoiceChat (val)
    -- types: a3: boolean?, a4: boolean?, a5: number?
    local v1 = if a1.Config.ColorMode.IsLight ~= "true" then "MicLight" else "MicDark"

    if a3 and a2 and not a2.isMuted then
        if a4 then
            return VoiceChat.Utils.GetIcon("Unmuted", v1, a5)
        end

        return VoiceChat.Utils.GetIcon("Unmuted0", v1)
    end

    return VoiceChat.Utils.GetIcon("Muted", v1)
end

local function renderToggleAudioFocusButton(a1, a2, a3, a4, a5)
    -- Line: 354
    -- upvalues: React (val), u209 (val), SquadCoordinationExperienceJoinExperimentation (val), Foundation (val)
    -- upvalues: FFlagSquadsEnableFoundationTestIds (val)
    return React.createElement(
        u209,
        {
            isDisabled = false,
            layoutOrder = 0,
            triggerPointName = "ToggleAudioFocusButton",
            automaticSize = Enum.AutomaticSize.X,
            currentHoveredButton = if not SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() then
                nil
            else
                a4,
            enableFirstTimeTooltip = if not SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() then
                nil
            else
                false,
            ftuxAppStorageKey = if not SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() then
                nil
            else
                "",
            onActivated = a3,
            onHoverCalled = if not SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() then
                nil
            else
                a5,
            showFtuxCustomConditionsMet = if not SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() then
                nil
            else
                false,
            tooltipText = a2,
        },
        {
            UIListLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                }
            ),
            UIPadding = React.createElement(
                "UIPadding",
                {
                    PaddingLeft = UDim.new(0, a1.Padding.Small),
                    PaddingRight = UDim.new(0, a1.Padding.Small),
                }
            ),
            ToggleFocusButtonIcon = React.createElement(
                Foundation.Image,
                {
                    Image = "icons/controls/headphone",
                    tag = "anchor-center-center position-center-center size-900 content-emphasis",
                    testId = if not FFlagSquadsEnableFoundationTestIds then
                        nil
                    else
                        "--social-squad-lobby-action-bar--audio-focus-button--icon",
                }
            ),
            CaretIcon = React.createElement(
                Foundation.Image,
                {
                    Image = "icons/actions/truncationCollapse_small",
                    tag = "anchor-center-center position-center-center size-300-300 content-emphasis",
                    testId = if not FFlagSquadsEnableFoundationTestIds then
                        nil
                    else
                        "--social-squad-lobby-action-bar--audio-focus-button--caret",
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 406
    -- upvalues: useDispatch (val), useLocalization (val), SquadCoordinationExperienceJoinExperimentation (val)
    -- upvalues: useTokens (val), useCurrentSquadParentChannelId (val), useCurrentSquadSelector (val)
    -- upvalues: useVoiceStatus (val), React (val), useAppPolicy (val), HttpService (val)
    -- upvalues: SquadLobbySessionProvider (val), SquadExternalContractContext (val)
    -- upvalues: FFlagPartyDevAPIToRespectThirdPartySettingsEnabled (val), EventNames (val)
    -- upvalues: SquadPartySheetActionEnum (val), SessionType (val), leaveSquad (val), SquadState (val)
    -- upvalues: FFlagSquadsEnableFoundationTestIds (val), u209 (val), Badge (val), BadgeVariant (val)
    -- upvalues: renderStandardImage (val), u202 (val), u189 (val), GetFFlagEnableCrossExpVoice (val)
    -- upvalues: useLocalUserId (val), useBackgroundExperience (val), useParticipant (val), useIsVoiceConnected (val)
    -- upvalues: useIsVoiceDisconnected (val), useIsVoiceFocused (val), useParticipants (val)
    -- upvalues: useIsActiveParticipant (val), FFlagSquadLobbyActionBarFixMicLevelRerender (val)
    -- upvalues: useIsParticipantMuted (val), EngineFeature (val), CrossExperienceVoiceManager (val), RunService (val)
    -- upvalues: renderToggleAudioFocusButton (val), u169 (val), getLoadingIndicatorIcon (val), Foundation (val)
    -- upvalues: Constants (val)
    -- types: a1: table
    local u2 = useDispatch()
    local u13 = useLocalization({
        audioText = "Feature.Squads.Label.Audio",
        leavePartyText = "Feature.Squads.Label.LeaveParty",
        muteMicText = "Feature.Squads.Label.MuteMic",
        unmuteMicText = "Feature.Squads.Label.UnmuteMic",
        viewChatText = "Feature.Squads.Label.ViewChat",
        findExperiencesText = if not SquadCoordinationExperienceJoinExperimentation.getIsNewTooltipCopyEnabled() then
            "Feature.Squads.Label.FindExperiences"
        else
            "Feature.Squads.Label.FindExperiencesPlayTogether",
    })
    local u15 = useTokens()
    local u17 = useCurrentSquadParentChannelId()
    local v1 = useCurrentSquadSelector()
    local u21 = useVoiceStatus()
    local u25, u26 = React.useState("")
    local u31 = React.useCallback(
        function(a1) -- Line: 427; upvalues: u26 (val)
            u26(a1)
        end,
        {}
    )
    local u35 = if not v1 then 0 else if not v1.members then 0 else #v1.members
    local v2 = useAppPolicy(
        (React.useCallback(
            function(a1) -- Line: 434
                return a1.getCanUsePlatformChat()
            end,
            {}
        ))
    )
    local u48 = React.useMemo(
        function() -- Line: 439; upvalues: HttpService (upval)
            return HttpService:GenerateGUID()
        end,
        {}
    )
    local u57 = if not SquadCoordinationExperienceJoinExperimentation.getIsSquadLobbySessionEnabled() then
        nil
    else
        React.useContext(SquadLobbySessionProvider.Context)
    local u61 = React.useContext(SquadExternalContractContext)
    local u65 = if not FFlagPartyDevAPIToRespectThirdPartySettingsEnabled then
        true
    else
        u61.useIsChatEnabled()
    local useCallback_2 = React.useCallback
    local v3 = {
        a1.navigateAwayFromSquad,
        a1.navigateToChat,
        u17,
        u61.fireSquadAnalytics,
        u21,
    }
    local u89 = useCallback_2(
        function(a1_2)
            -- Line: 451
            -- upvalues: u61 (val), EventNames (upval), u17 (val), SquadPartySheetActionEnum (upval), u21 (val)
            -- upvalues: a1 (val)
            u61.fireSquadAnalytics(
                EventNames.PartySheetAction,
                {
                    parentChannelId = u17,
                    actionType = SquadPartySheetActionEnum.ChatButtonClicked,
                    isFtuxTooltipShown = a1_2,
                    voiceStatus = u21,
                }
            )

            if u17 and u17 ~= "" and a1.navigateToChat then
                a1.navigateToChat(u17)
                return
            end

            a1.navigateAwayFromSquad()
        end,
        v3
    )
    local useCallback_3 = React.useCallback
    local v4 = {}
    local navigateToHomePage = a1.navigateToHomePage
    local fireSquadAnalytics = u61.fireSquadAnalytics
    local v5 = if not SquadCoordinationExperienceJoinExperimentation.getShouldOpenSLPFromExpPickerEnabled() then
        nil
    else
        u2
    local showSearchOverlay = if not SquadCoordinationExperienceJoinExperimentation.getShouldOpenSLPFromExpPickerEnabled() then
        nil
    else
        u61.showSearchOverlay
    local updateMetadata = if not SquadCoordinationExperienceJoinExperimentation.getIsSquadLobbySessionEnabled() then
        nil
    else
        u57.updateMetadata
    v4[1] = u17
    v4[2] = navigateToHomePage
    v4[3] = fireSquadAnalytics
    v4[4] = v5
    v4[5] = showSearchOverlay
    v4[6] = updateMetadata
    v4[7] = u21
    local u150 = useCallback_3(
        function(a1_2)
            -- Line: 471
            -- upvalues: SquadCoordinationExperienceJoinExperimentation (upval), u57 (val), SessionType (upval)
            -- upvalues: HttpService (upval), u61 (val), EventNames (upval), u17 (val)
            -- upvalues: SquadPartySheetActionEnum (upval), u21 (val), u2 (val), a1 (val)
            if SquadCoordinationExperienceJoinExperimentation.getIsSquadLobbySessionEnabled() then
                u57.updateMetadata(SessionType.Metadata.SquadLobbyPage.ExperiencePickerUuid, HttpService:GenerateGUID(false))
            end

            u61.fireSquadAnalytics(
                EventNames.PartySheetAction,
                {
                    parentChannelId = u17,
                    actionType = SquadPartySheetActionEnum.PickExperienceButtonClicked,
                    isFtuxTooltipShown = a1_2,
                    voiceStatus = u21,
                }
            )

            if SquadCoordinationExperienceJoinExperimentation.getShouldOpenSLPFromExpPickerEnabled() then
                u61.showSearchOverlay(u2)
                return
            end

            a1.navigateToHomePage()
        end,
        v4
    )
    local useCallback_4 = React.useCallback
    local v6 = {}
    local navigateAwayFromSquad = a1.navigateAwayFromSquad
    local fireSquadAnalytics_2 = u61.fireSquadAnalytics
    local setSquadPrompt = u61.setSquadPrompt
    local squadLocation = u61.squadLocation
    v6[1] = u2
    v6[2] = navigateAwayFromSquad
    v6[3] = u17
    v6[4] = fireSquadAnalytics_2
    v6[5] = setSquadPrompt
    v6[6] = squadLocation
    v6[7] = if not FFlagPartyDevAPIToRespectThirdPartySettingsEnabled then nil else u65
    v6[8] = u21
    local u191 = useCallback_4(
        function(a1_2)
            -- Line: 504
            -- upvalues: u61 (val), EventNames (upval), u17 (val), SquadPartySheetActionEnum (upval), u21 (val)
            -- upvalues: u2 (val), leaveSquad (upval), a1 (val)
            -- upvalues: FFlagPartyDevAPIToRespectThirdPartySettingsEnabled (upval), u65 (val)
            u61.fireSquadAnalytics(
                EventNames.PartySheetAction,
                {
                    parentChannelId = u17,
                    actionType = SquadPartySheetActionEnum.EndCallButtonClicked,
                    isFtuxTooltipShown = a1_2,
                    voiceStatus = u21,
                }
            )

            local v1 = if not FFlagPartyDevAPIToRespectThirdPartySettingsEnabled then true else u65
            u2(
                leaveSquad(
                    nil,
                    u61.setSquadPrompt,
                    function() -- Line: 516; upvalues: a1 (upval)
                        a1.navigateAwayFromSquad()
                    end,
                    u61.squadLocation,
                    v1
                )
            )
        end,
        v6
    )
    local u197 = a1.squadState ~= SquadState.Active
    local useMemo_2 = React.useMemo
    local v7 = {}
    v5 = if not SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() then
        nil
    else
        u25
    local viewChatText = u13.viewChatText
    local v8 = if not SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() then
        nil
    else
        u31
    v7[1] = v5
    v7[2] = u15
    v7[3] = u197
    v7[4] = viewChatText
    v7[5] = u89
    v7[6] = v8
    v7[7] = a1.hasUnreadMessages
    v6 = useMemo_2(
        function()
            -- Line: 536
            -- upvalues: FFlagSquadsEnableFoundationTestIds (upval), React (upval), u209 (upval)
            -- upvalues: SquadCoordinationExperienceJoinExperimentation (upval), u25 (val), u197 (val), u89 (val)
            -- upvalues: u31 (val), u13 (val), a1 (val), Badge (upval), u15 (val), BadgeVariant (upval)
            -- upvalues: renderStandardImage (upval)
            local v1
            local createElement = React.createElement
            local v2 = u209
            local v3 = {
                layoutOrder = 2,
                triggerPointName = "ChatButton",
                currentHoveredButton = if not SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() then
                    nil
                else
                    u25,
            }
            v3.enableFirstTimeTooltip = if not SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() then
                nil
            else
                false
            v3.ftuxAppStorageKey = if not SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() then
                nil
            else
                ""
            v3.isDisabled = u197
            v3.onActivated = u89
            v3.onHoverCalled = if not SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() then
                nil
            else
                u31
            v3.showFtuxCustomConditionsMet = if not SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() then
                nil
            else
                false
            v3.tooltipText = u13.viewChatText
            local v4 = {}

            if not a1.hasUnreadMessages then
                v1 = nil
            else
                local createElement_2 = React.createElement
                local v5 = {
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.new(1, -u15.Size.Size_250, 0, u15.Size.Size_250),
                    variant = BadgeVariant.Alert,
                    testId = if not FFlagSquadsEnableFoundationTestIds then
                        nil
                    else
                        "--social-squad-lobby-action-bar--chat-button--unread-badge",
                }
                v1 = createElement_2(Badge, v5)
            end

            v4.UnreadMessagesBadge = v1
            v4[1] = renderStandardImage(u197, "icons/menu/platformChatOff", "size-800-800", u15, if not FFlagSquadsEnableFoundationTestIds then nil else "--social-squad-lobby-action-bar--chat-button--icon")

            return createElement(v2, v3, v4)
        end,
        v7
    )
    local useMemo_3 = React.useMemo
    v5 = {}
    local v9 = if not SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() then
        nil
    else
        u25
    local findExperiencesText = u13.findExperiencesText
    v8 = if not SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() then
        nil
    else
        u35
    local v10 = if not SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() then
        nil
    else
        u31
    v5[1] = v9
    v5[2] = u15
    v5[3] = u197
    v5[4] = findExperiencesText
    v5[5] = v8
    v5[6] = v10
    v5[7] = a1.isInExperience
    v5[8] = a1.navigateToHomePage
    local v11 = useMemo_3(
        function()
            -- Line: 584
            -- upvalues: FFlagSquadsEnableFoundationTestIds (upval), a1 (val), React (upval), u209 (upval)
            -- upvalues: SquadCoordinationExperienceJoinExperimentation (upval), u25 (val), u197 (val), u150 (val)
            -- upvalues: u31 (val), u35 (val), u13 (val), renderStandardImage (upval), u202 (upval), u189 (upval)
            -- upvalues: u15 (val)
            if a1.isInExperience then
                return nil
            end

            local createElement = React.createElement
            local v1 = u209
            local v2 = {
                layoutOrder = 3,
                triggerPointName = "PickExperienceButton",
                currentHoveredButton = if not SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() then
                    nil
                else
                    u25,
            }
            v2.enableFirstTimeTooltip = if not SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() then
                nil
            else
                true
            v2.ftuxAppStorageKey = if not SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() then
                nil
            else
                "SquadExperiencePickerTooltipSeen"
            v2.isDisabled = u197
            v2.onActivated = u150
            v2.onHoverCalled = if not SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() then
                nil
            else
                u31
            v2.showFtuxCustomConditionsMet = if not SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() then
                nil
            else
                u35 >= 2
            v2.tooltipText = u13.findExperiencesText

            return (createElement(v1, v2, renderStandardImage(u197, u202, u189, u15, if not FFlagSquadsEnableFoundationTestIds then nil else "--social-squad-lobby-action-bar--pick-experience-button--icon")))
        end,
        v5
    )
    local useMemo_4 = React.useMemo
    v9 = {}
    local v12 = if not SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() then
        nil
    else
        u25
    local leavePartyText = u13.leavePartyText
    local v13 = if not SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() then
        nil
    else
        u31
    v9[1] = v12
    v9[2] = u15
    v9[3] = u197
    v9[4] = leavePartyText
    v9[5] = u191
    v9[6] = v13
    v7 = useMemo_4(
        function()
            -- Line: 633
            -- upvalues: u197 (val), u15 (val), FFlagSquadsEnableFoundationTestIds (upval), React (upval), u209 (upval)
            -- upvalues: SquadCoordinationExperienceJoinExperimentation (upval), u25 (val), u191 (val), u31 (val)
            -- upvalues: u13 (val), renderStandardImage (upval)
            return React.createElement(
                u209,
                {
                    layoutOrder = 4,
                    triggerPointName = "EndCallButton",
                    backgroundStyle = if not u197 then
                        u15.Color.System.Alert
                    else
                        u15.Color.ActionStandard.Background,
                    currentHoveredButton = if not SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() then
                        nil
                    else
                        u25,
                    enableFirstTimeTooltip = if not SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() then
                        nil
                    else
                        false,
                    ftuxAppStorageKey = if not SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() then
                        nil
                    else
                        "",
                    isDisabled = u197,
                    onActivated = u191,
                    onHoverCalled = if not SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() then
                        nil
                    else
                        u31,
                    showFtuxCustomConditionsMet = if not SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() then
                        nil
                    else
                        false,
                    tooltipText = u13.leavePartyText,
                },
                renderStandardImage(u197, "icons/navigation/close", "size-600-600", u15, if not FFlagSquadsEnableFoundationTestIds then nil else "--social-squad-lobby-action-bar--end-call-button--icon")
            )
        end,
        v9
    )
    v5 = nil
    v9 = nil
    v12 = nil

    if GetFFlagEnableCrossExpVoice() then
        local v14
        local v15 = tonumber((useLocalUserId())) or -1
        local u422 = React.useRef(0)
        local u424 = useBackgroundExperience()
        local u427 = useParticipant(v15)
        local u429 = useIsVoiceConnected()
        local u431 = useIsVoiceDisconnected()
        local forceIsVoiceFocused = useIsVoiceFocused()

        if not forceIsVoiceFocused then
            forceIsVoiceFocused = a1.forceIsVoiceFocused
        end

        local u438 = useParticipants()
        local u442 = useIsActiveParticipant(v15)
        local v16 = if not FFlagSquadLobbyActionBarFixMicLevelRerender then
            nil
        else
            useIsParticipantMuted(v15) == true
        local u453, u454 = React.useState(0)
        local u455 = EngineFeature
        local v17 = {u438, u427}
        local u470 = React.useCallback(
            function(a1)
                -- Line: 692
                -- upvalues: HttpService (upval), u424 (val), u427 (val), u438 (val)
                -- upvalues: CrossExperienceVoiceManager (upval)
                print("----------- CEV FOREGROUND -----------")
                print("Experience info", HttpService:JSONEncode(u424))
                print("Current Voice Participant", HttpService:JSONEncode(u427))

                local v1 = u438 or {}
                print("Squads Store Participants", HttpService:JSONEncode(v1))
                print("--------------------------------------")
                CrossExperienceVoiceManager.default:dumpDebugData()
            end,
            v17
        )
        local v18 = {u427}
        local u476 = React.useCallback(
            function(a1) -- Line: 701; upvalues: u427 (val), CrossExperienceVoiceManager (upval)
                if u427 then
                    if u427.isMuted then
                        CrossExperienceVoiceManager.default:unmuteVoiceParticipant(u427.userId)
                        return
                    end

                    CrossExperienceVoiceManager.default:muteVoiceParticipant(u427.userId)
                end
            end,
            v18
        )
        local u492 = not u197

        if u492 then
            u492 = u429

            if u492 then
                u492 = false

                if u427 ~= nil then
                    u492 = not u427.isMuted

                    if u492 then
                        u492 = u442 == true
                    end
                end
            end
        end

        local useEffect = React.useEffect
        local v19 = if not FFlagSquadLobbyActionBarFixMicLevelRerender then
            {a1.renderStepService}
        else
            {u492, a1.renderStepService}

        useEffect(
            function()
                -- Line: 718
                -- upvalues: FFlagSquadLobbyActionBarFixMicLevelRerender (upval), u492 (val), a1 (val)
                -- upvalues: RunService (upval), u48 (val), u422 (val), u454 (val)
                if FFlagSquadLobbyActionBarFixMicLevelRerender and not u492 then
                    return nil
                end

                local renderStepService = a1.renderStepService

                if not renderStepService then
                    renderStepService = RunService
                end

                renderStepService:BindToRenderStep(
                    u48,
                    1,
                    function() -- Line: 723; upvalues: u422 (upval), u454 (upval)
                        if not (3 < u422.current) then
                            u422.current = u422.current + 1
                            return
                        end

                        u454(math.random())

                        u422.current = 0
                    end
                )

                return function() -- Line: 732; upvalues: renderStepService (val), u48 (upval)
                    renderStepService:UnbindFromRenderStep(u48)
                end
            end,
            v19
        )

        local useMemo_5 = React.useMemo
        v19 = {
            u15,
            u455,
            u25,
            u197,
            u429,
            u13.audioText,
            u31,
            a1.toggleVoiceChatMenu,
        }
        v5 = useMemo_5(
            function()
                -- Line: 741
                -- upvalues: u197 (val), u455 (val), u429 (val), renderToggleAudioFocusButton (upval), u15 (val)
                -- upvalues: u13 (val), a1 (val), u25 (val), u31 (val)
                if not u197 and u455 and u429 then
                    return renderToggleAudioFocusButton(u15, u13.audioText, a1.toggleVoiceChatMenu, u25, u31)
                end

                return nil
            end,
            v19
        )

        if u169 then
            local useMemo_6 = React.useMemo
            v19 = {}
            v14 = if not SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() then
                nil
            else
                u25
            local v20 = if not SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() then
                nil
            else
                u31
            v19[1] = v14
            v19[2] = u15
            v19[3] = u197
            v19[4] = u470
            v19[5] = v20
            v9 = useMemo_6(
                function()
                    -- Line: 764
                    -- upvalues: FFlagSquadsEnableFoundationTestIds (upval), React (upval), u209 (upval)
                    -- upvalues: SquadCoordinationExperienceJoinExperimentation (upval), u25 (val), u197 (val)
                    -- upvalues: u470 (val), u31 (val), renderStandardImage (upval), u15 (val)
                    return React.createElement(
                        u209,
                        {
                            layoutOrder = 5,
                            tooltipText = "Debug voice",
                            triggerPointName = "DebugVoiceButton",
                            currentHoveredButton = if not SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() then
                                nil
                            else
                                u25,
                            enableFirstTimeTooltip = if not SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() then
                                nil
                            else
                                false,
                            ftuxAppStorageKey = if not SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() then
                                nil
                            else
                                "",
                            isDisabled = u197,
                            onActivated = u470,
                            onHoverCalled = if not SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() then
                                nil
                            else
                                u31,
                            showFtuxCustomConditionsMet = if not SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() then
                                nil
                            else
                                false,
                        },
                        renderStandardImage(u197, "icons/status/player/developer", "size-600-600", u15, if not FFlagSquadsEnableFoundationTestIds then nil else "--social-squad-lobby-action-bar--debug-voice-button--icon")
                    )
                end,
                v19
            )
        end

        v19 = {
            u442,
            u197,
            u429,
            u453,
            u427,
            u15,
            if not FFlagSquadLobbyActionBarFixMicLevelRerender then nil else v16,
        }
        local u670 = React.useMemo(
            function()
                -- Line: 803
                -- upvalues: getLoadingIndicatorIcon (upval), u15 (val), u427 (val), u429 (val), u197 (val), u442 (val)
                -- upvalues: u453 (val)
                return getLoadingIndicatorIcon(u15, u427, u429, not u197 and u442, u453)
            end,
            v19
        )
        local useMemo_8 = React.useMemo
        v14 = {}
        local v21 = if not SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() then
            nil
        else
            u25
        local muteMicText = u13.muteMicText
        local unmuteMicText = u13.unmuteMicText
        local v22 = if not SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() then
            nil
        else
            u31
        v14[1] = v21
        v14[2] = u15
        v14[3] = u670
        v14[4] = u197
        v14[5] = forceIsVoiceFocused
        v14[6] = u429
        v14[7] = muteMicText
        v14[8] = unmuteMicText
        v14[9] = v22
        v14[10] = u476
        v14[11] = u427
        v14[12] = u431
        v14[13] = if not FFlagSquadLobbyActionBarFixMicLevelRerender then nil else v16
        v12 = useMemo_8(
            function()
                -- Line: 821
                -- upvalues: u431 (val), u197 (val), EngineFeature (upval), forceIsVoiceFocused (val), u429 (val)
                -- upvalues: u427 (val), FFlagSquadsEnableFoundationTestIds (upval), React (upval), u209 (upval)
                -- upvalues: SquadCoordinationExperienceJoinExperimentation (upval), u25 (val), u476 (val), u31 (val)
                -- upvalues: u13 (val), renderStandardImage (upval), u670 (val), u15 (val)
                if u431 then
                    return nil
                end

                if not u197 and EngineFeature and not forceIsVoiceFocused then
                    return nil
                end

                local v1 = not u429

                if not v1 then
                    v1 = true

                    if u427 ~= nil then
                        v1 = u197
                    end
                end

                local isMuted = not u429 or not u427 or u427.isMuted
                local createElement = React.createElement
                local v2 = u209
                local v3 = {
                    layoutOrder = 1,
                    triggerPointName = "ToggleMicButton",
                    currentHoveredButton = if not SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() then
                        nil
                    else
                        u25,
                    enableFirstTimeTooltip = if not SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() then
                        nil
                    else
                        false,
                    ftuxAppStorageKey = if not SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() then
                        nil
                    else
                        "",
                    isDisabled = v1,
                    onActivated = u476,
                    onHoverCalled = if not SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() then
                        nil
                    else
                        u31,
                    showFtuxCustomConditionsMet = if not SquadCoordinationExperienceJoinExperimentation.getShouldShowFTUXOnExpPickerEnabled() then
                        nil
                    else
                        false,
                }
                local unmuteMicText = if not isMuted then u13.muteMicText else u13.unmuteMicText
                v3.tooltipText = unmuteMicText

                return createElement(v2, v3, renderStandardImage(v1, u670, "size-800-800", u15, if not FFlagSquadsEnableFoundationTestIds then nil else "--social-squad-lobby-action-bar--mic-button--icon"))
            end,
            v14
        )
    end

    return React.createElement(
        Foundation.View,
        {
            AutomaticSize = Enum.AutomaticSize.X,
            AnchorPoint = a1.anchorPoint,
            Position = a1.position,
            Size = UDim2.fromOffset(0, Constants.SQUAD_LOBBY_ACTION_BAR_HEIGHT),
            backgroundStyle = u15.Color.OverMedia.OverMedia_0,
            cornerRadius = UDim.new(0, u15.Radius.Circle),
            layout = {
                FillDirection = Enum.FillDirection.Horizontal,
                Padding = UDim.new(0, u15.Gap.Large),
                SortOrder = Enum.SortOrder.LayoutOrder,
            },
            padding = u15.Padding.Small,
            testId = if not FFlagSquadsEnableFoundationTestIds then nil else "--social-squad-lobby-action-bar",
        },
        {
            ToggleAudioFocusButton = v5,
            ToggleMicButton = v12,
            ChatButton = if not v2 then nil else v6,
            PickExperienceButton = v11,
            EndCallButton = v7,
            DebugVoiceButton = v9,
        }
    )
end