-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.AssetUserAuth.createAssetUserAuthStore
-- Decompile time: 19.60 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent

require(Parent.HttpClient)

local StatusCodes = require(Parent.Http).StatusCodes
local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)

local Promise = require(Parent.Promise)
local FFlagAssetUserAuthPollUntilDoneOptions = require(script.Parent.FFlagAssetUserAuthPollUntilDoneOptions)
local fetchAssetUserAuth = require(script.Parent.fetchAssetUserAuth)

require(script.Parent.AssetUserAuthStoreTypes)

local function ALWAYS_REFRESH() -- Line: 36
    return true
end

local function resolvePollSchedule(a1) -- Line: 40
    local v1 = a1 or {}
    local v2 = v1.intervalSeconds or 2
    local v3 = v1.timeoutSeconds or 60

    if v2 <= 0 then
        error((("PollOptions.intervalSeconds must be greater than 0, got %*"):format(v2)))
    end

    if v3 <= 0 then
        error((("PollOptions.timeoutSeconds must be greater than 0, got %*"):format(v3)))
    end

    return v2, v3
end

local function isPermanentFailure(a1) -- Line: 54; upvalues: StatusCodes (val); types: a1: number
    local v1 = false

    if StatusCodes.BAD_REQUEST <= a1 then
        v1 = false

        if a1 < StatusCodes.INTERNAL_SERVER_ERROR then
            v1 = false

            if a1 ~= StatusCodes.REQUEST_TIMEOUT then
                v1 = a1 ~= StatusCodes.TOO_MANY_REQUESTS
            end
        end
    end

    return v1
end

