-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.classifyRequestFailure
-- Decompile time: 2.33 ms

local RequestFailureKind = require(script.Parent.types).RequestFailureKind
return function(a1) -- Line: 11; upvalues: RequestFailureKind (val)
    if a1.status == "pending" then
        return {kind = RequestFailureKind.Timeout}
    end

    local response = a1.response

    if a1.errorCode ~= nil then
        return {
            kind = RequestFailureKind.RpcError,
            httpStatusCode = if response == nil then nil else response.statusCode,
        }
    end

    if response ~= nil then
        if response.wasTransportFailure then
            return {kind = RequestFailureKind.Transport}
        end

        if not (response.statusCode < 200) and not (300 <= response.statusCode) then
            return {kind = RequestFailureKind.Unknown}
        end

        return {kind = RequestFailureKind.Http, httpStatusCode = response.statusCode}
    end

    local error = a1.error

    if error ~= nil then
        if string.sub(error, 1, 16) == "transport error:" then
            return {kind = RequestFailureKind.Transport}
        end

        local v1 = tonumber((string.match(error, "^CAS HTTP (%d+)")))

        if v1 ~= nil then
            return {kind = RequestFailureKind.Http, httpStatusCode = v1}
        end
    end

    return {kind = RequestFailureKind.Unknown}
end