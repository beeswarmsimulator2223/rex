-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.ToggleMic
-- Decompile time: 38.02 ms

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local Players = game:GetService("Players")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local React = require(CorePackages.Packages.React)
local Signals = require(CorePackages.Packages.Signals)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local Foundation = require(CorePackages.Packages.Foundation)
local default = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default
local VoiceIndicatorFunc = require(RobloxGui.Modules.VoiceChat.Components.VoiceIndicatorFunc)
local showVoiceRestrictionEndedSnackbar = require(RobloxGui.Modules.VoiceChat.Helpers.showVoiceRestrictionEndedSnackbar)
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu
local FFlagProactiveVoiceRestrictionsUFR = SharedFlags.FFlagProactiveVoiceRestrictionsUFR
local FFlagReactiveVoiceRestrictionsUFR = SharedFlags.FFlagReactiveVoiceRestrictionsUFR
local FFlagMicIndicatorRequiresVoiceDevice = SharedFlags.FFlagMicIndicatorRequiresVoiceDevice
local VoiceAnalytics = require(RobloxGui.Modules.Settings.Analytics.VoiceAnalytics)
local GetFFlagEnableVoiceMuteAnalytics = require(RobloxGui.Modules.Flags.GetFFlagEnableVoiceMuteAnalytics)
local EngineFeature = game:GetEngineFeature("AudioFocusManagement")
local v1 = game:DefineFastFlag("EnableChromeAudioFocusManagement", false)
local u94 = EngineFeature and v1
local u100 = game:DefineFastFlag("MicConsumerRegistry", false)
local Chrome_2 = require(CorePackages.Workspace.Packages.Chrome)
local SideSheetOpenBehavior = Chrome_2.Enums.SideSheetOpenBehavior
local SideSheetPlacement = Chrome_2.Enums.SideSheetPlacement
local FFlagTokenizeUnibarConstantsWithStyleProvider = require(Chrome.ChromeShared.Flags).FFlagTokenizeUnibarConstantsWithStyleProvider
local Service = require(Chrome.Service)
local ChromeUtils = require(Chrome.ChromeShared.Service.ChromeUtils)
local isVoiceChatSupported = require(Chrome.Integrations.isVoiceChatSupported)
local RedVoiceDot = require(Chrome.Integrations.RedVoiceDot)
local UnibarStyle = require(CorePackages.Workspace.Packages.Chrome).UnibarStyle
local useIsPlaytestMode = require(Chrome.ChromeShared.Hooks.useIsPlaytestMode)
local FFlagEnablePlaytestModeUnibar = require(CorePackages.Workspace.Packages.SharedFlags).FFlagEnablePlaytestModeUnibar
local MappedSignal = ChromeUtils.MappedSignal
local u157 = if not FFlagProactiveVoiceRestrictionsUFR then
    MappedSignal.new(
        default.muteChanged.Event,
        function() -- Line: 49; upvalues: default (val)
            return default.localMuted == false
        end
    )
else
    ChromeUtils.ObservableValue.new(false)
local Constants = require(Chrome.ChromeShared.Unibar.Constants)
local u171 = require(RobloxGui.Modules.SelfView.Analytics).new()
local u182 = nil

if GetFFlagEnableVoiceMuteAnalytics() then
    u182 = VoiceAnalytics.new(RbxAnalyticsService, "Chrome.Integrations.ToggleMic")
end

local function handleRestrictedActivation()
    -- Line: 64
    -- upvalues: default (val), FFlagReactiveVoiceRestrictionsUFR (val), showVoiceRestrictionEndedSnackbar (val)
    local VoiceRestrictionState = default:GetVoiceRestrictionState(false)

    if VoiceRestrictionState == "restricted" then
        default:ShowVoiceRestriction()
    elseif FFlagReactiveVoiceRestrictionsUFR and VoiceRestrictionState == "hiddenUntilRejoin" then
        showVoiceRestrictionEndedSnackbar()
    end

    return VoiceRestrictionState ~= "normal"
