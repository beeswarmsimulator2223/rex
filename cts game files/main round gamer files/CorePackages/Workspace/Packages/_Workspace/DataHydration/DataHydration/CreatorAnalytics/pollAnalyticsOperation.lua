-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAnalytics.pollAnalyticsOperation
-- Decompile time: 4.19 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local Promise = require(Parent.Promise)
local HttpClient = require(Parent.HttpClient)

local function toRejection(a1) -- Line: 29
    if typeof(a1) == "table" and typeof(a1.errorMessage) == "string" then
        return a1
    end

    return {errorMessage = tostring(a1)}
end

local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise

return function(a1) -- Line: 53; upvalues: Promise (val), asPromise (val), fetch (val); types: a1: table
    local delay = a1.delay

    if not delay then
        delay = Promise.delay
    end

    return Promise.new(function(a1_2, a2, a3)
        -- Line: 61
        -- upvalues: asPromise (upval), fetch (upval), a1 (val), delay (val)
        local postQuery
        local u3 = false
        local u4 = nil
        local u5 = nil

        a3(function() -- Line: 66; upvalues: u3 (ref), u4 (ref), u5 (ref)
            u3 = true

            if u4 ~= nil then
                u4:cancel()
            end

            if u5 ~= nil then
                u5:cancel()
            end
        end)

        function postQuery(a1_3)
            -- Line: 76
            -- upvalues: u3 (ref), asPromise (upval), fetch (upval), a1 (upval), u4 (ref), a2 (val), delay (upval)
            -- upvalues: u5 (ref), postQuery (val), a1_2 (val)
            -- types: a1_3: number
            if u3 then
                return
            end

            local v1 = asPromise(
                fetch({
                    method = "POST",
                    network = a1.network,
                    url = a1.url,
                    body = a1.body,
                    analyticsKey = a1.analyticsKey,
                    decode = function(a1) -- Line: 86
                        return a1 and a1.operation or {}
                    end,
                })
            )
            u4 = v1

            v1:andThen(
                function(a1_4)
                    -- Line: 91
                    -- upvalues: u3 (upval), a1_3 (val), a2 (upval), a1 (upval), delay (upval), u5 (upval)
                    -- upvalues: postQuery (upval), a1_2 (upval)
                    -- types: a1_4: userdata
                    if u3 then
                        return
                    end

                    if a1_4.done ~= true then
                        if a1_3 >= 6 then
                            a2({errorMessage = a1.timeoutMessage})
                            return
                        end

                        local v1 = delay(2)
                        u5 = v1

                        v1:andThen(function() -- Line: 103; upvalues: postQuery (upval), a1_3 (upval)
                            postQuery(a1_3 + 1)
                        end)

                        return
                    end

                    if a1_4.error ~= nil then
                        a2({
                            responseCode = a1_4.error.code,
                            errorMessage = a1_4.error.message or "analytics operation returned an error",
                        })
                        return
                    end

                    local success, err = pcall(a1.mapResult, a1_4)

                    if success then
                        a1_2(err)
                        return
                    end

                    a2(
                        if typeof(err) ~= "table" or typeof(err.errorMessage) ~= "string" then
                            {errorMessage = tostring(err)}
                        else
                            err
                    )
                end,
                function(a1) -- Line: 125; upvalues: a2 (upval)
                    a2(
                        if typeof(a1) ~= "table" or typeof(a1.errorMessage) ~= "string" then
                            {errorMessage = tostring(a1)}
                        else
                            a1
                    )
                end
            )
        end

        postQuery(1)
    end)
end