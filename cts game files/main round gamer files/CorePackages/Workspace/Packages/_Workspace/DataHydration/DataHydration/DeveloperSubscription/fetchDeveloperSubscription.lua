-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.DeveloperSubscription.fetchDeveloperSubscription
-- Decompile time: 17.73 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Promise = require(Parent.Promise)
local creatorApiHttp = require(DataHydration.creatorApiHttp)

require(script.Parent.DeveloperSubscriptionTypes)

local function collectionUrl(a1, a2) -- Line: 50; types: a1: string, a2: number
    return ("%s/experience-subscriptions/v1/experiences/%d/experience-subscriptions"):format(a1, a2)
end

local function subscriptionUrl(a1, a2, a3) -- Line: 54; types: a1: string, a2: number, a3: string
    return ("%s/%s"):format(("%s/experience-subscriptions/v1/experiences/%d/experience-subscriptions"):format(a1, a2), a3)
end

local function normalize(a1) -- Line: 58
    local v1 = table.clone(a1)

    if v1.productType == nil and v1.developerSubscriptionProductType ~= nil then
        v1.productType = v1.developerSubscriptionProductType
        v1.developerSubscriptionProductType = nil
    end

    local v2 = false

    if typeof(v1.id) == "string" then
        v2 = v1.id ~= ""
    end

    assert(v2, "Invalid Developer Subscription ID")

    return v1
end

local function successDecoder(a1) -- Line: 71; upvalues: creatorApiHttp (val); types: a1: function
    local u4 = creatorApiHttp.jsonDecoder(function(a1) -- Line: 74
        return a1
    end)
    return function(a1_2) -- Line: 77; upvalues: u4 (val), a1 (val)
        local v1, v2, v3 = u4(a1_2)

        if v2 ~= nil then
            return nil, v2, v3
        end

        assert(typeof(v1.success) == "boolean", "Invalid Developer Subscription mutation success")

        return {
            success = v1.success,
            responseCode = a1_2.statusCode,
            failureReason = v1.failureReason,
            subscription = if not v1.success then nil else a1(),
        }, nil, nil
    end
end

local function imageSuccessDecoder(a1) -- Line: 95; upvalues: creatorApiHttp (val); types: a1: string
    local u4 = creatorApiHttp.jsonDecoder(function(a1) -- Line: 98
        return a1
    end)
    return function(a1_2) -- Line: 101; upvalues: u4 (val), a1 (val)
        local v1, v2, v3 = u4(a1_2)

        if v2 ~= nil then
            return nil, v2, v3
        end

        assert(typeof(v1) == "table", "Invalid Developer Subscription image upload response")
        assert(typeof(v1.status) == "boolean", "Invalid Developer Subscription image upload status")

        return {
            success = v1.status,
            responseCode = a1_2.statusCode,
            subscription = if not v1.status then nil else {id = a1},
        }, nil, nil
    end
end

local function u22(a1) -- Line: 119; upvalues: creatorApiHttp (val)
    local v1, v2, v3 = creatorApiHttp.jsonDecoder(function(a1) -- Line: 120
        return a1
    end)(a1)

    if v2 ~= nil then
        return nil, v2, v3
    end

    if v1.success == false then
        return {success = false, responseCode = a1.statusCode, failureReason = v1.failureReason}, nil, nil
    end

    local v4 = {success = true, responseCode = a1.statusCode}
    local v5 = table.clone(v1.developerSubscription)

    if v5.productType == nil and v5.developerSubscriptionProductType ~= nil then
        v5.productType = v5.developerSubscriptionProductType
        v5.developerSubscriptionProductType = nil
    end

    local v6 = false

    if typeof(v5.id) == "string" then
        v6 = v5.id ~= ""
    end

    assert(v6, "Invalid Developer Subscription ID")

    v4.subscription = v5

    return v4, nil, nil
end

