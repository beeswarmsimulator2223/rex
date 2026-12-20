-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceControlBar.AvatarExperienceControlBar.CustomizeControlBarContainer
-- Decompile time: 0.52 ms

local AvatarExperienceControlBar = script:FindFirstAncestor("AvatarExperienceControlBar")
local Parent = AvatarExperienceControlBar.Parent
local React = require(Parent.React)
local useCustomizeControlBarProps = require(AvatarExperienceControlBar.useCustomizeControlBarProps)
local BaseControlBarContainer = require(AvatarExperienceControlBar.BaseControlBarContainer)

return React.memo(function(a1)
    -- Line: 9
    -- upvalues: useCustomizeControlBarProps (val), React (val), BaseControlBarContainer (val)
    return React.createElement(
        BaseControlBarContainer,
        {
            config = (useCustomizeControlBarProps(a1)).config,
            onActiveMenuItemChanged = a1.onActiveMenuItemChanged,
            LayoutOrder = a1.LayoutOrder,
        }
    )
end)