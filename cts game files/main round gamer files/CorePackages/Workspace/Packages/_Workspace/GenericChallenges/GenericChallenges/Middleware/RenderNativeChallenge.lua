-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Middleware.RenderNativeChallenge
-- Decompile time: 4.07 ms

local GenericChallenges = script:FindFirstAncestor("GenericChallenges")
local GenericType = require(GenericChallenges.Types.GenericType)
local mountRoCaptchaChallenge = require(script.Parent.Challenges.RoCaptcha.mountRoCaptchaChallenge)
local mountDeniedChallenge = require(script.Parent.Challenges.Denied.mountDeniedChallenge)
local DeniedMetadata = require(script.Parent.Challenges.Denied.DeniedMetadata)

require(GenericChallenges.Types.ChallengeMetadata)

local FFlagEnableRoCaptchaChallenge = require(script.Parent.Flags.FFlagEnableRoCaptchaChallenge)
local FFlagEnableDeniedChallenge = require(script.Parent.Flags.FFlagEnableDeniedChallenge)
local GenericChallengeService = game:GetService("GenericChallengeService")

return {
    canRenderNativeChallenge = function(a1)
        -- Line: 33
        -- upvalues: FFlagEnableRoCaptchaChallenge (val), GenericType (val), FFlagEnableDeniedChallenge (val)
        -- types: a1: string
        local v1

        if not FFlagEnableRoCaptchaChallenge then
            v1 = FFlagEnableDeniedChallenge and a1 == GenericType.toRawValue(GenericType.Denied)
        else
            v1 = true

            if a1 ~= GenericType.toRawValue(GenericType.RoCaptcha) then
                v1 = FFlagEnableDeniedChallenge
                    and a1 == GenericType.toRawValue(GenericType.Denied)
            end
        end

        return v1
    end,
    render = function(a1)
        -- Line: 42
        -- upvalues: GenericChallengeService (val), GenericType (val), DeniedMetadata (val), mountDeniedChallenge (val)
        -- upvalues: mountRoCaptchaChallenge (val)
        -- types: a1: table
        local challengeId = a1.challengeId
        local genericChallengeService = a1.genericChallengeService

        if not genericChallengeService then
            genericChallengeService = GenericChallengeService
        end

        if a1.challengeType ~= GenericType.toRawValue(GenericType.Denied) then
            if a1.challengeType == GenericType.toRawValue(GenericType.RoCaptcha) then
                mountRoCaptchaChallenge({
                    challengeId = challengeId,
                    challengeMetadata = a1.challengeMetadata,
                    onChallengeLoaded = function(a1)
                        -- Line: 77
                        -- upvalues: genericChallengeService (val), challengeId (val)
                        -- types: a1: boolean
                        genericChallengeService:SignalChallengeLoaded(challengeId, a1)
                    end,
                    onChallengeFailed = function() -- Line: 82; upvalues: genericChallengeService (val), challengeId (val)
                        genericChallengeService:SignalChallengeAbandoned(challengeId)
                    end,
                    onChallengeAbandoned = function() -- Line: 85; upvalues: genericChallengeService (val), challengeId (val)
                        genericChallengeService:SignalChallengeAbandoned(challengeId)
                    end,
                })
            end

            return
        end

        local challengeMetadata = a1.challengeMetadata

        if challengeMetadata
            and challengeMetadata.reason == DeniedMetadata.DeniedReason.PromptUser then
            mountDeniedChallenge({
                challengeId = challengeId,
                reason = DeniedMetadata.DeniedReason.PromptUser,
                prompt = DeniedMetadata.getPrompt(challengeMetadata),
                onChallengeLoaded = function(a1)
                    -- Line: 57
                    -- upvalues: genericChallengeService (val), challengeId (val)
                    -- types: a1: boolean
                    genericChallengeService:SignalChallengeLoaded(challengeId, a1)
                end,
                onChallengeAbandoned = function() -- Line: 61; upvalues: genericChallengeService (val), challengeId (val)
                    genericChallengeService:SignalChallengeAbandoned(challengeId)
                end,
            })
            return
        end

        genericChallengeService:SignalChallengeLoaded(challengeId, false)
    end,
}