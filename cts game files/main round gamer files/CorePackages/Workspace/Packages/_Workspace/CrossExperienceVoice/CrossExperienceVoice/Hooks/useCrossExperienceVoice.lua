-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperienceVoice.CrossExperienceVoice.Hooks.useCrossExperienceVoice
-- Decompile time: 17.13 ms

local CrossExperienceVoice = script:FindFirstAncestor("CrossExperienceVoice")
local dependencies = require(CrossExperienceVoice.dependencies)
local Players = game:GetService("Players")
local ExperienceService = dependencies.ExperienceService.ExperienceService
local CrossExperience = dependencies.CrossExperience
local React = dependencies.React
local RoactUtils = dependencies.RoactUtils
local useStore = RoactUtils.Hooks.RoactRodux.useStore
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local SharedFlags = dependencies.SharedFlags
local getFFlagEnableCrossExpVoiceMemoryCheck = SharedFlags.getFFlagEnableCrossExpVoiceMemoryCheck
local FIntPartyVoiceJoinRequestPulseCheckTimeout = SharedFlags.FIntPartyVoiceJoinRequestPulseCheckTimeout
local EngineFeature = game:GetEngineFeature("CevReadinessSync")
local VoiceStatusChanged = CrossExperience.Actions.VoiceStatusChanged
local useEffect = React.useEffect
local Logger = require(CrossExperienceVoice.Logger)
local default = require(CrossExperienceVoice.CrossExperienceVoiceManager).default
local default_2 = require(CrossExperienceVoice.CrossExperienceVoiceAnalytics).default
local Flags = require(CrossExperienceVoice.Flags)
local FFlagFireErrorRCCTimeoutSignal = Flags.FFlagFireErrorRCCTimeoutSignal
local FFlagEnableCEVForceInitialize = Flags.FFlagEnableCEVForceInitialize

local function v1() -- Line: 31; upvalues: CrossExperience (val)
    if game.PlaceId == 0 then
        return CrossExperience.Constants.EXPERIENCE_TYPE_LUAAPP
    end

    return CrossExperience.Constants.EXPERIENCE_TYPE_UGC
end

