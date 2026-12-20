-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.ItemCard.ItemCardCreatorName
-- Decompile time: 1.57 ms

local Parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens
local VerifiedBadges = require(Parent.VerifiedBadges)
local FFlagAXItemCardComponentsMemo = (require(Parent.AvatarExperienceFlags)).FFlagAXItemCardComponentsMemo

local function ItemCardCreatorName(a1)
    -- Line: 17
    -- upvalues: useTokens (val), React (val), Text (val), VerifiedBadges (val)
    -- types: a1: table
    local v1 = useTokens()
    local createElement = React.createElement
    local v2 = {
        textStyle = v1.Color.Content.Default,
        fontStyle = v1.Typography.BodyMedium,
        LayoutOrder = a1.LayoutOrder,
    }
    local name_2 = if not a1.hasVerifiedBadge then
        a1.name
    else
        ("%*%*"):format(a1.name, VerifiedBadges.emoji.verified)
    v2.Text = name_2
    v2.TextXAlignment = if not a1.TextXAlignment then
        Enum.TextXAlignment.Left
    else
        a1.TextXAlignment
    v2.Size = UDim2.fromScale(1, 0)
    v2.AutomaticSize = Enum.AutomaticSize.Y
    v2.TextTruncate = Enum.TextTruncate.SplitWord

    return createElement(Text, v2)
end

if FFlagAXItemCardComponentsMemo then
    return (React.memo(ItemCardCreatorName))
end

return ItemCardCreatorName