end

local function u191(a1)
    -- Line: 74
    -- upvalues: FFlagProactiveVoiceRestrictionsUFR (val), default (val), FFlagReactiveVoiceRestrictionsUFR (val)
    -- upvalues: showVoiceRestrictionEndedSnackbar (val), u100 (val), u171 (val), u182 (ref)
    if FFlagProactiveVoiceRestrictionsUFR then
        local VoiceRestrictionState = default:GetVoiceRestrictionState(false)

        if VoiceRestrictionState == "restricted" then
            default:ShowVoiceRestriction()
        elseif FFlagReactiveVoiceRestrictionsUFR and VoiceRestrictionState == "hiddenUntilRejoin" then
            showVoiceRestrictionEndedSnackbar()
        end

        if VoiceRestrictionState ~= "normal" then
            return
        end
    end

    if u100 then
        local MicManager = default:GetMicManager()

        if MicManager and not MicManager:HasConsumer("voice_chat") and 0 < (MicManager:GetConsumerCount()) then
            MicManager:SetMicActiveForAllConsumers(MicManager.localMuted ~= false, "ChromeIntegrationsToggleMic")
            u171:setLastCtx("SelfView")

            return
        end
    end

    default:ToggleMic("ChromeIntegrationsToggleMic")
    u171:setLastCtx("SelfView")

    if u182 then
        u182:onToggleMuteSelf(not default.localMuted)
    end
end

local function u198(a1)
    -- Line: 96
    -- upvalues: FFlagProactiveVoiceRestrictionsUFR (val), default (val), FFlagReactiveVoiceRestrictionsUFR (val)
    -- upvalues: showVoiceRestrictionEndedSnackbar (val)
    if FFlagProactiveVoiceRestrictionsUFR then
        local VoiceRestrictionState = default:GetVoiceRestrictionState(false)

        if VoiceRestrictionState == "restricted" then
            default:ShowVoiceRestriction()
        elseif FFlagReactiveVoiceRestrictionsUFR and VoiceRestrictionState == "hiddenUntilRejoin" then
            showVoiceRestrictionEndedSnackbar()
        end

        if VoiceRestrictionState ~= "normal" then
            return
        end
    end

    default:RejoinPreviousChannel()
end

local function u199(a1)
    -- Line: 103
    -- upvalues: FFlagProactiveVoiceRestrictionsUFR (val), default (val), FFlagReactiveVoiceRestrictionsUFR (val)
    -- upvalues: showVoiceRestrictionEndedSnackbar (val)
    if FFlagProactiveVoiceRestrictionsUFR then
        local VoiceRestrictionState = default:GetVoiceRestrictionState(false)

        if VoiceRestrictionState == "restricted" then
            default:ShowVoiceRestriction()
        elseif FFlagReactiveVoiceRestrictionsUFR and VoiceRestrictionState == "hiddenUntilRejoin" then
            showVoiceRestrictionEndedSnackbar()
        end

        if VoiceRestrictionState ~= "normal" then
            return
        end
    end

    default:ShowVoiceChatLoadingMessage()
end

