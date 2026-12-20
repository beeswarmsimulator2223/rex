-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Network.httpRequest
-- Decompile time: 3.35 ms

local HttpService = game:GetService("HttpService")
local Promise = require(script.Parent.Parent.Utility.Promise)
local Extreme = Enum.ThrottlingPriority.Extreme
local ApplicationJson = Enum.HttpContentType.ApplicationJson

return function(a1) -- Line: 9; upvalues: ApplicationJson (val), Extreme (val), Promise (val), HttpService (val)
    local function doHttpPost(a1_2, a2) -- Line: 11; upvalues: ApplicationJson (upval), Extreme (upval), a1 (val)
        assert(a2.postBody, "Expected a postBody to be specified with this request")
        assert(type(a2.postBody) == "string", "Expected postBody to be a string")

        if not a2.contentType then
            a2.contentType = ApplicationJson
        end

        if not a2.throttlingPriority then
            a2.throttlingPriority = Extreme
        end

        return function() -- Line: 23; upvalues: a1 (upval), a1_2 (val), a2 (val)
            return a1:PostAsyncFullUrl(a1_2, a2.postBody, a2.throttlingPriority, a2.contentType)
        end
    end

    local function doHttpGet(a1_2) -- Line: 33; upvalues: a1 (val), Extreme (upval)
        return function() -- Line: 34; upvalues: a1 (upval), a1_2 (val), Extreme (upval)
            return a1:GetAsyncFullUrl(a1_2, Extreme)
        end
    end

    return function(a1_2, a2, a3)
        -- Line: 47
        -- upvalues: ApplicationJson (upval), Extreme (upval), a1 (val), Promise (upval), HttpService (upval)
        assert(type(a1_2) == "string", "Expected url to be a string")
        assert(type(a2) == "string", "Expected requestMethod to be a string")
        assert(not a3 or type(a3) == "table", "Expected options to be a table")

        local v1 = string.upper(a2)
        local u40 = nil

        if v1 == "POST" then
            assert(a3.postBody, "Expected a postBody to be specified with this request")
            assert(type(a3.postBody) == "string", "Expected postBody to be a string")

            if not a3.contentType then
                a3.contentType = ApplicationJson
            end

            if not a3.throttlingPriority then
                a3.throttlingPriority = Extreme
            end

            function u40() -- Line: 23; upvalues: a1 (upval), a1_2 (val), a3 (val)
                return a1:PostAsyncFullUrl(a1_2, a3.postBody, a3.throttlingPriority, a3.contentType)
            end
        elseif v1 ~= "GET" then
            error(string.format("Unsupported requestMethod : %s", v1 or "nil"))
        else
            function u40() -- Line: 34; upvalues: a1 (upval), a1_2 (val), Extreme (upval)
                return a1:GetAsyncFullUrl(a1_2, Extreme)
            end
        end

        return (Promise.new(function(a1, a2) -- Line: 62; upvalues: u40 (ref), HttpService (upval)
            if u40 then
                coroutine.wrap(function() -- Line: 64; upvalues: u40 (upval), HttpService (upval), a1 (val), a2 (val)
                    local success, err = pcall(u40)

                    if not success then
                        a2(err)
                        return
                    end

                    local success_2, err_2 = pcall(function() -- Line: 68; upvalues: HttpService (upval), err (val)
                        return HttpService:JSONDecode(err)
                    end)

                    if success_2 then
                        a1({responseBody = err_2})
                        return
                    end

                    a2(err_2)
                end)()
                return
            end

            a2()
        end))
    end
end