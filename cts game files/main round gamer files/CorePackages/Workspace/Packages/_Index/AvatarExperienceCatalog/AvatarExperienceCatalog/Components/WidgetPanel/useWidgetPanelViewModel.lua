-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.WidgetPanel.useWidgetPanelViewModel
-- Decompile time: 9.30 ms

local CollectionService = game:GetService("CollectionService")
local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local GridMetrics = require(Parent.UIBlox).App.Grid.GridMetrics
local useNetworking = require(Parent.AvatarExperienceCommon).Hooks.useNetworking
local Constants = (require(Parent.Impressions)).Constants
local useAvatarRoute = require(Parent.AvatarExperienceNavigation).AvatarRoute.Hooks.useAvatarRoute

require(AvatarExperienceCatalog.Components.ResultsList.WidgetListInfoViewModel)

local useWidgetListInfoViewModel = require(AvatarExperienceCatalog.Components.ResultsList.useWidgetListInfoViewModel)
local getOrderedWidgets = require(AvatarExperienceCatalog.Components.ResultsList.getOrderedWidgets)

require(AvatarExperienceCatalog.Components.ResultsList.WidgetListBreakPointEnum)

local getWidgetItemIdsFromWidgetInfo = require(AvatarExperienceCatalog.Utils.getWidgetItemIdsFromWidgetInfo)
local getBreakpointFromRowWidth = require(AvatarExperienceCatalog.Utils.getBreakpointFromRowWidth)
local getUIScaleFromTokens = require(AvatarExperienceCatalog.Utils.getUIScaleFromTokens)
local Constants_2 = require(AvatarExperienceCatalog.Constants)
local WidgetConstants = require(AvatarExperienceCatalog.WidgetConstants)
local useOnRequestImpressionsSignal = require(AvatarExperienceCatalog.Components.Hooks.useOnRequestImpressionsSignal)
local useCatalogPageMonolithDependencies = require(AvatarExperienceCatalog.Providers.useCatalogPageMonolithDependencies)

require(script.Parent.WidgetPanelView)

