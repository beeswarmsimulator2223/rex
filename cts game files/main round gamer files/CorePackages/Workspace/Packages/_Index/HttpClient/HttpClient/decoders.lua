-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.HttpClient.HttpClient.decoders
-- Decompile time: 4.20 ms

local HttpService = game:GetService("HttpService")
local parseApiError = require(script.Parent.parseApiError)
local parseLegacyError = require(script.Parent.parseLegacyError)

require(script.Parent.types)

local isSuccess = require(script.Parent.httpStatus).isSuccess

local function bodyToString(a1) -- Line: 11
    if a1 == nil then
        return nil
    end

    if typeof(a1) == "buffer" then
        return buffer.tostring(a1)
    end

    return a1
end

local function tryJsonDecode(a1) -- Line: 21; upvalues: HttpService (val)
    local v1 = if a1 ~= nil then
        if typeof(a1) ~= "buffer" then a1 else buffer.tostring(a1)
    else
        nil

    if v1 ~= nil and v1 ~= "" then
        local success, err = pcall(HttpService.JSONDecode, HttpService, v1)

        if success then
            return err
        end

        return nil
    end

    return nil
end

return {
    decodeJson = function(a1) -- Line: 30; upvalues: HttpService (val), parseApiError (val), isSuccess (val); types: a1: function
        return function(a1_2)
            -- Line: 31
            -- upvalues: HttpService (upval), parseApiError (upval), isSuccess (upval), a1 (val)
            local v1
            local responseBody_2 = a1_2.responseBody
            local v2 = if responseBody_2 ~= nil then
                if typeof(responseBody_2) ~= "buffer" then
                    responseBody_2
                else
                    buffer.tostring(responseBody_2)
            else
                nil

            if v2 == nil then
                v1 = nil
            elseif v2 ~= "" then
                local v3 = HttpService
                local success, err = pcall(HttpService.JSONDecode, v3, v2)
                v1 = if not success then nil else err
            else
                v1 = nil
            end

            local v4 = parseApiError(v1)

            if v4 then
                return nil, (("api error %*: %*"):format(v4.code, v4.message)), v4.code
            end

            if isSuccess(a1_2.statusCode) then
                return (a1(v1)), nil, nil
            end

            local statusCode = a1_2.statusCode
            local responseBody = a1_2.responseBody

            return nil,
                (("http %*: %*"):format(statusCode, (if responseBody ~= nil then if typeof(responseBody) ~= "buffer" then responseBody else buffer.tostring(responseBody) else nil) or "")),
                a1_2.statusCode
        end
    end,
    decodeLegacyJson = function(a1)
        -- Line: 44
        -- upvalues: HttpService (val), parseLegacyError (val), isSuccess (val)
        -- types: a1: function
        return function(a1_2)
            -- Line: 45
            -- upvalues: HttpService (upval), parseLegacyError (upval), isSuccess (upval), a1 (val)
            local v1
            local responseBody_2 = a1_2.responseBody
            local v2 = if responseBody_2 ~= nil then
                if typeof(responseBody_2) ~= "buffer" then
                    responseBody_2
                else
                    buffer.tostring(responseBody_2)
            else
                nil

            if v2 == nil then
                v1 = nil
            elseif v2 ~= "" then
                local v3 = HttpService
                local success, err = pcall(HttpService.JSONDecode, v3, v2)
                v1 = if not success then nil else err
            else
                v1 = nil
            end

            local v4 = parseLegacyError(v1)

            if v4 then
                v2 = v4.errors[1]
                return nil, (("api error %*: %*"):format(v2.code, v2.message)), v2.code
            end

            if isSuccess(a1_2.statusCode) then
                return (a1(v1)), nil, nil
            end

            local statusCode = a1_2.statusCode
            local responseBody = a1_2.responseBody

            return nil,
                (("http %*: %*"):format(statusCode, (if responseBody ~= nil then if typeof(responseBody) ~= "buffer" then responseBody else buffer.tostring(responseBody) else nil) or "")),
                a1_2.statusCode
        end
    end,
}