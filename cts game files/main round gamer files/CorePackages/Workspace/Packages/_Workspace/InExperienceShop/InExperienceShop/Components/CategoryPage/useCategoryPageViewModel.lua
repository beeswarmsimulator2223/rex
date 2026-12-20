-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.CategoryPage.useCategoryPageViewModel
-- Decompile time: 22.28 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local React = require(Parent.React)
local View = (require(Parent.Foundation)).View
local ShopItemTile = require(InExperienceShop.Components.ShopItemTile)
local RobuxPackageTileContainer = require(InExperienceShop.Components.RobuxPackageTileContainer)

require(InExperienceShop.Components.ItemRow)

local computeRobuxPackageMediaHeightScale = require(InExperienceShop.Components.computeShopRowTileWidths).computeRobuxPackageMediaHeightScale
local FFlagEnableCategoryLoggingInShop = require(InExperienceShop.Flags.FFlagEnableCategoryLoggingInShop)
local FFlagEnableShopRobuxBuyTelemetry = require(InExperienceShop.Flags.FFlagEnableShopRobuxBuyTelemetry)
local FFlagShopRobuxTermsDisclosure = require(InExperienceShop.Flags.FFlagShopRobuxTermsDisclosure)
local Constants = require(InExperienceShop.Analytics.Constants)

require(InExperienceShop.Types)

local findSection = require(InExperienceShop.Utils.findSection)
local ShopPageType = Constants.ShopPageType
local ShopPageType_2 = Constants.ShopPageType

require(script.Parent.CategoryPageView)

local u60 = {}

local function shopItemTileFlexItem(a1) -- Line: 50; types: a1: number
    return {
        ShrinkRatio = 1,
        FlexMode = Enum.UIFlexMode.Custom,
        GrowRatio = a1,
        ItemLineAlignment = Enum.ItemLineAlignment.Stretch,
    }
end

local function explicitWidthFlexItem() -- Line: 59
    return {
        GrowRatio = 0,
        ShrinkRatio = 0,
        FlexMode = Enum.UIFlexMode.None,
        ItemLineAlignment = Enum.ItemLineAlignment.Stretch,
    }
end

local function resolveTileWidth(a1, a2, a3) -- Line: 68; types: a2: number
    if a3 ~= nil and not (a3.rowWidth <= 0) then
        if a3.isFeaturedDoubleWidthRobux(a1, a2) and a3.featuredRobuxWidth ~= nil then
            return a3.featuredRobuxWidth
        end

        return a3.shopWidth
    end

    return nil
end

local function resolveRobuxMediaHeightScale(a1) -- Line: 80; upvalues: computeRobuxPackageMediaHeightScale (val)
    if a1 ~= nil and not (a1.shopWidth <= 0) then
        return computeRobuxPackageMediaHeightScale(a1.shopWidth, a1.gap)
    end

    return nil
end

local function tileWrapperProps(a1, a2) -- Line: 88; types: a1: number?, a2: number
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

local function shopItemFromRobuxPackage(a1) -- Line: 104
    return {id = a1.id, name = tostring(a1.robuxAmount), thumbnail = a1.robuxImage}
end