local FFlagHideMicWhileJoinVoiceShown = SharedFlags.FFlagHideMicWhileJoinVoiceShown
local u263 = Service:register({
    id = "toggle_mic_mute",
    label = "CoreScripts.TopBar.Mic",
    sideSheetPlacement = SideSheetPlacement.Unibar,
    sideSheetOpenBehavior = if not FFlagKeepSideSheetOpenBesideMenu then nil else SideSheetOpenBehavior.CloseSheet,
    activated = u191,
    isActivated = u157,
    components = {
        Icon = function(a1)
            -- Line: 121
            -- upvalues: FFlagTokenizeUnibarConstantsWithStyleProvider (val), UnibarStyle (val), Constants (val)
            -- upvalues: FFlagEnablePlaytestModeUnibar (val), useIsPlaytestMode (val), u100 (val), default (val)
            -- upvalues: React (val), FFlagProactiveVoiceRestrictionsUFR (val), SignalsReact (val), Foundation (val)
            -- upvalues: FFlagReactiveVoiceRestrictionsUFR (val), VoiceIndicatorFunc (val), Players (val)
            -- upvalues: RedVoiceDot (val)
            local ICON_SIZE = if not FFlagTokenizeUnibarConstantsWithStyleProvider then
                Constants.ICON_SIZE
            else
                UnibarStyle.use().ICON_SIZE
            local v1 = if not FFlagEnablePlaytestModeUnibar then nil else useIsPlaytestMode()
            local u18 = if not FFlagEnablePlaytestModeUnibar then
                "MicLight"
            else
                if not v1 then "MicLight" else "MicDark"
            local v2 = nil

            if u100 then
                local u61
                local MicManager = default:GetMicManager()
                local v3 = MicManager and MicManager:HasConsumer("voice_chat")
                local v4 = not v3 and MicManager and 0 < (MicManager:GetConsumerCount())
                local v5, u51 = React.useState((if not MicManager then nil else MicManager.localMuted) ~= false)
                local v6, u56 = React.useBinding(0)
                _, u61 = React.useState(0)
                local v7 = {MicManager}

                React.useEffect(
                    function() -- Line: 142; upvalues: MicManager (val), u51 (val), u56 (val), u61 (val)
                        if not MicManager then
                            return
                        end

                        local u7 = MicManager.muteChanged.Event:Connect(function(a1)
                            -- Line: 146
                            -- upvalues: u51 (upval)
                            u51(a1 ~= false)
                        end)
                        local u14 = MicManager.levelChanged.Event:Connect(function(a1)
                            -- Line: 149
                            -- upvalues: u56 (upval)
                            u56(a1)
                        end)
                        local u21 = MicManager.hasConsumersChanged.Event:Connect(function()
                            -- Line: 152
                            -- upvalues: u61 (upval)
                            u61(function(a1) -- Line: 153
                                return a1 + 1
                            end)
                        end)

                        return function() -- Line: 157; upvalues: u7 (val), u14 (val), u21 (val)
                            u7:Disconnect()
                            u14:Disconnect()
                            u21:Disconnect()
                        end
                    end,
                    v7
                )

                local u71 = if not v5 then "Unmuted" else "Muted"
                local v8 = v6:map(function(a1) -- Line: 165; upvalues: default (upval), u71 (val), u18 (val)
                    return default:GetIcon(u71 .. tostring(a1), u18)
                end)

                if v4 then
                    v2 = React.createElement(
                        "ImageLabel",
                        {
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            Size = UDim2.new(0, ICON_SIZE, 0, ICON_SIZE),
                            Image = if not v5 then v8 else default:GetIcon(u71, u18),
                        }
                    )
                end
            end

            local v9 = "normal"

            if FFlagProactiveVoiceRestrictionsUFR then
                v9 = SignalsReact.useSignalState(function(a1) -- Line: 183; upvalues: default (upval)
                    return default:GetVoiceRestrictionState(a1)
                end)
            end

            if FFlagProactiveVoiceRestrictionsUFR and v9 == "restricted" then
                return React.createElement(
                    Foundation.Image,
                    {
                        Image = "icons/controls/microphoneMute",
                        imageStyle = {Transparency = 0.5},
                        Size = UDim2.fromOffset(ICON_SIZE, ICON_SIZE),
                    }
                )
            end

            if FFlagReactiveVoiceRestrictionsUFR and v9 == "hiddenUntilRejoin" then
                return React.createElement(
                    "ImageLabel",
                    {
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Size = UDim2.new(0, ICON_SIZE, 0, ICON_SIZE),
                        Image = default:GetIcon("Muted", u18),
                    }
                )
            end

            if v2 then
                return v2
            end

            return React.createElement(
                "Frame",
                {BackgroundTransparency = 1, Size = UDim2.new(0, ICON_SIZE, 0, ICON_SIZE)},
                {
                    React.createElement(
                        VoiceIndicatorFunc,
                        {
                            hideOnError = false,
                            selectable = false,
                            showConnectingShimmer = true,
                            userId = tostring(Players.LocalPlayer.UserId),
                            iconStyle = u18,
                            size = UDim2.new(0, ICON_SIZE, 0, ICON_SIZE),
                        }
                    ),
                    (React.createElement(
                        RedVoiceDot,
                        {position = UDim2.new(1, -7, 1, -7)}
                    )),
                }
            )
        end,
    },
})