local v1 = {
    getPermission = function(a1, a2) -- Line: 147; upvalues: creatorApiHttp (val), collectionUrl (val); types: a1: number
        return creatorApiHttp.get(
            a2,
            ("%s/permission"):format((collectionUrl(creatorApiHttp.baseUrl(a2), a1))),
            "developer-subscription.permission",
            function(a1) -- Line: 155
                return {canEdit = a1.canUserEditExperienceSubscription == true}
            end
        )
    end,
    getPrices = function(a1, a2) -- Line: 162; upvalues: creatorApiHttp (val), collectionUrl (val); types: a1: number
        return creatorApiHttp.get(
            a2,
            ("%s/prices"):format((collectionUrl(creatorApiHttp.baseUrl(a2), a1))),
            "developer-subscription.prices",
            function(a1) -- Line: 170
                local v1 = {}
                local priceTierPrices = a1.priceTierPrices or {}
                v1.priceTierPrices = priceTierPrices

                return v1
            end
        )
    end,
}

local function listPage(a1, a2, a3) -- Line: 177; upvalues: creatorApiHttp (val); types: a1: number, a2: string?
    return creatorApiHttp.get(
        a3,
        creatorApiHttp.withQuery(
            ("%s/experience-subscriptions/v1/experiences/%d/experience-subscriptions"):format(creatorApiHttp.baseUrl(a3), a1),
            {resultsPerPage = "50", cursor = a2}
        ),
        "developer-subscription.list",
        function(a1) -- Line: 182
            local v1 = {}
            local developerSubscriptions = a1.developerSubscriptions or {}
            v1.developerSubscriptions = developerSubscriptions
            v1.nextCursor = a1.nextCursor
            v1.hasMoreResults = a1.hasMoreResults == true

            return v1
        end
    )
end

function v1.list(a1, a2) -- Line: 192; upvalues: listPage (val), Promise (val); types: a1: number
    local fetchNext
    local u2 = {}
    local u3 = {}
    local u4 = {}

    function fetchNext(a1_2, a2_2)
        -- Line: 200
        -- upvalues: listPage (upval), a1 (val), a2 (val), u4 (val), u2 (val), Promise (upval), u3 (val)
        -- upvalues: fetchNext (val)
        -- types: a1_2: string?, a2_2: number
        return (listPage(a1, a1_2, a2)):andThen(function(a1_2)
            -- Line: 201
            -- upvalues: a1 (upval), u4 (upval), u2 (upval), Promise (upval), u3 (upval), a2_2 (val), fetchNext (upval)
            local v1, v2
            local v3 = nil
            local v4 = nil
            local v5 = a1_2

            for i, j in a1_2.developerSubscriptions, v3, v4 do
                v1 = table.clone(j)

                if v1.productType == nil and v1.developerSubscriptionProductType ~= nil then
                    v1.productType = v1.developerSubscriptionProductType
                    v1.developerSubscriptionProductType = nil
                end

                v2 = false

                if typeof(v1.id) == "string" then
                    v2 = v1.id ~= ""
                end

                assert(v2, "Invalid Developer Subscription ID")

                v2 = true

                if v1.universeId ~= nil then
                    v2 = v1.universeId == a1
                end

                assert(v2, "Developer Subscription list contains an item from another universe")
                assert(not u4[v1.id], "Developer Subscription list contains a duplicate ID")

                u4[v1.id] = true
                table.insert(u2, v1)
            end

            local nextCursor = v5.nextCursor

            if not v5.hasMoreResults then
                return {developerSubscriptions = u2}
            end

            if nextCursor ~= nil and nextCursor ~= "" then
                if not u3[nextCursor] and not (a2_2 >= 50) then
                    u3[nextCursor] = true
                    return fetchNext(nextCursor, a2_2 + 1)
                end

                return Promise.reject({
                    code = "IncompleteDeveloperSubscriptionList",
                    message = if not u3[nextCursor] then "Page limit reached" else "Repeated cursor",
                    developerSubscriptions = u2,
                    nextCursor = nextCursor,
                })
            end

            return Promise.reject({
                code = "IncompleteDeveloperSubscriptionList",
                message = "The service reported another page without a cursor",
                developerSubscriptions = u2,
            })
        end)
    end

    return fetchNext(nil, 1)
end

