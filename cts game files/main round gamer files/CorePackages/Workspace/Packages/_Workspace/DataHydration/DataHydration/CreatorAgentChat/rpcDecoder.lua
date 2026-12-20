-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.rpcDecoder
-- Decompile time: 2.77 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local HttpService = game:GetService("HttpService")

require(Parent.HttpClient)

local function tryJsonDecode(a1) -- Line: 10; upvalues: HttpService (val)
    if a1 ~= nil and a1 ~= "" then
        local success, err = pcall(HttpService.JSONDecode, HttpService, if typeof(a1) ~= "buffer" then a1 else buffer.tostring(a1))

        if success then
            return err
        end

        return nil
    end

    return nil
end

return function(a1) -- Line: 21; upvalues: HttpService (val); types: a1: function?
    return function(a1_2) -- Line: 22; upvalues: HttpService (upval), a1 (val)
        local v1
        local responseBody = a1_2.responseBody

        if responseBody == nil then
            v1 = nil
        elseif responseBody ~= "" then
            local v2 = HttpService
            local success, err = pcall(HttpService.JSONDecode, v2, if typeof(responseBody) ~= "buffer" then responseBody else buffer.tostring(responseBody))
            v1 = if not success then nil else err
        else
            v1 = nil
        end

        if typeof(v1) == "table" and v1.error then
            local error = v1.error
            return nil, (tostring(error.message or "JSON-RPC error")), error.code
        end

        if 200 <= a1_2.statusCode and a1_2.statusCode < 300 then
            local result = if typeof(v1) ~= "table" then nil else v1.result

            if a1 == nil then
                return result, nil, nil
            end

            local v3, v4 = a1(result)

            return v3, v4, nil
        end

        return nil,
            (("CAS HTTP %d: %s"):format(a1_2.statusCode, if typeof(a1_2.responseBody) ~= "buffer" then a1_2.responseBody or "" else buffer.tostring(a1_2.responseBody))),
            nil
    end
end