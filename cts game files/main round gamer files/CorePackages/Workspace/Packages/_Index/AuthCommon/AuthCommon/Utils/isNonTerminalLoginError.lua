-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Utils.isNonTerminalLoginError
-- Decompile time: 1.78 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local LoginErrorCodes = require(AuthCommon.Enums.LoginErrorCodes)

return function(a1, a2) -- Line: 28; upvalues: LoginErrorCodes (val); types: a2: table?
    local v1

    if typeof(a1) ~= "table" then
        return false
    end

    local v2 = a2 or {}
    local errorCode = a1.errorCode

    if errorCode == LoginErrorCodes.Captcha then
        return true
    end

    if errorCode == LoginErrorCodes.SecurityQuestions then
        v1 = false

        if v2.securityQuestionsEnabled ~= false then
            v1 = false

            if a1.securityQuestionsData ~= nil then
                v1 = a1.securityQuestionsCallback ~= nil
            end
        end

        return v1
    end

    if errorCode ~= LoginErrorCodes.MultipleUsersPerCredential then
        if errorCode ~= LoginErrorCodes.EmptyAccountSwitchBlobRequired
            and errorCode ~= LoginErrorCodes.ParentEmptyAccountSwitchBlobRequired then
            return false
        end

        return v2.accountSwitchEnabled == true
    end

    if v2.accountSelectorEnabled ~= false and a1.usersData ~= nil then
        if not v2.accountSelectorRequiresCredentials then
            return true
        end

        v1 = false

        if v2.credentialValue ~= nil then
            v1 = v2.password ~= nil
        end

        return v1
    end

    return false
end