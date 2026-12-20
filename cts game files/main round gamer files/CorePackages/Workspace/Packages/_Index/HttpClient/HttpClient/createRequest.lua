-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.HttpClient.HttpClient.createRequest
-- Decompile time: 6.08 ms

local Parent = script:FindFirstAncestor("HttpClient").Parent
local Resources = require(Parent.Resources)
local Signals = require(Parent.Signals)

require(script.Parent.types)

local encoders = require(script.Parent.encoders)
local analytics = require(script.Parent.analytics)
local createSignal = Signals.createSignal
local createResource = Resources.createResource

local function safeDecode(a1, a2) -- Line: 18
    local success, err, v1, v2 = pcall(a1, a2)

    if not success then
        return nil, (("decode error: %*"):format((tostring(err)))), nil
    end

    return err, v1, v2
end

return function(a1) -- Line: 26; upvalues: analytics (val), encoders (val), createSignal (val), createResource (val)
    local analytics_2 = a1.analytics

    if not analytics_2 then
        analytics_2 = analytics.defaultAnalytics
    end

    local encode = a1.encode or encoders.encodeJson
    local v1, u11 = createSignal({status = "pending"})
    local u12 = {Accept = "application/json"}

    if a1.headers then
        for i, j in a1.headers do
            u12[i] = j
        end
    end

    local u38 = nil

    if a1.body ~= nil then
        local v2, v3 = encode(a1.body)
        u38 = v2
        u12["Content-Type"] = u12["Content-Type"] or v3
    end

    return {
        state = v1,
        dispose = createResource(function(a1_2)
            -- Line: 47
            -- upvalues: u11 (val), analytics_2 (val), a1 (val), u12 (val), u38 (ref)
            local u1 = false
            local u3 = os.clock()

            local function settleFailed(a1_2)
                -- Line: 51
                -- upvalues: u1 (ref), u3 (val), u11 (upval), analytics_2 (upval), a1 (upval)
                -- types: a1_2: string
                if u1 then
                    return
                end

                u1 = true
                local v1 = (os.clock() - u3) * 1000

                u11({status = "failed", error = ("transport error: %*"):format(a1_2)})
                analytics_2(a1.analyticsKey, a1.method, a1.url, nil, v1, "failed")
            end

            local function settleResponse(a1_2)
                -- Line: 61
                -- upvalues: u1 (ref), u3 (val), a1 (upval), u11 (upval), analytics_2 (upval)
                local v1, v2, v3

                if u1 then
                    return
                end

                u1 = true
                local v4 = (os.clock() - u3) * 1000

                if a1.statusCodeActions ~= nil then
                    v1 = a1.statusCodeActions[a1_2.statusCode]

                    if v1 ~= nil then
                        local err, success

                        for i, j in v1 do
                            success, err = pcall(j, a1_2)

                            if not success then
                                warn((("[HttpClient] %* status code action threw: %*"):format(a1.analyticsKey, (tostring(err)))))
                            end
                        end
                    end
                end

                local success_2, err_2, v5, v6 = pcall(a1.decode, a1_2)

                if success_2 then
                    v1 = err_2
                    v2 = v5
                    v3 = v6
                else
                    v1 = nil
                    v2 = ("decode error: %*"):format((tostring(err_2)))
                    v3 = nil
                end

                local v7 = if v2 == nil then "succeeded" else "failed"

                if v2 == nil then
                    u11({status = "succeeded", result = v1, response = a1_2})
                else
                    u11({status = "failed", error = v2, errorCode = v3, response = a1_2})
                end

                analytics_2(a1.analyticsKey, a1.method, a1.url, a1_2, v4, v7)
            end

            local success, err = pcall(function()
                -- Line: 93
                -- upvalues: a1 (upval), u12 (upval), u38 (upval), settleResponse (val), settleFailed (val), a1_2 (val)
                -- upvalues: u1 (ref)
                local u15 = a1.networkImpl.request(
                    {
                        url = a1.url,
                        method = a1.method,
                        headers = u12,
                        body = u38,
                        onMessage = a1.onMessage,
                        priority = a1.priority,
                    },
                    function(a1, a2) -- Line: 101; upvalues: settleResponse (upval), settleFailed (upval)
                        if a1 then
                            settleResponse(a2)
                            return
                        end

                        settleFailed((tostring(a2)))
                    end
                )
                a1_2(function() -- Line: 108; upvalues: u1 (upval), u15 (val)
                    if u1 then
                        return
                    end

                    u1 = true
                    u15()
                end)
            end)

            if not success then
                settleFailed((tostring(err)))
            end
        end),
    }
end