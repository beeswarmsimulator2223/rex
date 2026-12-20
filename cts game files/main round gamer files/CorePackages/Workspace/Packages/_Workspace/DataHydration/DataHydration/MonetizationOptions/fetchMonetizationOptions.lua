-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.MonetizationOptions.fetchMonetizationOptions
-- Decompile time: 32.74 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent

require(Parent.HttpClient)

local Http = require(Parent.Http)
local StatusCodes = Http.StatusCodes
local Promise = require(Parent.Promise)
local t = require(Parent.t)
local UrlBuilder = require(Parent.UrlBuilder)
local creatorApiHttp = require(DataHydration.creatorApiHttp)

require(script.Parent.MonetizationOptionsTypes)

local fetchGamePassConfig = require(DataHydration.GamePassConfig.fetchGamePassConfig)
require(DataHydration.GamePassConfig.GamePassConfigTypes)

local u51 = t.interface({
    status = t.union(t.literal("Disabled"), t.literal("Pending"), t.literal("Accepted")),
})
local v1 = t.interface({
    errorCode = t.optional(t.string),
    errorMessage = t.optional(t.string),
    field = t.optional(t.string),
    hint = t.optional(t.string),
})
local u76 = t.interface({
    errors = t.array(
        (t.interface({productId = t.integer, error = v1}))
    ),
})
local u86 = t.interface({
    errors = t.array(
        (t.interface({gamePassId = t.integer, error = v1}))
    ),
})
local v2 = t.interface({
    shopId = t.integer,
    entryPoints = t.array(
        (t.interface({name = t.string, isEnabled = t.boolean}))
    ),
})
local u110 = t.interface({
    shopId = t.integer,
    status = t.union(t.literal("Draft"), t.literal("Active")),
})
local u116 = t.interface({shops = t.array(v2)})
local u122 = t.interface({createdCategories = t.array(t.table)})
local u126 = t.interface({monetizeExperience = t.boolean})
local u143 = t.interface({
    status = t.union(t.literal("Invalid"), t.literal("NotMigrated"), t.literal("Migrating"), t.literal("Migrated")),
})
local u152 = t.interface({permissions = t.optional(t.map(t.string, t.boolean))})

local function validateResponse(a1, a2, a3) -- Line: 87; types: a1: string, a2: function
    local v1, v2 = a2(a3)
    assert(v1, (("Invalid %* response: %*"):format(a1, (tostring(v2)))))

    return a3
end

local function decodeManagedPricingResponse(a1) -- Line: 93; upvalues: u51 (val)
    local v1, v2 = u51(a1)
    assert(v1, (("Invalid Managed Pricing response: %*"):format((tostring(v2)))))

    return a1
end

local function decodeBulkDeveloperProductUpdateResponse(a1) -- Line: 97; upvalues: u76 (val)
    local v1, v2 = u76(a1)
    assert(v1, (("Invalid bulk developer product update response: %*"):format((tostring(v2)))))

    return a1
end

local function decodeBulkGamePassUpdateResponse(a1, a2) -- Line: 105; upvalues: u86 (val); types: a1: table
    local v1, v2 = u86(a2)
    assert(v1, (("Invalid bulk Game Pass update response: %*"):format((tostring(v2)))))

    local v3 = a2
    local v4 = {}

    for i, j in v3.errors do
        assert(a1[j.gamePassId], "Bulk Game Pass update error has an unexpected ID")
        assert(not v4[j.gamePassId], "Bulk Game Pass update error has a duplicate ID")

        v4[j.gamePassId] = true
    end

    return v3
end

local function decodeCreatedShop(a1) -- Line: 120; upvalues: u110 (val)
    local v1, v2 = u110(a1)
    assert(v1, (("Invalid created Shop response: %*"):format((tostring(v2)))))

    return a1
end

local function decodeShopListResponse(a1) -- Line: 124; upvalues: u116 (val)
    local v1, v2 = u116(a1)
    assert(v1, (("Invalid Shop list response: %*"):format((tostring(v2)))))

    return a1
end