return function(a1)
    -- Line: 63
    -- upvalues: createDataCache (val), createDataResolver (val), fetchAssetUserAuth (val)
    -- upvalues: FFlagAssetUserAuthPollUntilDoneOptions (val), resolvePollSchedule (val), Promise (val)
    -- upvalues: StatusCodes (val), ALWAYS_REFRESH (val)
    -- types: a1: table?
    local v1 = a1 or {}
    local u3 = {network = v1.network, baseUrl = v1.baseUrl}
    local u7 = {retry = false, network = v1.network, baseUrl = v1.baseUrl}
    local u11 = createDataCache()
    local u15 = createDataResolver({
        supportsMultiGet = false,
        cache = u11,
        fetchFn = function(a1, a2) -- Line: 73; upvalues: fetchAssetUserAuth (upval), u3 (val); types: a1: string
            return fetchAssetUserAuth.fetchOperation(a1, u3)
        end,
    })

    local function seedAndReturn(a1) -- Line: 96; upvalues: u11 (val)
        local path = a1.path

        if typeof(path) == "string" and #path > 0 then
            u11.updateItem(string.match(path, "operations/(.+)$") or path, a1)
        end

        return a1
    end

    return {
        patchAssetIcon = function(a1, a2) -- Line: 78; upvalues: fetchAssetUserAuth (upval), u3 (val), u11 (val); types: a1: string
            return (fetchAssetUserAuth.patchAssetIcon(a1, a2, u3)):andThen(function(a1)
                -- Line: 79
                -- upvalues: u11 (upval)
                local path = a1.path

                if typeof(path) == "string" and #path > 0 then
                    local v1 = string.match(path, "operations/(.+)$") or path
                    u11.updateItem(v1, a1)
                end

                return a1
            end)
        end,
        updateIcon = function(a1, a2)
            -- Line: 105
            -- upvalues: fetchAssetUserAuth (upval), u3 (val), seedAndReturn (val)
            -- types: a1: string, a2: string
            return (fetchAssetUserAuth.updateIcon(a1, a2, u3)):andThen(seedAndReturn)
        end,
        getAsset = function(a1, a2)
            -- Line: 109
            -- upvalues: fetchAssetUserAuth (upval), u3 (val)
            -- types: a1: string, a2: string?
            return fetchAssetUserAuth.getAsset(a1, a2, u3)
        end,
        getPreviews = function(a1) -- Line: 113; upvalues: fetchAssetUserAuth (upval), u3 (val); types: a1: string
            return fetchAssetUserAuth.getPreviews(a1, u3)
        end,
        updatePreviews = function(a1, a2)
            -- Line: 117
            -- upvalues: fetchAssetUserAuth (upval), u3 (val), seedAndReturn (val)
            -- types: a1: string, a2: table
            return (fetchAssetUserAuth.updatePreviews(a1, a2, u3)):andThen(seedAndReturn)
        end,
        createImageAsset = function(a1, a2, a3)
            -- Line: 121
            -- upvalues: fetchAssetUserAuth (upval), u3 (val), seedAndReturn (val)
            -- types: a1: string, a2: string
            return (fetchAssetUserAuth.createImageAsset(a1, a2, a3, u3)):andThen(seedAndReturn)
        end,
        pollUntilDone = function(a1, a2)
            -- Line: 129
            -- upvalues: FFlagAssetUserAuthPollUntilDoneOptions (upval), resolvePollSchedule (upval), Promise (upval)
            -- upvalues: fetchAssetUserAuth (upval), u3 (val), u11 (val)
            local u19, u20, u36, v1

            if not FFlagAssetUserAuthPollUntilDoneOptions then
                u19 = 2
                u20 = 30
            else
                local v2
                v1, v2 = resolvePollSchedule(a2)
                u20 = math.max(1, (math.ceil(v2 / v1)))
            end

            if typeof(a1) ~= "string" then
                v1 = a1.path or ""
                u36 = string.match(v1, "operations/(.+)$") or a1.operationId or v1
            else
                u36 = a1
            end

            return (Promise.new(function(a1, a2)
                -- Line: 149
                -- upvalues: u36 (ref), fetchAssetUserAuth (upval), u3 (upval), u11 (upval), u20 (ref), u19 (ref)
                local poll
                local u2 = 0
                local u3_2 = 0

                function poll()
                    -- Line: 153
                    -- upvalues: u2 (ref), u36 (upval), fetchAssetUserAuth (upval), u3 (upval), u11 (upval), u3_2 (ref)
                    -- upvalues: a2 (val), a1 (val), u20 (upval), u19 (upval), poll (val)
                    u2 = u2 + 1
                    local u2_2 = u36

                    ;(((fetchAssetUserAuth.fetchOperation(u2_2, u3)):andThen(function(a1)
                        -- Line: 90
                        -- upvalues: u11 (upval), u2_2 (val)
                        u11.updateItem(u2_2, a1)
                        return a1
                    end)):andThen(function(a1_2)
                        -- Line: 156
                        -- upvalues: u3_2 (upval), a2 (upval), a1 (upval), u2 (upval), u20 (upval), u36 (upval)
                        -- upvalues: u19 (upval), poll (upval)
                        u3_2 = 0

                        if a1_2.done then
                            if a1_2.error then
                                a2(a1_2.error.message or "Operation failed")
                                return
                            end

                            a1({status = "done", operation = a1_2})

                            return
                        end

                        if u20 <= u2 then
                            a1({status = "timed_out", operationId = u36})
                            return
                        end

                        task.delay(u19, poll)
                    end)):catch(function(a1)
                        -- Line: 170
                        -- upvalues: u3_2 (upval), u19 (upval), poll (upval), a2 (upval)
                        u3_2 = u3_2 + 1

                        if u3_2 <= 3 then
                            task.delay(u19 * math.pow(2, u3_2 - 1), poll)
                            return
                        end

                        a2(a1)
                    end)
                end

                poll()
            end))
        end,
        pollModeration = function(a1, a2)
            -- Line: 185
            -- upvalues: resolvePollSchedule (upval), Promise (upval), fetchAssetUserAuth (upval), u7 (val)
            -- upvalues: StatusCodes (upval)
            -- types: a1: string
            local u4, u5 = resolvePollSchedule(a2)
            return Promise.new(function(a1_2, a2, a3)
                -- Line: 188
                -- upvalues: u5 (val), a1 (val), u4 (val), fetchAssetUserAuth (upval), u7 (upval), StatusCodes (upval)
                local u3 = false
                local u4_2 = nil
                local u5_2 = nil
                local u6 = 0
                local u7_2 = 0

                a3(function() -- Line: 195; upvalues: u3 (ref), u4_2 (ref), u5_2 (ref)
                    u3 = true

                    if u4_2 ~= nil then
                        u4_2:cancel()
                    end

                    if u5_2 ~= nil then
                        task.cancel(u5_2)
                    end
                end)

                local u11 = nil

                local function pollAfter(a1_3)
                    -- Line: 207
                    -- upvalues: u6 (ref), u5 (upval), a1_2 (val), a1 (upval), u5_2 (ref), u11 (ref)
                    -- types: a1_3: number
                    local v1 = u6 + a1_3

                    if u5 <= v1 then
                        a1_2({status = "timed_out", assetId = a1})
                        return
                    end

                    u6 = u6 + a1_3
                    u5_2 = task.delay(a1_3, u11)
                end

                local function retryAfterFailure()
                    -- Line: 217
                    -- upvalues: u7_2 (ref), u4 (upval), u6 (ref), u5 (upval), a1_2 (val), a1 (upval), u5_2 (ref)
                    -- upvalues: u11 (ref)
                    u7_2 = u7_2 + 1
                    local v1 = u4 * math.pow(2, (math.min(u7_2, 3)) - 1)
                    local v2 = u6 + v1

                    if u5 <= v2 then
                        a1_2({status = "timed_out", assetId = a1})
                        return
                    end

                    u6 = u6 + v1
                    u5_2 = task.delay(v1, u11)
                end

                function u11()
                    -- Line: 224
                    -- upvalues: u5_2 (ref), u3 (ref), fetchAssetUserAuth (upval), a1 (upval), u7 (upval), u4_2 (ref)
                    -- upvalues: u7_2 (ref), u4 (upval), u6 (ref), u5 (upval), a1_2 (val), u11 (ref)
                    -- upvalues: StatusCodes (upval)
                    u5_2 = nil

                    if u3 then
                        return
                    end

                    local v1 = fetchAssetUserAuth.getAsset(a1, "moderationResult", u7)
                    u4_2 = v1

                    v1:andThen(
                        function(a1_3)
                            -- Line: 233
                            -- upvalues: u3 (upval), u7_2 (upval), u4 (upval), u6 (upval), u5 (upval), a1_2 (upval)
                            -- upvalues: a1 (upval), u5_2 (upval), u11 (upval)
                            local moderationState

                            if u3 then
                                return
                            end

                            if typeof(a1_3) ~= "table" then
                                u7_2 = u7_2 + 1
                                local v1 = u4 * math.pow(2, (math.min(u7_2, 3)) - 1)
                                local v2 = u6 + v1

                                if u5 <= v2 then
                                    a1_2({status = "timed_out", assetId = a1})
                                    return
                                end

                                u6 = u6 + v1
                                u5_2 = task.delay(v1, u11)

                                return
                            end

                            u7_2 = 0
                            local moderationResult = a1_3.moderationResult

                            if (if not moderationResult then nil else moderationResult.moderationState)
                                == "Approved" then
                                a1_2({status = "approved", asset = a1_3})
                                return
                            end

                            if moderationState ~= nil and moderationState ~= "Reviewing" then
                                a1_2({status = "rejected", asset = a1_3})
                                return
                            end

                            local v3 = u4
                            local v4 = u6 + v3

                            if u5 <= v4 then
                                a1_2({status = "timed_out", assetId = a1})
                                return
                            end

                            u6 = u6 + v3
                            u5_2 = task.delay(v3, u11)
                        end,
                        function(a1_3)
                            -- Line: 252
                            -- upvalues: u3 (upval), StatusCodes (upval), a1_2 (upval), a1 (upval), u7_2 (upval)
                            -- upvalues: u4 (upval), u6 (upval), u5 (upval), u5_2 (upval), u11 (upval)
                            -- types: a1_3: table
                            local v1

                            if u3 then
                                return
                            end

                            local response = if typeof(a1_3) ~= "table" then nil else a1_3.response

                            if response ~= nil then
                                local statusCode = response.statusCode
                                v1 = false

                                if StatusCodes.BAD_REQUEST <= statusCode then
                                    v1 = false

                                    if statusCode < StatusCodes.INTERNAL_SERVER_ERROR then
                                        v1 = false

                                        if statusCode ~= StatusCodes.REQUEST_TIMEOUT then
                                            v1 = statusCode ~= StatusCodes.TOO_MANY_REQUESTS
                                        end
                                    end
                                end

                                if v1 then
                                    a1_2({
                                        status = "failed",
                                        assetId = a1,
                                        statusCode = response.statusCode,
                                    })
                                    return
                                end
                            end

                            u7_2 = u7_2 + 1
                            v1 = u4 * math.pow(2, (math.min(u7_2, 3)) - 1)
                            local v2 = u6 + v1

                            if u5 <= v2 then
                                a1_2({status = "timed_out", assetId = a1})
                                return
                            end

                            u6 = u6 + v1
                            u5_2 = task.delay(v1, u11)
                        end
                    )
                end

                u11()
            end)
        end,
        getOperation = u15.getCachedItem,
        fetchOperation = u15.fetchItem,
        getAndFetchOperation = function(a1) -- Line: 285; upvalues: u15 (val), ALWAYS_REFRESH (upval); types: a1: string
            return u15.getAndFetchItem(a1, ALWAYS_REFRESH)
        end,
        refreshOperation = function(a1) -- Line: 89; upvalues: fetchAssetUserAuth (upval), u3 (val), u11 (val); types: a1: string
            return (fetchAssetUserAuth.fetchOperation(a1, u3)):andThen(function(a1_2)
                -- Line: 90
                -- upvalues: u11 (upval), a1 (val)
                u11.updateItem(a1, a1_2)
                return a1_2
            end)
        end,
        updateOperation = u11.updateItem,
        clear = u15.clear,
        dispose = u15.dispose,
    }
end