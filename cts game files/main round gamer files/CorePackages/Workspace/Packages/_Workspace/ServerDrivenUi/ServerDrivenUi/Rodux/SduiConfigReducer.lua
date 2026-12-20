-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Rodux.SduiConfigReducer
-- Decompile time: 14.44 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local ArgCheck = require(Parent.ArgCheck)
local Cryo = require(Parent.Cryo)
local AddSduiRootConfig = require(ServerDrivenUi.Rodux.AddSduiRootConfig)
local RemoveSduiRootConfig = require(ServerDrivenUi.Rodux.RemoveSduiRootConfig)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiErrors = SduiCoreSystem.SduiErrors
local SduiLogger = SduiCoreSystem.SduiLogger
local getItemCollectionKey = require(ServerDrivenUi.DataStore.getItemCollectionKey)

return {
    key = "SduiConfigKey",
    reducer = function(a1, a2)
        -- Line: 30
        -- upvalues: ArgCheck (val), AddSduiRootConfig (val), SduiLogger (val), SduiErrors (val)
        -- upvalues: getItemCollectionKey (val), Cryo (val), RemoveSduiRootConfig (val)
        -- types: a1: table?
        local v1
        local v2 = a1 or {}

        assert(v2, "state must exist")
        ArgCheck.assert(typeof(v2) == "table", "state must be a table")

        if a2.type ~= AddSduiRootConfig.name then
            if a2.type == RemoveSduiRootConfig.name then
                local feedStoreKey = a2.feedStoreKey

                if v2[feedStoreKey] then
                    v2 = Cryo.Dictionary.omit(v2, feedStoreKey)
                end
            end

            return v2
        end

        local customFeedStoreKey = a2.customFeedStoreKey or a2.page
        local v3 = v2[customFeedStoreKey]
        local v4 = {
            rootConfig = a2.rootConfig,
            dataUpdatedTimestamp = a2.dataUpdatedTimestamp,
            itemCollections = v3 and v3.itemCollections or {},
        }
        local feed = a2.rootConfig.feed or a2.rootConfig or nil

        if typeof(feed) ~= "table" then
            SduiLogger.reportError(
                SduiErrors.SduiErrorType.InvalidFeedInResponse,
                {message = ("Invalid sdui.feed in response of type %*"):format((typeof(feed)))},
                a2.page
            )
            return v2
        end

        local feedItems = feed.props and feed.props.feedItems or nil

        if not feedItems then
            v1 = a2
        else
            local feedItemKey, sortIndex, topicId, v5
            local v6 = nil
            local v7 = nil
            v1 = a2

            for i, j in feedItems, v6, v7 do
                feedItemKey = j.feedItemKey

                if not feedItemKey then
                    SduiLogger.reportError(
                        SduiErrors.SduiErrorType.NilFeedItemKey,
                        {message = "Missing feedItemKey for itemCollection in ConfigReducer"},
                        v1.page
                    )
                else
                    if v4.itemCollections[feedItemKey] ~= nil then
                        SduiLogger.reportError(
                            SduiErrors.SduiErrorType.DuplicateFeedItemKey,
                            {
                                message = ("Multiple item collections with same feedItemKey %*"):format(feedItemKey),
                            },
                            v1.page
                        )
                    end

                    if not v1.expectedSduiFeedItems then
                        v4.itemCollections[feedItemKey] = {sduiConfig = j, dataUpdatedTimestamp = v1.dataUpdatedTimestamp}
                    else
                        topicId = nil
                        sortIndex = nil

                        for k, n in v1.expectedSduiFeedItems do
                            if n.feedItemKey == feedItemKey then
                                topicId = n.topicId
                                sortIndex = n.sortIndex
                                break
                            end
                        end

                        if topicId == nil or sortIndex == nil then
                            SduiLogger.reportError(
                                SduiErrors.SduiErrorType.FailedToFindCollectionId,
                                {
                                    message = ("Missing topicId or sortIndex for %* in ConfigReducer. sortIndex = %* topicId = %*"):format(feedItemKey, sortIndex, topicId),
                                },
                                v1.page
                            )
                        end

                        v5 = getItemCollectionKey(topicId, sortIndex)
                        v4.itemCollections[v5] = {
                            sduiConfig = j,
                            dataUpdatedTimestamp = v1.dataUpdatedTimestamp,
                            topicId = topicId,
                            sortIndex = sortIndex,
                        }
                    end
                end
            end
        end

        if v1.expectedSduiFeedItems then
            for m, i5 in v1.expectedSduiFeedItems do
                if v4.itemCollections[(getItemCollectionKey(i5.topicId, i5.sortIndex))] == nil then
                    SduiLogger.reportError(
                        SduiErrors.SduiErrorType.NilItemCollection,
                        {
                            message = ("Missing item collection data for an sdui feed item for topic: %* sortIndex: %*"):format(i5.topicId, i5.sortIndex),
                            name = i5.topicId,
                        },
                        v1.page
                    )
                end
            end
        end

        return (Cryo.Dictionary.union(
            v2,
            {[customFeedStoreKey] = v4}
        ))
    end,
}