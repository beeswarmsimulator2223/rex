-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.createMomentsEmojiSetsStore
-- Decompile time: 4.35 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClient = require(Parent.HttpClient)
local Promise = require(Parent.Promise)

require(Parent.MomentsTypes)

local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)
require(script.Parent.MomentsStoreTypes)

local getEmojiSets = require(script.Parent.Requests.getEmojiSets)
local decodeEmojiSets = require(script.Parent.Util.decodeEmojiSets)
local resolveMomentsEmojiCatalog = require(script.Parent.Util.resolveMomentsEmojiCatalog)
local validateMomentsEmojiCatalog = require(script.Parent.Util.validateMomentsEmojiCatalog)

local function shouldRefreshCachedEmojiSets(a1) -- Line: 26
    return a1 == nil
end

return function(a1)
    -- Line: 30
    -- upvalues: createDataCache (val), createDataResolver (val), HttpClient (val), getEmojiSets (val)
    -- upvalues: validateMomentsEmojiCatalog (val), Promise (val), shouldRefreshCachedEmojiSets (val)
    -- upvalues: resolveMomentsEmojiCatalog (val), decodeEmojiSets (val)
    local u2 = a1

    if not u2 then
        u2 = {}
    end

    local u9 = createDataResolver({
        supportsMultiGet = false,
        replaceItems = true,
        cache = createDataCache(),
        fetchFn = function(a1, a2)
            -- Line: 37
            -- upvalues: HttpClient (upval), getEmojiSets (upval), u2 (val), validateMomentsEmojiCatalog (upval)
            -- upvalues: Promise (upval)
            -- types: a1: string
            return (HttpClient.asPromise((getEmojiSets(u2.network)))):andThen(function(a1)
                -- Line: 42
                -- upvalues: validateMomentsEmojiCatalog (upval), Promise (upval)
                if not validateMomentsEmojiCatalog.isValidCachedGetEmojiSetsResponse(a1) then
                    return Promise.reject("Moments emoji-api returned an invalid or empty catalog")
                end

                return a1
            end)
        end,
    })

    return {
        getAndFetchEmojiSets = function() -- Line: 51; upvalues: u9 (val), shouldRefreshCachedEmojiSets (upval)
            return u9.getAndFetchItem("emoji-sets", shouldRefreshCachedEmojiSets)
        end,
        getEmojis = function(a1) -- Line: 57; upvalues: u9 (val), resolveMomentsEmojiCatalog (upval)
            local v1 = u9.getCachedItem("emoji-sets").data(a1)
            return resolveMomentsEmojiCatalog.resolveMomentsEmojiCatalog(v1).emojis
        end,
        getCachedEmojiCatalog = function(a1) -- Line: 62; upvalues: u9 (val), validateMomentsEmojiCatalog (upval), decodeEmojiSets (upval)
            local v1 = u9.getCachedItem("emoji-sets")
            local v2 = v1.data(a1)

            if validateMomentsEmojiCatalog.isValidCachedGetEmojiSetsResponse(v2) then
                return {
                    source = "cache",
                    emojis = decodeEmojiSets.flattenEmojis(v2),
                    status = v1.status(a1),
                }
            end

            return {source = "unavailable", emojis = {}, status = v1.status(a1)}
        end,
        dispose = function() -- Line: 79; upvalues: u9 (val)
            u9.dispose()
        end,
    }
end