function v1.get(a1, a2, a3) -- Line: 244; upvalues: creatorApiHttp (val); types: a1: number, a2: string
    return creatorApiHttp.get(
        a3,
        ("%s/%s"):format(("%s/experience-subscriptions/v1/experiences/%d/experience-subscriptions"):format(creatorApiHttp.baseUrl(a3), a1), a2),
        "developer-subscription.get",
        function(a1_2) -- Line: 253; upvalues: a2 (val), a1 (val)
            local v1 = table.clone(a1_2)

            if v1.productType == nil and v1.developerSubscriptionProductType ~= nil then
                v1.productType = v1.developerSubscriptionProductType
                v1.developerSubscriptionProductType = nil
            end

            local v2 = false

            if typeof(v1.id) == "string" then
                v2 = v1.id ~= ""
            end

            assert(v2, "Invalid Developer Subscription ID")
            assert(v1.id == a2, "Developer Subscription response ID does not match the requested ID")

            v2 = true

            if v1.universeId ~= nil then
                v2 = v1.universeId == a1
            end

            assert(v2, "Developer Subscription response universe does not match the requested universe")

            return v1
        end
    )
end

function v1.create(a1, a2, a3) -- Line: 269; upvalues: creatorApiHttp (val), u22 (val); types: a1: number
    return creatorApiHttp.json(
        creatorApiHttp.mutatingNetwork(a3),
        "POST",
        ("%s/experience-subscriptions/v1/experiences/%d/experience-subscriptions"):format(creatorApiHttp.baseUrl(a3), a1),
        {
            productName = a2.name,
            productDescription = a2.description,
            productType = a2.productType,
            basePriceId = a2.basePriceId,
            currencyType = a2.currencyType,
            priceInRobux = a2.priceInRobux,
            isRegionalPricingEnabled = a2.isRegionalPricingEnabled,
        },
        "developer-subscription.create",
        u22
    )
end

function v1.update(a1, a2, a3, a4) -- Line: 292; upvalues: creatorApiHttp (val); types: a1: number, a2: string
    local json = creatorApiHttp.json
    local v1 = creatorApiHttp.mutatingNetwork(a4)
    local v2 = ("%s/%s"):format(("%s/experience-subscriptions/v1/experiences/%d/experience-subscriptions"):format(creatorApiHttp.baseUrl(a4), a1), a2)
    local v3 = {
        description = a3.description,
        basePriceId = a3.basePriceId,
        currencyType = a3.currencyType,
        priceInRobux = a3.priceInRobux,
        isRegionalPricingEnabled = a3.isRegionalPricingEnabled,
    }

    local function u34() -- Line: 310; upvalues: a2 (val), a3 (val)
        return {
            id = a2,
            description = a3.description,
            basePriceId = a3.basePriceId,
            priceInRobux = a3.priceInRobux,
        }
    end

    local u38 = creatorApiHttp.jsonDecoder(function(a1) -- Line: 74
        return a1
    end)

    return json(
        v1,
        "PATCH",
        v2,
        v3,
        "developer-subscription.update",
        function(a1) -- Line: 77; upvalues: u38 (val), u34 (val)
            local v1, v2, v3 = u38(a1)

            if v2 ~= nil then
                return nil, v2, v3
            end

            assert(typeof(v1.success) == "boolean", "Invalid Developer Subscription mutation success")

            return {
                success = v1.success,
                responseCode = a1.statusCode,
                failureReason = v1.failureReason,
                subscription = if not v1.success then nil else u34(),
            }, nil, nil
        end
    )
end

function v1.uploadImage(a1, a2, a3, a4, a5)
    -- Line: 321
    -- upvalues: creatorApiHttp (val), subscriptionUrl (val)
    -- types: a1: number, a2: string, a3: number
    local multipart = creatorApiHttp.multipart
    local v1 = creatorApiHttp.mutatingNetwork(a5)
    local v2 = ("%s/upload-image"):format((subscriptionUrl(creatorApiHttp.baseUrl(a5), a1, a2)))
    local v3 = {{name = "ActingUserId", value = tostring(a3)}, creatorApiHttp.imagePart(a4)}
    local u37 = creatorApiHttp.jsonDecoder(function(a1) -- Line: 98
        return a1
    end)

    return multipart(
        v1,
        "POST",
        v2,
        v3,
        "developer-subscription.upload-image",
        function(a1) -- Line: 101; upvalues: u37 (val), a2 (val)
            local v1, v2, v3 = u37(a1)

            if v2 ~= nil then
                return nil, v2, v3
            end

            assert(typeof(v1) == "table", "Invalid Developer Subscription image upload response")
            assert(typeof(v1.status) == "boolean", "Invalid Developer Subscription image upload status")

            return {
                success = v1.status,
                responseCode = a1.statusCode,
                subscription = if not v1.status then nil else {id = a2},
            }, nil, nil
        end
    )
