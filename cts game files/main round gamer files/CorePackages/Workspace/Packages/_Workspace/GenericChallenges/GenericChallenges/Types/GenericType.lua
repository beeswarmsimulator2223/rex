-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Types.GenericType
-- Decompile time: 0.79 ms

local GenericChallenges = script:FindFirstAncestor("GenericChallenges")
local Parent = GenericChallenges.Parent
local Utils = GenericChallenges.Utils
local addRawValueMethodToEnum = require(Utils.addRawValueMethodToEnum)
local v1 = {
    Captcha = "captcha",
    TwoStepVerification = "twostepverification",
    SecurityQuestions = "securityquestions",
    Reauthentication = "reauthentication",
    ProofOfWork = "proofofwork",
    ForceAuthenticator = "forceauthenticator",
    ForceTwoStepVerification = "forcetwostepverification",
    DeviceIntegrity = "deviceintegrity",
    DeviceAccessToken = "deviceaccesstoken",
    Denied = "denied",
    EmailVerification = "emailverification",
    PhoneVerification = "phoneverification",
    PrivateAccessToken = "privateaccesstoken",
    BlockSession = "blocksession",
    CaptchaV2 = "captchav2",
    Turnstile = "turnstile",
    RoCaptcha = "rocaptcha",
}
local v2 = require(Parent.enumerate)(script.Name, v1)

addRawValueMethodToEnum(v2, v1)

return v2