-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.JoinVoiceBinder
-- Decompile time: 9.59 ms

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local React = require(CorePackages.Packages.React)
local Signals = require(CorePackages.Packages.Signals)
local default = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default
local CrossExperienceVoice = require(CorePackages.Workspace.Packages.CrossExperienceVoice)
local CrossExperience = require(CorePackages.Workspace.Packages.CrossExperience)
local Service = if not require(CorePackages.Workspace.Packages.Chrome).Enabled() then
    nil
else
    require(Chrome.ChromeShared.Service)
local isVoiceFocused = CrossExperience.Utils.isVoiceFocused
local useIsVoiceFocused = CrossExperienceVoice.Hooks.useIsVoiceFocused
local useIsVoiceConnecting = CrossExperienceVoice.Hooks.useIsVoiceConnecting
local Constants = require(RobloxGui.Modules.VoiceChat.Constants)
local VOICE_JOIN_PROGRESS = Constants.VOICE_JOIN_PROGRESS
local PromptType = require(RobloxGui.Modules.VoiceChatPrompt.PromptType)
local GetFFlagIntegratePhoneUpsellJoinVoice = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagIntegratePhoneUpsellJoinVoice
local FFlagVoiceRewarmTelemetry = require(CorePackages.Workspace.Packages.SharedFlags).FFlagVoiceRewarmTelemetry
local FFlagAgeCheckJoinIntentUnmutes = require(CorePackages.Workspace.Packages.SharedFlags).FFlagAgeCheckJoinIntentUnmutes
local FFlagProactiveVoiceRestrictionsUFR = require(CorePackages.Workspace.Packages.SharedFlags).FFlagProactiveVoiceRestrictionsUFR
local FFlagVoiceRewarmGrafanaMetrics = require(RobloxGui.Modules.VoiceChat.Flags.FFlagVoiceRewarmGrafanaMetrics)

local function v1(a1) -- Line: 33
    local u1 = false
    return function(...) -- Line: 35; upvalues: u1 (ref), a1 (val)
        if u1 then
            return nil
        end

        u1 = true

        return a1(...)
    end
end

local function u108() -- Line: 45; upvalues: default (val), FFlagVoiceRewarmTelemetry (val)
    default:reportJoinVoiceUpsellEvent("Shown", if not FFlagVoiceRewarmTelemetry then nil else default.joinVoiceButtonContext)
end

local u110 = false

local function u111(...) -- Line: 35; upvalues: u110 (ref), u108 (val)
    if u110 then
        return nil
    end

    u110 = true

    return u108(...)
end