local function getTileLoggingProps(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 112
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

return function(a1)
    -- Line: 142
    -- upvalues: React (val), findSection (val), u60 (val), FFlagEnableCategoryLoggingInShop (val)
    -- upvalues: FFlagEnableShopRobuxBuyTelemetry (val), tileWrapperProps (val), View (val)
    -- upvalues: RobuxPackageTileContainer (val), computeRobuxPackageMediaHeightScale (val), ShopPageType_2 (val)
    -- upvalues: ShopItemTile (val), ShopPageType (val), FFlagShopRobuxTermsDisclosure (val)
    -- types: a1: table
    local useMemo = React.useMemo
    local v1 = {a1.sections, a1.sectionId}
    local v2 = useMemo(
        function() -- Line: 143; upvalues: findSection (upval), a1 (val)
            return findSection(a1.sections, a1.sectionId)
        end,
        v1
    )
    local items = if v2 == nil then u60 else v2.items
    local categoryType = if not FFlagEnableCategoryLoggingInShop then
        nil
    else
        if v2 == nil then nil else v2.categoryType
    local stableCategoryId = if not FFlagEnableCategoryLoggingInShop then
        nil
    else
        if v2 == nil then nil else v2.stableCategoryId
    local categoryGroup = if not FFlagEnableCategoryLoggingInShop then
        nil
    else
        if v2 == nil then nil else v2.categoryGroup
    local name = if not FFlagEnableCategoryLoggingInShop then
        nil
    else
        if v2 == nil then nil else v2.name
    local robuxPackages = if v2 == nil then nil else v2.robuxPackages
    local featuredRobuxPackage = if v2 == nil then nil else v2.featuredRobuxPackage
    local paymentSessionId = if v2 == nil then nil else v2.paymentSessionId
    local bonusJwt = if v2 == nil then nil else v2.bonusJwt
    local categoryType_2 = if not FFlagEnableShopRobuxBuyTelemetry then
        nil
    else
        if v2 == nil then nil else v2.categoryType
    local u56 = false

    if robuxPackages ~= nil then
        u56 = #robuxPackages > 0
    end

    local u64 = featuredRobuxPackage ~= nil
    local onItemActivated = a1.onItemActivated
    local v3 = {items, robuxPackages, featuredRobuxPackage, u56}
    local v4 = React.useMemo(
        function() -- Line: 172; upvalues: u56 (val), robuxPackages (val), featuredRobuxPackage (val), items (val)
            local v1, v2

            if u56 then
                local v3, v4
                v1 = robuxPackages
                v2 = table.create(#v1)
                local v5 = #v1

                for j = 1, v5 do
                    v4 = v1[j]
                    v3 = {
                        id = v4.id,
                        name = tostring(v4.robuxAmount),
                        thumbnail = v4.robuxImage,
                    }
                    v2[j] = v3
                end

                return v2
            end

            if featuredRobuxPackage == nil then
                return items
            end

            v1 = table.create(#items + 1)
            v1[1] = {
                id = featuredRobuxPackage.id,
                name = tostring(featuredRobuxPackage.robuxAmount),
                thumbnail = featuredRobuxPackage.robuxImage,
            }
            v2 = #items

            for i = 1, v2 do
                v1[i + 1] = items[i]
            end

            return v1
        end,
        v3
    )
    local v5 = {robuxPackages, featuredRobuxPackage, u56}
    local u121 = React.useMemo(
        function() -- Line: 194; upvalues: u56 (val), robuxPackages (val), featuredRobuxPackage (val)
            if not u56 then
                if featuredRobuxPackage ~= nil then
                    return {[featuredRobuxPackage.id] = featuredRobuxPackage}
                end

                return nil
            end

            local v1 = {}

            for i, j in robuxPackages do
                v1[j.id] = j
            end

            return v1
        end,
        v5
    )
    local useCallback = React.useCallback
    local v6 = {
        u121,
        onItemActivated,
        onItemActivated,
        u56,
        u64,
        paymentSessionId,
        bonusJwt,
        categoryType_2,
        a1.sectionId,
        categoryType,
        stableCategoryId,
        categoryGroup,
        name,
    }
    local v7 = {u56, u64, featuredRobuxPackage}

    return {
        items = v4,
        itemsPerRow = a1.itemsPerRow,
        sectionId = a1.sectionId,
        onItemActivated = onItemActivated,
        renderTile = useCallback(
            function(a1_2, a2, a3)
                -- Line: 212
                -- upvalues: a1 (val), categoryType (val), stableCategoryId (val), categoryGroup (val), name (val)
                -- upvalues: u121 (val), u56 (val), u64 (val), tileWrapperProps (upval), React (upval), View (upval)
                -- upvalues: RobuxPackageTileContainer (upval), paymentSessionId (val), bonusJwt (val)
                -- upvalues: onItemActivated (val), computeRobuxPackageMediaHeightScale (upval), categoryType_2 (val)
                -- upvalues: ShopPageType_2 (upval), ShopItemTile (upval), onItemActivated (val), ShopPageType (upval)
                -- types: a2: number
                local v1, v2, v3
                local sectionId = a1.sectionId
                local v4 = {
                    categoryId = sectionId,
                    categoryType = categoryType,
                    stableCategoryId = stableCategoryId,
                    categoryGroup = categoryGroup,
                    categoryName = name,
                    gridPositionRow = if not a3 then nil else a3.gridPositionRow,
                    gridPositionColumn = a2,
                }

                if (if u121 == nil then nil else u121[a1_2.id]) == nil then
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
                        shopPageType = if not ShopPageType then nil else ShopPageType.Category,
                    }
                    v3.Tile = createElement_4(ShopItemTile, v7)

                    return createElement_3(v2, v6, v3)
                end

                v2 = tileWrapperProps(if a3 == nil then nil else if not (a3.rowWidth <= 0) then if not a3.isFeaturedDoubleWidthRobux(a1_2, a2) then a3.shopWidth else if a3.featuredRobuxWidth == nil then a3.shopWidth else a3.featuredRobuxWidth else nil, if not u56 and (not u64 or not (a2 == 1)) then 1 else 2)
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
                    paymentSessionId = paymentSessionId,
                    bonusJwt = bonusJwt,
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
                v10.categoryType = if categoryType_2 == nil then v4.categoryType else categoryType_2
                v10.stableCategoryId = v4.stableCategoryId
                v10.categoryGroup = v4.categoryGroup
                v10.categoryName = v4.categoryName
                v10.gridPositionRow = v4.gridPositionRow
                v10.gridPositionColumn = v4.gridPositionColumn
                v10.shopPageType = if not ShopPageType_2 then nil else ShopPageType_2.Category
                v9.Tile = createElement_2(RobuxPackageTileContainer, v10)

                return createElement(v3, v8, v9)
            end,
            v6
        ),
        isFeaturedDoubleWidthRobux = React.useMemo(
            function() -- Line: 299; upvalues: u56 (val), u64 (val), featuredRobuxPackage (val)
                if u56 then
                    return function(a1, a2) -- Line: 301; types: a2: number
                        return true
                    end
                end

                if not u64 then
                    return nil
                end

                local id = featuredRobuxPackage.id

                return function(a1, a2) -- Line: 311; upvalues: id (val); types: a2: number
                    local v1 = false

                    if a2 == 1 then
                        v1 = a1.id == id
                    end

                    return v1
                end
            end,
            v7
        ),
        showRobuxTermsDisclosure = FFlagShopRobuxTermsDisclosure and u56,
        LayoutOrder = a1.LayoutOrder,
    }
end