local function decodeUniversePermissionResponse(a1) -- Line: 128; upvalues: u126 (val)
    local v1, v2 = u126(a1)
    assert(v1, (("Invalid universe permission response: %*"):format((tostring(v2)))))

    return {canMonetize = a1.monetizeExperience}
end

local function decodeGroupMigrationResponse(a1) -- Line: 133; upvalues: u143 (val)
    local v1, v2 = u143(a1)
    assert(v1, (("Invalid group migration response: %*"):format((tostring(v2)))))

    return a1
end

local function decodeGroupPermissionResponse(a1) -- Line: 137; upvalues: u152 (val)
    local v1, v2 = u152(a1)
    assert(v1, (("Invalid group permission response: %*"):format((tostring(v2)))))

    local v3 = a1
    local v4 = {}
    v1 = false

    if v3.permissions ~= nil then
        v1 = v3.permissions.canMonetize == true
    end

    v4.canMonetize = v1

    return v4
end

local function decodeBatchUpdateShopItemsResponse(a1) -- Line: 142; upvalues: u122 (val)
    local v1, v2 = u122(a1)
    assert(v1, (("Invalid Shop item update response: %*"):format((tostring(v2)))))

    return a1
end

local function decodeEmptyResponse(a1) -- Line: 146
    return nil
end

local function transportOptions(a1) -- Line: 150; types: a1: table?
    local v1 = a1 or {}
    return {
        retryReads = false,
        network = v1.network,
        readNetwork = v1.readNetwork,
        mutatingNetwork = v1.mutatingNetwork,
        baseUrl = v1.baseUrl,
    }
end

local function resolveBase(a1)
    -- Line: 161
    -- upvalues: creatorApiHttp (val), transportOptions (val)
    -- types: a1: table?
    return creatorApiHttp.baseUrl((transportOptions(a1)))
end

local function get(a1, a2, a3, a4)
    -- Line: 165
    -- upvalues: creatorApiHttp (val), transportOptions (val)
    -- types: a1: string, a2: string, a3: table?, a4: function
    return creatorApiHttp.get(transportOptions(a3), a1, a2, a4)
end

local function mutate(a1, a2, a3, a4, a5, a6)
    -- Line: 169
    -- upvalues: transportOptions (val), creatorApiHttp (val)
    -- types: a1: string, a2: string, a4: string, a5: table?, a6: function
    return creatorApiHttp.json(creatorApiHttp.mutatingNetwork((transportOptions(a5))), a1, a2, a3, a4, creatorApiHttp.jsonDecoder(a6))
end