return function(a1)
    -- Line: 63
    -- upvalues: useTokens (val), getUIScaleFromTokens (val), React (val), getBreakpointFromRowWidth (val)
    -- upvalues: useCatalogPageMonolithDependencies (val), useNetworking (val), useOnRequestImpressionsSignal (val)
    -- upvalues: useAvatarRoute (val), Constants (val), WidgetConstants (val), CollectionService (val)
    -- upvalues: useWidgetListInfoViewModel (val), getOrderedWidgets (val), GridMetrics (val), Constants_2 (val)
    -- upvalues: getWidgetItemIdsFromWidgetInfo (val), View (val)
    -- types: a1: table
    local createElement, id, position, v1, v2, v3, v4, widget
    local context = a1.context
    local v5 = getUIScaleFromTokens((useTokens()))
    local v6, u11 = React.useState(0)
    local u15 = React.useRef(nil)

    React.useEffect(
        function() -- Line: 74; upvalues: u15 (val)
            return function() -- Line: 75; upvalues: u15 (upval)
                if u15.current then
                    task.cancel(u15.current)

                    u15.current = nil
                end
            end
        end,
        {}
    )

    local v7 = React.useCallback(
        function(a1) -- Line: 83; upvalues: u15 (val), u11 (val); types: a1: userdata?
            if not a1 then
                return
            end

            local X = a1.AbsoluteSize.X

            if u15.current then
                task.cancel(u15.current)
            end

            u15.current = task.delay(
                0.2,
                function() -- Line: 91; upvalues: u15 (upval), u11 (upval), X (val)
                    u15.current = nil
                    u11(X)
                end
            )
        end,
        {}
    )
    local rowWidth = if a1.rowWidth == nil then v6 else a1.rowWidth
    local breakpoint = if a1.breakpoint == nil then
        getBreakpointFromRowWidth(if not (rowWidth > 0) then 0 else rowWidth, v5)
    else
        a1.breakpoint
    local v8 = useCatalogPageMonolithDependencies()
    local CatalogGridWidget = v8.CatalogGridWidget
    local fetchWidgetInfo = v8.fetchWidgetInfo
    local catalogAnalytics = v8.catalogAnalytics
    local u49 = useNetworking()
    local v9 = {context, u49, fetchWidgetInfo}

    React.useEffect(
        function() -- Line: 111; upvalues: fetchWidgetInfo (val), u49 (val), context (val)
            fetchWidgetInfo(u49, nil, context)
        end,
        v9
    )

    local v10 = React.useRef(nil)
    local v11 = useOnRequestImpressionsSignal()
    local u68 = useAvatarRoute()
    local u72 = React.useRef(nil)

    if u72.current == nil then
        u72.current = u68.current.key
    end

    local v12 = {u68}
    local v13 = React.useCallback(
        function() -- Line: 123; upvalues: u68 (val), u72 (val)
            return u68.current.key == u72.current
        end,
        v12
    )
    local u87 = React.useRef({})
    local u241 = React.useRef({})
    local v14 = {catalogAnalytics}
    local v15 = React.useCallback(
        function(a1)
            -- Line: 133
            -- upvalues: u87 (val), u241 (val), Constants (upval), catalogAnalytics (val), WidgetConstants (upval)
            -- types: a1: table
            local Attribute, ItemIndex, v1
            local current = u87.current
            local v2 = nil
            local v3 = nil

            for i, j in a1, v2, v3 do
                if not current[j.Name] then
                    ItemIndex = Constants.ItemIndex
                    Attribute = j:GetAttribute(ItemIndex)
                    v1 = if typeof(Attribute) ~= "number" then nil else u241.current[Attribute]

                    if v1 ~= nil then
                        catalogAnalytics.widgetInteractionV2(v1, WidgetConstants.ActionType.IMPRESSION)

                        current[j.Name] = true
                    end
                end
            end
        end,
        v14
    )
    local v16 = React.useCallback(
        function(a1)
            -- Line: 154
            -- upvalues: CollectionService (upval), WidgetConstants (upval)
            -- types: a1: userdata?
            local Tagged = CollectionService:GetTagged(WidgetConstants.WidgetExposureMetadata.TagName)

            if a1 == nil then
                return {}
            end

            local v1 = {}

            for i, j in Tagged do
                if j:IsDescendantOf(a1) then
                    table.insert(v1, j)
                end
            end

            return v1
        end,
        {}
    )
    v14 = useWidgetListInfoViewModel(nil, context, breakpoint)

    if #(if not v14 then {} else if not v14.widgets then {} else getOrderedWidgets(v14.widgets))
        == 0 then
        return {status = "hidden"}
    end

    local v17 = GridMetrics.getSmallMetrics(rowWidth, Constants_2.WIDGET_COLUMN_PADDING)
    local v18 = {}
    local v19 = {}
    local v20 = nil
    local v21 = nil
    local v22 = a1

    for i, j in v1, v20, v21 do
        widget = j.widget
        position = j.position
        v2 = math.max(widget.template.previewColumns or 1, 1)
        v3 = {
            requestId = widget.requestId,
            widgetPosition = position,
            widgetId = widget.id,
            widgetType = widget.type,
            widgetAbsPosition = (position - 1) * v2,
            widgetItemIds = getWidgetItemIdsFromWidgetInfo(widget, v2),
        }
        v19[position] = v3
        id = widget.id
        createElement = React.createElement
        v4 = {
            Widget = React.createElement(
                CatalogGridWidget,
                {
                    widgetRow = position,
                    widgetInfo = widget,
                    itemsPerRow = v2,
                    rowCount = widget.template.previewRows,
                    rowHeight = v17.itemWidth,
                    itemSize = Vector2.new(v17.itemWidth, v17.itemWidth),
                    widgetAnalyticsInfo = v3,
                    itemDetailsPeekViewRefs = v22.itemDetailsPeekViewRefs,
                    rowWidth = if not (rowWidth > 0) then nil else rowWidth,
                }
            ),
        }
        v18[id] = (createElement(
            View,
            {tag = "size-full-0 auto-y", LayoutOrder = i},
            v4
        ))
    end

    u241.current = v19

    return {
        status = "visible",
        viewProps = {
            LayoutOrder = v22.LayoutOrder,
            panelRef = v10,
            onAbsoluteSizeChanged = v7,
            onRequestImpressionsSignal = v11,
            pageFilter = v13,
            onImpressionsDetected = v15,
            collectObjectsFunc = v16,
            children = v18,
        },
    }
end