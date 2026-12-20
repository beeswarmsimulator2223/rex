-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Utils.coarseLoginErrorBucket
-- Decompile time: 1.23 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local LoginErrorCodes = require(AuthCommon.Enums.LoginErrorCodes)
local StatusCodes = require(Parent.Http).StatusCodes
local u14 = {
    [LoginErrorCodes.IncorrectCValueOrPassword] = "invalidCredentials",
    [LoginErrorCodes.MultipleUsersPerCredential] = "invalidCredentials",
    [LoginErrorCodes.AccountLocked] = "passwordReset",
    [LoginErrorCodes.CTypeNotSupported] = "badRequest",
    [LoginErrorCodes.CValueAndPasswordRequired] = "badRequest",
    [LoginErrorCodes.SecurityQuestions] = "securityQuestions",
}
local u27 = {
    [StatusCodes.TOO_MANY_REQUESTS] = "throttled",
    [StatusCodes.REQUEST_TIMEOUT] = "timeout",
    [StatusCodes.BAD_REQUEST] = "badRequest",
    [StatusCodes.NOT_FOUND] = "notFound",
    [StatusCodes.INTERNAL_SERVER_ERROR] = "serverError",
}

return function(a1) -- Line: 25; upvalues: u14 (val), u27 (val)
    if typeof(a1) ~= "table" then
        return "unknown"
    end

    local v1 = u14[a1.errorCode]

    if v1 then
        return v1
    end

    if a1.HttpError == Enum.HttpError.OK then
        return u27[a1.StatusCode] or "unknown"
    end

    return "unknown"
end