local function updateMicActivated(a1) -- Line: 231; upvalues: u157 (val), default (val); types: a1: string
    local v1 = false

    if a1 == "normal" then
        v1 = default.localMuted == false
    end

    u157:set(v1)
end

local function applyRestrictionState()
    -- Line: 235
    -- upvalues: default (val), u263 (ref), handleRestrictedActivation (val), FFlagReactiveVoiceRestrictionsUFR (val)
    if default:GetVoiceRestrictionState(false) == "normal" then
        return false
    end

    u263.activated = handleRestrictedActivation

    if not FFlagReactiveVoiceRestrictionsUFR then
        u263.availability:unavailable()
    else
        u263.availability:pinned()
    end

    return true
end

local function observeMicPresentation()
    -- Line: 253
    -- upvalues: Signals (val), default (val), u157 (val), u263 (ref), handleRestrictedActivation (val)
    -- upvalues: FFlagReactiveVoiceRestrictionsUFR (val)
    local u3 = Signals.createEffect(function(a1)
        -- Line: 254
        -- upvalues: default (upval), u157 (upval), u263 (upval), handleRestrictedActivation (upval)
        -- upvalues: FFlagReactiveVoiceRestrictionsUFR (upval)
        local v1 = u157
        local v2 = false

        if (default:GetVoiceRestrictionState(a1)) == "normal" then
            v2 = default.localMuted == false
        end

        v1:set(v2)

        if default:GetVoiceRestrictionState(false) == "normal" then
            return
        end

        u263.activated = handleRestrictedActivation

        if FFlagReactiveVoiceRestrictionsUFR then
            u263.availability:pinned()
            return
        end

        u263.availability:unavailable()
    end)
    local u10 = default.muteChanged.Event:Connect(function() -- Line: 259; upvalues: default (upval), u157 (upval)
        local v1 = u157
        local v2 = false

        if (default:GetVoiceRestrictionState(false)) == "normal" then
            v2 = default.localMuted == false
        end

        v1:set(v2)
    end)

    return function() -- Line: 263; upvalues: u3 (val), u10 (val)
        u3()
        u10:Disconnect()
    end
end

local function hasNonVoiceMicConsumer() -- Line: 269; upvalues: default (val), u100 (val)
    local MicManager = default:GetMicManager()

    if u100 and MicManager then
        return (if not MicManager:HasConsumer("voice_chat") then 0 else 1) < MicManager:GetConsumerCount()
    end

    return false
end

local function pinVoiceMicWhenDeviceReady() -- Line: 280; upvalues: default (val), u100 (val), u263 (ref)
    if not default:HasLocalVoiceDevice() then
        local MicManager = default:GetMicManager()

        if not (if not u100 then
            false
        else
            if MicManager then
                (if not MicManager:HasConsumer("voice_chat") then 0 else 1) < MicManager:GetConsumerCount()
            else
                false) then
            u263.availability:unavailable()
            return
        end
    end

    u263.availability:pinned()
end