return function(a1)
    -- Line: 42
    -- upvalues: useStore (val), useDispatch (val), React (val), CrossExperience (val), Logger (val), default (val)
    -- upvalues: VoiceStatusChanged (val), default_2 (val), Players (val)
    -- upvalues: FIntPartyVoiceJoinRequestPulseCheckTimeout (val), FFlagFireErrorRCCTimeoutSignal (val)
    -- upvalues: getFFlagEnableCrossExpVoiceMemoryCheck (val), EngineFeature (val), ExperienceService (val)
    -- upvalues: FFlagEnableCEVForceInitialize (val), useEffect (val)
    -- types: a1: table?
    local u2 = useStore()
    local u4 = useDispatch()
    local u8 = React.useRef(nil)
    local u12 = React.useRef(nil)
    local u16 = React.useRef(nil)
    local u20 = React.useRef(nil)
    local u24 = React.useRef(nil)
    local u28 = React.useRef(nil)
    local u32 = React.useRef(nil)
    local u36 = React.useRef(nil)
    local u40 = React.useRef(nil)
    local u45 = React.useMemo(
        function() -- Line: 55; upvalues: CrossExperience (upval)
            return CrossExperience.EventManager.new(if game.PlaceId ~= 0 then CrossExperience.Constants.EXPERIENCE_TYPE_UGC else CrossExperience.Constants.EXPERIENCE_TYPE_LUAAPP, true)
        end,
        {}
    )
    local u49 = React.useRef(false)

    local function v1() -- Line: 61; upvalues: u49 (val), u45 (val), u2 (val), Logger (upval)
        if u49.current then
            return
        end

        u49.current = true
        u45:subscribe(u2, Logger)
    end

    local function v2() -- Line: 71; upvalues: u49 (val), u45 (val), u2 (val), Logger (upval)
        if not u49.current then
            return
        end

        u49.current = false
        u45:unsubscribe(u2, Logger)
    end

    local function u52()
        -- Line: 80
        -- upvalues: u49 (val), u45 (val), u2 (val), Logger (upval), u12 (val), u16 (val), u20 (val), u32 (val)
        -- upvalues: u36 (val), u40 (val), u8 (val)
        if u49.current then
            u49.current = false
            u45:unsubscribe(u2, Logger)
        end

        if u12.current then
            u12.current:Disconnect()

            u12.current = nil
        end

        if u16.current then
            u16.current:Disconnect()

            u16.current = nil
        end

        if u20.current then
            u20.current:Disconnect()

            u20.current = nil
        end

        if u32.current then
            u32.current:Disconnect()

            u32.current = nil
        end

        if u36.current then
            u36.current:Disconnect()

            u36.current = nil
        end

        if u40.current then
            u40.current:Disconnect()

            u40.current = nil
        end

        if u8.current then
            u8.current:Disconnect()

            u8.current = nil
        end
    end

    local function u53()
        -- Line: 112
        -- upvalues: u32 (val), default (upval), u4 (val), VoiceStatusChanged (upval), CrossExperience (upval)
        -- upvalues: default_2 (upval), Players (upval), FIntPartyVoiceJoinRequestPulseCheckTimeout (upval), u8 (val)
        -- upvalues: u2 (val), FFlagFireErrorRCCTimeoutSignal (upval), u45 (val), a1 (val), u36 (val)
        -- upvalues: getFFlagEnableCrossExpVoiceMemoryCheck (upval), u40 (val), u12 (val), u49 (val), Logger (upval)
        -- upvalues: EngineFeature (upval), u16 (val), u20 (val), ExperienceService (upval), u24 (val), u28 (val)
        -- upvalues: FFlagEnableCEVForceInitialize (upval)
        u32.current = default.JoinRequested.Event:Connect(function()
            -- Line: 113
            -- upvalues: u4 (upval), VoiceStatusChanged (upval), CrossExperience (upval), default_2 (upval)
            -- upvalues: Players (upval)
            u4(
                VoiceStatusChanged({status = CrossExperience.Constants.VOICE_STATUS.RCC_CONNECTING})
            )

            default_2:logPartyVoiceStatusChanged({
                status = CrossExperience.Constants.VOICE_STATUS.RCC_CONNECTING,
                userId = if not Players.LocalPlayer then "" else tostring(Players.LocalPlayer.UserId),
            })
        end)

        if FIntPartyVoiceJoinRequestPulseCheckTimeout > 0 then
            u8.current = default.JoinRequestPulseCheck.Event:Connect(function()
                -- Line: 128
                -- upvalues: u2 (upval), CrossExperience (upval), FFlagFireErrorRCCTimeoutSignal (upval), u45 (upval)
                -- upvalues: Players (upval), u4 (upval), VoiceStatusChanged (upval), a1 (upval), default (upval)
                local v1 = u2:getState()

                if v1
                    and v1.Squad
                    and v1.Squad.CrossExperienceVoice
                    and v1.Squad.CrossExperienceVoice.Experience.voiceStatus
                        == CrossExperience.Constants.VOICE_STATUS.RCC_CONNECTING then
                    if FFlagFireErrorRCCTimeoutSignal then
                        u45:notify(
                            CrossExperience.Constants.EVENTS.PARTY_VOICE_STATUS_CHANGED,
                            {
                                status = CrossExperience.Constants.VOICE_STATUS.ERROR_RCC_TIMEOUT,
                                userId = if not Players.LocalPlayer then
                                    ""
                                else
                                    tostring(Players.LocalPlayer.UserId),
                            }
                        )
                        return
                    end

                    u4(
                        VoiceStatusChanged({
                            status = CrossExperience.Constants.VOICE_STATUS.ERROR_RCC_TIMEOUT,
                        })
                    )

                    if a1 and a1.handleRCCConnectionTimeout then
                        default:logPartyVoiceTimeout()
                        default:leave()
                    end
                end
            end)
        end

        u36.current = default.JoinRequestSubmitted.Event:Connect(function(a1)
            -- Line: 157
            -- upvalues: u4 (upval), VoiceStatusChanged (upval), CrossExperience (upval), default_2 (upval)
            -- upvalues: Players (upval)
            -- types: a1: boolean
            if not a1 then
                u4(
                    VoiceStatusChanged({
                        status = CrossExperience.Constants.VOICE_STATUS.ERROR_START_BACKGROUND_DM,
                    })
                )

                default_2:logPartyVoiceStatusChanged({
                    status = CrossExperience.Constants.VOICE_STATUS.ERROR_START_BACKGROUND_DM,
                    userId = if not Players.LocalPlayer then
                        ""
                    else
                        tostring(Players.LocalPlayer.UserId),
                })
            end
        end)

        if getFFlagEnableCrossExpVoiceMemoryCheck() then
            u40.current = default.JoinFeasibilityCheckPerformed.Event:Connect(function(a1)
                -- Line: 174
                -- upvalues: u4 (upval), VoiceStatusChanged (upval), CrossExperience (upval), default_2 (upval)
                -- upvalues: Players (upval)
                -- types: a1: boolean
                if not a1 then
                    u4(
                        VoiceStatusChanged({
                            status = CrossExperience.Constants.VOICE_STATUS.ERROR_JOIN_FEASIBILITY_CHECK_FAILED,
                        })
                    )

                    default_2:logPartyVoiceStatusChanged({
                        status = CrossExperience.Constants.VOICE_STATUS.ERROR_JOIN_FEASIBILITY_CHECK_FAILED,
                        userId = if not Players.LocalPlayer then
                            ""
                        else
                            tostring(Players.LocalPlayer.UserId),
                    })
                end
            end)
        end

        u12.current = default.ExperienceJoined.Event:Connect(function()
            -- Line: 190
            -- upvalues: u49 (upval), u45 (upval), u2 (upval), Logger (upval), EngineFeature (upval), default (upval)
            if not u49.current then
                u49.current = true
                u45:subscribe(u2, Logger)
            end

            if EngineFeature then
                default:signalCevReadinessSync()
            end
        end)
        u16.current = default.ExperienceJoinFailed.Event:Connect(function()
            -- Line: 198
            -- upvalues: u49 (upval), u45 (upval), u2 (upval), Logger (upval)
            if not u49.current then
                return
            end

            u49.current = false
            u45:unsubscribe(u2, Logger)
        end)
        u20.current = default.ExperienceLeft.Event:Connect(function()
            -- Line: 202
            -- upvalues: u49 (upval), u45 (upval), u2 (upval), Logger (upval)
            if not u49.current then
                return
            end

            u49.current = false
            u45:unsubscribe(u2, Logger)
        end)

        if ExperienceService then
            u24.current = ExperienceService:RegisterForExperienceJoin(function()
                -- Line: 208
                -- upvalues: u49 (upval), u45 (upval), u2 (upval), Logger (upval)
                if game.PlaceId == 0 then
                    if not u49.current then
                        return
                    end

                    u49.current = false
                    u45:unsubscribe(u2, Logger)
                end
            end)
            u28.current = ExperienceService:RegisterForExperienceLeave(function()
                -- Line: 214
                -- upvalues: u45 (upval), u2 (upval), Logger (upval)
                if game.PlaceId == 0 then
                    u45:restoreStateFromBackground(u2, Logger)
                end
            end)
        end

        if FFlagEnableCEVForceInitialize and a1 and a1.forceInitializeStoreOnMount then
            if u49.current then
                return
            end

            u49.current = true
            u45:subscribe(u2, Logger)
        end
    end

    useEffect(
        function() -- Line: 229; upvalues: u53 (val), u52 (val)
            u53()
            return function() -- Line: 231; upvalues: u52 (upval)
                u52()
            end
        end,
        {}
    )

    return nil
end