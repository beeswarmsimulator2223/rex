-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.ItemCard.ItemCardIcon
-- Decompile time: 1.75 ms

local Parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Icon = Foundation.Icon
local useTokens = Foundation.Hooks.useTokens
local IconSize = Foundation.Enums.IconSize
local FFlagAXItemCardComponentsMemo = (require(Parent.AvatarExperienceFlags)).FFlagAXItemCardComponentsMemo

local function ItemCardIcon(a1)
    -- Line: 11
    -- upvalues: useTokens (val), React (val), Icon (val), IconSize (val)
    -- types: a1: table
    local v1 = useTokens()
    local createElement = React.createElement
    local v2 = {name = a1.icon}
    local iconStyle = a1.iconStyle or v1.Color.Content.Emphasis
    v2.style = iconStyle
    v2.size = IconSize.Small
    v2.LayoutOrder = a1.LayoutOrder
    v2.testId = ("icon-%*"):format(a1.icon)

    return createElement(Icon, v2)
end

if FFlagAXItemCardComponentsMemo then
    return (React.memo(ItemCardIcon))
end

return ItemCardIcon