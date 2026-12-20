-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperience.CrossExperience.Utils.VoiceStatus
-- Decompile time: 2.38 ms

local CrossExperience = script:FindFirstAncestor("CrossExperience")
local Constants = require(CrossExperience.Constants)

require(CrossExperience.Types)

local VOICE_STATUS = Constants.VOICE_STATUS
local u12 = {
    [VOICE_STATUS.ERROR_VOICE_INIT] = true,
    [VOICE_STATUS.ERROR_VOICE_SETUP] = true,
    [VOICE_STATUS.ERROR_VOICE_JOIN] = true,
    [VOICE_STATUS.ERROR_VOICE_MIC_REJECTED] = true,
    [VOICE_STATUS.ERROR_VOICE_MODERATED] = true,
    [VOICE_STATUS.ERROR_VOICE_FAILED] = true,
}
local u25 = {
    [VOICE_STATUS.ERROR_START_BACKGROUND_DM] = true,
    [VOICE_STATUS.ERROR_RCC_CONNECTING] = true,
    [VOICE_STATUS.ERROR_VOICE_DISCONNECTED] = true,
    [VOICE_STATUS.ERROR_RCC_TIMEOUT] = true,
    [VOICE_STATUS.ERROR_BACKGROUND_DM_LOAD_LOCALPLAYER_TIMEOUT] = true,
}
u12[VOICE_STATUS.ERROR_VOICE_MIC_REJECTED] = nil

function isVoiceRetriableErrorByGameJoin(a1) -- Line: 29; upvalues: u25 (val)
    if a1 == nil then
        return false
    end

    return u25[a1] == true
end

function isMicPermissionsError(a1) -- Line: 36; upvalues: VOICE_STATUS (val)
    if a1 == nil then
        return false
    end

    return a1 == VOICE_STATUS.ERROR_VOICE_MIC_REJECTED
end

function isVoiceRetriableErrorByVoiceJoin(a1) -- Line: 43; upvalues: u12 (val)
    if a1 == nil then
        return false
    end

    return u12[a1] == true
end

function isVoiceRetriableError(a1) -- Line: 51
    return isVoiceRetriableErrorByGameJoin(a1) or isVoiceRetriableErrorByVoiceJoin(a1)
end

return {
    isVoiceRetriableError = isVoiceRetriableError,
    isVoiceRetriableErrorByGameJoin = isVoiceRetriableErrorByGameJoin,
    isVoiceRetriableErrorByVoiceJoin = isVoiceRetriableErrorByVoiceJoin,
    isMicPermissionsError = isMicPermissionsError,
}