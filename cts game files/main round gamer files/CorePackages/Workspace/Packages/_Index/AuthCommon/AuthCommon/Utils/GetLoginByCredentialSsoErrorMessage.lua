-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Utils.GetLoginByCredentialSsoErrorMessage
-- Decompile time: 4.46 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local getAppFeaturePolicies = require(Parent.UniversalAppPolicy).getAppFeaturePolicies
local LoginErrorCodes = require(AuthCommon.Enums.LoginErrorCodes)
local LoginErrorCodeSSO = require(AuthCommon.Enums.LoginErrorCodeSSO)
local FFlagEnableIllegalChildAccountLinkingErrorMessageOnSSO = require(AuthCommon.Flags.FFlagEnableIllegalChildAccountLinkingErrorMessageOnSSO)
local u22 = {
    [LoginErrorCodes.AccountLocked] = true,
    [LoginErrorCodes.EmptyAccountSwitchBlobRequired] = true,
    [LoginErrorCodes.ParentEmptyAccountSwitchBlobRequired] = true,
}

local function isXboxPlatform(a1) -- Line: 29; types: a1: string?
    return string.find(a1 or "", "Xbox", 1, true) ~= nil
end

local function isPlayStationPlatform(a1) -- Line: 33; types: a1: string?
    return string.find(a1 or "", "PlayStation", 1, true) ~= nil
end

local function withPlatform(a1, a2) -- Line: 37; types: a1: string, a2: string?
    return {a1, platform = a2}
end

local function xboxErrorMessage(a1, a2, a3, a4)
    -- Line: 41
    -- upvalues: LoginErrorCodes (val), LoginErrorCodeSSO (val)
    -- upvalues: FFlagEnableIllegalChildAccountLinkingErrorMessageOnSSO (val)
    -- types: a1: number, a2: string?, a3: string, a4: string
    if a1 == LoginErrorCodes.IncorrectCValueOrPassword then
        return a3
    end

    if a1 ~= LoginErrorCodes.MoreThanOneUsername
        and a1 ~= LoginErrorCodes.MultipleUsersPerCredential then
        if a1 == LoginErrorCodes.AccountNotVerified then
            return a4
        end

        if a1 == LoginErrorCodes.ServiceUnavailable then
            return "Authentication.Login.Response.ServiceUnavailable"
        end

        if a1 == LoginErrorCodeSSO.FloodedXbox then
            return "Authentication.TwoStepVerification.Response.TooManyAttempts"
        end

        if a1 == LoginErrorCodeSSO.RobloxAccountAlreadyConnectedXbox then
            return {"Authentication.Login.Response.AlreadyLinked", platform = a2}
        end

        if a1 == LoginErrorCodeSSO.ExternalIdentityAlreadyConnectedXbox then
            return {"Authentication.Login.Response.PlatformAlreadyLinked", platform = a2}
        end

        if FFlagEnableIllegalChildAccountLinkingErrorMessageOnSSO
            and a1 == LoginErrorCodes.IllegalChildAccountLinking then
            return "Authentication.Login.LinkIllegalChildAccountLinking"
        end

        return "Authentication.Login.Response.SomethingWentWrong"
    end

    return "Authentication.Login.Response.MoreThanOneUsername"
end

local function playstationErrorMessage(a1, a2, a3)
    -- Line: 73
    -- upvalues: LoginErrorCodeSSO (val), AuthCommon (val), LoginErrorCodes (val)
    -- types: a1: number, a2: string?, a3: string
    if a1 == LoginErrorCodeSSO.IncorrectCValueOrPassword then
        return a3
    end

    if a1 == LoginErrorCodeSSO.ExternalIdentityAlreadyConnected then
        return {"Authentication.Login.Response.PlatformAlreadyLinked", platform = a2}
    end

    if a1 == LoginErrorCodeSSO.FloodedPS then
        return "Authentication.TwoStepVerification.Response.TooManyAttempts"
    end

    if a1 == LoginErrorCodeSSO.Require2FA then
        return "Authentication.Login.Response.Require2FAGeneric"
    end

    if a1 == LoginErrorCodeSSO.RelinkingCooldown then
        return {"Authentication.Login.Response.RelinkingFreeze", platform = a2}
    end

    if require(AuthCommon.Flags.FFlagEnablePlayStationMultipleAccountsError)
        and string.find(a2 or "", "PlayStation", 1, true) ~= nil
        and a1 == LoginErrorCodes.MultipleUsersPerCredential then
        return "Authentication.Login.Response.MoreThanOneUsername"
    end

    return "Authentication.Login.Response.SomethingWentWrong"
end

return {
    getMessage = function(a1, a2, a3)
        -- Line: 100
        -- upvalues: getAppFeaturePolicies (val), xboxErrorMessage (val), playstationErrorMessage (val)
        -- types: a1: number, a2: string, a3: string
        local v1 = getAppFeaturePolicies().getPlatformAccountName()

        if string.find(v1 or "", "Xbox", 1, true) ~= nil then
            return (xboxErrorMessage(a1, v1, a2, a3))
        end

        return (playstationErrorMessage(a1, v1, a2))
    end,
    getUiErrorCode = function(a1) -- Line: 113; upvalues: getAppFeaturePolicies (val), u22 (val); types: a1: number
        if string.find(((getAppFeaturePolicies()).getPlatformAccountName()) or "", "Xbox", 1, true)
                ~= nil
            and u22[a1] then
            return a1
        end

        return nil
    end,
    isMultipleAccountsError = function(a1)
        -- Line: 121
        -- upvalues: getAppFeaturePolicies (val), LoginErrorCodes (val), AuthCommon (val)
        -- types: a1: number
        local v1 = getAppFeaturePolicies().getPlatformAccountName()

        if string.find(v1 or "", "Xbox", 1, true) ~= nil
            and a1 == LoginErrorCodes.MultipleUsersPerCredential then
            return true
        end

        if require(AuthCommon.Flags.FFlagEnablePlayStationMultipleAccountsError)
            and string.find(v1 or "", "PlayStation", 1, true) ~= nil
            and a1 == LoginErrorCodes.MultipleUsersPerCredential then
            return true
        end

        return false
    end,
}