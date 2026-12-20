-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ShareLinkComponents.GameCardComponents.getGameCardThumbnailCornerRadii
-- Decompile time: 1.14 ms

local AppChat = script:FindFirstAncestor("AppChat")
local RoundedVariant = require(AppChat.Enums.RoundedVariant)
local getCornerRadii = require(script.Parent.Parent.getCornerRadii)
local u15 = {[RoundedVariant.Top] = {topLeft = true, topRight = true}}
u15[RoundedVariant.TopLeft] = {topLeft = true}
u15[RoundedVariant.TopRight] = {topRight = true}

return function(a1, a2)
    -- Line: 14
    -- upvalues: u15 (val), RoundedVariant (val), getCornerRadii (val)
    -- types: a2: number
    return getCornerRadii(u15[a1 or RoundedVariant.Top] or u15[RoundedVariant.Top], a2)
end