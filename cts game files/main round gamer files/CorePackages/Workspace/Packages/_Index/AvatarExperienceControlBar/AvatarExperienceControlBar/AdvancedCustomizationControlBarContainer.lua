-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceControlBar.AvatarExperienceControlBar.AdvancedCustomizationControlBarContainer
-- Decompile time: 0.62 ms

local AvatarExperienceControlBar = script:FindFirstAncestor("AvatarExperienceControlBar")
local Parent = AvatarExperienceControlBar.Parent
local React = require(Parent.React)
local useAdvancedCustomizationControlBarProps = require(AvatarExperienceControlBar.useAdvancedCustomizationControlBarProps)
local BaseControlBarContainer = require(AvatarExperienceControlBar.BaseControlBarContainer)

return React.memo(function(a1)
    -- Line: 9
    -- upvalues: useAdvancedCustomizationControlBarProps (val), React (val), BaseControlBarContainer (val)
    return React.createElement(
        BaseControlBarContainer,
        {
            config = (useAdvancedCustomizationControlBarProps(a1)).config,
            onActiveMenuItemChanged = a1.onActiveMenuItemChanged,
            LayoutOrder = a1.LayoutOrder,
        }
    )
end)