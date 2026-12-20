-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.ItemRow
-- Decompile time: 5.65 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local View = Foundation.View
local ShopItemTile = require(InExperienceShop.Components.ShopItemTile)
local computeShopRowTileWidths_2 = require(InExperienceShop.Components.computeShopRowTileWidths)

require(InExperienceShop.Types)

local computeShopRowTileWidths = computeShopRowTileWidths_2.computeShopRowTileWidths

local function defaultRenderTile(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 40
    -- upvalues: React (val), ShopItemTile (val)
    -- types: a2: number, a3: number, a4: table?, a5: function?, a6: string?, a7: string?
    return React.createElement(
        ShopItemTile,
        {
            itemId = a1.id,
            itemType = a1.itemType,
            name = a1.name,
            thumbnail = a1.thumbnail,
            price = a1.price,
            userBasePriceInRobux = a1.userBasePriceInRobux,
            universeId = a1.universeId,
            categoryId = a6,
            gridPositionRow = if not a4 then nil else a4.gridPositionRow,
            gridPositionColumn = a2,
            onItemActivated = a5,
            shopPageType = a7,
            LayoutOrder = a2,
        }
    )
end

local function buildTileLayoutContext(a1, a2, a3, a4, a5, a6)
    -- Line: 68
    -- upvalues: computeShopRowTileWidths (val)
    -- types: a1: table, a2: number, a3: number, a4: number, a5: number?, a6: function
    local v1 = false

    for i, j in a1 do
        if a6(j, i) then
            v1 = true
            break
        end
    end

    local v2 = computeShopRowTileWidths(a3, a4, a2, v1)

    return {
        rowWidth = a3,
        gap = a4,
        shopWidth = v2.shopWidth,
        featuredRobuxWidth = v2.featuredRobuxWidth,
        gridPositionRow = a5,
        isFeaturedDoubleWidthRobux = a6,
    }
end

local function makeChildKey(a1) -- Line: 102
    return "Item:" .. (tostring(a1.itemType)) .. ":" .. a1.id
end

return React.memo(function(a1)
    -- Line: 106
    -- upvalues: useTokens (val), React (val), buildTileLayoutContext (val), defaultRenderTile (val), View (val)
    -- types: a1: table
    local v1
    local Medium = useTokens().Gap.Medium
    local u8, u9 = React.useState(0)
    local v2 = React.useCallback(
        function(a1) -- Line: 111; upvalues: u9 (val); types: a1: userdata
            local X = a1.AbsoluteSize.X

            if X == 0 then
                return
            end

            u9(X)
        end,
        {}
    )
    local isFeaturedDoubleWidthRobux = a1.isFeaturedDoubleWidthRobux

    if not isFeaturedDoubleWidthRobux then
        function isFeaturedDoubleWidthRobux(a1, a2) -- Line: 120; types: a2: number
            return false
        end
    end

    local useMemo = React.useMemo
    local v3 = {
        a1.items,
        a1.columnCount,
        u8,
        Medium,
        a1.rowIndex,
        isFeaturedDoubleWidthRobux,
    }
    local v4 = useMemo(
        function()
            -- Line: 124
            -- upvalues: buildTileLayoutContext (upval), a1 (val), u8 (val), Medium (val)
            -- upvalues: isFeaturedDoubleWidthRobux (val)
            return (buildTileLayoutContext(a1.items, a1.columnCount, u8, Medium, a1.rowIndex, isFeaturedDoubleWidthRobux))
        end,
        v3
    )
    local v5 = false

    if a1.renderTile ~= nil then
        v5 = u8 > 0
    end

    v3 = {}
    local v6 = nil

    for i, j in a1.items, nil, v6 do
        v1 = "Item:" .. (tostring(j.itemType)) .. ":" .. j.id

        if not a1.renderTile then
            v3[v1] = (defaultRenderTile(j, i, a1.columnCount, v4, a1.onItemActivated, a1.sectionId, a1.shopPageType))
        else
            v3[v1] = (a1.renderTile(j, i, v4))
        end
    end

    if not v5 then
        local v7
        v6 = #a1.items + 1
        local columnCount = a1.columnCount

        for k = v6, columnCount do
            v7 = "Filler" .. k
            v3[v7] = (React.createElement(
                View,
                {tag = "size-full-0", LayoutOrder = k}
            ))
        end
    end

    return React.createElement(
        View,
        {
            tag = "row flex-x-fill gap-medium size-full-0 auto-y",
            LayoutOrder = a1.LayoutOrder,
            onAbsoluteSizeChanged = v2,
        },
        v3
    )
end)