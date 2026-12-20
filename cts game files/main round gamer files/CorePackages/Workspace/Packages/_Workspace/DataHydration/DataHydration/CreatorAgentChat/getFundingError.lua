-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.getFundingError
-- Decompile time: 1.23 ms

local HttpService = game:GetService("HttpService")
require(script.Parent.types)

local decodeFundingError = require(script.Parent.decodeFundingError)

return function(a1) -- Line: 6; upvalues: HttpService (val), decodeFundingError (val)
    if a1.status == "failed" and a1.response ~= nil then
        local responseBody = a1.response.responseBody

        if responseBody ~= nil and responseBody ~= "" then
            local success, err = pcall(HttpService.JSONDecode, HttpService, if typeof(responseBody) ~= "buffer" then responseBody else buffer.tostring(responseBody))

            if success and typeof(err) == "table" then
                return decodeFundingError(err.error)
            end

            return nil, nil
        end

        return nil, nil
    end

    return nil, nil
end