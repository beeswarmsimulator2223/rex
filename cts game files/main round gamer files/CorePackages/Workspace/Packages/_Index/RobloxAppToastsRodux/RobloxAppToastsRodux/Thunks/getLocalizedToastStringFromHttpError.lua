-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RobloxAppToastsRodux.RobloxAppToastsRodux.Thunks.getLocalizedToastStringFromHttpError
-- Decompile time: 0.73 ms

local Parent = (script:FindFirstAncestor("RobloxAppToastsRodux")).Parent
local StatusCodes = require(Parent.Http).StatusCodes
local u10 = {
    [StatusCodes.BAD_REQUEST] = "Feature.Toast.NetworkingError.SomethingIsWrong",
    [StatusCodes.UNAUTHORIZED] = "Feature.Toast.NetworkingError.Unauthorized",
    [StatusCodes.FORBIDDEN] = "Feature.Toast.NetworkingError.Forbidden",
    [StatusCodes.NOT_FOUND] = "Feature.Toast.NetworkingError.NotFound",
    [StatusCodes.REQUEST_TIMEOUT] = "Feature.Toast.NetworkingError.Timeout",
    [StatusCodes.TOO_MANY_REQUESTS] = "Feature.Toast.NetworkingError.TooManyRequests",
    [StatusCodes.INTERNAL_SERVER_ERROR] = "Feature.Toast.NetworkingError.SomethingIsWrong",
    [StatusCodes.NOT_IMPLEMENTED] = "Feature.Toast.NetworkingError.SomethingIsWrong",
    [StatusCodes.BAD_GATEWAY] = "Feature.Toast.NetworkingError.SomethingIsWrong",
    [StatusCodes.SERVICE_UNAVAILABLE] = "Feature.Toast.NetworkingError.ServiceUnavailable",
    [StatusCodes.GATEWAY_TIMEOUT] = "Feature.Toast.NetworkingError.Timeout",
}

return function(a1, a2) -- Line: 30; upvalues: u10 (val)
    if a1 ~= Enum.HttpError.DnsResolve
        and a1 ~= Enum.HttpError.ConnectFail
        and a1 ~= Enum.HttpError.NetFail
        and a1 ~= Enum.HttpError.SslConnectFail then
        if a1 == Enum.HttpError.TimedOut then
            return "Feature.Toast.NetworkingError.Timeout"
        end

        if a1 == Enum.HttpError.Aborted then
            return nil
        end

        if a1 == Enum.HttpError.OK and a2 ~= nil and u10[a2] ~= nil then
            return u10[a2]
        end

        return "Feature.Toast.NetworkingError.SomethingIsWrong"
    end

    return "Feature.Toast.NetworkingError.UnableToConnect"
end