-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.MonetizationOptions.createMonetizationOptionsStore
-- Decompile time: 29.73 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent

require(Parent.HttpClient)

local Promise = require(Parent.Promise)
local FFlagBuildExperienceMonetizationManageKinds = require(DataHydration.Flags.FFlagBuildExperienceMonetizationManageKinds)
local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)
local createSingleEntityResolver = require(DataHydration.createSingleEntityResolver)
local DataHydrationUtils = require(DataHydration.DataHydrationUtils)

require(DataHydration.DataHydrationTypes)

local getGamePassConfigStore = require(DataHydration.GamePassConfig.getGamePassConfigStore)
require(DataHydration.GamePassConfig.GamePassConfigTypes)

local fetchMonetizationOptions = require(script.Parent.fetchMonetizationOptions)
require(script.Parent.MonetizationOptionsTypes)

local u51 = table.freeze({errorMessage = "The local user changed while the bulk Game Pass request was running"})

local function updateEntryPoint(a1, a2) -- Line: 61; types: a2: boolean
    local v1
    local v2 = table.clone(a1)
    local v3 = {}
    local v4 = false
    local entryPoints = a1.entryPoints or {}
    local v5 = nil
    local v6 = nil
    local v7 = a2

    for i, j in entryPoints, v5, v6 do
        v1 = table.clone(j)

        if v1.name == "InExperienceGlobalIconEnabled" then
            v1.isEnabled = v7
            v4 = true
        end

        table.insert(v3, v1)
    end

    if not v4 then
        table.insert(
            v3,
            {name = "InExperienceGlobalIconEnabled", isEnabled = v7}
        )
    end

    v2.entryPoints = v3

    return v2
end

