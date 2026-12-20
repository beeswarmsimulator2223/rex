-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Types.ChallengeType
-- Decompile time: 0.99 ms

local GenericChallenges = script:FindFirstAncestor("GenericChallenges")
local Parent = GenericChallenges.Parent
local Utils = GenericChallenges.Utils
local addRawValueMethodToEnum = require(Utils.addRawValueMethodToEnum)
local v1 = {
    Captcha = "captcha",
    TwoStepVerification = "two-step-verification",
    SecurityQuestions = "security-questions",
    Reauthentication = "reauthentication",
    Generic = "generic",
}
local v2 = require(Parent.enumerate)(script.Name, v1)

addRawValueMethodToEnum(v2, v1)

return v2