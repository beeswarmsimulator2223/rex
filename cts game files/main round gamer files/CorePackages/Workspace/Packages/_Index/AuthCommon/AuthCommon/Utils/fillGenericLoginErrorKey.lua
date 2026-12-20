-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Utils.fillGenericLoginErrorKey
-- Decompile time: 1.04 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local LoginErrorCodes = require(AuthCommon.Enums.LoginErrorCodes)
local isNonTerminalLoginError = require(script.Parent.isNonTerminalLoginError)

return function(a1, a2) -- Line: 10; upvalues: LoginErrorCodes (val), isNonTerminalLoginError (val)
    if typeof(a1) == "table" and a1.errorKey == nil then
        if a1.errorCode == LoginErrorCodes.AccountLocked or isNonTerminalLoginError(a1, a2) then
            return a1
        end

        a1.errorKey = "Authentication.Login.Response.SomethingWentWrong"

        return a1
    end

    return a1
end