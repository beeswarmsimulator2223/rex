-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Components.AXTooltip.AXTooltipContainer
-- Decompile time: 1.18 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
local React = require(Parent.React)
local AXTooltip = require(Parent.AvatarExperienceUIKit).AXTooltipComponents.AXTooltip
local useAXTooltipViewModel = require(script.Parent.useAXTooltipViewModel)

return function(a1) -- Line: 12; upvalues: useAXTooltipViewModel (val), React (val), AXTooltip (val)
    return React.createElement(AXTooltip, (useAXTooltipViewModel(a1)))
end