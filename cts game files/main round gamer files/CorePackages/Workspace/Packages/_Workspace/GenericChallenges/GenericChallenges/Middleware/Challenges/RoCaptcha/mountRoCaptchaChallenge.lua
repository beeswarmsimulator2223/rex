-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Middleware.Challenges.RoCaptcha.mountRoCaptchaChallenge
-- Decompile time: 1.78 ms

local GenericChallenges = script:FindFirstAncestor("GenericChallenges")
local Parent = GenericChallenges.Parent
local React = require(Parent.React)
local RoCaptchaChallenge = require(script.Parent.RoCaptchaChallenge)
local mountNativeChallenge = require(script.Parent.Parent.Common.mountNativeChallenge)

require(GenericChallenges.Types.ChallengeMetadata)

return function(a1)
    -- Line: 33
    -- upvalues: mountNativeChallenge (val), React (val), RoCaptchaChallenge (val)
    -- types: a1: table
    mountNativeChallenge({
        shutdownOnTeardown = true,
        challengeId = a1.challengeId,
        mount = a1.mount,
        shutdownGame = a1.shutdownGame,
        render = function(a1_2) -- Line: 41; upvalues: React (upval), RoCaptchaChallenge (upval), a1 (val)
            return React.createElement(
                RoCaptchaChallenge,
                {
                    challengeId = a1.challengeId,
                    challengeMetadata = a1.challengeMetadata,
                    experienceService = a1.experienceService,
                    desiredPlaceId = a1.desiredPlaceId,
                    logging = a1.logging,
                    onChallengeLoaded = a1.onChallengeLoaded,
                    onChallengeFailed = function() -- Line: 51; upvalues: a1 (upval), a1_2 (val)
                        if a1.onChallengeFailed then
                            a1.onChallengeFailed()
                        end

                        a1_2()
                    end,
                    onChallengeAbandoned = function() -- Line: 57; upvalues: a1 (upval), a1_2 (val)
                        if a1.onChallengeAbandoned then
                            a1.onChallengeAbandoned()
                        end

                        a1_2()
                    end,
                    onChallengeCompleted = function() -- Line: 63; upvalues: a1 (upval), a1_2 (val)
                        if a1.onChallengeCompleted then
                            a1.onChallengeCompleted()
                        end

                        a1_2()
                    end,
                }
            )
        end,
    })
end