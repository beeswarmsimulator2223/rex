-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CollectionViews.CollectionViews.CollectionLayoutCalculators
-- Decompile time: 10.07 ms

local CollectionViews = script:FindFirstAncestor("CollectionViews")
local Parent = CollectionViews.Parent

require(Parent.Style)
require(Parent.Foundation)

local Responsive = require(Parent.Responsive)
local hasExtraPlatformInset = Responsive.HardwareSafeAreaInsets.hasExtraPlatformInset
local ArgCheck = require(Parent.ArgCheck)
local calculateNumColumns = require(CollectionViews.calculateNumColumns)
local CollectionItemSize = require(CollectionViews.CollectionViewTypes).CollectionItemSize
local u32 = game:DefineFastInt("XSmallCollectionItemMinItemCount", 3)
local u38 = game:DefineFastInt("XSmallCollectionItemMaxItemCount", 20)
local u44 = game:DefineFastInt("XSmallCollectionItemMinItemWidth", 100)
local u50 = game:DefineFastInt("XSmallCollectionItemVerticalGap", 16)
local v1 = game:DefineFastInt("XSmallCollectionItemFractionalPercent", 15)
local u62 = game:DefineFastInt("SmallCollectionItemMinItemCount", 3)
local u68 = game:DefineFastInt("SmallCollectionItemMaxItemCount", 12)
local u74 = game:DefineFastInt("SmallCollectionItemMinItemWidth", 150)
local u80 = game:DefineFastInt("SmallCollectionItemVerticalGap", 16)
local v2 = game:DefineFastInt("SmallCollectionItemFractionalPercent", 15)
local u92 = game:DefineFastInt("MediumCollectionItemMinItemCount", 2)
local u98 = game:DefineFastInt("MediumCollectionItemMaxItemCount", 6)
local u104 = game:DefineFastInt("MediumCollectionItemMinItemWidth", 233)
local u110 = game:DefineFastInt("MediumCollectionItemVerticalGap", 16)
local v3 = game:DefineFastInt("MediumCollectionItemFractionalPercent", 15)
local u122 = game:DefineFastInt("LargeCollectionItemMinItemCount", 1)
local u128 = game:DefineFastInt("LargeCollectionItemMaxItemCount", 4)
local u134 = game:DefineFastInt("LargeCollectionItemMinItemWidth", 300)
local u140 = game:DefineFastInt("LargeCollectionItemVerticalGap", 16)
local v4 = game:DefineFastInt("LargeCollectionItemFractionalPercent", 30)
local u152 = game:DefineFastInt("XLargeCollectionItemMinItemCount", 1)
local u158 = game:DefineFastInt("XLargeCollectionItemMaxItemCount", 1)
local u164 = game:DefineFastInt("XLargeCollectionItemMinItemWidth", 300)
local u170 = game:DefineFastInt("XLargeCollectionItemVerticalGap", 16)
local u177 = (game:DefineFastInt("XLargeCollectionItemFractionalPercent", 10)) / 100
local u178 = v4 / 100
local u179 = v3 / 100
local u180 = v2 / 100
local u181 = v1 / 100
local FFlagLuaAppLayoutParamsInContext = require(Parent.SharedFlags).FFlagLuaAppLayoutParamsInContext

local function scaleSizeForPlatform(a1, a2)
    -- Line: 58
    -- upvalues: FFlagLuaAppLayoutParamsInContext (val)
    -- types: a1: number
    local Scale = if not FFlagLuaAppLayoutParamsInContext then
        a2.Stroke.Standard
    else
        a2.Config.UI.Scale
    return a1 * Scale
end

