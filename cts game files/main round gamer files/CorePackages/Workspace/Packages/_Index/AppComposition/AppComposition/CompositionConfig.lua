-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppComposition.AppComposition.CompositionConfig
-- Decompile time: 2.49 ms

local AppComposition = script:FindFirstAncestor("AppComposition")
local Parent = AppComposition.Parent
local Breakpoint = require(Parent.Foundation).Enums.Breakpoint

require(AppComposition.AppCompositionTypes)

local AppCompositionEnums = require(AppComposition.AppCompositionEnums)
local FFlagEnableSplitPane = require(Parent.SharedFlags).FFlagEnableSplitPane
local RegionName = AppCompositionEnums.RegionName

local function getBaseConfig(a1, a2) -- Line: 34; upvalues: Breakpoint (val)
    if a1 == Breakpoint.XSmall then
        local Size_300 = a2.Size.Size_300
        return {
            columns = 3,
            margin = Size_300,
            gutter = a2.Gutter.Small,
            carouselPeek = 2 * Size_300,
        }
    end

    if a1 == Breakpoint.Small then
        local Small_2 = a2.Margin.Small
        return {
            columns = 6,
            margin = Small_2,
            gutter = a2.Gutter.Medium,
            carouselPeek = 2 * Small_2,
        }
    end

    if a1 == Breakpoint.Medium or a1 == Breakpoint.Large then
        return {
            columns = 12,
            carouselPeek = 0,
            margin = a2.Size.Size_800,
            gutter = a2.Gutter.Large,
        }
    end

    if a1 == Breakpoint.XLarge then
        return {
            columns = 12,
            carouselPeek = 0,
            margin = a2.Size.Size_1600,
            gutter = a2.Gutter.XLarge,
        }
    end

    return {
        columns = 12,
        carouselPeek = 0,
        margin = a2.Size.Size_1600,
        gutter = a2.Gutter.XLarge,
    }
end

return {
    getBaseConfig = getBaseConfig,
    resolveLayout = if not FFlagEnableSplitPane then
        nil
    else
        function(a1, a2) -- Line: 89; upvalues: getBaseConfig (val)
            return (getBaseConfig(a1, a2))
        end,
    getRegionOverrides = if not FFlagEnableSplitPane then
        nil
    else
        function(a1) -- Line: 24; upvalues: RegionName (val)
            if a1 == RegionName.SupportRegion then
                return {widthScale = 0.33, minWidth = 355}
            end

            return nil
        end,
    getRegionLayout = if not FFlagEnableSplitPane then
        nil
    else
        function(a1, a2, a3) -- Line: 93; upvalues: getBaseConfig (val), RegionName (val)
            local v1 = getBaseConfig(a2, a3)
            local v2 = if a1 ~= RegionName.SupportRegion then nil else {widthScale = 0.33, minWidth = 355}

            if v2 then
                v1.width = v2.width
                v1.widthScale = v2.widthScale
                v1.minWidth = v2.minWidth
                v1.maxWidth = v2.maxWidth
            end

            return v1
        end,
}