end

function v1.activate(a1, a2, a3)
    -- Line: 338
    -- upvalues: creatorApiHttp (val), subscriptionUrl (val)
    -- types: a1: number, a2: string
    local json = creatorApiHttp.json
    local v1 = creatorApiHttp.mutatingNetwork(a3)
    local v2 = ("%s/activate"):format((subscriptionUrl(creatorApiHttp.baseUrl(a3), a1, a2)))

    local function u24() -- Line: 349; upvalues: a2 (val)
        return {id = a2}
    end

    local u28 = creatorApiHttp.jsonDecoder(function(a1) -- Line: 74
        return a1
    end)

    return json(
        v1,
        "POST",
        v2,
        nil,
        "developer-subscription.activate",
        function(a1) -- Line: 77; upvalues: u28 (val), u24 (val)
            local v1, v2, v3 = u28(a1)

            if v2 ~= nil then
                return nil, v2, v3
            end

            assert(typeof(v1.success) == "boolean", "Invalid Developer Subscription mutation success")

            return {
                success = v1.success,
                responseCode = a1.statusCode,
                failureReason = v1.failureReason,
                subscription = if not v1.success then nil else u24(),
            }, nil, nil
        end
    )
end

function v1.deactivate(a1, a2, a3, a4)
    -- Line: 355
    -- upvalues: creatorApiHttp (val), subscriptionUrl (val)
    -- types: a1: number, a2: string, a3: boolean
    local v1 = creatorApiHttp.withQuery(
        ("%s/deactivate"):format((subscriptionUrl(creatorApiHttp.baseUrl(a4), a1, a2))),
        {cancelRenewals = tostring(a3)}
    )
    local json = creatorApiHttp.json
    local v2 = creatorApiHttp.mutatingNetwork(a4)

    local function u33() -- Line: 371; upvalues: a2 (val)
        return {id = a2}
    end

    local u37 = creatorApiHttp.jsonDecoder(function(a1) -- Line: 74
        return a1
    end)

    return json(
        v2,
        "POST",
        v1,
        nil,
        "developer-subscription.deactivate",
        function(a1) -- Line: 77; upvalues: u37 (val), u33 (val)
            local v1, v2, v3 = u37(a1)

            if v2 ~= nil then
                return nil, v2, v3
            end

            assert(typeof(v1.success) == "boolean", "Invalid Developer Subscription mutation success")

            return {
                success = v1.success,
                responseCode = a1.statusCode,
                failureReason = v1.failureReason,
                subscription = if not v1.success then nil else u33(),
            }, nil, nil
        end
    )
end

function v1.delete(a1, a2, a3) -- Line: 377; upvalues: creatorApiHttp (val); types: a1: number, a2: string
    local json = creatorApiHttp.json
    local v1 = creatorApiHttp.mutatingNetwork(a3)
    local v2 = ("%s/%s"):format(("%s/experience-subscriptions/v1/experiences/%d/experience-subscriptions"):format(creatorApiHttp.baseUrl(a3), a1), a2)

    local function u28() -- Line: 388; upvalues: a2 (val)
        return {id = a2}
    end

    local u32 = creatorApiHttp.jsonDecoder(function(a1) -- Line: 74
        return a1
    end)

    return json(
        v1,
        "DELETE",
        v2,
        nil,
        "developer-subscription.delete",
        function(a1) -- Line: 77; upvalues: u32 (val), u28 (val)
            local v1, v2, v3 = u32(a1)

            if v2 ~= nil then
                return nil, v2, v3
            end

            assert(typeof(v1.success) == "boolean", "Invalid Developer Subscription mutation success")

            return {
                success = v1.success,
                responseCode = a1.statusCode,
                failureReason = v1.failureReason,
                subscription = if not v1.success then nil else u28(),
            }, nil, nil
        end
    )
end

return v1