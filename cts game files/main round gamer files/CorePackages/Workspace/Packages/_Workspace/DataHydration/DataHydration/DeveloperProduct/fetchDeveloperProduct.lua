-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.DeveloperProduct.fetchDeveloperProduct
-- Decompile time: 14.32 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent

require(Parent.HttpClient)

local creatorApiHttp = require(DataHydration.creatorApiHttp)
require(script.Parent.DeveloperProductStoreTypes)

local function collectionUrl(a1, a2) -- Line: 20; types: a1: string, a2: number
    return ("%s/developer-products/v2/universes/%d/developer-products"):format(a1, a2)
end

local function listUrl(a1, a2) -- Line: 24; upvalues: collectionUrl (val); types: a1: string, a2: number
    return ("%s/creator"):format((collectionUrl(a1, a2)))
end

local function getUrl(a1, a2, a3) -- Line: 28; types: a1: string, a2: number, a3: number
    return ("%s/%d/creator"):format(("%s/developer-products/v2/universes/%d/developer-products"):format(a1, a2), a3)
end

local function productUrl(a1, a2, a3) -- Line: 32; types: a1: string, a2: number, a3: number
    return ("%s/%d"):format(("%s/developer-products/v2/universes/%d/developer-products"):format(a1, a2), a3)
end

local function requestParts(a1) -- Line: 38; types: a1: table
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
        table.insert(
            v1,
            {
                name = "imageFile",
                value = a1.imageFile.content,
                fileName = a1.imageFile.fileName,
                contentType = a1.imageFile.contentType,
            }
        )
    end

    return v1
end

local u24 = creatorApiHttp.jsonDecoder(function(a1) -- Line: 73
    return a1
end)

local function synthesizedDecoder(a1) -- Line: 78; upvalues: creatorApiHttp (val); types: a1: function
    return creatorApiHttp.jsonDecoder(function(a1_2) -- Line: 83; upvalues: a1 (val)
        return a1()
    end)
end

local u26 = {}

local function listPage(a1, a2, a3)
    -- Line: 90
    -- upvalues: creatorApiHttp (val), collectionUrl (val)
    -- types: a1: number, a2: string?
    return creatorApiHttp.get(
        a3,
        creatorApiHttp.withQuery(
            ("%s/creator"):format((collectionUrl(creatorApiHttp.baseUrl(a3), a1))),
            {pageToken = a2}
        ),
        "developer-product.list",
        function(a1) -- Line: 98
            return a1
        end
    )
end

function u26.list(a1, a2) -- Line: 103; upvalues: listPage (val); types: a1: number
    local fetchNext
    local u2 = {}

    function fetchNext(a1_2, a2_2)
        -- Line: 106
        -- upvalues: listPage (upval), a1 (val), a2 (val), u2 (val), fetchNext (val)
        -- types: a1_2: string?, a2_2: number
        return (listPage(a1, a1_2, a2)):andThen(function(a1)
            -- Line: 107
            -- upvalues: u2 (upval), a2_2 (val), fetchNext (upval)
            for i, j in a1.developerProducts do
                table.insert(u2, j)
            end

            local nextPageToken = a1.nextPageToken

            if nextPageToken ~= nil and nextPageToken ~= "" and a2_2 < 50 then
                return fetchNext(nextPageToken, a2_2 + 1)
            end

            return {
                developerProducts = u2,
                nextPageToken = if not (a2_2 >= 50) then nil else nextPageToken,
            }
        end)
    end

    return fetchNext(nil, 1)
end

function u26.get(a1, a2, a3) -- Line: 127; upvalues: creatorApiHttp (val); types: a1: number, a2: number
    return creatorApiHttp.get(
        a3,
        ("%s/%d/creator"):format(("%s/developer-products/v2/universes/%d/developer-products"):format(creatorApiHttp.baseUrl(a3), a1), a2),
        "developer-product.get",
        function(a1) -- Line: 136
            return a1
        end
    )
end

function u26.create(a1, a2, a3)
    -- Line: 142
    -- upvalues: creatorApiHttp (val), requestParts (val), u24 (val)
    -- types: a1: number
    return creatorApiHttp.multipart(
        creatorApiHttp.mutatingNetwork(a3),
        "POST",
        ("%s/developer-products/v2/universes/%d/developer-products"):format(creatorApiHttp.baseUrl(a3), a1),
        requestParts({
            name = a2.name,
            description = a2.description,
            priceInRobux = a2.priceInRobux,
            isForSale = if a2.isForSale == nil then false else a2.isForSale,
            isManagedPricingEnabled = a2.isManagedPricingEnabled,
            imageFile = a2.imageFile,
        }),
        "developer-product.create",
        u24
    )
end

function u26.update(a1, a2, a3, a4)
    -- Line: 168
    -- upvalues: creatorApiHttp (val), requestParts (val), synthesizedDecoder (val)
    -- types: a1: number, a2: number
    return creatorApiHttp.multipart(
        creatorApiHttp.mutatingNetwork(a4),
        "PATCH",
        ("%s/%d"):format(("%s/developer-products/v2/universes/%d/developer-products"):format(creatorApiHttp.baseUrl(a4), a1), a2),
        requestParts({
            name = a3.name,
            description = a3.description,
            priceInRobux = a3.priceInRobux,
            isForSale = a3.isForSale,
            isManagedPricingEnabled = a3.isManagedPricingEnabled,
        }),
        "developer-product.update",
        synthesizedDecoder(function() -- Line: 189; upvalues: a2 (val), a3 (val)
            return {
                productId = a2,
                name = a3.name,
                description = a3.description,
                isForSale = a3.isForSale,
                isManagedPricingEnabled = a3.isManagedPricingEnabled,
                priceInformation = if a3.priceInRobux == nil then nil else {defaultPriceInRobux = a3.priceInRobux},
            }
        end)
    )
end

function u26.setForSale(a1, a2, a3, a4)
    -- Line: 204
    -- upvalues: creatorApiHttp (val), synthesizedDecoder (val)
    -- types: a1: number, a2: number, a3: boolean
    return creatorApiHttp.multipart(
        creatorApiHttp.mutatingNetwork(a4),
        "PATCH",
        ("%s/%d"):format(("%s/developer-products/v2/universes/%d/developer-products"):format(creatorApiHttp.baseUrl(a4), a1), a2),
        {{name = "isForSale", value = tostring(a3)}},
        "developer-product.set-for-sale",
        synthesizedDecoder(function() -- Line: 217; upvalues: a2 (val), a3 (val)
            return {productId = a2, isForSale = a3}
        end)
    )
end

function u26.activate(a1, a2, a3) -- Line: 223; upvalues: u26 (val); types: a1: number, a2: number
    return u26.setForSale(a1, a2, true, a3)
end

function u26.deactivate(a1, a2, a3) -- Line: 231; upvalues: u26 (val); types: a1: number, a2: number
    return u26.setForSale(a1, a2, false, a3)
end

return u26