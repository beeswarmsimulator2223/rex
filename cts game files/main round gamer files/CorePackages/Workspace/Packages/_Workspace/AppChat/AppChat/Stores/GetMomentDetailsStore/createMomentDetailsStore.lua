-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetMomentDetailsStore.createMomentDetailsStore
-- Decompile time: 3.94 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local DataHydration = require(Parent.DataHydration)
local MomentsTypes = require(Parent.MomentsTypes)

require(Parent.DataHydration.MomentsStoreTypes)

local MomentsGetMomentsStore = require(Parent.DataHydration.MomentsGetMomentsStore)
local FFlagAppChatMomentShareCardEdgeCases = require(AppChat.Flags.FFlagAppChatMomentShareCardEdgeCases)
local u31 = (require(AppChat.Logger)):new(script.Name)
local MomentStatus = MomentsTypes.Enums.MomentStatus
local ShareLinkTargetIdType = MomentsTypes.Enums.ShareLinkTargetIdType

return function(a1)
    -- Line: 34
    -- upvalues: DataHydration (val), u31 (val), MomentsGetMomentsStore (val), MomentStatus (val)
    -- upvalues: FFlagAppChatMomentShareCardEdgeCases (val), ShareLinkTargetIdType (val)
    -- types: a1: table?
    local u2 = a1

    if not u2 then
        u2 = {}
    end

    local function createResolver(a1)
        -- Line: 37
        -- upvalues: DataHydration (upval), u2 (val), u31 (upval), MomentsGetMomentsStore (upval), MomentStatus (upval)
        -- upvalues: FFlagAppChatMomentShareCardEdgeCases (upval), ShareLinkTargetIdType (upval)
        return DataHydration.createDataResolver({
            supportsMultiGet = true,
            queueProcessDelaySec = 0,
            replaceItems = true,
            cache = DataHydration.createDataCache(u2.ttlSeconds, u2.failedTtlSeconds),
            logError = function(a1) -- Line: 45; upvalues: u31 (upval)
                u31:warning((("Error resolving Moment details: %*"):format((tostring(a1)))))
            end,
            fetchFn = function(a1_2)
                -- Line: 48
                -- upvalues: MomentsGetMomentsStore (upval), a1 (val), MomentStatus (upval)
                -- upvalues: FFlagAppChatMomentShareCardEdgeCases (upval), ShareLinkTargetIdType (upval)
                -- types: a1_2: table
                local v1 = {}

                for i in a1_2 do
                    table.insert(v1, i)
                end

                return ((MomentsGetMomentsStore(false)).getMomentsByIds(v1, a1)):andThen(function(a1_3)
                    -- Line: 56
                    -- upvalues: MomentStatus (upval), FFlagAppChatMomentShareCardEdgeCases (upval), a1 (upval)
                    -- upvalues: ShareLinkTargetIdType (upval), a1_2 (val)
                    local feedItemId, v1
                    local v2 = {}
                    local v3 = nil
                    local v4 = nil

                    for i, j in a1_3.moments, v3, v4 do
                        v1 = false

                        if j.isModerated ~= true then
                            v1 = j.status ~= MomentStatus.Deleted
                        end

                        if FFlagAppChatMomentShareCardEdgeCases or v1 then
                            feedItemId = if a1 ~= ShareLinkTargetIdType.FeedItemId then
                                j.momentId
                            else
                                j.recommendationMetadata.feedItemId

                            if feedItemId ~= nil and a1_2[feedItemId] ~= nil then
                                v2[feedItemId] = j
                            end
                        end
                    end

                    return v2
                end)
            end,
        })
    end

    local u7 = createResolver(nil)
    local u11 = createResolver(ShareLinkTargetIdType.FeedItemId)

    local function getResolver(a1) -- Line: 78; upvalues: ShareLinkTargetIdType (upval), u11 (val), u7 (val)
        if a1 == ShareLinkTargetIdType.FeedItemId then
            return u11
        end

        return u7
    end

    return {
        getCachedMomentDetails = function(a1, a2)
            -- Line: 85
            -- upvalues: ShareLinkTargetIdType (upval), u11 (val), u7 (val)
            -- types: a1: string
            return (if a2 ~= ShareLinkTargetIdType.FeedItemId then u7 else u11).getCachedItem(a1)
        end,
        fetchMomentDetails = function(a1, a2)
            -- Line: 89
            -- upvalues: ShareLinkTargetIdType (upval), u11 (val), u7 (val)
            -- types: a1: string
            return (if a2 ~= ShareLinkTargetIdType.FeedItemId then u7 else u11).fetchItem(a1)
        end,
        getAndFetchMomentDetails = function(a1, a2)
            -- Line: 93
            -- upvalues: ShareLinkTargetIdType (upval), u11 (val), u7 (val)
            -- types: a1: string
            return (if a2 ~= ShareLinkTargetIdType.FeedItemId then u7 else u11).getAndFetchItem(a1)
        end,
        clear = function() -- Line: 97; upvalues: u7 (val), u11 (val)
            u7.clear()
            u11.clear()
        end,
        dispose = function() -- Line: 102; upvalues: u7 (val), u11 (val)
            u7.dispose()
            u11.dispose()
        end,
    }
end