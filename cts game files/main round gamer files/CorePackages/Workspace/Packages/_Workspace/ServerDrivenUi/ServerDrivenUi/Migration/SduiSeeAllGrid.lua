-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Migration.SduiSeeAllGrid
-- Decompile time: 13.11 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local ArgCheck = require(Parent.ArgCheck)
local React = require(Parent.React)
local tutils = require(Parent.tutils)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiBuilder = SduiCoreSystem.SduiBuilder
local SduiComponentType = SduiCoreSystem.SduiComponentType
local SduiConfigReducer = require(ServerDrivenUi.Rodux.SduiConfigReducer)
local SduiComponent = SduiCoreSystem.SduiComponent
local SduiErrors = SduiCoreSystem.SduiErrors
local SduiParsers = SduiCoreSystem.SduiParsers
local useSduiContext = require(ServerDrivenUi.System.useSduiContext)
local useCollectionLayoutConfig = require(Parent.CollectionViews).useCollectionLayoutConfig
local FIntLuaAppDelayImpressionsMaxUpdates = require(Parent.SharedFlags).FIntLuaAppDelayImpressionsMaxUpdates
local FFlagLuaAppLayoutParamsInContext = (require(Parent.SharedFlags)).FFlagLuaAppLayoutParamsInContext

return React.memo(function(a1)
    -- Line: 50
    -- upvalues: ArgCheck (val), useSelector (val), SduiConfigReducer (val), tutils (val)
    -- upvalues: FFlagLuaAppLayoutParamsInContext (val), useCollectionLayoutConfig (val), useSduiContext (val)
    -- upvalues: React (val), SduiErrors (val), SduiBuilder (val), SduiParsers (val), SduiComponentType (val)
    -- upvalues: SduiComponent (val), FIntLuaAppDelayImpressionsMaxUpdates (val)
    -- types: a1: table
    local layoutOrder = a1.layoutOrder
    local verticalScrollingFrameRef = a1.verticalScrollingFrameRef
    local scrollViewPositionChangedSignal = a1.scrollViewPositionChangedSignal

    ArgCheck.assert(a1.collectionId ~= nil, "collectionId id must exist")
    ArgCheck.assert(a1.collectionIndex ~= nil, "collectionIndex id must exist")

    local v1 = useSelector(
        function(a1_2) -- Line: 60; upvalues: SduiConfigReducer (upval), a1 (val)
            local v1 = {}
            local v2 = a1_2.Personalization[SduiConfigReducer.key][a1.appPage]

            if v2 then
                local analyticsData

                for i, j in v2.itemCollections do
                    analyticsData = j.sduiConfig.analyticsData

                    if (tostring(a1.collectionId)) == tostring(analyticsData.collectionId) then
                        v1.feedItemData = j
                        break
                    end
                end

                v1.templates = v2.rootConfig and v2.rootConfig.templates or nil
            end

            return v1
        end,
        tutils.shallowEqual
    )
    local v2 = if not FFlagLuaAppLayoutParamsInContext then
        nil
    else
        useCollectionLayoutConfig(a1.contentFrame, 0)
    local v3 = {appPage = a1.appPage, templates = v1.templates}
    local feedItemData_2 = v1.feedItemData and v1.feedItemData.dataUpdatedTimestamp
    v3.dataUpdatedTimestamp = feedItemData_2
    v3.pageLayoutConfig = if not FFlagLuaAppLayoutParamsInContext then nil else v2
    local u55 = useSduiContext(v3)
    local feedItemData = v1.feedItemData
    local useMemo = React.useMemo
    local v4 = {feedItemData and feedItemData.sduiConfig, u55}
    local u73 = useMemo(
        function()
            -- Line: 91
            -- upvalues: feedItemData (val), u55 (val), SduiErrors (upval), a1 (val), SduiBuilder (upval)
            -- upvalues: SduiParsers (upval), SduiComponentType (upval)
            if feedItemData and feedItemData.sduiConfig then
                local itemHeightFromWidth

                if not feedItemData.sduiConfig.props then
                    u55.dependencies.logger.reportError(
                        SduiErrors.SduiErrorType.InvalidComponentConfig,
                        {
                            name = "SduiSeeAllGrid",
                            message = ("Missing props for component config for client-driven SDUI grid for see-all. CollectionId: %*"):format(a1.collectionId),
                        },
                        u55.appPage
                    )
                    return nil
                end

                local sduiConfig = feedItemData.sduiConfig

                if sduiConfig.props.items then
                    local v1 = #sduiConfig.props.items

                    if v1 > 0 and sduiConfig.props.itemHeightFromWidth == nil then
                        v1 = sduiConfig.props.items[1]

                        if sduiConfig.props.itemTemplateKey and v1.templateKey == nil then
                            v1.templateKey = sduiConfig.props.itemTemplateKey
                        end

                        if not SduiBuilder.getComponentType(v1, u55) then
                            u55.dependencies.logger.reportError(
                                SduiErrors.SduiErrorType.NilComponentType,
                                {
                                    name = "SduiSeeAllGrid",
                                    message = ("Missing componentType for first item. CollectionId: %*"):format(a1.collectionId),
                                },
                                u55.appPage
                            )
                            return nil
                        end

                        local v2 = nil

                        if v1 then
                            local props = v1.props
                                and v1.props.imageAspectRatio
                                    and SduiParsers.safeParseNumber(
                                        v1.props.imageAspectRatio,
                                        u55,
                                        {}
                                    )

                            if props and props > 0 then
                                v2 = 1 / props
                            end
                        end

                        if not v2 then
                            v2 = if sduiConfig.props.collectionItemSize == "Medium" then
                                0.5625
                            else
                                if sduiConfig.props.collectionItemSize ~= "Large" then 1 else 0.5625
                        end

                        local v3 = nil

                        if v1 then
                            v3 = (v1.props and v1.props.titleLines or 1) * 20 + 20 + 8
                        end

                        itemHeightFromWidth = UDim.new(v2, v3)

                        return {
                            componentType = SduiComponentType.CollectionGrid,
                            props = {
                                items = sduiConfig.props.items,
                                impressionEventName = sduiConfig.props.impressionEventName,
                                skipItemImpressionsLog = sduiConfig.props.skipItemImpressionsLog,
                                collectionItemSize = sduiConfig.props.collectionItemSize,
                                itemTemplateKey = sduiConfig.props.itemTemplateKey,
                                itemHeightFromWidth = itemHeightFromWidth,
                            },
                            analyticsData = sduiConfig.analyticsData,
                        }
                    end
                end

                itemHeightFromWidth = sduiConfig.props.itemHeightFromWidth

                return {
                    componentType = SduiComponentType.CollectionGrid,
                    props = {
                        items = sduiConfig.props.items,
                        impressionEventName = sduiConfig.props.impressionEventName,
                        skipItemImpressionsLog = sduiConfig.props.skipItemImpressionsLog,
                        collectionItemSize = sduiConfig.props.collectionItemSize,
                        itemTemplateKey = sduiConfig.props.itemTemplateKey,
                        itemHeightFromWidth = itemHeightFromWidth,
                    },
                    analyticsData = sduiConfig.analyticsData,
                }
            end

            u55.dependencies.logger.reportError(
                SduiErrors.SduiErrorType.NilComponentConfig,
                {
                    name = "SduiSeeAllGrid",
                    message = ("Missing component config client-driven SDUI grid for see-all. CollectionId: %*"):format(a1.collectionId),
                },
                u55.appPage
            )

            return nil
        end,
        v4
    )
    local useMemo_2 = React.useMemo

    function v4()
        -- Line: 181
        -- upvalues: u73 (val), u55 (val), SduiErrors (upval), a1 (val), React (upval), SduiComponent (upval)
        -- upvalues: feedItemData (val), scrollViewPositionChangedSignal (val), verticalScrollingFrameRef (val)
        -- upvalues: FIntLuaAppDelayImpressionsMaxUpdates (upval), layoutOrder (val)
        -- upvalues: FFlagLuaAppLayoutParamsInContext (upval)
        if u73 ~= nil then
            return React.createElement(
                SduiComponent,
                {
                    debugName = "SeeAllGrid",
                    componentConfig = u73,
                    sduiContext = u55,
                    extraLocalProps = {
                        pageSideMargin = 0,
                        startRow = 1,
                        disableImpressionsDetector = true,
                        dataUpdatedTimestamp = feedItemData.dataUpdatedTimestamp,
                        scrollViewPositionChangedSignal = scrollViewPositionChangedSignal,
                        verticalScrollingFrameRef = verticalScrollingFrameRef,
                        index = a1.collectionIndex,
                        collectionPosition = a1.collectionIndex,
                        numUpdatesToDelayImpressions = FIntLuaAppDelayImpressionsMaxUpdates,
                        layoutOrder = layoutOrder,
                        layoutOverrides = if not FFlagLuaAppLayoutParamsInContext then
                            {
                                sideMargin = 0,
                                fractionalItemAmount = 0,
                                overrideLoadMoreThreshold = (1 / 0),
                            }
                        else
                            nil,
                        impressionsTag = a1.impressionsTag,
                        setLogImpressions = a1.setLogImpressions,
                        sendGameImpressions = a1.sendGameImpressions,
                        onCollectionViewabilityChanged = a1.onCollectionViewabilityChanged,
                    },
                    localAnalyticsData = {seeAllFlag = 1, collectionPosition = a1.collectionIndex},
                }
            )
        end

        u55.dependencies.logger.reportError(
            SduiErrors.SduiErrorType.NilComponentConfig,
            {
                name = "SduiSeeAllGrid",
                message = ("Unable to generate component config for client-driven SDUI grid for see-all. CollectionId: %*"):format(a1.collectionId),
            },
            u55.appPage
        )

        return nil
    end

    local v5 = {
        u73,
        layoutOrder,
        feedItemData and feedItemData.dataUpdatedTimestamp or nil,
        1,
        a1.collectionId,
        a1.collectionIndex,
    }
    v5[7] = scrollViewPositionChangedSignal
    v5[8] = verticalScrollingFrameRef
    v5[9] = u55
    v5[10] = a1.impressionsTag
    v5[11] = a1.setLogImpressions
    v5[12] = a1.sendGameImpressions
    v5[13] = a1.onCollectionViewabilityChanged

    return (useMemo_2(v4, v5))
end)