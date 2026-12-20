-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Migration.useApportioningPreprocessingFromOmniRecommendations
-- Decompile time: 8.20 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local React = require(Parent.React)
local tutils = require(Parent.tutils)
local RoactUtils = require(Parent.RoactUtils)
local CollectionViews = require(Parent.CollectionViews)
local GameTile = require(Parent.GameTile)
local GameTileLayoutType = GameTile.GameTileTypes.GameTileLayoutType
local TopicContentsReducer = require(Parent.TopicContentsRodux).TopicContentsReducer
local DiscoveryTypes = require(Parent.DiscoveryTypes)
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local getGameTileCollectionItemSize = GameTile.getGameTileCollectionItemSize
local OmniFeedTypes = DiscoveryTypes.OmniFeedTypes
local OmniFeedConstants = DiscoveryTypes.OmniFeedConstants
local getSduiFeedStore = require(ServerDrivenUi.DataStore.getSduiFeedStore)
local ApportioningPreprocessingHelpers = require(ServerDrivenUi.DataStore.ApportioningPreprocessingHelpers)
local FFlagLuaAppUseEffectInSignalPreprocessing = require(Parent.SharedFlags).FFlagLuaAppUseEffectInSignalPreprocessing
local FFlagLuaAppAddRequestIdToRfySignalApportioning = require(Parent.SharedFlags).FFlagLuaAppAddRequestIdToRfySignalApportioning
local FFlagLuaAppCompositionAlways = (require(Parent.SharedFlags)).FFlagLuaAppCompositionAlways
local getMainCollectionLayoutStore = CollectionViews.getMainCollectionLayoutStore

return function(a1, a2, a3)
    -- Line: 39
    -- upvalues: FFlagLuaAppCompositionAlways (val), useSelector (val), tutils (val)
    -- upvalues: FFlagLuaAppAddRequestIdToRfySignalApportioning (val), TopicContentsReducer (val)
    -- upvalues: FFlagLuaAppUseEffectInSignalPreprocessing (val), React (val), getSduiFeedStore (val)
    -- upvalues: getMainCollectionLayoutStore (val), OmniFeedTypes (val), GameTileLayoutType (val)
    -- upvalues: OmniFeedConstants (val), getGameTileCollectionItemSize (val), ApportioningPreprocessingHelpers (val)
    -- types: a1: string, a3: boolean?
    local u4 = FFlagLuaAppCompositionAlways or a3
    local u9 = useSelector(
        function(a1_2) -- Line: 46; upvalues: a1 (val)
            local v1 = a1_2.OmniRecommendations[a1]

            if v1 then
                return v1.sorts
            end

            return {}
        end,
        tutils.shallowEqual
    )
    local u15 = nil

    if FFlagLuaAppAddRequestIdToRfySignalApportioning then
        u15 = useSelector(function(a1_2) -- Line: 56; upvalues: a1 (val)
            local v1 = a1_2.OmniRecommendations[a1]

            if v1 then
                return v1.recommendationsId
            end

            return nil
        end)
    end

    local u18 = useSelector(function(a1) -- Line: 65; upvalues: TopicContentsReducer (upval)
        return a1.Personalization[TopicContentsReducer.key]
    end)
    local useEffect = if not FFlagLuaAppUseEffectInSignalPreprocessing then
        React.useLayoutEffect
    else
        React.useEffect
    local v1 = {
        u9,
        u18,
        if FFlagLuaAppCompositionAlways then nil else a2,
        a1,
        if not FFlagLuaAppAddRequestIdToRfySignalApportioning then nil else u15,
        u4,
    }

    useEffect(
        function()
            -- Line: 73
            -- upvalues: getSduiFeedStore (upval), a1 (val), u4 (val), getMainCollectionLayoutStore (upval), u9 (val)
            -- upvalues: OmniFeedTypes (upval), GameTileLayoutType (upval), OmniFeedConstants (upval)
            -- upvalues: getGameTileCollectionItemSize (upval), a2 (val), ApportioningPreprocessingHelpers (upval)
            -- upvalues: u18 (val), FFlagLuaAppAddRequestIdToRfySignalApportioning (upval), u15 (ref)
            local Narrow, numColumns, topicId, v1, v2, v3, v4
            local v5 = getSduiFeedStore(a1)
            local v6 = {}
            local v7 = nil

            if u4 then
                v7 = getMainCollectionLayoutStore(false).getNumItemsForAllCategories(false)
            end

            local v8 = nil
            local v9 = nil

            for i, j in u9, v8, v9 do
                topicId = j.topicId

                if topicId and j.treatmentType == OmniFeedTypes.HomeGameGrid then
                    Narrow = GameTileLayoutType.Narrow

                    if j.topicLayoutData then
                        v1 = j.topicLayoutData[OmniFeedConstants.TopicLayoutDataKeys.ComponentType]

                        if v1 then
                            if v1 == OmniFeedConstants.ComponentTypeDataKeys.EventTile then
                                Narrow = GameTileLayoutType.Event
                            elseif v1 == OmniFeedConstants.ComponentTypeDataKeys.GridTile then
                                Narrow = GameTileLayoutType.Wide
                            end
                        end
                    end

                    v1 = getGameTileCollectionItemSize(Narrow)
                    numColumns = if not u4 then a2[v1](false).numColumns else v7[v1]
                    v2 = j.numberOfRows or 99999

                    if v2 == -1 then
                        v2 = 99999
                    end

                    v3 = numColumns * v2
                    ApportioningPreprocessingHelpers.addToApportioningData(v6, topicId, v3, i)
                end
            end

            ApportioningPreprocessingHelpers.populateStartingItemIndices(v6)

            v8 = nil
            v9 = nil

            for k, n in v6, v8, v9 do
                v4 = nil

                if k then
                    v4 = u18 and u18[k] or nil
                end

                n.items = v4 and v4.entries or {}
            end

            v5.updateData(
                {apportioningData = v6},
                if not FFlagLuaAppAddRequestIdToRfySignalApportioning then nil else u15
            )

            return function() -- Line: 140
            end
        end,
        v1
    )
end