local function getLegacySideMargin(a1, a2)
    -- Line: 67
    -- upvalues: FFlagLuaAppLayoutParamsInContext (val)
    -- types: a1: number
    local Scale = if not FFlagLuaAppLayoutParamsInContext then
        a2.Stroke.Standard
    else
        a2.Config.UI.Scale

    if a1 < 1024 * Scale then
        if FFlagLuaAppLayoutParamsInContext then
            return a2.Padding.Medium
        end

        return a2.Size.Size_300
    end

    local Scale_2 = if not FFlagLuaAppLayoutParamsInContext then
        a2.Stroke.Standard
    else
        a2.Config.UI.Scale

    if a1 < 1280 * Scale_2 then
        local Scale_3 = if not FFlagLuaAppLayoutParamsInContext then
            a2.Stroke.Standard
        else
            a2.Config.UI.Scale
        return 18 * Scale_3
    end

    local Scale_4 = if not FFlagLuaAppLayoutParamsInContext then
        a2.Stroke.Standard
    else
        a2.Config.UI.Scale

    if a1 < 1440 * Scale_4 then
        if FFlagLuaAppLayoutParamsInContext then
            return a2.Margin.Medium
        end

        return a2.Size.Size_600
    end

    local Scale_5 = if not FFlagLuaAppLayoutParamsInContext then
        a2.Stroke.Standard
    else
        a2.Config.UI.Scale

    if a1 < 1920 * Scale_5 then
        local Scale_6 = if not FFlagLuaAppLayoutParamsInContext then
            a2.Stroke.Standard
        else
            a2.Config.UI.Scale
        return 34 * Scale_6
    end

    local Scale_7 = if not FFlagLuaAppLayoutParamsInContext then
        a2.Stroke.Standard
    else
        a2.Config.UI.Scale

    if a1 < 2260 * Scale_7 then
        local Scale_8 = if not FFlagLuaAppLayoutParamsInContext then
            a2.Stroke.Standard
        else
            a2.Config.UI.Scale
        return 38 * Scale_8
    end

    if FFlagLuaAppLayoutParamsInContext then
        return a2.Margin.Large
    end

    return a2.Size.Size_1200
end

local function getLegacyColumnGap(a1, a2)
    -- Line: 92
    -- upvalues: FFlagLuaAppLayoutParamsInContext (val)
    -- types: a1: number
    if a1 < 1024 then
        if FFlagLuaAppLayoutParamsInContext then
            return a2.Gap.Medium
        end

        return a2.Size.Size_300
    end

    if a1 < 1280 then
        return 18
    end

    if FFlagLuaAppLayoutParamsInContext then
        return a2.Gap.XXLarge
    end

    return a2.Size.Size_600
end