local v3 = {
    getManagedPricing = function(a1, a2)
        -- Line: 190
        -- upvalues: creatorApiHttp (val), transportOptions (val), get (val), decodeManagedPricingResponse (val)
        -- types: a1: number, a2: table?
        return get(("%s/price-configuration-api/v1/universes/%d/managed-pricing"):format(creatorApiHttp.baseUrl((transportOptions(a2))), a1), "monetization-options.managed-pricing.get", a2, decodeManagedPricingResponse)
    end,
    acceptManagedPricing = function(a1, a2)
        -- Line: 203
        -- upvalues: creatorApiHttp (val), transportOptions (val), mutate (val), decodeEmptyResponse (val)
        -- types: a1: number, a2: table?
        return mutate("POST", ("%s/price-configuration-api/v1/universes/%d/managed-pricing:accept"):format(creatorApiHttp.baseUrl((transportOptions(a2))), a1), nil, "monetization-options.managed-pricing.accept", a2, decodeEmptyResponse)
    end,
    updateDeveloperProductsManagedPricing = function(a1, a2, a3, a4)
        -- Line: 215
        -- upvalues: creatorApiHttp (val), transportOptions (val), Promise (val)
        -- upvalues: decodeBulkDeveloperProductUpdateResponse (val)
        -- types: a1: number, a2: table, a3: boolean, a4: table?
        local updateNextBatch
        local u9 = creatorApiHttp.baseUrl((transportOptions(a4)))
        local u10 = {}
        local u11 = 1

        function updateNextBatch()
            -- Line: 226
            -- upvalues: u11 (ref), a2 (val), a3 (val), Promise (upval), u10 (val), u9 (val), a1 (val), a4 (val)
            -- upvalues: decodeBulkDeveloperProductUpdateResponse (upval), transportOptions (upval)
            -- upvalues: creatorApiHttp (upval), updateNextBatch (val)
            local v1 = {}

            for i = u11, (math.min(u11 + 30 - 1, #a2)) do
                table.insert(
                    v1,
                    {productId = a2[i], changedProperties = {isManagedPricingEnabled = a3}}
                )
            end

            if #v1 == 0 then
                return Promise.resolve({errors = u10})
            end

            u11 = u11 + #v1
            local v2 = ("%s/developer-products/v1/universes/%d/developer-products"):format(u9, a1)
            local v3 = decodeBulkDeveloperProductUpdateResponse
            local v4 = transportOptions(a4)

            return (creatorApiHttp.json(
                creatorApiHttp.mutatingNetwork(v4),
                "PATCH",
                v2,
                {developerProductUpdates = v1},
                "monetization-options.managed-pricing.update-products",
                (creatorApiHttp.jsonDecoder(v3))
            )):andThen(function(a1) -- Line: 245; upvalues: u10 (upval), updateNextBatch (upval)
                for i, j in a1.errors or {} do
                    table.insert(u10, j)
                end

                return updateNextBatch()
            end)
        end

        return (updateNextBatch())
    end,
}

local function bulkUpdateGamePasses(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 255
    -- upvalues: creatorApiHttp (val), transportOptions (val), Promise (val), fetchGamePassConfig (val)
    -- upvalues: decodeBulkGamePassUpdateResponse (val), StatusCodes (val)
    -- types: a1: number, a2: table, a3: string, a4: table, a5: function, a6: string, a7: table?
    local updateNextBatch
    local u12 = creatorApiHttp.baseUrl((transportOptions(a7)))
    local u15 = table.clone(a2)
    local u16 = {baseUrl = u12}
    u16.network = creatorApiHttp.readNetwork((transportOptions(a7)))
    local u23 = {}
    local u24 = {}
    local u25 = 1
    local u28 = table.freeze({errorMessage = "The local user changed while the bulk Game Pass request was running"})

    local function isRequestCurrent() -- Line: 273; upvalues: a7 (val)
        local v1 = true

        if a7 ~= nil then
            v1 = true

            if a7.isRequestCurrent ~= nil then
                v1 = a7.isRequestCurrent()
            end
        end

        return v1
    end

    local function appendSessionChanged(a1, a2)
        -- Line: 276
        -- upvalues: u24 (val), u28 (val)
        -- types: a1: table, a2: table?
        local v1
        local v2 = nil
        local v3 = nil
        local v4 = a2

        for i, j in a1, v2, v3 do
            v1 = if v4 == nil then nil else v4[j]
            table.insert(
                u24,
                if v1 == nil then
                    {status = "unverified", reason = "session_changed", gamePassId = j, error = u28}
                else
                    {
                        status = "failed",
                        reason = "service_error",
                        gamePassId = j,
                        error = v1.error,
                    }
            )
        end
    end

    function updateNextBatch()
        -- Line: 300
        -- upvalues: a7 (val), u25 (ref), u15 (val), appendSessionChanged (val), Promise (upval), u23 (val), u24 (val)
        -- upvalues: a3 (val), a4 (val), updateNextBatch (val), fetchGamePassConfig (upval), a1 (val), u16 (val)
        -- upvalues: a5 (val), u12 (val), a6 (val), decodeBulkGamePassUpdateResponse (upval), transportOptions (upval)
        -- upvalues: creatorApiHttp (upval), StatusCodes (upval)
        local v1 = true

        if a7 ~= nil then
            v1 = true

            if a7.isRequestCurrent ~= nil then
                v1 = a7.isRequestCurrent()
            end
        end

        if not v1 then
            v1 = {}
            local v2 = u25
            local v3 = #u15

            for n = v2, v3 do
                table.insert(v1, u15[n])
            end

            u25 = #u15 + 1
            appendSessionChanged(v1)

            return Promise.resolve({errors = u23, results = u24})
        end

        local u40 = {}
        local u41 = {}

        for i = u25, (math.min(u25 + 30 - 1, #u15)) do
            table.insert(u41, u15[i])

            table.insert(
                u40,
                {gamePassId = u15[i], changedPropertyNames = {a3}, changedProperties = a4}
            )
        end

        if #u40 == 0 then
            return Promise.resolve({errors = u23, results = u24})
        end

        u25 = u25 + #u40
        local u86 = {}

        for j, k in u40 do
            u86[k.gamePassId] = true
        end

        local function readBack(a1_2, a2)
            -- Line: 328
            -- upvalues: u23 (upval), u40 (val), a7 (upval), appendSessionChanged (upval), u41 (val)
            -- upvalues: updateNextBatch (upval), fetchGamePassConfig (upval), a1 (upval), u16 (upval), u24 (upval)
            -- upvalues: a5 (upval)
            -- types: a1_2: table?
            local u2 = {}
            local v1 = {}

            if a1_2 ~= nil then
                for i, j in a1_2.errors do
                    table.insert(u23, j)

                    u2[j.gamePassId] = j
                end
            end

            for k, n in u40 do
                if u2[n.gamePassId] == nil then
                    table.insert(v1, n.gamePassId)
                end
            end

            local v2 = true

            if a7 ~= nil then
                v2 = true

                if a7.isRequestCurrent ~= nil then
                    v2 = a7.isRequestCurrent()
                end
            end

            if v2 then
                return (fetchGamePassConfig.batchGet(a1, v1, u16)):andThen(
                    function(a1)
                        -- Line: 346
                        -- upvalues: a7 (upval), appendSessionChanged (upval), u41 (upval), u2 (val)
                        -- upvalues: updateNextBatch (upval), u40 (upval), u24 (upval), a2 (val), a5 (upval)
                        local gamePassId, v1, v2, v3
                        local v4 = true

                        if a7 ~= nil then
                            v4 = true

                            if a7.isRequestCurrent ~= nil then
                                v4 = a7.isRequestCurrent()
                            end
                        end

                        if not v4 then
                            appendSessionChanged(u41, u2)
                            return updateNextBatch()
                        end

                        v4 = {}

                        for i, j in a1.gamePasses do
                            v4[j.gamePassId] = j
                        end

                        local v5 = nil
                        local v6 = nil

                        for k, n in u40, v5, v6 do
                            gamePassId = n.gamePassId
                            v2 = u2[gamePassId]
                            v3 = v4[gamePassId]

                            if v2 ~= nil then
                                table.insert(
                                    u24,
                                    {
                                        status = "failed",
                                        reason = "service_error",
                                        gamePassId = gamePassId,
                                        error = v2.error,
                                    }
                                )
                            elseif v3 ~= nil then
                                v1 = a5(v3)
                                table.insert(
                                    u24,
                                    {
                                        gamePassId = gamePassId,
                                        status = if not v1 then "unverified" else "confirmed",
                                        reason = if not v1 then "readback_mismatch" else nil,
                                        config = v3,
                                        mutationError = a2,
                                    }
                                )
                            else
                                table.insert(
                                    u24,
                                    {
                                        status = "unverified",
                                        reason = "readback_failed",
                                        gamePassId = gamePassId,
                                        mutationError = a2,
                                    }
                                )
                            end
                        end

                        return updateNextBatch()
                    end,
                    function(a1)
                        -- Line: 385
                        -- upvalues: a7 (upval), appendSessionChanged (upval), u41 (upval), u2 (val)
                        -- upvalues: updateNextBatch (upval), u40 (upval), u24 (upval), a2 (val)
                        local v1, v2
                        local v3 = true

                        if a7 ~= nil then
                            v3 = true

                            if a7.isRequestCurrent ~= nil then
                                v3 = a7.isRequestCurrent()
                            end
                        end

                        if not v3 then
                            appendSessionChanged(u41, u2)
                            return updateNextBatch()
                        end

                        local v4 = nil
                        local v5 = nil

                        for i, j in u40, v4, v5 do
                            v1 = u2[j.gamePassId]
                            v2 = if v1 == nil then
                                {
                                    status = "unverified",
                                    reason = "readback_failed",
                                    gamePassId = j.gamePassId,
                                    error = a1,
                                    mutationError = a2,
                                }
                            else
                                {
                                    status = "failed",
                                    reason = "service_error",
                                    gamePassId = j.gamePassId,
                                    error = v1.error,
                                }

                            table.insert(u24, v2)
                        end

                        return updateNextBatch()
                    end
                )
            end

            appendSessionChanged(u41, u2)

            return updateNextBatch()
        end

        local v4 = ("%s/game-passes/v1/game-passes/universes/%d/bulk-update"):format(u12, a1)
        local v5 = transportOptions(a7)

        return (creatorApiHttp.json(
            creatorApiHttp.mutatingNetwork(v5),
            "POST",
            v4,
            {gamePassUpdates = u40},
            a6,
            (creatorApiHttp.jsonDecoder(function(a1)
                -- Line: 419
                -- upvalues: decodeBulkGamePassUpdateResponse (upval), u86 (val)
                return (decodeBulkGamePassUpdateResponse(u86, a1))
            end))
        )):andThen(
            function(a1) -- Line: 422; upvalues: readBack (val); types: a1: table
                return readBack(a1, nil)
            end,
            function(a1)
                -- Line: 424
                -- upvalues: StatusCodes (upval), u15 (upval), u25 (upval), u40 (val), u24 (upval), u23 (upval)
                -- upvalues: updateNextBatch (upval), readBack (val)
                local responseCode = if typeof(a1) ~= "table" then nil else a1.responseCode

                if responseCode ~= nil
                    and StatusCodes.BAD_REQUEST <= responseCode
                    and responseCode < StatusCodes.INTERNAL_SERVER_ERROR
                    and responseCode ~= StatusCodes.REQUEST_TIMEOUT then
                    local v1 = true

                    if responseCode ~= StatusCodes.UNAUTHORIZED then
                        v1 = true

                        if responseCode ~= StatusCodes.FORBIDDEN then
                            v1 = responseCode == StatusCodes.TOO_MANY_REQUESTS
                        end
                    end

                    local v2 = if not v1 then u25 - 1 else #u15

                    for i = u25 - #u40, v2 do
                        table.insert(
                            u24,
                            {
                                status = "failed",
                                reason = "service_error",
                                gamePassId = u15[i],
                                error = a1,
                            }
                        )
                    end

                    if v1 then
                        return {errors = u23, results = u24}
                    end

                    return updateNextBatch()
                end

                return readBack(nil, a1)
            end
        )
    end

    return (updateNextBatch())
end

function v3.updateGamePassesManagedPricing(a1, a2, a3, a4)
    -- Line: 453
    -- upvalues: bulkUpdateGamePasses (val)
    -- types: a1: number, a2: table, a3: boolean, a4: table?
    return bulkUpdateGamePasses(
        a1,
        a2,
        "ManagedPricing",
        {ManagedPricing = a3},
        function(a1) -- Line: 464; upvalues: a3 (val)
            return a1.isManagedPricingEnabled == a3
        end,
        "monetization-options.managed-pricing.update-game-passes",
        a4
    )
end

function v3.updateGamePassesArchived(a1, a2, a3, a4)
    -- Line: 472
    -- upvalues: bulkUpdateGamePasses (val)
    -- types: a1: number, a2: table, a3: boolean, a4: table?
    return bulkUpdateGamePasses(
        a1,
        a2,
        "Archived",
        {Archived = a3},
        function(a1) -- Line: 478; upvalues: a3 (val)
            local v1 = false

            if a1.isArchived == a3 then
                v1 = not a3 or a1.isForSale == false
            end

            return v1
        end,
        "monetization-options.archive.update-game-passes",
        a4
    )
end

function v3.listShops(a1, a2)
    -- Line: 483
    -- upvalues: creatorApiHttp (val), transportOptions (val), UrlBuilder (val), get (val), decodeShopListResponse (val)
    -- types: a1: number, a2: table?
    return get(
        UrlBuilder.UrlBuilder.addQueryString(
            ("%s/shops-api/v1/shops"):format((creatorApiHttp.baseUrl((transportOptions(a2))))),
            {["scope.type"] = "Universe", ["scope.scopeId"] = tostring(a1)}
        ),
        "monetization-options.shops.list",
        a2,
        decodeShopListResponse
    )
end

function v3.createShop(a1, a2, a3)
    -- Line: 492
    -- upvalues: creatorApiHttp (val), transportOptions (val), mutate (val), decodeCreatedShop (val)
    -- types: a1: number, a2: boolean, a3: table?
    return mutate(
        "POST",
        ("%s/shops-api/v1/shops"):format((creatorApiHttp.baseUrl((transportOptions(a3))))),
        {
            scope = {type = "Universe", scopeId = tostring(a1)},
            entryPoints = {{name = "InExperienceGlobalIconEnabled", isEnabled = a2}},
        },
        "monetization-options.shops.create",
        a3,
        decodeCreatedShop
    )
end

function v3.setShopGlobalIcon(a1, a2, a3)
    -- Line: 504
    -- upvalues: creatorApiHttp (val), transportOptions (val), mutate (val), decodeBatchUpdateShopItemsResponse (val)
    -- types: a1: number, a2: boolean, a3: table?
    return mutate(
        "PATCH",
        ("%s/shops-api/v1/shops/%d/items"):format(creatorApiHttp.baseUrl((transportOptions(a3))), a1),
        {changedEntryPoints = {{name = "InExperienceGlobalIconEnabled", isEnabled = a2}}},
        "monetization-options.shops.update-global-icon",
        a3,
        decodeBatchUpdateShopItemsResponse
    )
end

function v3.getMonetizationPermission(a1, a2, a3, a4)
    -- Line: 511
    -- upvalues: creatorApiHttp (val), transportOptions (val), get (val), decodeUniversePermissionResponse (val)
    -- upvalues: Http (val), decodeGroupMigrationResponse (val), Promise (val), decodeGroupPermissionResponse (val)
    -- types: a1: number, a2: string, a3: number?, a4: table?
    local u9 = creatorApiHttp.baseUrl((transportOptions(a4)))

    if a2 == "Group" and a3 ~= nil then
        local groupsBaseUrl

        if not a4 then
            groupsBaseUrl = Http.Url.GROUPS_URL
        else
            groupsBaseUrl = a4.groupsBaseUrl

            if not groupsBaseUrl then
                groupsBaseUrl = Http.Url.GROUPS_URL
            end
        end

        local function getLegacyPermission()
            -- Line: 529
            -- upvalues: get (upval), u9 (val), a1 (val), a4 (val), decodeUniversePermissionResponse (upval)
            return get(("%s/orgs/v2/universes/%d/permissions/resolved"):format(u9, a1), "monetization-options.permission.universe", a4, decodeUniversePermissionResponse)
        end

        local v1 = ("%sv1/groups/%d/migration"):format(groupsBaseUrl, a3)

        return ((creatorApiHttp.get(transportOptions(a4), v1, "monetization-options.permission.group-migration", decodeGroupMigrationResponse)):catch(function(a1)
            -- Line: 543
            -- upvalues: Promise (upval)
            if type(a1) == "table" and a1.responseCode == 409 then
                return {status = "NotMigrated"}
            end

            return Promise.reject(a1)
        end)):andThen(function(a1_2)
            -- Line: 550
            -- upvalues: getLegacyPermission (val), get (upval), groupsBaseUrl (val), a3 (val), a1 (val), a4 (val)
            -- upvalues: decodeGroupPermissionResponse (upval)
            if a1_2.status ~= "Migrated" then
                return getLegacyPermission()
            end

            return get(("%sv2/groups/%d/universes/%d/permissions/resolved"):format(groupsBaseUrl, a3, a1), "monetization-options.permission.group", a4, decodeGroupPermissionResponse)
        end)
    end

    return get(("%s/orgs/v2/universes/%d/permissions/resolved"):format(u9, a1), "monetization-options.permission.universe", a4, decodeUniversePermissionResponse)
end

return v3