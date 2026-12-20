-- Script path: game:GetService("CorePackages").Packages._Index.HttpRequest.HttpRequest.RequestFunctions.HttpRbxApi
-- Decompile time: 4.29 ms

local HttpRbxApiService = game:GetService("HttpRbxApiService")
local HttpService = game:GetService("HttpService")
local StatusCode = require(script.Parent.Parent.StatusCode)
local Extreme = Enum.ThrottlingPriority.Extreme
local ApplicationJson = Enum.HttpContentType.ApplicationJson

local function doHttpGet(a1, a2) -- Line: 9; upvalues: HttpRbxApiService (val), Extreme (val)
    return pcall(function() -- Line: 10; upvalues: HttpRbxApiService (upval), a1 (val), a2 (val), Extreme (upval)
        local v1 = HttpRbxApiService
        local throttlingPriority = a2.throttlingPriority or Extreme

        return v1:GetAsyncFullUrl(a1, throttlingPriority, a2.httpRequestType or nil)
    end)
end

local function doHttpPost(a1, a2)
    -- Line: 19
    -- upvalues: HttpService (val), HttpRbxApiService (val), Extreme (val), ApplicationJson (val)
    local postBody = nil
    assert(a2.postBody, "Expected a postBody to be specified with this request")

    if type(a2.postBody) == "table" then
        postBody = HttpService:JSONEncode(a2.postBody)
    elseif type(a2.postBody) ~= "string" then
        error("Expected postBody to be a string or table")
    else
        postBody = a2.postBody
    end

    return (pcall(function()
        -- Line: 30
        -- upvalues: HttpRbxApiService (upval), a1 (val), postBody (ref), a2 (val), Extreme (upval)
        -- upvalues: ApplicationJson (upval)
        local v1 = HttpRbxApiService
        local v2 = postBody
        local throttlingPriority = a2.throttlingPriority or Extreme
        local contentType = a2.contentType or ApplicationJson

        return v1:PostAsyncFullUrl(a1, v2, throttlingPriority, contentType, a2.httpRequestType or nil)
    end))
end

local function createResponse(a1) -- Line: 41; upvalues: StatusCode (val), HttpService (val)
    local OK = StatusCode.OK

    if not (pcall(function() -- Line: 44; upvalues: HttpService (upval), a1 (val)
        return HttpService:JSONDecode(a1)
    end)) then
        OK = tonumber((a1:sub(6, 8)))
    end

    return {Body = a1, StatusCode = OK, Headers = {}}
end

return function(a1, a2, a3)
    -- Line: 61
    -- upvalues: HttpRbxApiService (val), Extreme (val), doHttpPost (val), createResponse (val)
    return {
        Start = function(a1_2, a2_2)
            -- Line: 63
            -- upvalues: a2 (val), a1 (val), a3 (val), HttpRbxApiService (upval), Extreme (upval), doHttpPost (upval)
            -- upvalues: createResponse (upval)
            local v1 = nil
            local v2 = nil

            if a2 == "GET" then
                local u5 = a1
                local u6 = a3
                local success, err = pcall(function()
                    -- Line: 10
                    -- upvalues: HttpRbxApiService (upval), u5 (val), u6 (val), Extreme (upval)
                    local v1 = HttpRbxApiService
                    local throttlingPriority = u6.throttlingPriority or Extreme

                    return v1:GetAsyncFullUrl(u5, throttlingPriority, u6.httpRequestType or nil)
                end)
                v1 = success
                v2 = err
            elseif a2 ~= "POST" then
                error("Unsupported method: " .. a2)
            else
                local v3, v4 = doHttpPost(a1, a3)
                v1 = v3
                v2 = v4
            end

            a2_2(v1, (createResponse(v2)))
        end,
        Cancel = function() -- Line: 77
        end,
    }
end