return function(a1)
    -- Line: 83
    -- upvalues: DataHydrationUtils (val), u51 (val), Promise (val), createSingleEntityResolver (val)
    -- upvalues: fetchMonetizationOptions (val), createDataCache (val), createDataResolver (val), updateEntryPoint (val)
    -- upvalues: getGamePassConfigStore (val), FFlagBuildExperienceMonetizationManageKinds (val)
    -- types: a1: table?
    local u2 = a1

    if not u2 then
        u2 = {}
    end

    local function logError(a1, a2) -- Line: 85; upvalues: u2 (val); types: a1: string
        if u2.logError ~= nil then
            u2.logError(a1, a2)
            return
        end

        if typeof(a2) == "table" then
            warn((("[MonetizationOptions] %* request failed (responseCode=%*): %*"):format(a1, tostring(a2.responseCode), (tostring(a2.errorMessage)))))
            return
        end

        warn((("[MonetizationOptions] %* request failed: %*"):format(a1, (tostring(a2)))))
    end

    local u5 = {
        network = u2.network,
        readNetwork = u2.readNetwork,
        mutatingNetwork = u2.mutatingNetwork,
        baseUrl = u2.baseUrl,
        groupsBaseUrl = u2.groupsBaseUrl,
    }
    local getLocalPlayerUserId = u2.getLocalPlayerUserId

    if not getLocalPlayerUserId then
        getLocalPlayerUserId = DataHydrationUtils.getLocalPlayerUserId
    end

    local observeLocalPlayerUserId = u2.observeLocalPlayerUserId
        or DataHydrationUtils.observeLocalPlayerUserId
    local u18 = false
    local u19 = 0
    local u23 = observeLocalPlayerUserId(function() -- Line: 112; upvalues: u19 (ref)
        u19 = u19 + 1
    end)

    local function captureMutationToken() -- Line: 116; upvalues: getLocalPlayerUserId (val), u19 (ref)
        local v1 = getLocalPlayerUserId()

        if v1 == nil then
            return nil,
                {
                    outcome = "failed",
                    errorMessage = "A signed-in local user is required for bulk Game Pass mutations.",
                }
        end

        return {generation = u19, userId = v1}, nil
    end

    local function isTokenCurrent(a1)
        -- Line: 128
        -- upvalues: u18 (ref), u19 (ref), getLocalPlayerUserId (val)
        -- types: a1: table
        local v1 = not u18

        if v1 then
            v1 = false

            if a1.generation == u19 then
                v1 = a1.userId == getLocalPlayerUserId()
            end
        end

        return v1
    end

    local function isShopQueueCurrent(a1)
        -- Line: 131
        -- upvalues: u18 (ref), u19 (ref), getLocalPlayerUserId (val)
        -- types: a1: table
        local v1 = not u18

        if v1 then
            v1 = false

            if a1.generation == u19 then
                v1 = a1.userId == getLocalPlayerUserId()
            end
        end

        return v1
    end

    local function bulkFetchOptions(a1)
        -- Line: 135
        -- upvalues: u5 (val), u18 (ref), u19 (ref), getLocalPlayerUserId (val)
        -- types: a1: table
        return {
            network = u5.network,
            readNetwork = u5.readNetwork,
            mutatingNetwork = u5.mutatingNetwork,
            baseUrl = u5.baseUrl,
            groupsBaseUrl = u5.groupsBaseUrl,
            isRequestCurrent = function() -- Line: 142; upvalues: a1 (val), u18 (upval), u19 (upval), getLocalPlayerUserId (upval)
                local v1 = not u18

                if v1 then
                    v1 = false

                    if a1.generation == u19 then
                        v1 = a1.userId == getLocalPlayerUserId()
                    end
                end

                return v1
            end,
        }
    end

    local function guardBulkGamePassResult(a1, a2)
        -- Line: 148
        -- upvalues: u18 (ref), u19 (ref), getLocalPlayerUserId (val), u51 (upval)
        -- types: a1: table
        return a2:andThen(function(a1_2)
            -- Line: 152
            -- upvalues: a1 (val), u18 (upval), u19 (upval), getLocalPlayerUserId (upval), u51 (upval)
            local v1
            local v2 = not u18

            if v2 then
                v2 = false

                if a1.generation == u19 then
                    v2 = a1.userId == getLocalPlayerUserId()
                end
            end

            if v2 then
                return a1_2
            end

            v2 = {errors = a1_2.errors}
            v2.results = {}
            local v3 = nil
            local v4 = nil

            for i, j in a1_2.results, v3, v4 do
                v1 = table.clone(j)

                if j.status ~= "failed" then
                    v1.status = "unverified"
                    v1.reason = "session_changed"
                    v1.config = nil
                    v1.error = u51
                end

                table.insert(v2.results, v1)
            end

            return v2
        end)
    end

    local function runBulkGamePassMutation(a1, a2)
        -- Line: 171
        -- upvalues: u5 (val), captureMutationToken (val), Promise (upval), bulkFetchOptions (val), u18 (ref), u19 (ref)
        -- upvalues: getLocalPlayerUserId (val), u51 (upval)
        -- types: a1: table, a2: function
        if #a1 == 0 then
            return (a2(u5)), nil
        end

        local u8, v1 = captureMutationToken()

        if u8 == nil then
            return (Promise.reject(v1)), nil
        end

        return (a2((bulkFetchOptions(u8)))):andThen(function(a1)
            -- Line: 152
            -- upvalues: u8 (val), u18 (upval), u19 (upval), getLocalPlayerUserId (upval), u51 (upval)
            local v1
            local v2 = not u18

            if v2 then
                v2 = false

                if u8.generation == u19 then
                    v2 = u8.userId == getLocalPlayerUserId()
                end
            end

            if v2 then
                return a1
            end

            v2 = {errors = a1.errors}
            v2.results = {}
            local v3 = nil
            local v4 = nil

            for i, j in a1.results, v3, v4 do
                v1 = table.clone(j)

                if j.status ~= "failed" then
                    v1.status = "unverified"
                    v1.reason = "session_changed"
                    v1.config = nil
                    v1.error = u51
                end

                table.insert(v2.results, v1)
            end

            return v2
        end), u8
    end

    local u34 = {}
    local u35 = {}
    local v1 = {
        resolver = {
            replaceItems = true,
            logError = function(a1) -- Line: 194; upvalues: logError (val)
                logError("managed_pricing", a1)
            end,
        },
    }
    local u43 = createSingleEntityResolver(
        function(a1) -- Line: 188; upvalues: fetchMonetizationOptions (upval), u5 (val); types: a1: number
            return fetchMonetizationOptions.getManagedPricing(a1, u5)
        end,
        v1
    )
    local v2 = {
        resolver = {
            replaceItems = true,
            logError = function(a1) -- Line: 205; upvalues: logError (val)
                logError("shops", a1)
            end,
        },
    }
    local u49 = createSingleEntityResolver(
        function(a1) -- Line: 200; upvalues: fetchMonetizationOptions (upval), u5 (val); types: a1: number
            return fetchMonetizationOptions.listShops(a1, u5)
        end,
        v2
    )
    local u56 = createDataResolver({
        supportsMultiGet = false,
        replaceItems = true,
        cache = createDataCache(),
        logError = function(a1) -- Line: 215; upvalues: logError (val)
            logError("permission", a1)
        end,
        fetchFn = function(a1, a2)
            -- Line: 218
            -- upvalues: u34 (val), fetchMonetizationOptions (upval), u5 (val)
            -- types: a1: string
            local v1 = u34[a1]
            assert(v1 ~= nil, "Permission context must be set before fetching")

            return fetchMonetizationOptions.getMonetizationPermission(v1.universeId, v1.creatorType, v1.creatorTargetId, u5)
        end,
    })

    local function permissionKey(a1, a2, a3) -- Line: 229; upvalues: u34 (val); types: a1: number, a3: number?
        local v1 = ("%*:%*:%*"):format(a1, a2, a3 or 0)
        u34[v1] = {universeId = a1, creatorType = a2, creatorTargetId = a3}

        return v1
    end

    local function readBackShops(a1, a2, a3)
        -- Line: 269
        -- upvalues: u35 (val), u18 (ref), u19 (ref), getLocalPlayerUserId (val), Promise (upval)
        -- upvalues: fetchMonetizationOptions (upval), u5 (val), u49 (val), logError (val)
        -- types: a1: number, a3: table?
        if a3 == nil then
            return ((fetchMonetizationOptions.listShops(a1, u5)):andThen(function(a1_2)
                -- Line: 279
                -- upvalues: a3 (val), u35 (upval), a1 (val), u18 (upval), u19 (upval), getLocalPlayerUserId (upval)
                -- upvalues: Promise (upval), u49 (upval)
                if a3 == nil then
                    u49.update(a1, a1_2)
                    return a1_2
                end

                local v1 = u35[a1]

                if v1 == a3 then
                    v1 = not u18

                    if v1 then
                        v1 = false

                        if a3.generation == u19 then
                            v1 = a3.userId == getLocalPlayerUserId()
                        end
                    end

                    if v1 then
                        u49.update(a1, a1_2)
                        return a1_2
                    end
                end

                return Promise.reject({kind = "unverified", error = "Shop write was reset"})
            end)):catch(function(a1_2)
                -- Line: 286
                -- upvalues: a3 (val), u35 (upval), a1 (val), u18 (upval), u19 (upval), getLocalPlayerUserId (upval)
                -- upvalues: Promise (upval), logError (upval), u49 (upval), a2 (val)
                if a3 == nil then
                    logError("shops_readback", a1_2)

                    if a3 ~= nil and a3.overlapped then
                        if u35[a1] == a3 then
                            u49.cache.markItemsAsFailed({(tostring(a1))})
                        end

                        return Promise.reject({kind = "unverified", error = a1_2})
                    end

                    return a2
                end

                local v1 = u35[a1]

                if v1 == a3 then
                    v1 = not u18

                    if v1 then
                        v1 = false

                        if a3.generation == u19 then
                            v1 = a3.userId == getLocalPlayerUserId()
                        end
                    end

                    if v1 then
                        logError("shops_readback", a1_2)

                        if a3 ~= nil and a3.overlapped then
                            if u35[a1] == a3 then
                                u49.cache.markItemsAsFailed({(tostring(a1))})
                            end

                            return Promise.reject({kind = "unverified", error = a1_2})
                        end

                        return a2
                    end
                end

                return Promise.reject({kind = "unverified", error = a1_2})
            end)
        end

        if u35[a1] == a3 then
            local v1 = not u18

            if v1 then
                v1 = false

                if a3.generation == u19 then
                    v1 = a3.userId == getLocalPlayerUserId()
                end
            end

            if v1 then
                return ((fetchMonetizationOptions.listShops(a1, u5)):andThen(function(a1_2)
                    -- Line: 279
                    -- upvalues: a3 (val), u35 (upval), a1 (val), u18 (upval), u19 (upval), getLocalPlayerUserId (upval)
                    -- upvalues: Promise (upval), u49 (upval)
                    if a3 == nil then
                        u49.update(a1, a1_2)
                        return a1_2
                    end

                    local v1 = u35[a1]

                    if v1 == a3 then
                        v1 = not u18

                        if v1 then
                            v1 = false

                            if a3.generation == u19 then
                                v1 = a3.userId == getLocalPlayerUserId()
                            end
                        end

                        if v1 then
                            u49.update(a1, a1_2)
                            return a1_2
                        end
                    end

                    return Promise.reject({kind = "unverified", error = "Shop write was reset"})
                end)):catch(function(a1_2)
                    -- Line: 286
                    -- upvalues: a3 (val), u35 (upval), a1 (val), u18 (upval), u19 (upval), getLocalPlayerUserId (upval)
                    -- upvalues: Promise (upval), logError (upval), u49 (upval), a2 (val)
                    if a3 == nil then
                        logError("shops_readback", a1_2)

                        if a3 ~= nil and a3.overlapped then
                            if u35[a1] == a3 then
                                u49.cache.markItemsAsFailed({(tostring(a1))})
                            end

                            return Promise.reject({kind = "unverified", error = a1_2})
                        end

                        return a2
                    end

                    local v1 = u35[a1]

                    if v1 == a3 then
                        v1 = not u18

                        if v1 then
                            v1 = false

                            if a3.generation == u19 then
                                v1 = a3.userId == getLocalPlayerUserId()
                            end
                        end

                        if v1 then
                            logError("shops_readback", a1_2)

                            if a3 ~= nil and a3.overlapped then
                                if u35[a1] == a3 then
                                    u49.cache.markItemsAsFailed({(tostring(a1))})
                                end

                                return Promise.reject({kind = "unverified", error = a1_2})
                            end

                            return a2
                        end
                    end

                    return Promise.reject({kind = "unverified", error = a1_2})
                end)
            end
        end

        return Promise.reject({kind = "unverified", error = "Shop write session changed"})
    end

    local function performShopGlobalIcon(a1, a2, a3)
        -- Line: 303
        -- upvalues: u35 (val), u18 (ref), u19 (ref), getLocalPlayerUserId (val), Promise (upval), u49 (val)
        -- upvalues: fetchMonetizationOptions (upval), u5 (val), updateEntryPoint (upval), readBackShops (val)
        -- types: a1: number, a2: boolean, a3: table
        if u35[a1] == a3 then
            local v1 = not u18

            if v1 then
                v1 = false

                if a3.generation == u19 then
                    v1 = a3.userId == getLocalPlayerUserId()
                end
            end

            if v1 then
                local v2
                v1 = u49.get(a1).data(false)
                local shops = if v1 == nil then nil else v1.shops

                if (if shops == nil then nil else shops[1]) == nil then
                    return (fetchMonetizationOptions.createShop(a1, a2, u5)):andThen(
                        function(a1_2)
                            -- Line: 317
                            -- upvalues: updateEntryPoint (upval), a2 (val), u35 (upval), a1 (val), a3 (val)
                            -- upvalues: u18 (upval), u19 (upval), getLocalPlayerUserId (upval), Promise (upval)
                            -- upvalues: u49 (upval), readBackShops (upval)
                            local v1 = {
                                shops = {
                                    (updateEntryPoint(
                                        {shopId = a1_2.shopId, entryPoints = {}},
                                        a2
                                    )),
                                },
                            }
                            local v2 = u35[a1]

                            if v2 == a3 then
                                v2 = not u18

                                if v2 then
                                    v2 = false

                                    if a3.generation == u19 then
                                        v2 = a3.userId == getLocalPlayerUserId()
                                    end
                                end

                                if v2 then
                                    u49.update(a1, v1)
                                    return readBackShops(a1, v1, a3)
                                end
                            end

                            return Promise.reject({kind = "unverified", error = "Shop write was reset"})
                        end,
                        function(a1_2)
                            -- Line: 328
                            -- upvalues: u35 (upval), a1 (val), a3 (val), u18 (upval), u19 (upval)
                            -- upvalues: getLocalPlayerUserId (upval), Promise (upval)
                            local v1 = u35[a1]

                            if v1 == a3 then
                                v1 = not u18

                                if v1 then
                                    v1 = false

                                    if a3.generation == u19 then
                                        v1 = a3.userId == getLocalPlayerUserId()
                                    end
                                end

                                if v1 then
                                    return Promise.reject(a1_2)
                                end
                            end

                            return Promise.reject({kind = "unverified", error = a1_2})
                        end
                    )
                end

                local u54 = assert(v1, "Shop data must exist before an optimistic update")
                local v3 = table.clone(
                    u54.shops or {}
                )
                v3[1] = (updateEntryPoint(v2, a2))
                local u67 = {shops = v3}

                u49.update(a1, u67)

                return (fetchMonetizationOptions.setShopGlobalIcon(v2.shopId, a2, u5)):andThen(
                    function()
                        -- Line: 344
                        -- upvalues: a3 (val), u18 (upval), u19 (upval), getLocalPlayerUserId (upval), Promise (upval)
                        -- upvalues: readBackShops (upval), a1 (val), u67 (val)
                        local v1 = not u18

                        if v1 then
                            v1 = false

                            if a3.generation == u19 then
                                v1 = a3.userId == getLocalPlayerUserId()
                            end
                        end

                        if not v1 then
                            return Promise.reject({kind = "unverified", error = "Shop write session changed"})
                        end

                        return readBackShops(a1, u67, a3)
                    end,
                    function(a1_2)
                        -- Line: 349
                        -- upvalues: u35 (upval), a1 (val), a3 (val), u18 (upval), u19 (upval)
                        -- upvalues: getLocalPlayerUserId (upval), Promise (upval), u49 (upval), u54 (val)
                        local v1 = u35[a1]

                        if v1 == a3 then
                            v1 = not u18

                            if v1 then
                                v1 = false

                                if a3.generation == u19 then
                                    v1 = a3.userId == getLocalPlayerUserId()
                                end
                            end

                            if v1 then
                                u49.update(a1, u54)
                                return Promise.reject(a1_2)
                            end
                        end

                        return Promise.reject({kind = "unverified", error = a1_2})
                    end
                )
            end
        end

        return Promise.reject({kind = "unverified", error = "Shop write was reset"})
    end

    local function refreshGamePassInventory(a1, a2, a3, a4)
        -- Line: 395
        -- upvalues: u18 (ref), u19 (ref), getLocalPlayerUserId (val), u2 (val), getGamePassConfigStore (upval)
        -- upvalues: FFlagBuildExperienceMonetizationManageKinds (upval)
        -- types: a1: number, a2: table, a4: table?
        if #a2 == 0 then
            return a3
        end

        return a3:andThen(function(a1_2)
            -- Line: 404
            -- upvalues: a4 (val), u18 (upval), u19 (upval), getLocalPlayerUserId (upval), u2 (upval)
            -- upvalues: getGamePassConfigStore (upval), FFlagBuildExperienceMonetizationManageKinds (upval), a1 (val)
            if a4 ~= nil then
                local v1 = not u18

                if v1 then
                    v1 = false

                    if a4.generation == u19 then
                        v1 = a4.userId == getLocalPlayerUserId()
                    end
                end

                if v1 then
                    v1 = false

                    for i, j in a1_2.results do
                        if j.status ~= "failed" then
                            v1 = true
                            break
                        end
                    end

                    if not v1 then
                        return a1_2
                    end

                    local v2 = (if u2.getGamePassConfigStore == nil then getGamePassConfigStore else u2.getGamePassConfigStore)()

                    if FFlagBuildExperienceMonetizationManageKinds then
                        v2.refetchGamePasses(a1)
                        return a1_2
                    end

                    v2.clear()
                    v2.fetchGamePasses(a1)

                    return a1_2
                end
            end

            return a1_2
        end)
    end

    return {
        getManagedPricing = u43.get,
        fetchManagedPricing = u43.fetch,
        getAndFetchManagedPricing = u43.getAndFetch,
        getShops = u49.get,
        fetchShops = u49.fetch,
        getAndFetchShops = u49.getAndFetch,
        getAndFetchPermission = function(a1, a2, a3) -- Line: 239; upvalues: u56 (val), u34 (val); types: a1: number, a3: number?
            local getAndFetchItem = u56.getAndFetchItem
            local v1 = ("%*:%*:%*"):format(a1, a2, a3 or 0)
            u34[v1] = {universeId = a1, creatorType = a2, creatorTargetId = a3}

            return getAndFetchItem(v1)
        end,
        fetchPermission = function(a1, a2, a3) -- Line: 243; upvalues: u56 (val), u34 (val); types: a1: number, a3: number?
            local fetchItem = u56.fetchItem
            local v1 = ("%*:%*:%*"):format(a1, a2, a3 or 0)
            u34[v1] = {universeId = a1, creatorType = a2, creatorTargetId = a3}

            return fetchItem(v1)
        end,
        acceptManagedPricing = function(a1)
            -- Line: 247
            -- upvalues: fetchMonetizationOptions (upval), u5 (val), u43 (val)
            -- types: a1: number
            return (fetchMonetizationOptions.acceptManagedPricing(a1, u5)):andThen(function(a1_2)
                -- Line: 248
                -- upvalues: u43 (upval), a1 (val)
                u43.update(
                    a1,
                    {status = "Accepted"}
                )
                return a1_2
            end)
        end,
        ensureManagedPricingAccepted = function(a1)
            -- Line: 254
            -- upvalues: fetchMonetizationOptions (upval), u5 (val), u43 (val), Promise (upval)
            -- types: a1: number
            return (fetchMonetizationOptions.getManagedPricing(a1, u5)):andThen(function(a1_2)
                -- Line: 255
                -- upvalues: u43 (upval), a1 (val), Promise (upval), fetchMonetizationOptions (upval), u5 (upval)
                u43.update(a1, a1_2)

                if a1_2.status == "Accepted" then
                    return true
                end

                if a1_2.status == "Disabled" then
                    return Promise.reject("Managed pricing is not available for this experience.")
                end

                local u13 = a1

                return ((fetchMonetizationOptions.acceptManagedPricing(u13, u5)):andThen(function(a1)
                    -- Line: 248
                    -- upvalues: u43 (upval), u13 (val)
                    u43.update(
                        u13,
                        {status = "Accepted"}
                    )
                    return a1
                end)):andThen(function() -- Line: 263
                    return true
                end)
            end)
        end,
        updateDeveloperProductsManagedPricing = function(a1, a2, a3) -- Line: 463; upvalues: fetchMonetizationOptions (upval), u5 (val)
            return fetchMonetizationOptions.updateDeveloperProductsManagedPricing(a1, a2, a3, u5)
        end,
        updateGamePassesManagedPricing = function(a1, a2, a3)
            -- Line: 466
            -- upvalues: refreshGamePassInventory (val), runBulkGamePassMutation (val), fetchMonetizationOptions (upval)
            return refreshGamePassInventory(
                a1,
                a2,
                runBulkGamePassMutation(
                    a2,
                    function(a1_2)
                        -- Line: 470
                        -- upvalues: fetchMonetizationOptions (upval), a1 (val), a2 (val), a3 (val)
                        return fetchMonetizationOptions.updateGamePassesManagedPricing(a1, a2, a3, a1_2)
                    end
                )
            )
        end,
        updateGamePassesArchived = function(a1, a2, a3)
            -- Line: 475
            -- upvalues: refreshGamePassInventory (val), runBulkGamePassMutation (val), fetchMonetizationOptions (upval)
            return refreshGamePassInventory(
                a1,
                a2,
                runBulkGamePassMutation(
                    a2,
                    function(a1_2)
                        -- Line: 479
                        -- upvalues: fetchMonetizationOptions (upval), a1 (val), a2 (val), a3 (val)
                        return fetchMonetizationOptions.updateGamePassesArchived(a1, a2, a3, a1_2)
                    end
                )
            )
        end,
        setShopGlobalIcon = function(a1, a2)
            -- Line: 358
            -- upvalues: u35 (val), u18 (ref), u19 (ref), getLocalPlayerUserId (val), Promise (upval)
            -- upvalues: performShopGlobalIcon (val)
            -- types: a1: number, a2: boolean
            local v1 = u35[a1]

            if v1 ~= nil then
                local v2 = not u18

                if v2 then
                    v2 = false

                    if v1.generation == u19 then
                        v2 = v1.userId == getLocalPlayerUserId()
                    end
                end

                if not v2 then
                    u35[a1] = nil
                end
            end

            local u28 = u35[a1]

            if u28 == nil then
                u28 = {
                    pending = 0,
                    overlapped = false,
                    tail = Promise.resolve(),
                    generation = u19,
                    userId = getLocalPlayerUserId(),
                }
                u35[a1] = u28
            end

            if 0 < u28.pending then
                u28.overlapped = true
            end

            u28.pending = u28.pending + 1
            local v3 = u28.tail:andThen(function()
                -- Line: 378
                -- upvalues: performShopGlobalIcon (upval), a1 (val), a2 (val), u28 (ref)
                return performShopGlobalIcon(a1, a2, u28)
            end)
            u28.tail = v3:andThen(
                function() -- Line: 381; upvalues: u28 (ref), u35 (upval), a1 (val)
                    local v1 = u28
                    v1.pending = v1.pending - 1

                    if u28.pending == 0 and u35[a1] == u28 then
                        u35[a1] = nil
                    end
                end,
                function() -- Line: 386; upvalues: u28 (ref), u35 (upval), a1 (val)
                    local v1 = u28
                    v1.pending = v1.pending - 1

                    if u28.pending == 0 and u35[a1] == u28 then
                        u35[a1] = nil
                    end
                end
            )

            return v3
        end,
        clear = function() -- Line: 433; upvalues: u43 (val), u49 (val), u56 (val), u34 (val), u35 (val)
            u43.clear()
            u49.clear()
            u56.clear()
            table.clear(u34)
            table.clear(u35)
        end,
        dispose = function()
            -- Line: 441
            -- upvalues: u18 (ref), u19 (ref), u23 (val), u43 (val), u49 (val), u56 (val), u34 (val), u35 (val)
            u18 = true
            u19 = u19 + 1

            u23()
            u43.dispose()
            u49.dispose()
            u56.dispose()
            table.clear(u34)
            table.clear(u35)
        end,
    }
end