return {
    calculateNumColumns = function(a1, a2, a3, a4, a5)
        -- Line: 134
        -- upvalues: CollectionItemSize (val), u164 (val), FFlagLuaAppLayoutParamsInContext (val), u152 (val)
        -- upvalues: u158 (val), u134 (val), u122 (val), u128 (val), u104 (val), u92 (val), u98 (val), ArgCheck (val)
        -- upvalues: u74 (val), u62 (val), u68 (val), u44 (val), u32 (val), u38 (val), calculateNumColumns (val)
        -- types: a1: number, a2: number, a3: number
        local v1, v2, v3

        if a4 == CollectionItemSize.XLarge then
            local Scale = if not FFlagLuaAppLayoutParamsInContext then
                a5.Stroke.Standard
            else
                a5.Config.UI.Scale
            v1 = u164 * Scale
            v2 = u152
            v3 = u158
        elseif a4 == CollectionItemSize.Large then
            local Scale_2 = if not FFlagLuaAppLayoutParamsInContext then
                a5.Stroke.Standard
            else
                a5.Config.UI.Scale
            v1 = u134 * Scale_2
            v2 = u122
            v3 = u128
        elseif a4 == CollectionItemSize.Medium then
            local Scale_3 = if not FFlagLuaAppLayoutParamsInContext then
                a5.Stroke.Standard
            else
                a5.Config.UI.Scale
            v1 = u104 * Scale_3
            v2 = u92
            v3 = u98
        elseif a4 ~= CollectionItemSize.Small then
            ArgCheck.assert(a4 == CollectionItemSize.XSmall)

            local Scale_5 = if not FFlagLuaAppLayoutParamsInContext then
                a5.Stroke.Standard
            else
                a5.Config.UI.Scale
            v1 = u44 * Scale_5
            v2 = u32
            v3 = u38
        else
            ArgCheck.assert(a4 == CollectionItemSize.Small)

            local Scale_4 = if not FFlagLuaAppLayoutParamsInContext then
                a5.Stroke.Standard
            else
                a5.Config.UI.Scale
            v1 = u74 * Scale_4
            v2 = u62
            v3 = u68
        end

        return calculateNumColumns(v1, a3, v2, v3, a1 - a2 * 2)
    end,
    calculateSideMargin = function(a1, a2, a3)
        -- Line: 108
        -- upvalues: hasExtraPlatformInset (val), FFlagLuaAppLayoutParamsInContext (val), getLegacySideMargin (val)
        -- types: a1: number, a3: number
        if not hasExtraPlatformInset() then
            return (getLegacySideMargin(a3, a2))
        end

        if FFlagLuaAppLayoutParamsInContext then
            return a2.Size.Size_1600
        end

        return a2.Size.Size_1600
    end,
    calculateColumnGap = function(a1, a2, a3)
        -- Line: 125
        -- upvalues: FFlagLuaAppLayoutParamsInContext (val)
        -- types: a1: number, a3: number
        if a3 < 1024 then
            if FFlagLuaAppLayoutParamsInContext then
                return a2.Gap.Medium
            end

            return a2.Size.Size_300
        end

        if a3 < 1280 then
            return 18
        end

        if FFlagLuaAppLayoutParamsInContext then
            return a2.Gap.XXLarge
        end

        return a2.Size.Size_600
    end,
    calculateVerticalPadding = function(a1, a2)
        -- Line: 173
        -- upvalues: CollectionItemSize (val), u170 (val), FFlagLuaAppLayoutParamsInContext (val), u140 (val)
        -- upvalues: u110 (val), u80 (val), u50 (val)
        if a2 == CollectionItemSize.XLarge then
            local Scale = if not FFlagLuaAppLayoutParamsInContext then
                a1.Stroke.Standard
            else
                a1.Config.UI.Scale
            return u170 * Scale
        end

        if a2 == CollectionItemSize.Large then
            local Scale_2 = if not FFlagLuaAppLayoutParamsInContext then
                a1.Stroke.Standard
            else
                a1.Config.UI.Scale
            return u140 * Scale_2
        end

        if a2 == CollectionItemSize.Medium then
            local Scale_3 = if not FFlagLuaAppLayoutParamsInContext then
                a1.Stroke.Standard
            else
                a1.Config.UI.Scale
            return u110 * Scale_3
        end

        if a2 == CollectionItemSize.Small then
            local Scale_4 = if not FFlagLuaAppLayoutParamsInContext then
                a1.Stroke.Standard
            else
                a1.Config.UI.Scale
            return u80 * Scale_4
        end

        local Scale_5 = if not FFlagLuaAppLayoutParamsInContext then
            a1.Stroke.Standard
        else
            a1.Config.UI.Scale

        return u50 * Scale_5
    end,
    calculateFractionalItemAmount = function(a1, a2)
        -- Line: 201
        -- upvalues: CollectionItemSize (val), Responsive (val), u177 (val), u178 (val), u179 (val), u180 (val)
        -- upvalues: u181 (val)
        -- types: a2: string
        if a1 == CollectionItemSize.XLarge then
            if a2 == Responsive.Input.Directional then
                return 0
            end

            return u177
        end

        if a1 == CollectionItemSize.Large then
            if a2 == Responsive.Input.Directional then
                return 0
            end

            return u178
        end

        if a1 == CollectionItemSize.Medium then
            if a2 == Responsive.Input.Directional then
                return 0
            end

            return u179
        end

        if a1 == CollectionItemSize.Small then
            if a2 == Responsive.Input.Directional then
                return 0
            end

            return u180
        end

        if a2 == Responsive.Input.Directional then
            return 0
        end

        return u181
    end,
    calculateMaxTilesToShow = function(a1) -- Line: 192; upvalues: Responsive (val); types: a1: string
        if a1 == Responsive.Input.Directional then
            return 20
        end

        return nil
    end,
    calculateLoadMoreThreshold = function(a1) -- Line: 215; types: a1: number
        return (math.max(1000, a1))
    end,
}