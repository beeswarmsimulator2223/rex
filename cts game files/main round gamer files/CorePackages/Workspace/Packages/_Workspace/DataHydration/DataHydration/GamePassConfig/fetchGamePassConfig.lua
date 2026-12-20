-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.GamePassConfig.fetchGamePassConfig
-- Decompile time: 13.89 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Promise = require(Parent.Promise)
local StatusCodes = require(Parent.Http).StatusCodes
local creatorApiHttp = require(DataHydration.creatorApiHttp)

require(script.Parent.GamePassConfigTypes)

local incompleteListCode = require(script.Parent.incompleteListCode)
local FFlagDataHydrationPreserveIncompleteCatalogResults = require(DataHydration.Flags.FFlagDataHydrationPreserveIncompleteCatalogResults)

local function collectionUrl(a1, a2) -- Line: 19; types: a1: string, a2: number
    return ("%s/game-passes/v1/universes/%d/game-passes"):format(a1, a2)
end

local function passUrl(a1, a2, a3) -- Line: 23; types: a1: string, a2: number, a3: number
    return ("%s/%d"):format(("%s/game-passes/v1/universes/%d/game-passes"):format(a1, a2), a3)
end

local function requestParts(a1) -- Line: 27; upvalues: creatorApiHttp (val)
    local v1 = {}

    if a1.name ~= nil then
        table.insert(
            v1,
            {name = "name", value = a1.name}
        )
    end

    if a1.description ~= nil then
        table.insert(
            v1,
            {name = "description", value = a1.description}
        )
    end

    if a1.priceInRobux ~= nil then
        table.insert(
            v1,
            {name = "price", value = tostring(a1.priceInRobux)}
        )
    end

    if a1.isForSale ~= nil then
        table.insert(
            v1,
            {name = "isForSale", value = tostring(a1.isForSale)}
        )
    end

    if a1.isManagedPricingEnabled ~= nil then
        table.insert(
            v1,
            {name = "isManagedPricingEnabled", value = tostring(a1.isManagedPricingEnabled)}
        )
    end

    if a1.imageFile ~= nil then
        table.insert(v1, (creatorApiHttp.imagePart(a1.imageFile)))
    end

    return v1
end

local v1 = {}

local function listPage(a1, a2, a3)
    -- Line: 52
    -- upvalues: creatorApiHttp (val), collectionUrl (val)
    -- types: a1: number, a2: string?
    return creatorApiHttp.get(
        a3,
        creatorApiHttp.withQuery(
            ("%s/creator"):format((collectionUrl(creatorApiHttp.baseUrl(a3), a1))),
            {pageToken = a2}
        ),
        "game-pass.list",
        function(a1) -- Line: 61
            return a1
        end
    )
end

function v1.list(a1, a2)
    -- Line: 66
    -- upvalues: listPage (val), FFlagDataHydrationPreserveIncompleteCatalogResults (val), Promise (val)
    -- upvalues: incompleteListCode (val)
    -- types: a1: number
    local fetchNext
    local u2 = {}
    local u3 = {}
    local u4 = {}

    function fetchNext(a1_2, a2_2)
        -- Line: 71
        -- upvalues: listPage (upval), a1 (val), a2 (val), FFlagDataHydrationPreserveIncompleteCatalogResults (upval)
        -- upvalues: u4 (val), u2 (val), u3 (val), Promise (upval), incompleteListCode (upval), fetchNext (val)
        -- types: a1_2: string?, a2_2: number
        return (listPage(a1, a1_2, a2)):andThen(function(a1)
            -- Line: 72
            -- upvalues: FFlagDataHydrationPreserveIncompleteCatalogResults (upval), u4 (upval), u2 (upval), u3 (upval)
            -- upvalues: a2_2 (val), Promise (upval), incompleteListCode (upval), fetchNext (upval)
            local v1 = nil
            local v2 = nil

            for i, j in a1.gamePasses, v1, v2 do
                if FFlagDataHydrationPreserveIncompleteCatalogResults then
                    assert(not u4[j.gamePassId], "Game Pass list contains a duplicate ID")

                    u4[j.gamePassId] = true
                end

                table.insert(u2, j)
            end

            local nextPageToken = a1.nextPageToken

            if nextPageToken ~= nil and nextPageToken ~= "" then
                if not u3[nextPageToken] and not (a2_2 >= 50) then
                    u3[nextPageToken] = true
                    return fetchNext(nextPageToken, a2_2 + 1)
                end

                return Promise.reject({
                    code = incompleteListCode,
                    message = if not u3[nextPageToken] then "Page limit reached" else "Repeated page token",
                    gamePasses = u2,
                    nextPageToken = nextPageToken,
                })
            end

            return {gamePasses = u2}
        end)
    end

    return fetchNext(nil, 1)
end

