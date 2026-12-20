-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.HttpClient.HttpClient.createRequestInternalNetwork
-- Decompile time: 4.77 ms

local HttpService = game:GetService("HttpService")
require(script.Parent.types)

local FFlagHttpClientMrRouterHeaders = require(script.Parent.Flags.FFlagHttpClientMrRouterHeaders)
local u26 = nil

if FFlagHttpClientMrRouterHeaders then
    local Parent = (script:FindFirstAncestor("HttpClient")).Parent
    u26 = require(Parent.MrRouterHeaders)
end

local function toLowerKeyedHeaders(a1) -- Line: 21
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

return function(a1)
    -- Line: 32
    -- upvalues: FFlagHttpClientMrRouterHeaders (val), u26 (ref), HttpService (val), toLowerKeyedHeaders (val)
    local transportFailuresAsResponses = false

    if a1 ~= nil then
        transportFailuresAsResponses = a1.transportFailuresAsResponses
    end

    return {
        request = function(a1, a2)
            -- Line: 35
            -- upvalues: FFlagHttpClientMrRouterHeaders (upval), u26 (upval), HttpService (upval)
            -- upvalues: transportFailuresAsResponses (val), toLowerKeyedHeaders (upval)
            -- types: a2: function
            local headers = a1.headers

            if FFlagHttpClientMrRouterHeaders then
                headers = u26.injectMrRouterHeaders(a1.headers)
            end

            local u20 = HttpService:RequestInternal({
                Url = a1.url,
                Method = a1.method,
                Headers = headers,
                Body = a1.body,
                OnMessage = a1.onMessage,
                Priority = a1.priority,
            })
            local u21 = false

            u20:Start(function(a1, a2_2)
                -- Line: 58
                -- upvalues: u21 (ref), transportFailuresAsResponses (upval), a2 (val), toLowerKeyedHeaders (upval)
                -- types: a1: boolean
                local v1, v2

                if u21 then
                    return
                end

                u21 = true

                if typeof(a2_2) ~= "table" then
                    if transportFailuresAsResponses then
                        a2(false, (tostring(a2_2 or "RequestInternal failed")))
                        return
                    end

                    a2(false, (tostring(a2_2 and a2_2.StatusMessage or "RequestInternal failed")))

                    return
                end

                if not a1 and not transportFailuresAsResponses then
                    if transportFailuresAsResponses then
                        a2(false, (tostring(a2_2 or "RequestInternal failed")))
                        return
                    end

                    a2(false, (tostring(a2_2 and a2_2.StatusMessage or "RequestInternal failed")))

                    return
                end

                local v3 = nil

                if typeof(a2_2.Stats) ~= "table" then
                    v2, v1 = a2_2, a1
                else
                    v3 = {}
                    local Stats_2 = a2_2.Stats
                    local v4 = nil
                    local v5 = nil
                    v2, v1 = a2_2, a1

                    for i, j in Stats_2, v4, v5 do
                        if typeof(i) ~= "string" then
                            if i == "WasRequestRetried" and typeof(j) == "boolean" then
                                v3[i] = if not j then 0 else 1
                            end
                        elseif typeof(j) == "number" then
                            v3[i] = j
                        elseif i == "WasRequestRetried" and typeof(j) == "boolean" then
                            v3[i] = if not j then 0 else 1
                        end
                    end
                end

                a2(
                    true,
                    {
                        statusCode = tonumber(v2.StatusCode) or 0,
                        responseBody = v2.Body,
                        headers = toLowerKeyedHeaders(v2.Headers),
                        httpError = v2.HttpError,
                        stats = v3,
                        wasTransportFailure = if not transportFailuresAsResponses then nil else not v1,
                    }
                )
            end)

            return function() -- Line: 94; upvalues: u21 (ref), u20 (val)
                if u21 then
                    return
                end

                u21 = true
                pcall(function() -- Line: 99; upvalues: u20 (upval)
                    u20:Cancel()
                end)
            end
        end,
    }
end