return function()
    -- Line: 52
    -- upvalues: useIsVoiceFocused (val), useIsVoiceConnecting (val), React (val), Service (val)
    -- upvalues: FFlagProactiveVoiceRestrictionsUFR (val), default (val), u111 (val)
    -- upvalues: FFlagVoiceRewarmGrafanaMetrics (val), GetFFlagIntegratePhoneUpsellJoinVoice (val), isVoiceFocused (val)
    -- upvalues: VOICE_JOIN_PROGRESS (val), Constants (val), PromptType (val), Signals (val)
    -- upvalues: FFlagAgeCheckJoinIntentUnmutes (val)
    local u1 = useIsVoiceFocused()
    local u3 = useIsVoiceConnecting()
    local v1 = {u3, u1}
    local u10 = React.useMemo(
        function() -- Line: 55; upvalues: u1 (val), u3 (val)
            return u1 or u3
        end,
        v1
    )
    local u15 = React.useMemo(
        function() -- Line: 59; upvalues: Service (upval)
            if Service then
                return Service:integrations().join_voice
            end

            return nil
        end,
        {}
    )
    local u20 = React.useCallback(
        function(a1)
            -- Line: 66
            -- upvalues: u15 (val), Service (upval), FFlagProactiveVoiceRestrictionsUFR (upval), default (upval)
            -- upvalues: u1 (val), u111 (upval), FFlagVoiceRewarmGrafanaMetrics (upval)
            -- types: a1: number
            if u15 and Service then
                if FFlagProactiveVoiceRestrictionsUFR and default:GetVoiceRestrictionState(false) ~= "normal" then
                    u15.availability:unavailable()
                    return
                end

                if not u1 then
                    if a1 == Service.AvailabilitySignal.Available then
                        u111()

                        if FFlagVoiceRewarmGrafanaMetrics then
                            default:reportVoiceRewarmShown()
                        end

                        u15.availability:available()

                        return
                    end

                    if a1 == Service.AvailabilitySignal.Unavailable then
                        u15.availability:unavailable()
                    end
                end
            end
        end,
        {}
    )
    local v2 = {u15, u10}
    local u27 = React.useCallback(
        function()
            -- Line: 92
            -- upvalues: Service (upval), GetFFlagIntegratePhoneUpsellJoinVoice (upval), default (upval), u10 (val)
            -- upvalues: isVoiceFocused (upval), u20 (val)
            if not Service then
                return
            end

            if GetFFlagIntegratePhoneUpsellJoinVoice() then
                task.spawn(function()
                    -- Line: 98
                    -- upvalues: default (upval), u10 (upval), isVoiceFocused (upval), u20 (upval), Service (upval)
                    if default:ShouldShowJoinVoice() and not u10 and not isVoiceFocused() then
                        u20(Service.AvailabilitySignal.Available)
                    end
                end)
                return
            end

            if default:ShouldShowJoinVoice() and not u10 and not isVoiceFocused() then
                u20(Service.AvailabilitySignal.Available)
            end
        end,
        v2
    )
    local v3 = {u15, u10}
    local u34 = React.useCallback(
        function(a1)
            -- Line: 114
            -- upvalues: u15 (val), FFlagProactiveVoiceRestrictionsUFR (upval), default (upval), u10 (val)
            -- upvalues: isVoiceFocused (upval), VOICE_JOIN_PROGRESS (upval), u27 (val), Constants (upval)
            -- upvalues: PromptType (upval)
            if not u15 then
                return
            end

            if FFlagProactiveVoiceRestrictionsUFR and default:GetVoiceRestrictionState(false) ~= "normal" then
                u15.availability:unavailable()
                return
            end

            if not u10 and not isVoiceFocused() then
                if a1 == VOICE_JOIN_PROGRESS.Idle then
                    u27()
                    return
                end

                if a1 == VOICE_JOIN_PROGRESS.Joined then
                    u15.availability:unavailable()

                    if default.inExpUpsellEntrypoint == Constants.IN_EXP_UPSELL_ENTRYPOINTS.JOIN_VOICE then
                        default:ToggleMic()
                        default:showPrompt(PromptType.VoiceConsentAcceptedToast)
                    end
                end

                return
            end

            u15.availability:unavailable()
        end,
        v3
    )
    local v4 = {u15}
    local u40 = React.useCallback(
        function() -- Line: 141; upvalues: u15 (val)
            u15.availability:unavailable()
        end,
        v4
    )
    local u45 = React.useCallback(
        function()
            -- Line: 145
            -- upvalues: FFlagProactiveVoiceRestrictionsUFR (upval), u15 (val), Signals (upval), default (upval)
            -- upvalues: u34 (val), u40 (val), FFlagAgeCheckJoinIntentUnmutes (upval)
            local u8 = nil

            if FFlagProactiveVoiceRestrictionsUFR and u15 then
                u8 = Signals.createEffect(function(a1) -- Line: 149; upvalues: default (upval), u15 (upval)
                    if default:GetVoiceRestrictionState(a1) ~= "normal" then
                        u15.availability:unavailable()
                    end
                end)
            end

            local u15_2 = default.VoiceJoinProgressChanged.Event:Connect(u34)
            local u23 = default.showVoiceUI.Event:Connect(u40)
            local u33 = nil

            if FFlagAgeCheckJoinIntentUnmutes then
                u33 = default.ageCheckEndedWithoutVoice.Event:Connect(function() -- Line: 160; upvalues: u15 (upval)
                    u15.availability:unavailable()
                end)
            end

            return function() -- Line: 166; upvalues: u33 (ref), u8 (ref), u15_2 (val), u23 (ref)
                if u33 then
                    u33:Disconnect()
                end

                if u8 then
                    u8()
                end

                if u15_2 then
                    u15_2:Disconnect()
                end

                if u23 then
                    u23:Disconnect()
                end
            end
        end,
        {}
    )

    React.useEffect(
        function()
            -- Line: 182
            -- upvalues: u27 (val), FFlagProactiveVoiceRestrictionsUFR (upval), FFlagAgeCheckJoinIntentUnmutes (upval)
            -- upvalues: u45 (val)
            u27()

            if not FFlagProactiveVoiceRestrictionsUFR and not FFlagAgeCheckJoinIntentUnmutes then
                u45()
                return nil
            end

            return u45()
        end,
        {}
    )

    local v5 = {u10}
    React.useEffect(
        function() -- Line: 192; upvalues: u34 (val), default (upval)
            u34(default.VoiceJoinProgress)
        end,
        v5
    )

    return nil
end