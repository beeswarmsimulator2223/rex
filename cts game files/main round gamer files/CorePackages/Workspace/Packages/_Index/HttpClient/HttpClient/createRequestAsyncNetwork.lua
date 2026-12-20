-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.HttpClient.HttpClient.createRequestAsyncNetwork
-- Decompile time: 2.14 ms

local HttpService = game:GetService("HttpService")
require(script.Parent.types)

local function toLowerKeyedHeaders(a1) -- Line: 8
    local v1

    if typeof(a1) ~= "table" then
        return nil
    end

    local v2 = {}

    for i, j in a1 do
        v1 = tostring(i):lower()
        v2[v1] = (tostring(j))
    end

    return v2
end

return function() -- Line: 19; upvalues: HttpService (val), toLowerKeyedHeaders (val)
    return {
        request = function(a1, a2)
            -- Line: 20
            -- upvalues: HttpService (upval), toLowerKeyedHeaders (upval)
            -- types: a2: function
            assert(a1.onMessage == nil, "createRequestAsyncNetwork does not support onMessage; use createRequestInternalNetwork")

            local u9 = false
            task.spawn(function()
                -- Line: 31
                -- upvalues: HttpService (upval), a1 (val), u9 (ref), a2 (val), toLowerKeyedHeaders (upval)
                local success, err = pcall(function() -- Line: 32; upvalues: HttpService (upval), a1 (upval)
                    return HttpService:RequestAsync({
                        Url = a1.url,
                        Method = a1.method,
                        Headers = a1.headers,
                        Body = a1.body,
                    })
                end)

                if u9 then
                    return
                end

                u9 = true

                if not success then
                    a2(false, (tostring(err)))
                    return
                end

                a2(
                    true,
                    {
                        statusCode = tonumber(err.StatusCode) or 0,
                        responseBody = err.Body,
                        headers = toLowerKeyedHeaders(err.Headers),
                    }
                )
            end)

            return function() -- Line: 58; upvalues: u9 (ref)
                u9 = true
            end
        end,
    }
end