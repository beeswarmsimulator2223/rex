-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.CategorySection
-- Decompile time: 29.18 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local React = require(Parent.React)
local View = require(Parent.Foundation).View
local SectionTitle = require(InExperienceShop.Components.SectionTitle)
local ItemGrid = require(InExperienceShop.Components.ItemGrid)
local ShopItemTile = require(InExperienceShop.Components.ShopItemTile)
local RobuxPackageTileContainer = require(InExperienceShop.Components.RobuxPackageTileContainer)

require(InExperienceShop.Components.ItemRow)

local Constants = require(InExperienceShop.Constants)
local computeRobuxPackageMediaHeightScale = require(InExperienceShop.Components.computeShopRowTileWidths).computeRobuxPackageMediaHeightScale
local FFlagEnableCategoryLoggingInShop = require(InExperienceShop.Flags.FFlagEnableCategoryLoggingInShop)
local Analytics = require(InExperienceShop.Analytics)
local ShopPageType = if not Analytics then nil else Analytics.Constants.ShopPageType
local ShopPageType_2 = require(InExperienceShop.Analytics.Constants).ShopPageType
local useShopImpressionsDetector = require(InExperienceShop.Hooks.useShopImpressionsDetector)

require(InExperienceShop.Types)

local function shopItemTileFlexItem(a1) -- Line: 54; types: a1: number
    return {
        ShrinkRatio = 1,
        FlexMode = Enum.UIFlexMode.Custom,
        GrowRatio = a1,
        ItemLineAlignment = Enum.ItemLineAlignment.Stretch,
    }
end

local function explicitWidthFlexItem() -- Line: 63
    return {
        GrowRatio = 0,
        ShrinkRatio = 0,
        FlexMode = Enum.UIFlexMode.None,
        ItemLineAlignment = Enum.ItemLineAlignment.Stretch,
    }
end

local function resolveTileWidth(a1, a2, a3) -- Line: 72; types: a2: number
    if a3 ~= nil and not (a3.rowWidth <= 0) then
        if a3.isFeaturedDoubleWidthRobux(a1, a2) and a3.featuredRobuxWidth ~= nil then
            return a3.featuredRobuxWidth
        end

        return a3.shopWidth
    end

    return nil
end

local function resolveRobuxMediaHeightScale(a1) -- Line: 84; upvalues: computeRobuxPackageMediaHeightScale (val)
    if a1 ~= nil and not (a1.shopWidth <= 0) then
        return computeRobuxPackageMediaHeightScale(a1.shopWidth, a1.gap)
    end

    return nil
end

local function tileWrapperProps(a1, a2) -- Line: 92; types: a1: number?, a2: number
    if a1 ~= nil and a1 > 0 then
        return {
            tag = "size-full-0 auto-y",
            Size = UDim2.fromOffset(a1, 0),
            flexItem = {
                GrowRatio = 0,
                ShrinkRatio = 0,
                FlexMode = Enum.UIFlexMode.None,
                ItemLineAlignment = Enum.ItemLineAlignment.Stretch,
            },
        }
    end

    return {
        tag = "size-full-0 auto-y",
        Size = UDim2.fromOffset(0, 0),
        flexItem = {
            ShrinkRatio = 1,
            FlexMode = Enum.UIFlexMode.Custom,
            GrowRatio = a2,
            ItemLineAlignment = Enum.ItemLineAlignment.Stretch,
        },
    }
end

local function shopItemFromRobuxPackage(a1) -- Line: 108
    return {id = a1.id, name = tostring(a1.robuxAmount), thumbnail = a1.robuxImage}
end

