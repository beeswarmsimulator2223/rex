-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Hooks.useCrossExperienceVoiceConnector
-- Decompile time: 38.34 ms

local Players = game:GetService("Players")
local ThirdPartyUserService = game:GetService("ThirdPartyUserService")
local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local useCurrentSquadMember = require(script.Parent.useCurrentSquadMember)
local useIsLocalPlayerPartyVoiceEligible = require(script.Parent.useIsLocalPlayerPartyVoiceEligible)
local useIsCurrentSquadPartyVoiceEligible = require(script.Parent.useIsCurrentSquadPartyVoiceEligible)
local SquadExternalContractContext = require(SquadsCore.Components.SquadExternalContractProvider.SquadExternalContractContext)
local SquadPromptType = require(SquadsCore.Enums.SquadPromptType)
local displayEuConsentPrompt = require(SquadsCore.Utils.displayEuConsentPrompt)
local getTableAppStorageKey = require(SquadsCore.Utils.appStorageAccess).getTableAppStorageKey
local useCurrentSquadId = require(SquadsCore.Hooks.useCurrentSquadId)
local CrossExperienceVoice = require(Parent.CrossExperienceVoice)
local LuauPolyfill = require(Parent.LuauPolyfill)
local React = require(Parent.React)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useStore = require(Parent.RoactUtils).Hooks.RoactRodux.useStore
local SharedFlags = require(Parent.SharedFlags)
local getFFlagEnableCrossExpVoiceMemoryCheck = SharedFlags.getFFlagEnableCrossExpVoiceMemoryCheck
local FFlagEnableVoiceEuConsentPrompt = SharedFlags.FFlagEnableVoiceEuConsentPrompt
local clearInterval = LuauPolyfill.clearInterval
local setInterval = LuauPolyfill.setInterval
local default = CrossExperienceVoice.CrossExperienceVoiceManager.default
local useIsBackgroundDMActive = CrossExperienceVoice.Hooks.useIsBackgroundDMActive
local useIsVoiceRetriableError = CrossExperienceVoice.Hooks.useIsVoiceRetriableError
local SQUAD_VOICE_EU_MODAL_CONSENT_GIVEN_KEY = require(SquadsCore.Common.Constants).SQUAD_VOICE_EU_MODAL_CONSENT_GIVEN_KEY
local SQUAD_VOICE_EU_MODAL_SEEN_KEY = require(SquadsCore.Common.Constants).SQUAD_VOICE_EU_MODAL_SEEN_KEY
local u102 = game:DefineFastFlag("EnableDisconnectPartyVoiceIfNeeded", false)
local u108 = game:DefineFastFlag("EnablePartyVoiceRestrictionStatus", false)
local u114 = game:DefineFastInt("PartyVoiceRestrictionStatusMaxAttempts", 10)