local function applyVoiceUIVisibility()
    -- Line: 288
    -- upvalues: FFlagProactiveVoiceRestrictionsUFR (val), default (val), u263 (ref), handleRestrictedActivation (val)
    -- upvalues: FFlagReactiveVoiceRestrictionsUFR (val), FFlagMicIndicatorRequiresVoiceDevice (val), u100 (val)
    if FFlagProactiveVoiceRestrictionsUFR then
        local v1

        if default:GetVoiceRestrictionState(false) ~= "normal" then
            u263.activated = handleRestrictedActivation

            if not FFlagReactiveVoiceRestrictionsUFR then
                u263.availability:unavailable()
            else
                u263.availability:pinned()
            end

            v1 = true
        else
            v1 = false
        end

        if v1 then
            return
        end
    end

    if FFlagMicIndicatorRequiresVoiceDevice and default.voiceUIVisible then
        if not default:HasLocalVoiceDevice() then
            local MicManager = default:GetMicManager()

            if not (if not u100 then
                false
            else
                if MicManager then
                    (if not MicManager:HasConsumer("voice_chat") then 0 else 1)
                        < MicManager:GetConsumerCount()
                else
                    false) then
                u263.availability:unavailable()
                return
            end
        end

        u263.availability:pinned()

        return
    end

    if FFlagMicIndicatorRequiresVoiceDevice then
        local MicManager_2 = default:GetMicManager()

        if if not u100 then
            false
        else
            if MicManager_2 then
                (if not MicManager_2:HasConsumer("voice_chat") then 0 else 1)
                    < MicManager_2:GetConsumerCount()
            else
                false then
            u263.availability:pinned()
            return
        end
    end

    if default.voiceUIVisible then
        u263.availability:pinned()
        return
    end

    u263.availability:unavailable()
end

local u349 = nil

local function isJoinVoiceShownWithoutVoiceChat() -- Line: 317; upvalues: default (val), u349 (ref), Service (val)
    local MicManager = default:GetMicManager()
    local v1 = false

    if u349 ~= nil then
        v1 = false

        if MicManager ~= nil then
            v1 = false

            if (u349.availability:get()) ~= Service.AvailabilitySignal.Unavailable then
                v1 = not MicManager:HasConsumer("voice_chat")
            end
        end
    end

    return v1
end

local function updateMicAvailabilityFromConsumers()
    -- Line: 325
    -- upvalues: FFlagProactiveVoiceRestrictionsUFR (val), default (val), u263 (ref), handleRestrictedActivation (val)
    -- upvalues: FFlagReactiveVoiceRestrictionsUFR (val), FFlagHideMicWhileJoinVoiceShown (val), u349 (ref)
    -- upvalues: Service (val)
    if FFlagProactiveVoiceRestrictionsUFR then
        local v1

        if default:GetVoiceRestrictionState(false) ~= "normal" then
            u263.activated = handleRestrictedActivation

            if not FFlagReactiveVoiceRestrictionsUFR then
                u263.availability:unavailable()
            else
                u263.availability:pinned()
            end

            v1 = true
        else
            v1 = false
        end

        if v1 then
            return
        end
    end

    local MicManager = default:GetMicManager()

    if FFlagHideMicWhileJoinVoiceShown then
        local MicManager_2 = default:GetMicManager()
        local v2 = false

        if u349 ~= nil then
            v2 = false

            if MicManager_2 ~= nil then
                v2 = false

                if (u349.availability:get()) ~= Service.AvailabilitySignal.Unavailable then
                    v2 = not MicManager_2:HasConsumer("voice_chat")
                end
            end
        end

        if v2 then
            u263.availability:unavailable()
            return
        end
    end

    if MicManager and 0 < (MicManager:GetConsumerCount()) then
        u263.availability:pinned()
        return
    end

    if not default.voiceUIVisible then
        u263.availability:unavailable()
    end
end

local function updateMicIndicatorReady() -- Line: 347; upvalues: default (val), u349 (ref), Service (val)
    local MicManager = default:GetMicManager()

    if MicManager then
        local v1 = false

        if 0 < (MicManager:GetConsumerCount()) then
            local MicManager_2 = default:GetMicManager()
            local v2 = false

            if u349 ~= nil then
                v2 = false

                if MicManager_2 ~= nil then
                    v2 = false

                    if (u349.availability:get()) ~= Service.AvailabilitySignal.Unavailable then
                        v2 = not MicManager_2:HasConsumer("voice_chat")
                    end
                end
            end

            v1 = not v2
        end

        MicManager:SetMicIndicatorReady(v1)
    end
