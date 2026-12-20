-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Components.BackgroundHighlight.useBackgroundHighlightProps
-- Decompile time: 1.00 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceCommon")).Parent
local Foundation = require(Parent.Foundation)

require(script.Parent.BackgroundHighlight)

local useTokens = Foundation.Hooks.useTokens

return function(a1) -- Line: 16; upvalues: useTokens (val); types: a1: table
    local Surface_100 = (useTokens()).Color.Surface.Surface_100
    return {ZIndex = a1.ZIndex or 0, highlightColor = Surface_100}
end