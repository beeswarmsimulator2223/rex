-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Middleware.BuildChallengeWebViewUrl
-- Decompile time: 9.40 ms

require(script.Parent.ChallengeHeaders)

local GenericChallenges = script:FindFirstAncestor("GenericChallenges")
local constants = require(GenericChallenges.Utils.constants)
local ChallengeType = require(GenericChallenges.Types.ChallengeType)

require(GenericChallenges.Types.ChallengeParameters)

local TwoStepVerificationActionType = require(GenericChallenges.Types.TwoStepVerificationActionType)
local CaptchaActionType = require(GenericChallenges.Types.CaptchaActionType)
local Parent = GenericChallenges.Parent
local Base64 = require(Parent.AuthCommon).Utils.Base64
local NotificationService = game:GetService("NotificationService")
local UserInputService = game:GetService("UserInputService")
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local UrlBase = require(Parent.UrlBuilder).UrlBase
local Cryo = require(Parent.Cryo)

local function getUserDarkModeSettingQueryParam() -- Line: 23; upvalues: NotificationService (val)
    if string.lower(NotificationService.SelectedTheme) == "dark" then
        return "true"
    end

    return "false"
end

local function getUserAppTypeQueryParam() -- Line: 30; upvalues: UserInputService (val)
    local Platform = UserInputService:GetPlatform()
    local v1 = "unknown"

    if Platform == Enum.Platform.Android then
        return "android"
    end

    if Platform == Enum.Platform.IOS then
        return "ios"
    end

    if Platform == Enum.Platform.Windows then
        return "windows"
    end

    if Platform == Enum.Platform.OSX then
        return "osx"
    end

    if Platform == Enum.Platform.UWP then
        return "uwp"
    end

    if Platform == Enum.Platform.XBoxOne then
        v1 = "xbox"
    end

    return v1
end

local function getChallengeTypeQueryParameters(a1, a2)
    -- Line: 49
    -- upvalues: ChallengeType (val), CaptchaActionType (val), TwoStepVerificationActionType (val)
    if a1 == ChallengeType.Captcha then
        assert(a2.actionType ~= nil, "actionType must be provided to render captcha")
        assert(a2.dataExchangeBlob ~= nil, "dataExchangeBlob must be provided to render captcha")
        assert(a2.captchaId ~= nil, "captchaId must be provided to render captcha")

        return {
            ["action-type"] = CaptchaActionType.toRawValue(a2.actionType),
            ["data-exchange-blob"] = a2.dataExchangeBlob,
            ["captcha-id"] = a2.captchaId,
        }
    end

    if a1 == ChallengeType.TwoStepVerification then
        assert(a2.challengeId ~= nil, "challengeId must be provided to render 2sv")
        assert(a2.userId ~= nil, "userId must be provided to render 2sv")
        assert(a2.actionType ~= nil, "actionType must be provided to render 2sv")
        assert(a2.allowRememberDevice ~= nil, "allowRememberDevice must be provided to render 2sv")

        local v1 = {
            ["challenge-id"] = a2.challengeId,
            ["user-id"] = a2.userId,
            ["action-type"] = TwoStepVerificationActionType.toRawValue(a2.actionType),
            ["allow-remember-device"] = if not a2.allowRememberDevice then "false" else "true",
            ["client-supports-2sv-recovery"] = if not a2.clientSupports2svRecovery then "false" else "true",
        }

        if a2.recoverySessionId ~= nil and 0 < (string.len(a2.recoverySessionId)) then
            v1["recovery-session-id"] = a2.recoverySessionId
        end

        return v1
    end

    if a1 == ChallengeType.SecurityQuestions then
        assert(a2.sessionId ~= nil, "sessionId must be provided to render security questions")
        assert(a2.userId ~= nil, "userId must be provided to render security questions")

        return {["user-id"] = a2.userId, ["session-id"] = a2.sessionId}
    end

    if a1 == ChallengeType.Reauthentication or a1 ~= ChallengeType.Generic then
        return {}
    end

    assert(a2.genericChallengeId ~= nil, "genericChallengeId must be provided to render challenge")
    assert(a2.genericChallengeType ~= nil, "genericChallengeType must be provided to render challenge")
    assert(a2.genericChallengeMetadata ~= nil, "genericChallengeMetadata must be provided to render challenge")

    return {
        ["generic-challenge-id"] = a2.genericChallengeId,
        ["generic-challenge-type"] = a2.genericChallengeType,
        ["challenge-metadata-json"] = a2.genericChallengeMetadata,
    }
end

return function(a1, a2, a3)
    -- Line: 109
    -- upvalues: ChallengeType (val), constants (val), getUserAppTypeQueryParam (val), NotificationService (val)
    -- upvalues: getChallengeTypeQueryParameters (val), Base64 (val), UrlBuilder (val), UrlBase (val), Cryo (val)
    local v1

    if a1 ~= nil then
        assert(a3 == nil, "challenge parameters cannot be specified for generic challenge rendering")
        assert(0 < (string.len(a1.challengeId)), "challenge id does not exist")
        assert(a1.challengeType.typed ~= nil, "challenge is of an unknown type")
    end

    local Generic = ChallengeType.Generic

    if a2 ~= nil then
        assert(ChallengeType.toRawValue(a2) ~= nil, "challenge type is not valid")

        Generic = a2
    end

    local v2 = {}
    v2[constants.appTypeQueryParam] = (getUserAppTypeQueryParam())
    v2[constants.challengeTypeQueryParam] = (ChallengeType.toRawValue(Generic))
    local darkModeQueryParam = constants.darkModeQueryParam
    v2[darkModeQueryParam] = if not (string.lower(NotificationService.SelectedTheme) == "dark") then
        "false"
    else
        "true"

    if a3 == nil then
        assert(a1 ~= nil, "challenge headers must be defined for generic challenge rendering")

        local v3 = {}
        v3[constants.genericChallengeIdQueryParam] = a1.challengeId
        v3[constants.genericChallengeTypeQueryParam] = a1.challengeType.raw
        v3[constants.challengeMetadataJsonQueryParam] = (Base64.EncodeUrl(a1.challengeMetadata.decoded))
        v1 = v3
    else
        v1 = getChallengeTypeQueryParameters(Generic, a3)
    end

    return UrlBuilder.new({
        path = "challenge/cdn/hybrid",
        base = UrlBase.WWW,
        query = Cryo.Dictionary.join(v2, v1),
    })()
end