local function getTileLoggingProps(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 116
    -- types: a1: number, a3: string, a4: string?, a5: string?, a6: string?, a7: string?
    return {
        categoryId = a3,
        categoryType = a4,
        stableCategoryId = a5,
        categoryGroup = a6,
        categoryName = a7,
        gridPositionRow = if not a2 then nil else a2.gridPositionRow,
        gridPositionColumn = a1,
    }
end

return React.memo(function(a1)
    -- Line: 146
    -- upvalues: useShopImpressionsDetector (val), ShopPageType (val), React (val), Constants (val)
    -- upvalues: FFlagEnableCategoryLoggingInShop (val), tileWrapperProps (val), View (val)
    -- upvalues: RobuxPackageTileContainer (val), computeRobuxPackageMediaHeightScale (val), ShopItemTile (val)
    -- upvalues: ShopPageType_2 (val), SectionTitle (val), ItemGrid (val)
    -- types: a1: table
    local u7 = false

    if a1.robuxPackages ~= nil then
        u7 = #a1.robuxPackages > 0
    end

    local featuredRobuxPackage = a1.featuredRobuxPackage
    local u11 = featuredRobuxPackage ~= nil
    local onItemActivated = a1.onItemActivated
    local v1 = a1.isPageVisible ~= false
    local v2 = useShopImpressionsDetector({
        pageType = if not ShopPageType then "" else ShopPageType.Home,
        isPageActive = v1,
        externalScrollSignal = a1.scrollImpressionsSignal,
    })
    local useMemo = React.useMemo
    local v3 = {
        a1.items,
        a1.robuxPackages,
        a1.featuredRobuxPackage,
        a1.itemsPerRow,
        u7,
        u11,
    }
    local v4 = useMemo(
        function() -- Line: 162; upvalues: u7 (val), a1 (val), Constants (upval)
            local v1, v2

            if u7 then
                local v3, v4
                local robuxPackages = a1.robuxPackages
                v1 = math.floor(a1.itemsPerRow / 2)
                v2 = math.min(#robuxPackages, Constants.ITEMS_PER_SECTION, v1)
                local v5 = table.create(v2)

                for j = 1, v2 do
                    v4 = robuxPackages[j]
                    v3 = {
                        id = v4.id,
                        name = tostring(v4.robuxAmount),
                        thumbnail = v4.robuxImage,
                    }
                    v5[j] = v3
                end

                return v5
            end

            if a1.featuredRobuxPackage == nil then
                return table.move(
                    a1.items,
                    1,
                    math.min(#a1.items, Constants.ITEMS_PER_SECTION, a1.itemsPerRow),
                    1,
                    {}
                )
            end

            local v6 = math.max(a1.itemsPerRow - 2, 0)
            v1 = math.min(#a1.items, Constants.ITEMS_PER_SECTION, v6)
            v2 = table.create(v1 + 1)
            local featuredRobuxPackage = a1.featuredRobuxPackage
            v2[1] = {
                id = featuredRobuxPackage.id,
                name = tostring(featuredRobuxPackage.robuxAmount),
                thumbnail = featuredRobuxPackage.robuxImage,
            }

            for i = 1, v1 do
                v2[i + 1] = a1.items[i]
            end

            return v2
        end,
        v3
    )
    local useMemo_2 = React.useMemo
    local v5 = {a1.robuxPackages, a1.featuredRobuxPackage, u7}
    local u57 = useMemo_2(
        function() -- Line: 203; upvalues: u7 (val), a1 (val)
            if u7 then
                local v1 = {}

                for i, j in a1.robuxPackages do
                    v1[j.id] = j
                end

                return v1
            end

            if a1.featuredRobuxPackage == nil then
                return nil
            end

            local featuredRobuxPackage = a1.featuredRobuxPackage

            return {[featuredRobuxPackage.id] = featuredRobuxPackage}
        end,
        v5
    )

    return React.createElement(
        View,
        {
            tag = "col gap-medium size-full-0 auto-y padding-bottom-xlarge",
            LayoutOrder = a1.LayoutOrder,
        },
        {
            Title = React.createElement(
                SectionTitle,
                {
                    LayoutOrder = 1,
                    title = a1.title,
                    onActivated = if not a1.onCategoryActivated then
                        nil
                    else
                        (React.useCallback(
                            function() -- Line: 324; upvalues: a1 (val)
                                if a1.onCategoryActivated then
                                    a1.onCategoryActivated(a1.sectionId)
                                end
                            end,
                            {a1.sectionId, a1.onCategoryActivated}
                        )),
                }
            ),
            Grid = React.createElement(
                ItemGrid,
                {
                    LayoutOrder = 2,
                    items = v4,
                    itemsPerRow = a1.itemsPerRow,
                    sectionId = a1.sectionId,
                    onItemActivated = onItemActivated,
                    renderTile = React.useCallback(
                        function(a1_2, a2, a3)
                            -- Line: 221
                            -- upvalues: a1 (val), FFlagEnableCategoryLoggingInShop (upval), u57 (val), u7 (val)
                            -- upvalues: u11 (val), tileWrapperProps (upval), React (upval), View (upval)
                            -- upvalues: RobuxPackageTileContainer (upval), onItemActivated (val)
                            -- upvalues: computeRobuxPackageMediaHeightScale (upval), ShopPageType (upval)
                            -- upvalues: ShopItemTile (upval), onItemActivated (val), ShopPageType_2 (upval)
                            -- types: a2: number
                            local v1, v2, v3
                            local sectionId = a1.sectionId
                            local v4 = {
                                categoryId = sectionId,
                                categoryType = if not FFlagEnableCategoryLoggingInShop then nil else a1.categoryType,
                                stableCategoryId = if not FFlagEnableCategoryLoggingInShop then nil else a1.stableCategoryId,
                                categoryGroup = if not FFlagEnableCategoryLoggingInShop then nil else a1.categoryGroup,
                                categoryName = if not FFlagEnableCategoryLoggingInShop then nil else a1.categoryName,
                                gridPositionRow = if not a3 then nil else a3.gridPositionRow,
                                gridPositionColumn = a2,
                            }

                            if (if u57 == nil then nil else u57[a1_2.id]) == nil then
                                local v5 = tileWrapperProps(if a3 == nil then nil else if not (a3.rowWidth <= 0) then if not a3.isFeaturedDoubleWidthRobux(a1_2, a2) then a3.shopWidth else if a3.featuredRobuxWidth == nil then a3.shopWidth else a3.featuredRobuxWidth else nil, 1)
                                local createElement_3 = React.createElement
                                v2 = View
                                local v6 = {
                                    tag = v5.tag,
                                    Size = v5.Size,
                                    flexItem = v5.flexItem,
                                    LayoutOrder = a2,
                                }
                                v3 = {}
                                local createElement_4 = React.createElement
                                local v7 = {
                                    itemId = a1_2.id,
                                    itemType = a1_2.itemType,
                                    name = a1_2.name,
                                    thumbnail = a1_2.thumbnail,
                                    price = a1_2.price,
                                    userBasePriceInRobux = a1_2.userBasePriceInRobux,
                                    universeId = a1_2.universeId,
                                    categoryId = v4.categoryId,
                                    categoryType = v4.categoryType,
                                    stableCategoryId = v4.stableCategoryId,
                                    categoryGroup = v4.categoryGroup,
                                    categoryName = v4.categoryName,
                                    gridPositionRow = v4.gridPositionRow,
                                    gridPositionColumn = v4.gridPositionColumn,
                                    onItemActivated = onItemActivated,
                                    shopPageType = if not ShopPageType_2 then nil else ShopPageType_2.Home,
                                }
                                v3.Tile = createElement_4(ShopItemTile, v7)

                                return createElement_3(v2, v6, v3)
                            end

                            v2 = tileWrapperProps(if a3 == nil then nil else if not (a3.rowWidth <= 0) then if not a3.isFeaturedDoubleWidthRobux(a1_2, a2) then a3.shopWidth else if a3.featuredRobuxWidth == nil then a3.shopWidth else a3.featuredRobuxWidth else nil, if not u7 and (not u11 or not (a2 == 1)) then 1 else 2)
                            local createElement = React.createElement
                            v3 = View
                            local v8 = {
                                tag = v2.tag,
                                Size = v2.Size,
                                flexItem = v2.flexItem,
                                LayoutOrder = a2,
                            }
                            local v9 = {}
                            local createElement_2 = React.createElement
                            local v10 = {
                                pkg = v1,
                                paymentSessionId = a1.paymentSessionId,
                                bonusJwt = a1.bonusJwt,
                                onBonusItemActivated = onItemActivated,
                            }
                            v10.mediaHeightScale = if a3 == nil then
                                nil
                            else
                                if not (a3.shopWidth <= 0) then
                                    computeRobuxPackageMediaHeightScale(a3.shopWidth, a3.gap)
                                else
                                    nil
                            v10.categoryId = v4.categoryId
                            v10.categoryType = a1.categoryType
                            v10.stableCategoryId = v4.stableCategoryId
                            v10.categoryGroup = v4.categoryGroup
                            v10.categoryName = v4.categoryName
                            v10.gridPositionRow = v4.gridPositionRow
                            v10.gridPositionColumn = v4.gridPositionColumn
                            v10.shopPageType = if not ShopPageType then nil else ShopPageType.Home
                            v9.Tile = createElement_2(RobuxPackageTileContainer, v10)

                            return createElement(v3, v8, v9)
                        end,
                        {
                            u57,
                            onItemActivated,
                            onItemActivated,
                            u7,
                            u11,
                            a1.paymentSessionId,
                            a1.bonusJwt,
                            a1.sectionId,
                            a1.categoryType,
                            a1.stableCategoryId,
                            a1.categoryGroup,
                            a1.categoryName,
                        }
                    ),
                    isFeaturedDoubleWidthRobux = React.useMemo(
                        function() -- Line: 307; upvalues: u7 (val), u11 (val), featuredRobuxPackage (val)
                            if u7 then
                                return function(a1, a2) -- Line: 309; types: a2: number
                                    return true
                                end
                            end

                            if not u11 then
                                return nil
                            end

                            local id = featuredRobuxPackage.id

                            return function(a1, a2) -- Line: 319; upvalues: id (val); types: a2: number
                                local v1 = false

                                if a2 == 1 then
                                    v1 = a1.id == id
                                end

                                return v1
                            end
                        end,
                        {u7, u11, featuredRobuxPackage}
                    ),
                    gridRef = v2.gridRef,
                    onGridLayoutChange = v2.onLayoutChange,
                }
            ),
            ImpressionsDetector = v2.impressionsDetector,
        }
    )
end)