end

local function updateVoiceState(a1, a2)
    -- Line: 354
    -- upvalues: FFlagProactiveVoiceRestrictionsUFR (val), default (val), u263 (ref), handleRestrictedActivation (val)
    -- upvalues: FFlagReactiveVoiceRestrictionsUFR (val), u94 (val), applyVoiceUIVisibility (val)
    -- upvalues: FFlagMicIndicatorRequiresVoiceDevice (val), u100 (val), updateMicAvailabilityFromConsumers (val)
    -- upvalues: u198 (val), u199 (val), u191 (val)
    if FFlagProactiveVoiceRestrictionsUFR then
        local v1

        if default:GetVoiceRestrictionState(false) ~= "normal" then
            u263.activated = handleRestrictedActivation

            if not FFlagReactiveVoiceRestrictionsUFR then
                u263.availability:unavailable()
            else
                u263.availability:pinned()
            end

            v1 = true
        else
            v1 = false
        end

        if v1 then
            return
        end
    end

    if not (a2 ~= Enum.VoiceChatState.Ended) then
        if not u100 then
            u263.availability:unavailable()
        else
            updateMicAvailabilityFromConsumers()
        end
    elseif u94 then
        applyVoiceUIVisibility()
    elseif not FFlagMicIndicatorRequiresVoiceDevice or default:HasLocalVoiceDevice() then
        u263.availability:pinned()
    else
        local MicManager = default:GetMicManager()

        if not (if not u100 then
            false
        else
            if MicManager then
                (if not MicManager:HasConsumer("voice_chat") then 0 else 1) < MicManager:GetConsumerCount()
            else
                false) then
            u263.availability:unavailable()
        else
            u263.availability:pinned()
        end
    end

    local v2 = a2 == Enum.VoiceChatState.Failed
    local v3 = true

    if a2 ~= Enum.VoiceChatState.Joining then
        v3 = a2 == Enum.VoiceChatState.JoiningRetry
    end

    if v2 then
        u263.activated = u198
        return
    end

    if v3 then
        u263.activated = u199
        return
    end

    u263.activated = u191
end

if isVoiceChatSupported() then
    if FFlagProactiveVoiceRestrictionsUFR then
        script.Destroying:Once((observeMicPresentation()))
    end

    ;((default:asyncInit()):andThen(function()
        -- Line: 395
        -- upvalues: default (val), updateVoiceState (val), FFlagMicIndicatorRequiresVoiceDevice (val), u94 (val)
        -- upvalues: applyVoiceUIVisibility (val), FFlagProactiveVoiceRestrictionsUFR (val), u263 (ref)
        -- upvalues: handleRestrictedActivation (val), FFlagReactiveVoiceRestrictionsUFR (val), u100 (val)
        local u3 = default:getService()

        if u3 then
            u3.StateChanged:Connect(updateVoiceState)
            default:SetupParticipantListeners()

            if FFlagMicIndicatorRequiresVoiceDevice then
                default:SubscribeToLocalAudioDeviceChanges(function()
                    -- Line: 401
                    -- upvalues: updateVoiceState (upval), u3 (val)
                    updateVoiceState(nil, u3.VoiceChatState)
                end)
            end

            if u94 then
                default.showVoiceUI.Event:Connect(applyVoiceUIVisibility)
                default.hideVoiceUI.Event:Connect(applyVoiceUIVisibility)
                applyVoiceUIVisibility()

                return
            end

            if FFlagProactiveVoiceRestrictionsUFR then
                local v1

                if default:GetVoiceRestrictionState(false) ~= "normal" then
                    u263.activated = handleRestrictedActivation

                    if not FFlagReactiveVoiceRestrictionsUFR then
                        u263.availability:unavailable()
                    else
                        u263.availability:pinned()
                    end

                    v1 = true
                else
                    v1 = false
                end

                if v1 then
                    return
                end
            end

            if FFlagMicIndicatorRequiresVoiceDevice then
                if not default:HasLocalVoiceDevice() then
                    local MicManager = default:GetMicManager()

                    if not (if not u100 then
                        false
                    else
                        if MicManager then
                            (if not MicManager:HasConsumer("voice_chat") then 0 else 1)
                                < MicManager:GetConsumerCount()
                        else
                            false) then
                        u263.availability:unavailable()
                        return
                    end
                end

                u263.availability:pinned()

                return
            end

            u263.availability:pinned()
        end
    end)):catch(function() -- Line: 420
    end)
