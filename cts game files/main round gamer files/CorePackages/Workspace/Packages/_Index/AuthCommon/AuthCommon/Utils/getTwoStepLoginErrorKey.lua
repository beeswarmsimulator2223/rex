-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Utils.getTwoStepLoginErrorKey
-- Decompile time: 0.73 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local TwoStepErrorCodes = require(AuthCommon.Enums.TwoStepErrorCodes)

return function(a1) -- Line: 9; upvalues: TwoStepErrorCodes (val); types: a1: number?
    if a1 == TwoStepErrorCodes.IllegalChildAccountLinking then
        return "Authentication.Login.LinkIllegalChildAccountLinking"
    end

    return "Authentication.Login.Response.SomethingWentWrong"
end