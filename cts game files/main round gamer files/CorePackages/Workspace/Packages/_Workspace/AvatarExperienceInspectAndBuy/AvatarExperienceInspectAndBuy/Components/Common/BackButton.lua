-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Components.Common.BackButton
-- Decompile time: 1.41 ms

local Parent = script:FindFirstAncestor("AvatarExperienceInspectAndBuy").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens

return function(a1) -- Line: 19; upvalues: useTokens (val), React (val), Foundation (val); types: a1: table
    local v1 = useTokens()
    local createElement = React.createElement
    local IconButton = Foundation.IconButton
    local v2 = {icon = "chevron-large-left", LayoutOrder = 1}
    local Size = a1.Size or UDim2.new(0, v1.Size.Size_1000, 1, 0)
    v2.Size = Size
    v2.Position = a1.Position
    local onBackButtonClick = a1.onBackButtonClick
        or function() -- Line: 28
        end
    v2.onActivated = onBackButtonClick

    return createElement(IconButton, v2)
end