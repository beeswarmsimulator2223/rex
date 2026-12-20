-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorCredit.createTierQuotaStore
-- Decompile time: 5.47 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClient = require(Parent.HttpClient)
local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)

local responseDecoders = require(script.Parent.responseDecoders)
require(script.Parent.types)

local u28 = {default = "MODEL_TIER_DEFAULT", advanced = "MODEL_TIER_ADVANCED"}

return function(a1)
    -- Line: 33
    -- upvalues: createDataCache (val), createDataResolver (val), HttpClient (val), u28 (val), responseDecoders (val)
    -- types: a1: table
    local v1 = createDataCache(a1.ttlSeconds, a1.ttlSeconds)
    local u5 = {}
    local u6 = false
    local u14 = if not string.find(a1.quotaSummaryUrl, "?", 1, true) then "?" else "&"
    local u23 = createDataResolver({
        supportsMultiGet = false,
        replaceItems = true,
        ignoreResponsesAfterTimeout = true,
        cache = v1,
        onBeforeClear = function() -- Line: 43; upvalues: u5 (ref)
            u5 = {}
        end,
        fetchFn = function(a1_2)
            -- Line: 46
            -- upvalues: HttpClient (upval), a1 (val), u14 (val), u28 (upval), responseDecoders (upval)
            -- types: a1_2: string
            local v1, v2 = string.match(a1_2, "^([^:]+):([^:]+)$")
            return HttpClient.asPromise(
                HttpClient.fetch({
                    method = "GET",
                    analyticsKey = "creator-credit.get-quota-summary",
                    url = ("%*%*product=%*&modelTier=%*"):format(a1.quotaSummaryUrl, u14, v1, u28[v2]),
                    network = a1.network,
                    decode = responseDecoders.decodeTierQuotaSummary,
                })
            )
        end,
    })

    local function getKey(a1, a2) -- Line: 58; upvalues: u6 (ref), u28 (upval)
        assert(not u6, "Creator Credit tier store is disposed")

        local v1 = true

        if a1 ~= "PRODUCT_BUILD" then
            v1 = a1 == "PRODUCT_BUILD_IN_STUDIO"
        end

        assert(v1, "Invalid quota product")
        assert(u28[a2] ~= nil, "Invalid model tier")

        return (("%*:%*"):format(a1, a2))
    end

    return {
        getTierQuotaSummary = function(a1_2, a2) -- Line: 65; upvalues: u6 (ref), u28 (upval), a1 (val), u23 (val), u5 (ref)
            assert(not u6, "Creator Credit tier store is disposed")

            local v1 = true

            if a1_2 ~= "PRODUCT_BUILD" then
                v1 = a1_2 == "PRODUCT_BUILD_IN_STUDIO"
            end

            assert(v1, "Invalid quota product")
            assert(u28[a2] ~= nil, "Invalid model tier")

            local v2 = ("%*:%*"):format(a1_2, a2)

            if a1.getLocalPlayerUserId() == nil then
                return u23.getCachedItem(v2)
            end

            u5[v2] = true

            return u23.getAndFetchItem(v2)
        end,
        getTierQuotaSummarySignals = function(a1, a2) -- Line: 74; upvalues: u23 (val), u6 (ref), u28 (upval)
            local getCachedItem = u23.getCachedItem
            assert(not u6, "Creator Credit tier store is disposed")

            local v1 = true

            if a1 ~= "PRODUCT_BUILD" then
                v1 = a1 == "PRODUCT_BUILD_IN_STUDIO"
            end

            assert(v1, "Invalid quota product")
            assert(u28[a2] ~= nil, "Invalid model tier")

            return getCachedItem((("%*:%*"):format(a1, a2)))
        end,
        refreshTierQuotaSummary = function(a1_2, a2) -- Line: 78; upvalues: u6 (ref), u28 (upval), a1 (val), u23 (val), u5 (ref)
            assert(not u6, "Creator Credit tier store is disposed")

            local v1 = true

            if a1_2 ~= "PRODUCT_BUILD" then
                v1 = a1_2 == "PRODUCT_BUILD_IN_STUDIO"
            end

            assert(v1, "Invalid quota product")
            assert(u28[a2] ~= nil, "Invalid model tier")

            local v2 = ("%*:%*"):format(a1_2, a2)

            if a1.getLocalPlayerUserId() == nil then
                return u23.getCachedItem(v2)
            end

            u5[v2] = true

            return u23.fetchItem(v2)
        end,
        invalidate = function() -- Line: 87; upvalues: u5 (ref), u23 (val), a1 (val)
            local v1 = u5
            u23.clear()

            if a1.getLocalPlayerUserId() ~= nil then
                u5 = v1

                for i in v1 do
                    u23.fetchItem(i)
                end
            end
        end,
        clear = u23.clear,
        dispose = function() -- Line: 98; upvalues: u6 (ref), u23 (val)
            if u6 then
                return
            end

            u6 = true
            u23.dispose()
        end,
    }
end