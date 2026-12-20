-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.Collections.SduiCollectionGridRevealRows
-- Decompile time: 11.80 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local CollectionGrid = (require(Parent.CollectionViews)).CollectionGrid
local GuiService = game:GetService("GuiService")
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local showMoreClickEvent = require(Parent.DiscoveryAnalytics).Events.showMoreClickEvent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local findAnalyticsFieldInAncestors = SduiCoreSystem.findAnalyticsFieldInAncestors
local getSduiComponentWrapper = SduiCoreSystem.getSduiComponentWrapper
local FIntLuaAppGameGridRevealMoreButtonGapPx = (require(Parent.SharedFlags)).FIntLuaAppGameGridRevealMoreButtonGapPx

local function isPositive(a1) -- Line: 41; types: a1: number?
    local v1 = false

    if a1 ~= nil then
        v1 = a1 > 0
    end

    return v1
end

local function getTotalRowsInGrid(a1, a2, a3) -- Line: 45; types: a1: number, a2: number, a3: number?
    if a2 <= 0 then
        return nil
    end

    local v1 = math.ceil(a1 / a2)

    if a3 ~= nil and a3 > 0 then
        v1 = math.min(v1, a3)
    end

    return v1
end

local function getInitialVisibleRowsInGrid(a1, a2) -- Line: 57; types: a1: number?, a2: number?
    if a1 ~= nil and a2 ~= nil then
        local v1 = a1 - (a2 - 1)

        if v1 <= 0 then
            return nil, true
        end

        return v1, false
    end

    return nil, false
end

