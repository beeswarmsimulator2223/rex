-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceControlBar.AvatarExperienceControlBar.BaseControlBarContainer
-- Decompile time: 1.18 ms

local AvatarExperienceControlBar = script:FindFirstAncestor("AvatarExperienceControlBar")
local Parent = AvatarExperienceControlBar.Parent
local React = require(Parent.React)
local useBaseControlBarProps = require(AvatarExperienceControlBar.useBaseControlBarProps)
local BaseControlBar = require(AvatarExperienceControlBar.BaseControlBar)

return React.memo(function(a1) -- Line: 9; upvalues: useBaseControlBarProps (val), React (val), BaseControlBar (val)
    return React.createElement(BaseControlBar, (useBaseControlBarProps(a1)))
end)