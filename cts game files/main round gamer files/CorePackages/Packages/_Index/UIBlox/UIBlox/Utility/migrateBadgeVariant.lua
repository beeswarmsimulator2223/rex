-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Utility.migrateBadgeVariant
-- Decompile time: 0.98 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local Foundation = require(Parent_2.Foundation)
local Flags = Foundation.Utility.Flags
local StatusIndicatorVariant = Foundation.Enums.StatusIndicatorVariant
local BadgeVariant = require(Parent.App.Indicator.Enum.BadgeVariant)

return function(a1) -- Line: 9; upvalues: Flags (val), BadgeVariant (val), StatusIndicatorVariant (val)
    if not Flags.FoundationStatusIndicatorVariantExperiment then
        return StatusIndicatorVariant.Emphasis
    end

    if a1 == BadgeVariant.Alert then
        return StatusIndicatorVariant.Alert
    end

    return StatusIndicatorVariant.Contrast_Experiment
end