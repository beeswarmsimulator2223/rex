-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Common.httpRequest
-- Decompile time: 3.89 ms

local CorePackages = game:GetService("CorePackages")
local HttpService = game:GetService("HttpService")
local Promise = require(CorePackages.Packages.Promise)
local Extreme = Enum.ThrottlingPriority.Extreme
local ApplicationJson = Enum.HttpContentType.ApplicationJson

return function(a1) -- Line: 10; upvalues: HttpService (val), ApplicationJson (val), Extreme (val), Promise (val)
    local function doHttpPost(a1_2, a2)
        -- Line: 12
        -- upvalues: HttpService (upval), ApplicationJson (upval), Extreme (upval), a1 (val)
        local postBody = nil
        assert(a2.postBody, "Expected a postBody to be specified with this request")

        if type(a2.postBody) == "table" then
            postBody = HttpService:JSONEncode(a2.postBody)
        elseif type(a2.postBody) ~= "string" then
            error("Expected postBody to be a string or table")
        else
            postBody = a2.postBody
        end

        if not a2.contentType then
            a2.contentType = ApplicationJson
        end

        if not a2.throttlingPriority then
            a2.throttlingPriority = Extreme
        end

        return function() -- Line: 31; upvalues: a1 (upval), a1_2 (val), postBody (ref), a2 (val)
            return a1:PostAsyncFullUrl(a1_2, postBody, a2.throttlingPriority, a2.contentType)
        end
    end

    local function doHttpGet(a1_2) -- Line: 41; upvalues: a1 (val), Extreme (upval)
        return function() -- Line: 42; upvalues: a1 (upval), a1_2 (val), Extreme (upval)
            return a1:GetAsyncFullUrl(a1_2, Extreme)
        end
    end

    return function(a1_2, a2, a3)
        -- Line: 55
        -- upvalues: doHttpPost (val), a1 (val), Extreme (upval), Promise (upval), HttpService (upval)
        assert(type(a1_2) == "string", "Expected url to be a string")
        assert(type(a2) == "string", "Expected requestMethod to be a string")
        assert(not a3 or type(a3) == "table", "Expected options to be a table")

        local v1 = string.upper(a2)
        local u40 = nil

        if v1 == "POST" then
            u40 = doHttpPost(a1_2, a3)
        elseif v1 ~= "GET" then
            error(string.format("Unsupported requestMethod : %s", v1 or "nil"))
        else
            function u40() -- Line: 42; upvalues: a1 (upval), a1_2 (val), Extreme (upval)
                return a1:GetAsyncFullUrl(a1_2, Extreme)
            end
        end

        return (Promise.new(function(a1, a2) -- Line: 70; upvalues: u40 (ref), HttpService (upval)
            if u40 then
                spawn(function() -- Line: 72; upvalues: u40 (upval), HttpService (upval), a1 (val), a2 (val)
                    local success, err = pcall(u40)

                    if not success then
                        a2(err)
                        return
                    end

                    local success_2, err_2 = pcall(function() -- Line: 76; upvalues: HttpService (upval), err (val)
                        return HttpService:JSONDecode(err)
                    end)

                    if success_2 then
                        a1({responseBody = err_2})
                        return
                    end

                    a2(err_2)
                end)
                return
            end

            a2()
        end))
    end
end