-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Friends.Networking.normalizeFriendRequestError
-- Decompile time: 1.17 ms

local HttpService = game:GetService("HttpService")
return function(a1) -- Line: 14; upvalues: HttpService (val)
    local StatusCode = if type(a1) ~= "table" then nil else a1.StatusCode
    local code = nil
    local Body = if type(a1) ~= "table" then nil else a1.Body

    if type(Body) == "string" then
        local success, err = pcall(HttpService.JSONDecode, HttpService, Body)

        if success and type(err) == "table" then
            local errors = err.errors

            if type(errors) == "table" and errors[1] then
                code = errors[1].code
            end
        end
    end

    return {statusCode = StatusCode, firstErrorCode = code}
end