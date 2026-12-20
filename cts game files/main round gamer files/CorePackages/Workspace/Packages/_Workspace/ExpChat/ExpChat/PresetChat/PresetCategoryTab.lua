-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.PresetChat.PresetCategoryTab
-- Decompile time: 0.63 ms

local Parent = script:FindFirstAncestor("ExpChat").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)

return React.memo(function(a1) -- Line: 13; upvalues: React (val), Foundation (val); types: a1: table
    return React.createElement(
        Foundation.Chip,
        {
            LayoutOrder = a1.layoutOrder or 0,
            text = a1.name,
            isChecked = a1.isSelected,
            onActivated = a1.onActivated,
            size = Foundation.Enums.ChipSize.Small,
        }
    )
end)