end

if u100 then
    local MicManager = default:GetMicManager()

    if MicManager and MicManager.hasConsumersChanged then
        MicManager.hasConsumersChanged.Event:Connect(function()
            -- Line: 426
            -- upvalues: updateMicAvailabilityFromConsumers (val), FFlagHideMicWhileJoinVoiceShown (val), default (val)
            -- upvalues: u349 (ref), Service (val), MicManager (val)
            updateMicAvailabilityFromConsumers()

            if not FFlagHideMicWhileJoinVoiceShown then
                MicManager:SetMicIndicatorReady(0 < (MicManager:GetConsumerCount()))
                return
            end

            local MicManager_2 = default:GetMicManager()

            if not MicManager_2 then
                return
            end

            local v1 = false

            if 0 < (MicManager_2:GetConsumerCount()) then
                local MicManager_3 = default:GetMicManager()
                local v2 = false

                if u349 ~= nil then
                    v2 = false

                    if MicManager_3 ~= nil then
                        v2 = false

                        if (u349.availability:get()) ~= Service.AvailabilitySignal.Unavailable then
                            v2 = not MicManager_3:HasConsumer("voice_chat")
                        end
                    end
                end

                v1 = not v2
            end

            MicManager_2:SetMicIndicatorReady(v1)
        end)

        if FFlagHideMicWhileJoinVoiceShown then
            local JoinVoice = require(Chrome.Integrations.JoinVoice)
            u349 = JoinVoice

            JoinVoice.availability:connect(function()
                -- Line: 437
                -- upvalues: updateMicAvailabilityFromConsumers (val), default (val), u349 (ref), Service (val)
                updateMicAvailabilityFromConsumers()

                local MicManager = default:GetMicManager()

                if MicManager then
                    local v1 = false

                    if 0 < (MicManager:GetConsumerCount()) then
                        local MicManager_2 = default:GetMicManager()
                        local v2 = false

                        if u349 ~= nil then
                            v2 = false

                            if MicManager_2 ~= nil then
                                v2 = false

                                if (u349.availability:get()) ~= Service.AvailabilitySignal.Unavailable then
                                    v2 = not MicManager_2:HasConsumer("voice_chat")
                                end
                            end
                        end

                        v1 = not v2
                    end

                    MicManager:SetMicIndicatorReady(v1)
                end
            end)
        end

        updateMicAvailabilityFromConsumers()

        if not FFlagHideMicWhileJoinVoiceShown then
            MicManager:SetMicIndicatorReady(0 < (MicManager:GetConsumerCount()))
        else
            local MicManager_2 = default:GetMicManager()

            if MicManager_2 then
                local v2 = false

                if 0 < (MicManager_2:GetConsumerCount()) then
                    local MicManager_3 = default:GetMicManager()
                    local v3 = false

                    if u349 ~= nil then
                        v3 = false

                        if MicManager_3 ~= nil then
                            v3 = false

                            if (u349.availability:get()) ~= Service.AvailabilitySignal.Unavailable then
                                v3 = not MicManager_3:HasConsumer("voice_chat")
                            end
                        end
                    end

                    v2 = not v3
                end

                MicManager_2:SetMicIndicatorReady(v2)
            end
        end
    end
end

return u263