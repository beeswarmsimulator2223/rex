-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.DescriptionWithChips.DescriptionLinkChipView
-- Decompile time: 0.58 ms

local Parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Chip = Foundation.Chip
local ChipSize = Foundation.Enums.ChipSize

return React.forwardRef(function(a1, a2)
    -- Line: 23
    -- upvalues: React (val), Chip (val), ChipSize (val)
    -- types: a1: table
    return React.createElement(
        Chip,
        {
            text = a1.text,
            leading = a1.icon,
            size = ChipSize.Small,
            onActivated = a1.onActivated,
            isDisabled = a1.isInvalid,
            LayoutOrder = a1.LayoutOrder,
            testId = if not a1.isInvalid then
                "--item-description-link-chip"
            else
                "--item-description-link-chip-invalid",
            ref = if not a1.isInvalid then a2 else nil,
        }
    )
end)