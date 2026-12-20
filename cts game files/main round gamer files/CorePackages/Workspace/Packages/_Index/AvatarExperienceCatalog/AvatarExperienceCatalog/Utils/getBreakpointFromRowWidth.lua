-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Utils.getBreakpointFromRowWidth
-- Decompile time: 0.80 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local WidgetListBreakPointEnum = require(AvatarExperienceCatalog.Components.ResultsList.WidgetListBreakPointEnum)
local WidgetListBreakPointThresholds = require(AvatarExperienceCatalog.Components.ResultsList.WidgetListBreakPointThresholds)

return function(a1, a2)
    -- Line: 14
    -- upvalues: WidgetListBreakPointEnum (val), WidgetListBreakPointThresholds (val)
    -- types: a1: number?, a2: number?
    local v1 = a2 or 1

    if not a1 then
        return WidgetListBreakPointEnum.Default
    end

    if a1 <= WidgetListBreakPointThresholds.XSmall * v1 then
        return WidgetListBreakPointEnum.XSmall
    end

    if a1 <= WidgetListBreakPointThresholds.Small * v1 then
        return WidgetListBreakPointEnum.Small
    end

    if a1 <= WidgetListBreakPointThresholds.Medium * v1 then
        return WidgetListBreakPointEnum.Medium
    end

    if a1 <= WidgetListBreakPointThresholds.Large * v1 then
        return WidgetListBreakPointEnum.Large
    end

    if a1 <= WidgetListBreakPointThresholds.XLarge * v1 then
        return WidgetListBreakPointEnum.XLarge
    end

    return WidgetListBreakPointEnum.X2Large
end