return React.memo(function(a1)
    -- Line: 77
    -- upvalues: React (val), DiscoveryEventErrorLogger (val), ReactFocusNavigation (val)
    -- upvalues: findAnalyticsFieldInAncestors (val), GuiService (val), showMoreClickEvent (val)
    -- upvalues: getSduiComponentWrapper (val), FIntLuaAppGameGridRevealMoreButtonGapPx (val), CollectionGrid (val)
    -- upvalues: Cryo (val)
    -- types: a1: table
    local u16, u39, u40, u48, v1
    local itemCount = a1.itemCount
    local itemsPerRow = a1.itemsPerRow
    local maxNumRows = a1.maxNumRows

    if not (itemsPerRow <= 0) then
        v1 = math.ceil(itemCount / itemsPerRow)

        if maxNumRows ~= nil and maxNumRows > 0 then
            v1 = math.min(v1, maxNumRows)
        end

        u16 = v1
    else
        u16 = nil
    end

    local initialFeedVisibleRows = a1.initialFeedVisibleRows
    local u30 = false

    if initialFeedVisibleRows ~= nil then
        u30 = initialFeedVisibleRows > 0
    end

    if u30 then
        local visibleRowsPerReveal = a1.visibleRowsPerReveal
        u30 = false

        if visibleRowsPerReveal ~= nil then
            u30 = visibleRowsPerReveal > 0
        end
    end

    local initialFeedVisibleRows_2 = a1.initialFeedVisibleRows
    local startRow = a1.startRow

    if initialFeedVisibleRows_2 == nil then
        u39 = nil
        u40 = false
    elseif startRow ~= nil then
        local v2 = initialFeedVisibleRows_2 - (startRow - 1)

        if not (v2 <= 0) then
            u39 = v2
            u40 = false
        else
            u39 = nil
            u40 = true
        end
    else
        u39 = nil
        u40 = false
    end

    v1, u48 = React.useState(u39)
    local useEffect = React.useEffect
    local v3 = {
        u39,
        a1.initialFeedVisibleRows,
        a1.visibleRowsPerReveal,
        a1.startRow,
        a1.sduiContext.dataUpdatedTimestamp,
    }

    useEffect(
        function() -- Line: 86; upvalues: u48 (val), u39 (val)
            u48(u39)
        end,
        v3
    )

    local useEffect_2 = React.useEffect
    v3 = {u30, u40, a1.initialFeedVisibleRows, a1.startRow}

    useEffect_2(
        function() -- Line: 99; upvalues: u30 (val), u40 (val), DiscoveryEventErrorLogger (upval), a1 (val)
            if u30 and u40 then
                DiscoveryEventErrorLogger.reportError(
                    "SduiCollectionGridRevealRowsInvalidFeedThreshold",
                    "Unable to reveal CollectionGrid rows because the grid starts after the feed threshold",
                    {
                        initialFeedVisibleRows = a1.initialFeedVisibleRows,
                        startRow = a1.startRow,
                    }
                )
            end
        end,
        v3
    )

    local v4 = u30

    if v4 then
        v4 = not u40

        if v4 then
            v4 = false

            if u16 ~= nil then
                v4 = v1 ~= nil
            end
        end
    end

    local u92 = if not v4 then nil else math.min(v1, u16)
    v3 = v4 and u92 < u16
    local u102 = if not v3 then nil else u92
    local useLayoutEffect = React.useLayoutEffect
    local v5 = {a1.setDisplayedRowCount, u102}

    useLayoutEffect(
        function() -- Line: 129; upvalues: a1 (val), u102 (val)
            a1.setDisplayedRowCount(u102)
        end,
        v5
    )

    local useEffect_3 = React.useEffect
    v5 = {a1.setDisplayedRowCount}

    useEffect_3(
        function() -- Line: 134; upvalues: a1 (val)
            local setDisplayedRowCount = a1.setDisplayedRowCount
            return function() -- Line: 136; upvalues: setDisplayedRowCount (val)
                setDisplayedRowCount(nil)
            end
        end,
        v5
    )

    local v6 = ReactFocusNavigation.useMostRecentFocusBehavior(a1.setContainerFrame)
    local u127 = ReactFocusNavigation.useFocusGuiObject()
    local u131 = findAnalyticsFieldInAncestors("collectionId", a1.analyticsContext)
    local u135 = findAnalyticsFieldInAncestors("collectionPosition", a1.analyticsContext)
    local useCallback = React.useCallback
    local v7 = {
        u16,
        u127,
        a1.containerFrame,
        a1.sduiContext,
        a1.visibleRowsPerReveal,
        u135,
        u131,
        u92,
    }
    local v8 = useCallback(
        function()
            -- Line: 147
            -- upvalues: u92 (val), u16 (val), a1 (val), GuiService (upval), u127 (val), u48 (val), u131 (val)
            -- upvalues: u135 (val), showMoreClickEvent (upval), DiscoveryEventErrorLogger (upval)
            if u92 ~= nil and u16 ~= nil and a1.visibleRowsPerReveal ~= nil then
                if GuiService.SelectedCoreObject ~= nil and a1.containerFrame ~= nil then
                    u127(a1.containerFrame)
                end

                local v1 = math.min(u92 + a1.visibleRowsPerReveal, u16)
                u48(v1)

                if typeof(u131) == "string" and typeof(u135) == "number" then
                    showMoreClickEvent(
                        a1.sduiContext.appPage or a1.sduiContext.routeName or "",
                        {
                            topicId = u131,
                            sortIndex = u135,
                            previousVisibleRows = u92,
                            newVisibleRows = v1,
                            visibleRowsPerReveal = a1.visibleRowsPerReveal,
                            totalNumberOfRows = u16,
                        }
                    )
                    return
                end

                DiscoveryEventErrorLogger.reportError(
                    "SduiCollectionGridRevealRowsMissingAnalytics",
                    "Revealed CollectionGrid rows without valid collection analytics",
                    {topicId = u131, sortIndex = u135}
                )
            end
        end,
        v7
    )
    local v9 = React.createElement(
        getSduiComponentWrapper(a1.revealRowsComponent),
        {
            debugName = "SduiCollectionGridRevealRows.RevealRowsComponent",
            componentConfig = a1.revealRowsComponent,
            sduiContext = a1.sduiContext,
            extraLocalProps = {layoutOrder = 2, zIndex = 1, onActivated = v8},
        }
    )
    local createElement_2 = React.createElement
    local v10 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        LayoutOrder = a1.gridProps.LayoutOrder,
    }
    local v11 = {
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, FIntLuaAppGameGridRevealMoreButtonGapPx),
            }
        ),
    }
    local createElement_4 = React.createElement
    local join = Cryo.Dictionary.join
    local gridProps = a1.gridProps
    local v12 = {
        LayoutOrder = 1,
        containerRef = v6,
        ZIndex = if not v4 then a1.gridProps.ZIndex else 2,
    }
    local maxNumRows_2 = if not v4 then a1.gridProps.maxNumRows else u92
    v12.maxNumRows = maxNumRows_2
    v11.CollectionGrid = createElement_4(CollectionGrid, join(gridProps, v12))
    v11.RevealMoreButton = if not v3 then nil else v9

    return createElement_2("Frame", v10, v11)
end)