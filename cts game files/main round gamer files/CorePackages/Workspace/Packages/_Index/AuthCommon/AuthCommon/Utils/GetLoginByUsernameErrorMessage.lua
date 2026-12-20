-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Utils.GetLoginByUsernameErrorMessage
-- Decompile time: 2.44 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local getAppFeaturePolicies = (require(Parent.UniversalAppPolicy)).getAppFeaturePolicies
local LoginErrorCodes = require(AuthCommon.Enums.LoginErrorCodes)
local LoginErrorCodeSSO = require(AuthCommon.Enums.LoginErrorCodeSSO)
local FFlagEnableIllegalChildAccountLinkingErrorMessageOnSSO = require(AuthCommon.Flags.FFlagEnableIllegalChildAccountLinkingErrorMessageOnSSO)
local FFlagEnableQuickLoginNetworkChangedError = require(AuthCommon.Flags.FFlagEnableQuickLoginNetworkChangedError)
local v1 = getAppFeaturePolicies().getPlatformAccountName()
local u30 = {[LoginErrorCodeSSO.AuthError] = "Authentication.Login.Response.SomethingWentWrong"}
u30[LoginErrorCodeSSO.ExternalIdentityAlreadyConnected] = {"Authentication.Login.Response.PlatformAlreadyLinked", platform = v1}
u30[LoginErrorCodeSSO.IncorrectCValueOrPassword] = "Authentication.Login.Response.IncorrectUsernamePassword"
u30[LoginErrorCodeSSO.FloodedPS] = "Authentication.TwoStepVerification.Response.TooManyAttempts"
u30[LoginErrorCodeSSO.Require2FA] = "Authentication.Login.Response.Require2FAGeneric"
u30[LoginErrorCodeSSO.RelinkingCooldown] = {"Authentication.Login.Response.RelinkingFreeze", platform = v1}
u30[LoginErrorCodes.IncorrectCValueOrPassword] = "Authentication.Login.Response.IncorrectUsernamePassword"
u30[LoginErrorCodeSSO.FloodedXbox] = "Authentication.TwoStepVerification.Response.TooManyAttempts"
u30[LoginErrorCodeSSO.RobloxAccountAlreadyConnectedXbox] = {"Authentication.Login.Response.AlreadyLinked", platform = v1}
u30[LoginErrorCodeSSO.ExternalIdentityAlreadyConnectedXbox] = {"Authentication.Login.Response.PlatformAlreadyLinked", platform = v1}

if FFlagEnableIllegalChildAccountLinkingErrorMessageOnSSO then
    u30[LoginErrorCodes.IllegalChildAccountLinking] = "Authentication.Login.LinkIllegalChildAccountLinking"
end

if FFlagEnableQuickLoginNetworkChangedError then
    u30[LoginErrorCodes.NetworkChanged] = "Authentication.CrossDevice.Label.InvalidLocationError"
end

return function(a1) -- Line: 54; upvalues: u30 (val)
    if u30[a1] then
        return u30[a1]
    end

    return "Authentication.Login.Response.SomethingWentWrong"
end