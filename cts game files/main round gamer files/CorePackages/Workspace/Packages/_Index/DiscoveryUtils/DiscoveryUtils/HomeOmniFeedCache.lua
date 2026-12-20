-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryUtils.DiscoveryUtils.HomeOmniFeedCache
-- Decompile time: 5.03 ms

local DiscoveryUtils = script:FindFirstAncestor("DiscoveryUtils")
local DiscoveryClientAppStorage = require(DiscoveryUtils.DiscoveryClientAppStorage)
local DiscoveryEventErrorLogger = require(DiscoveryUtils.Telemetry.DiscoveryEventErrorLogger)
local u23 = game:DefineFastString("LuaAppOmniRecommendationsTopicIdAndNumberOfItemsToCache", (("%*:20,%*:20,%*:20"):format(100000000, 100000001, 100000003)))

return {
    HOME_OMNI_FEED_CACHE_VERSION = 2,
    HOME_SDUI_FEED_CACHE_VERSION = 3,
    cacheOmniRecommendationsData = function(a1) -- Line: 37; upvalues: u23 (val), DiscoveryClientAppStorage (val), DiscoveryEventErrorLogger (val)
        assert(a1.pageType, "pageType is required")
        assert(a1.sorts, "sorts is required")
        assert(a1.contentMetadata, "contentMetadata is required")
        assert(a1.contentMetadata.Game, "contentMetadata.Game is required")

        task.spawn(function()
            -- Line: 43
            -- upvalues: u23 (upval), a1 (val), DiscoveryClientAppStorage (upval), DiscoveryEventErrorLogger (upval)
            local success, err = pcall(function()
                -- Line: 44
                -- upvalues: u23 (upval), a1 (upval), DiscoveryClientAppStorage (upval)
                local v1, v2, v3, v4, v5, v6, v7
                local v8 = {}

                for i, j in (string.split(u23, ",")) do
                    v5 = string.split(j, ":")
                    v6 = tonumber(v5[1])
                    v7 = tonumber(v5[2])

                    if v6 and v7 then
                        v8[v6] = {count = 0, cap = v7}
                    end
                end

                local v9 = {}
                local v10 = nil
                local v11 = nil

                for k, n in a1.sorts, v10, v11 do
                    v6 = v8[n.topicId]

                    if v6 ~= nil and n.recommendationList ~= nil then
                        v7 = table.clone(n)

                        if not (v6.cap <= v6.count) then
                            v1 = {}

                            for m, i5 in n.recommendationList do
                                if v6.cap <= v6.count then
                                    break
                                end

                                table.insert(v1, i5)

                                v6.count = v6.count + 1
                            end

                            v7.recommendationList = v1
                            table.insert(v9, v7)
                        end
                    end
                end

                local v12 = {}

                for i2, v in ipairs(v9) do
                    for i3, i6 in ipairs(v.recommendationList) do
                        if i6.contentType == "Game" then
                            v2 = tostring(i6.contentId)
                            v3 = a1.contentMetadata.Game[v2]

                            if v3 then
                                v4 = table.clone(v3)
                                v4.playerCount = nil
                                v12[v2] = v4
                            end
                        end
                    end
                end

                DiscoveryClientAppStorage.setJsonStorageData(
                    DiscoveryClientAppStorage.CacheKey.HomeOmniFeedCache,
                    {pageType = a1.pageType, sorts = v9, contentMetadata = {Game = v12}},
                    2
                )
            end)

            if not success then
                DiscoveryEventErrorLogger.reportError("HomeOmniFeedCacheError", err)
            end
        end)
    end,
    getTopicIdToNumCacheItems = function() -- Line: 23; upvalues: u23 (val)
        local v1, v2, v3
        local v4 = {}

        for i, j in (string.split(u23, ",")) do
            v1 = string.split(j, ":")
            v2 = tonumber(v1[1])
            v3 = tonumber(v1[2])

            if v2 and v3 then
                v4[(tostring(v2))] = {count = 0, cap = v3}
            end
        end

        return v4
    end,
    cacheSduiHomePageData = function(a1)
        -- Line: 117
        -- upvalues: DiscoveryClientAppStorage (val), DiscoveryEventErrorLogger (val)
        -- types: a1: string
        task.spawn(function()
            -- Line: 118
            -- upvalues: DiscoveryClientAppStorage (upval), a1 (val), DiscoveryEventErrorLogger (upval)
            local success, err = pcall(function()
                -- Line: 119
                -- upvalues: DiscoveryClientAppStorage (upval), a1 (upval)
                DiscoveryClientAppStorage.setJsonStorageData(DiscoveryClientAppStorage.CacheKey.HomeOmniFeedCache, a1, 3)
            end)

            if not success then
                DiscoveryEventErrorLogger.reportError("HomeSduiFeedCacheError", err)
            end
        end)
    end,
    getCachedSduiHomePageData = function() -- Line: 132; upvalues: DiscoveryClientAppStorage (val)
        local v1 = DiscoveryClientAppStorage.getJsonStorageData(DiscoveryClientAppStorage.CacheKey.HomeOmniFeedCache, 3)

        if type(v1) == "string" then
            return v1
        end

        return nil
    end,
}