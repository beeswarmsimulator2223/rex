-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Middleware.Challenges.RoCaptcha.RoCaptchaChallengeContext
-- Decompile time: 0.77 ms

local GenericChallenges = script:FindFirstAncestor("GenericChallenges")
local ChallengeLifecycleEventConstants = require(GenericChallenges.Utils.ChallengeEventConstants).ChallengeLifecycleEventConstants

return {
    ChallengeLaunched = "challengeLaunched",
    ChallengeInitialized = ChallengeLifecycleEventConstants.ChallengeInitialized,
    ChallengeDisplayed = ChallengeLifecycleEventConstants.ChallengeDisplayed,
    ChallengeInvalidated = ChallengeLifecycleEventConstants.ChallengeInvalidated,
    ChallengeAbandoned = ChallengeLifecycleEventConstants.ChallengeAbandoned,
}