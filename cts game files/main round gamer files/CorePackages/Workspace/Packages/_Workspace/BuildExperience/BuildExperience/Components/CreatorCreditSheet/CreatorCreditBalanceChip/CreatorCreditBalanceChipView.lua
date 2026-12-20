-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.CreatorCreditSheet.CreatorCreditBalanceChip.CreatorCreditBalanceChipView
-- Decompile time: 1.13 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Chip = Foundation.Chip
local ChipSize = Foundation.Enums.ChipSize
local ChipVariant = Foundation.Enums.ChipVariant
local IconName = Foundation.Enums.IconName

return function(a1)
    -- Line: 18
    -- upvalues: React (val), Chip (val), IconName (val), ChipVariant (val), ChipSize (val)
    -- types: a1: table
    if a1.balanceText == nil then
        return nil
    end

    return React.createElement(
        Chip,
        {
            testId = "creator-credit-balance-chip",
            text = a1.balanceText,
            leading = IconName.Robux,
            variant = ChipVariant.Standard,
            size = ChipSize.Medium,
            onActivated = a1.onActivated,
        }
    )
end