function v1.get(a1, a2, a3)
    -- Line: 105
    -- upvalues: creatorApiHttp (val), passUrl (val)
    -- types: a1: number, a2: number
    return creatorApiHttp.get(
        a3,
        ("%s/creator"):format((passUrl(creatorApiHttp.baseUrl(a3), a1, a2))),
        "game-pass.get",
        function(a1) -- Line: 114; upvalues: a2 (val)
            assert(a1.gamePassId == a2, "Game Pass response ID does not match the requested ID")
            return a1
        end
    )
end

function v1.batchGet(a1, a2, a3)
    -- Line: 122
    -- upvalues: creatorApiHttp (val), collectionUrl (val)
    -- types: a1: number, a2: table
    return creatorApiHttp.json(
        creatorApiHttp.mutatingNetwork(a3),
        "POST",
        ("%s/creator:batchGet"):format((collectionUrl(creatorApiHttp.baseUrl(a3), a1))),
        {gamePassIds = a2},
        "game-pass.batch-get",
        creatorApiHttp.jsonDecoder(function(a1) -- Line: 133; upvalues: a2 (val)
            local v1 = {}

            for i, j in a2 do
                v1[j] = true
            end

            for k, n in a1.gamePasses do
                assert(v1[n.gamePassId], "Game Pass batch contains an unexpected or duplicate ID")

                v1[n.gamePassId] = nil
            end

            return a1
        end)
    )
end

function v1.create(a1, a2, a3) -- Line: 148; upvalues: requestParts (val), creatorApiHttp (val); types: a1: number
    return creatorApiHttp.multipart(
        creatorApiHttp.mutatingNetwork(a3),
        "POST",
        ("%s/game-passes/v1/universes/%d/game-passes"):format(creatorApiHttp.baseUrl(a3), a1),
        requestParts({
            name = a2.name,
            description = a2.description,
            priceInRobux = a2.priceInRobux,
            isForSale = if a2.isForSale == nil then false else a2.isForSale,
            isManagedPricingEnabled = a2.isManagedPricingEnabled,
            imageFile = a2.imageFile,
        }),
        "game-pass.create",
        creatorApiHttp.jsonDecoder(function(a1) -- Line: 167
            local v1 = false

            if type(a1.gamePassId) == "number" then
                v1 = false

                if a1.gamePassId % 1 == 0 then
                    v1 = 0 < a1.gamePassId
                end
            end

            assert(v1, "Created Game Pass response has an invalid ID")

            return a1
        end)
    )
end

function v1.update(a1, a2, a3, a4)
    -- Line: 178
    -- upvalues: creatorApiHttp (val), requestParts (val)
    -- types: a1: number, a2: number
    return creatorApiHttp.multipart(
        creatorApiHttp.mutatingNetwork(a4),
        "PATCH",
        ("%s/%d"):format(("%s/game-passes/v1/universes/%d/game-passes"):format(creatorApiHttp.baseUrl(a4), a1), a2),
        requestParts(a3),
        "game-pass.update",
        creatorApiHttp.noContentDecoder(function() -- Line: 190; upvalues: a2 (val)
            return {gamePassId = a2}
        end)
    )
end

function v1.setArchived(a1, a2, a3, a4)
    -- Line: 196
    -- upvalues: creatorApiHttp (val)
    -- types: a1: number, a2: number, a3: boolean
    return creatorApiHttp.multipart(
        creatorApiHttp.mutatingNetwork(a4),
        "PATCH",
        ("%s/%d"):format(("%s/game-passes/v1/universes/%d/game-passes"):format(creatorApiHttp.baseUrl(a4), a1), a2),
        {{name = "isArchived", value = tostring(a3)}},
        "game-pass.set-archived",
        creatorApiHttp.noContentDecoder(function() -- Line: 208
            return nil
        end)
    )
end

function v1.removeFromInventory(a1, a2)
    -- Line: 217
    -- upvalues: creatorApiHttp (val), StatusCodes (val)
    -- types: a1: number
    return creatorApiHttp.json(
        creatorApiHttp.mutatingNetwork(a2),
        "POST",
        ("%s/game-passes/v1/game-passes/%d:revokeOwnership"):format(creatorApiHttp.baseUrl(a2), a1),
        nil,
        "game-pass.remove-from-inventory",
        function(a1_2) -- Line: 227; upvalues: StatusCodes (upval), a1 (val), creatorApiHttp (upval)
            if a1_2.statusCode == StatusCodes.CONFLICT then
                return {wasOwned = false, gamePassId = a1}, nil, nil
            end

            return creatorApiHttp.noContentDecoder(function() -- Line: 231; upvalues: a1 (upval)
                return {wasOwned = true, gamePassId = a1}
            end)(a1_2)
        end
    )
end

function v1.getSalesLimit(a1, a2) -- Line: 238; upvalues: creatorApiHttp (val); types: a1: number
    return creatorApiHttp.get(
        a2,
        ("%s/game-passes/v1/game-passes/universes/%d/sales-limit"):format(creatorApiHttp.baseUrl(a2), a1),
        "game-pass.sales-limit",
        function(a1) -- Line: 243
            return a1
        end
    )
end

return v1