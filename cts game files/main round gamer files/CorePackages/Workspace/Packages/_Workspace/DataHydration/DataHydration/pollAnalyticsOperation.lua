-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.pollAnalyticsOperation
-- Decompile time: 2.73 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local Promise = require(Parent.Promise)
local HttpClient = require(Parent.HttpClient)
local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise

return function(a1) -- Line: 50; upvalues: Promise (val), fetch (val), asPromise (val); types: a1: table
    local postQuery
    local delay = a1.delay

    if not delay then
        delay = Promise.delay
    end

    function postQuery(a1_2)
        -- Line: 53
        -- upvalues: fetch (upval), a1 (val), asPromise (upval), Promise (upval), delay (val), postQuery (val)
        -- types: a1_2: number
        local v1 = fetch({
            method = "POST",
            network = a1.network,
            url = a1.url,
            body = a1.body,
            analyticsKey = a1.analyticsKey,
            decode = function(a1) -- Line: 60
                return a1 and a1.operation or {}
            end,
        })
        return (asPromise(v1)):andThen(function(a1_3)
            -- Line: 64
            -- upvalues: a1_2 (val), Promise (upval), a1 (upval), delay (upval), postQuery (upval)
            -- types: a1_3: userdata
            if a1_3.done ~= true then
                if a1_2 >= 6 then
                    return Promise.reject({errorMessage = a1.timeoutMessage})
                end

                return (delay(2)):andThen(function() -- Line: 71; upvalues: postQuery (upval), a1_2 (upval)
                    return postQuery(a1_2 + 1)
                end)
            end

            if a1_3.error ~= nil then
                return Promise.reject({
                    responseCode = a1_3.error.code,
                    errorMessage = a1_3.error.message,
                })
            end

            return Promise.resolve(a1.mapResult(a1_3))
        end)
    end

    return postQuery(1)
end