-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.createMomentsShareLinkStore
-- Decompile time: 4.19 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClient = require(Parent.HttpClient)
local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)
require(script.Parent.MomentsStoreTypes)

local fetchShareLink = require(script.Parent.Requests.fetchShareLink)

local function shouldRefreshCachedShareLink(a1) -- Line: 17; types: a1: string?
    return a1 == nil
end

return function(a1)
    -- Line: 21
    -- upvalues: createDataCache (val), createDataResolver (val), HttpClient (val), fetchShareLink (val)
    -- upvalues: shouldRefreshCachedShareLink (val)
    local u2 = a1

    if not u2 then
        u2 = {}
    end

    local u3 = {}
    local u4 = {}
    local u5 = {}
    local u12 = createDataResolver({
        supportsMultiGet = false,
        replaceItems = true,
        cache = createDataCache(),
        fetchFn = function(a1, a2)
            -- Line: 34
            -- upvalues: HttpClient (upval), fetchShareLink (upval), u5 (ref), u3 (ref), u4 (ref), u2 (val)
            -- types: a1: string
            return HttpClient.asPromise(
                fetchShareLink(
                    {
                        momentId = a1,
                        feedItemId = u5[a1],
                        description = u3[a1],
                        title = u4[a1],
                    },
                    u2.network
                )
            )
        end,
    })

    local function setRequestParams(a1, a2, a3, a4)
        -- Line: 46
        -- upvalues: u3 (ref), u4 (ref), u5 (ref)
        -- types: a1: string, a2: string?, a3: string?, a4: string?
        u3[a1] = a2
        u4[a1] = a3
        u5[a1] = a4

        return a1
    end

    return {
        getCachedShareLink = function(a1) -- Line: 53; upvalues: u12 (val); types: a1: string
            return u12.getCachedItem(a1)
        end,
        fetchShareLink = function(a1, a2, a3, a4)
            -- Line: 57
            -- upvalues: u12 (val), u3 (ref), u4 (ref), u5 (ref)
            -- types: a1: string, a2: string?, a3: string?, a4: string?
            local fetchItem = u12.fetchItem
            u3[a1] = a2
            u4[a1] = a3
            u5[a1] = a4

            return fetchItem(a1)
        end,
        getAndFetchShareLink = function(a1, a2, a3, a4)
            -- Line: 66
            -- upvalues: u12 (val), u3 (ref), u4 (ref), u5 (ref), shouldRefreshCachedShareLink (upval)
            -- types: a1: string, a2: string?, a3: string?, a4: string?
            local getAndFetchItem = u12.getAndFetchItem
            u3[a1] = a2
            u4[a1] = a3
            u5[a1] = a4

            return getAndFetchItem(a1, shouldRefreshCachedShareLink)
        end,
        clear = function() -- Line: 78; upvalues: u3 (ref), u4 (ref), u5 (ref), u12 (val)
            u3 = {}
            u4 = {}
            u5 = {}

            u12.clear()
        end,
        dispose = function() -- Line: 85; upvalues: u3 (ref), u4 (ref), u5 (ref), u12 (val)
            u3 = {}
            u4 = {}
            u5 = {}

            u12.dispose()
        end,
    }
end