-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Components.AssetPicker.useVirtualizedFeedViewModel
-- Decompile time: 2.38 ms

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent
local React = require(Parent.React)

require(script.Parent.VirtualizedFeedView)
require(script.Parent.AssetPickerTile)

local getGridMetrics = require(AvatarExperienceProfilePictureEditor.Utils.getGridMetrics)

return function(a1) -- Line: 33; upvalues: React (val), getGridMetrics (val); types: a1: table
    local u4, u5 = React.useState(a1.initialContainerWidth)
    local useMemo = React.useMemo
    local v1 = {u4, a1.minTileSize, a1.gap, a1.horizontalPadding, a1.strokeInset}
    local u15 = useMemo(
        function() -- Line: 36; upvalues: getGridMetrics (upval), u4 (val), a1 (val)
            return getGridMetrics({
                containerWidth = u4,
                minTileSize = a1.minTileSize,
                gap = a1.gap,
                horizontalPadding = a1.horizontalPadding,
                strokeInset = a1.strokeInset,
            })
        end,
        v1
    )
    local useMemo_2 = React.useMemo
    local v2 = {a1.items, u15.itemsPerRow}
    local v3 = useMemo_2(
        function() -- Line: 54; upvalues: a1 (val), u15 (val)
            local v1, v2
            local v3 = {}
            local v4 = nil
            local v5 = nil

            for i, j in a1.items, v4, v5 do
                v1 = math.floor((i - 1) / u15.itemsPerRow) + 1
                v2 = v3[v1]

                if v2 == nil then
                    v3[v1] = {}
                end

                table.insert(v2, j)
            end

            return v3
        end,
        v2
    )
    v1 = React.useCallback(
        function(a1) -- Line: 68; upvalues: u5 (val); types: a1: number
            u5(a1)
        end,
        {}
    )
    local u31 = React.useRef(nil)
    local useCallback_2 = React.useCallback
    local v4 = {
        a1.items,
        a1.hasMoreItems,
        a1.isLoadingMore,
        a1.hasLoadMoreError,
        a1.onMoreItems,
    }

    return {
        rows = v3,
        itemsPerRow = u15.itemsPerRow,
        gap = a1.gap,
        selectedId = a1.selectedId,
        onSelect = a1.onSelect,
        onDetailsActivated = a1.onDetailsActivated,
        labels = a1.labels,
        onContainerWidthChanged = v1,
        onEndReached = useCallback_2(
            function() -- Line: 74; upvalues: a1 (val), u31 (val)
                if a1.hasMoreItems
                    and not a1.isLoadingMore
                    and not a1.hasLoadMoreError
                    and u31.current ~= a1.items then
                    u31.current = a1.items
                    a1.onMoreItems()
                end
            end,
            v4
        ),
        isLoadingMore = a1.isLoadingMore,
        hasLoadMoreError = a1.hasLoadMoreError,
        onRetryLoadMore = a1.onRetryLoadMore,
        listHeaderComponent = a1.listHeaderComponent,
        listFooterComponent = a1.listFooterComponent,
        horizontalPadding = a1.horizontalPadding + a1.strokeInset,
        LayoutOrder = a1.LayoutOrder,
    }
end