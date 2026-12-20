-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperience.CrossExperience.Reducers.Experience
-- Decompile time: 6.11 ms

local CrossExperience = script:FindFirstAncestor("CrossExperience")
local dependencies = require(CrossExperience.dependencies)
local Rodux = dependencies.Rodux
local Cryo = dependencies.Cryo
local SharedFlags = dependencies.SharedFlags
local ExperienceJoined = require(CrossExperience.Actions).ExperienceJoined
local ExperienceLeft = require(CrossExperience.Actions).ExperienceLeft
local RestoreState = require(CrossExperience.Actions).RestoreState
local VoiceStatusChanged = require(CrossExperience.Actions).VoiceStatusChanged

require(CrossExperience.Types)

local Constants = require(CrossExperience.Constants)
local FStringTimeoutLoadingLocalPlayerInBackgroundDM = SharedFlags.FStringTimeoutLoadingLocalPlayerInBackgroundDM
local VOICE_STATUS = Constants.VOICE_STATUS
local u35 = {voiceStatus = VOICE_STATUS.DISCONNECTED}

local function isAllowedVoiceStatusTransition(a1, a2) -- Line: 29; upvalues: SharedFlags (val), VOICE_STATUS (val)
    if SharedFlags.GetFFlagFixPartyVoiceGetPermissions()
        and a1 == VOICE_STATUS.ERROR_VOICE_MIC_REJECTED then
        return a2 == VOICE_STATUS.VOICE_CONNECTING
    end

    return a1 ~= a2
end

return function(a1)
    -- Line: 43
    -- upvalues: Rodux (val), u35 (val), ExperienceJoined (val), Cryo (val), ExperienceLeft (val), Constants (val)
    -- upvalues: FStringTimeoutLoadingLocalPlayerInBackgroundDM (val), RestoreState (val), VoiceStatusChanged (val)
    -- upvalues: SharedFlags (val), VOICE_STATUS (val)
    local createReducer = Rodux.createReducer
    local v1 = {}

    v1[ExperienceJoined.name] = function(a1, a2) -- Line: 46; upvalues: Cryo (upval)
        local payload = a2.payload
        return Cryo.Dictionary.join(
            a1,
            {
                jobId = payload.jobId,
                gameId = payload.gameId,
                placeId = payload.placeId,
            }
        )
    end

    v1[ExperienceLeft.name] = function(a1)
        -- Line: 55
        -- upvalues: Constants (upval), FStringTimeoutLoadingLocalPlayerInBackgroundDM (upval)
        local voiceStatus = a1.voiceStatus
        local voiceStatus_2 = a1.voiceStatus

        if voiceStatus ~= Constants.VOICE_STATUS.ERROR_VOICE_DISCONNECTED
            and voiceStatus ~= Constants.VOICE_STATUS.ERROR_START_BACKGROUND_DM
            and voiceStatus ~= Constants.VOICE_STATUS.ERROR_RCC_CONNECTING
            and voiceStatus ~= Constants.VOICE_STATUS.ERROR_RCC_TIMEOUT then
            if FStringTimeoutLoadingLocalPlayerInBackgroundDM
                    == Constants.LOCAL_PLAYER_LOADING_TIMEOUT_ENUM.Disable
                or voiceStatus ~= Constants.VOICE_STATUS.ERROR_BACKGROUND_DM_LOAD_LOCALPLAYER_TIMEOUT then
                voiceStatus_2 = Constants.VOICE_STATUS.DISCONNECTED
            end
        end

        return {voiceStatus = voiceStatus_2}
    end

    v1[RestoreState.name] = function(a1, a2) -- Line: 84; upvalues: Cryo (upval)
        if a2.payload.Experience then
            return Cryo.Dictionary.join(
                {},
                a2.payload.Experience
            )
        end

        return a1
    end

    v1[VoiceStatusChanged.name] = function(a1, a2)
        -- Line: 91
        -- upvalues: SharedFlags (upval), VOICE_STATUS (upval), Cryo (upval)
        local voiceStatus = a1.voiceStatus
        local status = a2.payload.status

        if not (if not SharedFlags.GetFFlagFixPartyVoiceGetPermissions() then
            voiceStatus ~= status
        else
            if voiceStatus ~= VOICE_STATUS.ERROR_VOICE_MIC_REJECTED then
                voiceStatus ~= status
            else
                status == VOICE_STATUS.VOICE_CONNECTING) then
            return a1
        end

        local v1 = Cryo.Dictionary.join(
            a1,
            {voiceStatus = a2.payload.status}
        )

        if a2.payload.status == VOICE_STATUS.VOICE_CONNECTED then
            v1 = Cryo.Dictionary.join(
                v1,
                {
                    voiceChannelId = a2.payload.voiceChannelId,
                    voiceSessionId = a2.payload.voiceSessionId,
                }
            )
        end

        return v1
    end

    return createReducer(a1 or u35, v1)
end