function useCrossExperienceVoiceConnector()
    -- Line: 43
    -- upvalues: Players (val), useCurrentSquadId (val), useCurrentSquadMember (val), useDispatch (val), React (val)
    -- upvalues: SquadExternalContractContext (val), useStore (val), useIsCurrentSquadPartyVoiceEligible (val)
    -- upvalues: useIsBackgroundDMActive (val), useIsLocalPlayerPartyVoiceEligible (val), useIsVoiceRetriableError (val)
    -- upvalues: u108 (val), ThirdPartyUserService (val), u102 (val), u114 (val), setInterval (val), clearInterval (val)
    -- upvalues: FFlagEnableVoiceEuConsentPrompt (val), getTableAppStorageKey (val)
    -- upvalues: SQUAD_VOICE_EU_MODAL_CONSENT_GIVEN_KEY (val), SQUAD_VOICE_EU_MODAL_SEEN_KEY (val)
    -- upvalues: displayEuConsentPrompt (val), default (val), SquadPromptType (val)
    -- upvalues: getFFlagEnableCrossExpVoiceMemoryCheck (val)
    local UserId, u120, v1

    if not Players or not Players.LocalPlayer then
        UserId = 0
    else
        UserId = Players.LocalPlayer.UserId

        if not UserId then
            UserId = 0
        end
    end

    local u9 = useCurrentSquadId() or ""
    local v2 = useCurrentSquadMember(UserId)
    local u15 = useDispatch()
    local u19 = React.useContext(SquadExternalContractContext)
    local u21 = useStore()
    local u25 = React.useRef(nil)
    local v3 = useIsCurrentSquadPartyVoiceEligible()
    local u29 = useIsBackgroundDMActive()
    local v4, v5 = useIsLocalPlayerPartyVoiceEligible()
    local v6 = v4
    v4 = useIsVoiceRetriableError()
    local u59 = nil
    local u60 = nil

    if u108 then
        local v7, v8 = React.useState(if not ThirdPartyUserService then Enum.ChatRestrictionStatus.NotRestricted else if not ThirdPartyUserService:IsChatRestrictionSupported() then Enum.ChatRestrictionStatus.NotRestricted else ThirdPartyUserService:GetVoiceChatRestrictionStatus())
        u59 = v7
        u60 = v8
    end

    local u64, u65 = React.useState(false)
    local u95 = u9

    if u95 then
        u95 = false

        if u9 ~= "" then
            u95 = v2

            if u95 then
                u95 = not u29

                if u95 then
                    u95 = v3

                    if u95 then
                        u95 = v6

                        if u95 then
                            u95 = not v4

                            if u95 then
                                u95 = if not u108 then
                                    true
                                else
                                    u59 == Enum.ChatRestrictionStatus.NotRestricted
                            end
                        end
                    end
                end
            end
        end
    end

    if not u102 then
        u120 = false
    elseif not u9 or u9 == "" or not v2 or v3 == false then
        u120 = u29
    elseif v5 then
        u120 = v4

        if u120 then
            u120 = u29
        end
    elseif not v6 then
        u120 = u29
    else
        u120 = v4

        if u120 then
            u120 = u29
        end
    end

    if u108 then
        v1 = {u59}
        React.useEffect(
            function()
                -- Line: 92
                -- upvalues: u59 (ref), ThirdPartyUserService (upval), u60 (ref), u114 (upval), setInterval (upval)
                -- upvalues: clearInterval (upval)
                if u59 ~= Enum.ChatRestrictionStatus.Unknown then
                    return
                end

                if ThirdPartyUserService and ThirdPartyUserService:IsChatRestrictionSupported() then
                    local u7 = 0
                    local u12 = setInterval(
                        function()
                            -- Line: 103
                            -- upvalues: u7 (ref), ThirdPartyUserService (upval), u60 (upval), u114 (upval)
                            u7 = u7 + 1
                            local VoiceChatRestrictionStatus = ThirdPartyUserService:GetVoiceChatRestrictionStatus()

                            if VoiceChatRestrictionStatus ~= Enum.ChatRestrictionStatus.NotRestricted
                                and VoiceChatRestrictionStatus ~= Enum.ChatRestrictionStatus.Restricted then
                                if u114 <= u7 then
                                    u60(Enum.ChatRestrictionStatus.Restricted)
                                end

                                return
                            end

                            u60(VoiceChatRestrictionStatus)
                        end,
                        4000
                    )
                    u7 = u7 + 1
                    local VoiceChatRestrictionStatus = ThirdPartyUserService:GetVoiceChatRestrictionStatus()

                    if VoiceChatRestrictionStatus == Enum.ChatRestrictionStatus.NotRestricted
                        or VoiceChatRestrictionStatus == Enum.ChatRestrictionStatus.Restricted then
                        u60(VoiceChatRestrictionStatus)
                    elseif u114 <= u7 then
                        u60(Enum.ChatRestrictionStatus.Restricted)
                    end

                    return function() -- Line: 120; upvalues: clearInterval (upval), u12 (val)
                        clearInterval(u12)
                    end
                end

                u60(Enum.ChatRestrictionStatus.NotRestricted)
            end,
            v1
        )
    end

    v1 = {UserId, u95}
    React.useEffect(
        function()
            -- Line: 127
            -- upvalues: FFlagEnableVoiceEuConsentPrompt (upval), u95 (val), getTableAppStorageKey (upval)
            -- upvalues: SQUAD_VOICE_EU_MODAL_CONSENT_GIVEN_KEY (upval), UserId (val), u65 (val)
            if FFlagEnableVoiceEuConsentPrompt
                and u95
                and getTableAppStorageKey(SQUAD_VOICE_EU_MODAL_CONSENT_GIVEN_KEY)[tostring(UserId)] then
                u65(true)
            end
        end,
        v1
    )

    local useEffect_3 = React.useEffect
    v1 = {UserId, displayEuConsentPrompt, u95, u19.setSquadPrompt}

    useEffect_3(
        function()
            -- Line: 138
            -- upvalues: FFlagEnableVoiceEuConsentPrompt (upval), u95 (val), UserId (val), getTableAppStorageKey (upval)
            -- upvalues: SQUAD_VOICE_EU_MODAL_SEEN_KEY (upval), SQUAD_VOICE_EU_MODAL_CONSENT_GIVEN_KEY (upval)
            -- upvalues: u15 (val), displayEuConsentPrompt (upval), u19 (val)
            if FFlagEnableVoiceEuConsentPrompt and u95 then
                local v1 = tostring(UserId)
                local v2 = getTableAppStorageKey(SQUAD_VOICE_EU_MODAL_SEEN_KEY)

                if not v2[v1] then
                    local v3 = getTableAppStorageKey(SQUAD_VOICE_EU_MODAL_CONSENT_GIVEN_KEY)
                    u15(displayEuConsentPrompt(u19.setSquadPrompt, v1, v2, v3))
                end
            end
        end,
        v1
    )

    React.useEffect(
        function() -- Line: 161; upvalues: FFlagEnableVoiceEuConsentPrompt (upval), default (upval), u65 (val)
            if not FFlagEnableVoiceEuConsentPrompt then
                return function() -- Line: 172
                end
            end

            local u7 = default.VoiceEuModalConsented.Event:Connect(function() -- Line: 164; upvalues: u65 (upval)
                u65(true)
            end)

            return function() -- Line: 168; upvalues: u7 (val)
                u7:Disconnect()
            end
        end,
        {}
    )

    v1 = {u29}
    React.useEffect(
        function() -- Line: 175; upvalues: u29 (val), default (upval)
            if u29 then
                default:setAsConnected()
                return
            end

            default:setAsDisconnected()
        end,
        v1
    )

    local u211 = React.useCallback(
        function(a1, a2, a3) -- Line: 183; upvalues: default (upval); types: a1: string, a2: boolean?, a3: boolean?
            default:join({partyId = a1, force = a2, shouldIgnoreMemoryWarning = a3})
        end,
        {}
    )
    local v9 = {u95, if not FFlagEnableVoiceEuConsentPrompt then nil else u64}

    React.useEffect(
        function()
            -- Line: 192
            -- upvalues: u95 (val), FFlagEnableVoiceEuConsentPrompt (upval), u64 (val), default (upval), u211 (val)
            -- upvalues: u9 (val), u19 (val), u21 (val), SquadPromptType (upval)
            if not u95 then
                return
            end

            if FFlagEnableVoiceEuConsentPrompt and not u64 then
                return
            end

            if default:performJoinFeasibilityCheck() then
                u211(u9)
                return
            end

            u19.setSquadPrompt(
                u21,
                {
                    hideCancelButton = false,
                    promptType = SquadPromptType.JoinWithLowMemory,
                    onConfirm = function() -- Line: 205
                    end,
                    onCancel = function() -- Line: 206; upvalues: u211 (upval), u9 (upval)
                        u211(u9, true, true)
                    end,
                }
            )
        end,
        v9
    )

    local u249 = React.useCallback(
        function() -- Line: 215; upvalues: default (upval)
            default:leave()
        end,
        {}
    )
    local v10 = {u120, u249}

    React.useEffect(
        function() -- Line: 219; upvalues: u102 (upval), u120 (val), u249 (val)
            if u102 and u120 then
                u249()
            end
        end,
        v10
    )

    React.useEffect(function()
        -- Line: 226
        -- upvalues: getFFlagEnableCrossExpVoiceMemoryCheck (upval), u25 (val), default (upval), u19 (val), u21 (val)
        -- upvalues: SquadPromptType (upval), u249 (val)
        if not getFFlagEnableCrossExpVoiceMemoryCheck() then
            return function() -- Line: 228
            end
        end

        local function v1() -- Line: 231; upvalues: u25 (upval)
            if u25.current then
                u25.current:Disconnect()

                u25.current = nil
            end
        end

        u25.current = default.MemoryLow.Event:Connect(function()
            -- Line: 238
            -- upvalues: u25 (upval), u19 (upval), u21 (upval), SquadPromptType (upval), u249 (upval)
            if u25.current then
                u25.current:Disconnect()

                u25.current = nil
            end

            u19.setSquadPrompt(
                u21,
                {
                    hideCancelButton = false,
                    promptType = SquadPromptType.DisconnectVoiceDueToLowMemory,
                    onConfirm = function() -- Line: 245; upvalues: u249 (upval)
                        u249()
                    end,
                }
            )
        end)

        return function() -- Line: 250; upvalues: u25 (upval)
            if u25.current then
                u25.current:Disconnect()

                u25.current = nil
            end
        end
    end)

    return u249
end

return useCrossExperienceVoiceConnector