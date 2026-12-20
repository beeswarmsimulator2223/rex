-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.ResultsList.CatalogViewRecycler.useCatalogViewRecyclerViewModel
-- Decompile time: 4.11 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local React = require(Parent.React)
local useTokens = require(Parent.Foundation).Hooks.useTokens

require(Parent.AppCommonLib)
require(Parent.AvatarExperienceUIKit.RecycledFeedTypes)

local Constants = require(AvatarExperienceCatalog.Constants)
local CatalogViewRecyclerRows = require(script.Parent.CatalogViewRecyclerRows)
local CatalogViewRecyclerRowViews = require(script.Parent.CatalogViewRecyclerRowViews)

require(script.Parent.CatalogViewRecyclerTypes)

local u44 = game:DefineFastInt("AXCatalogViewRecyclerOverscan", 2)

return function(a1)
    -- Line: 50
    -- upvalues: React (val), useTokens (val), CatalogViewRecyclerRows (val), CatalogViewRecyclerRowViews (val)
    -- upvalues: u44 (val), Constants (val)
    -- types: a1: table
    local u4 = React.useRef(nil)
    local u8 = React.useRef(nil)
    local u12 = React.useRef(a1)
    u12.current = a1
    local v1 = useTokens()
    local v2 = if a1.itemHeight == nil then nil else a1.itemHeight + v1.Size.Size_400
    local u24 = React.useRef(nil)
    local useMemo = React.useMemo
    local v3 = {a1.renderInfo, a1.listHeaderComponent, a1.listFooterComponent}
    local u33 = useMemo(
        function() -- Line: 63; upvalues: CatalogViewRecyclerRows (upval), a1 (val), u24 (val)
            return CatalogViewRecyclerRows.buildCatalogFeedItems(a1.renderInfo, a1.listHeaderComponent, a1.listFooterComponent, u24.current)
        end,
        v3
    )
    local v4 = {u33}

    React.useLayoutEffect(
        function() -- Line: 71; upvalues: u24 (val), u33 (val)
            u24.current = u33
        end,
        v4
    )

    local u43 = React.useRef(nil)
    local u48 = React.useCallback(
        function() -- Line: 76; upvalues: u43 (val)
            if u43.current then
                u43.current:Disconnect()

                u43.current = nil
            end
        end,
        {}
    )
    local v5 = {u48}
    v4 = React.useCallback(
        function(a1) -- Line: 83; upvalues: u48 (val), u8 (val), u43 (val), u12 (val); types: a1: userdata?
            u48()

            u8.current = a1

            if a1 ~= nil then
                u43.current = (a1:GetPropertyChangedSignal("CanvasPosition")):Connect(function()
                    -- Line: 88
                    -- upvalues: u12 (upval), a1 (val)
                    local onScroll = u12.current.onScroll

                    if onScroll then
                        onScroll(a1.CanvasPosition.Y)
                    end
                end)
                local onScrollingFrameChanged = u12.current.onScrollingFrameChanged

                if onScrollingFrameChanged then
                    onScrollingFrameChanged(a1)
                end
            end
        end,
        v5
    )
    local v6 = {u48}

    React.useEffect(
        function() -- Line: 101; upvalues: u48 (val)
            return u48
        end,
        v6
    )

    React.useImperativeHandle(
        a1.flatListRef,
        function() -- Line: 105; upvalues: u4 (val), u8 (val)
            return {
                scrollToOffset = function(a1, a2) -- Line: 107; upvalues: u4 (upval)
                    local current = u4.current

                    if current then
                        current.scrollToOffset(a2.offset or 0, a2.animated)
                    end
                end,
                getNativeScrollRef = function(a1) -- Line: 114; upvalues: u8 (upval)
                    return {_nativeRef = u8}
                end,
                captureScrollAnchorSnapshot = function(a1) -- Line: 117; upvalues: u4 (upval)
                    local current = u4.current

                    if current then
                        return (current.captureScrollAnchorSnapshot())
                    end

                    return nil
                end,
                restoreScrollAnchorSnapshot = function(a1, a2) -- Line: 121; upvalues: u4 (upval)
                    local current = u4.current

                    if current then
                        return (current.restoreScrollAnchorSnapshot(a2))
                    end

                    return false
                end,
            }
        end,
        {}
    )

    return {
        propagateEstimates = false,
        hideUntilMeasured = false,
        clipsDescendants = false,
        clearRemovedRows = true,
        tag = "data-testid=catalog-view-recycler",
        items = u33.items,
        rowViews = CatalogViewRecyclerRowViews.rowViews,
        estimatedRowLength = v2,
        overscan = u44,
        onEndReached = a1.onEndReached,
        endReachedThreshold = a1.onEndReachedThreshold,
        requestImpressionsSignal = a1.requestImpressionsSignal,
        scrollingFrameRef = v4,
        feedRef = u4,
        scrollingFrameName = Constants.CATALOG_SCROLLING_FRAME_NAME,
        scrollingEnabled = a1.scrollingEnabled,
    }
end