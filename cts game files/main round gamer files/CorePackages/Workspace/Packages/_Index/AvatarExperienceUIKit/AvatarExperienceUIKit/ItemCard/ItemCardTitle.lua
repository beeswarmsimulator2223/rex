-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.ItemCard.ItemCardTitle
-- Decompile time: 2.26 ms

local Parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens
local useTextSizeOffset = Foundation.Hooks.useTextSizeOffset
local FFlagAXItemCardComponentsMemo = (require(Parent.AvatarExperienceFlags)).FFlagAXItemCardComponentsMemo
local FFlagAXItemCardTitleMaxLines = (require(Parent.AvatarExperienceFlags)).FFlagAXItemCardTitleMaxLines

local function ItemCardTitle(a1)
    -- Line: 22
    -- upvalues: useTokens (val), FFlagAXItemCardTitleMaxLines (val), useTextSizeOffset (val), React (val), Text (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = nil
    local maxLines = nil
    local v3 = nil

    if FFlagAXItemCardTitleMaxLines then
        local v4 = useTextSizeOffset()
        v2 = if not a1.titleTextSize then v1.Typography.TitleMedium else a1.titleTextSize
        maxLines = a1.maxLines

        if maxLines then
            local titleTextSize
            v3 = React.createElement(
                "UISizeConstraint",
                {
                    MaxSize = Vector2.new((1 / 0), (math.ceil(((titleTextSize.FontSize or 0) + v4) * (titleTextSize.LineHeight or 1) * maxLines))),
                }
            )
        end
    end

    local createElement_2 = React.createElement
    local v5 = {textStyle = v1.Color.Content.Emphasis}
    v5.fontStyle = if not FFlagAXItemCardTitleMaxLines then
        if not a1.titleTextSize then v1.Typography.TitleMedium else a1.titleTextSize
    else
        if not a1.maxLines then
            if not a1.titleTextSize then v1.Typography.TitleMedium else a1.titleTextSize
        else
            v2
    v5.LayoutOrder = a1.LayoutOrder
    v5.Text = a1.title
    v5.TextXAlignment = if not a1.TextXAlignment then
        Enum.TextXAlignment.Left
    else
        a1.TextXAlignment
    v5.Size = UDim2.fromScale(1, 0)
    v5.AutomaticSize = Enum.AutomaticSize.Y
    v5.TextWrapped = if not maxLines then nil else true
    v5.TextTruncate = Enum.TextTruncate.SplitWord

    return createElement_2(
        Text,
        v5,
        if not FFlagAXItemCardTitleMaxLines then nil else {MaxLines = v3}
    )
end

if FFlagAXItemCardComponentsMemo then
    return (React.memo(ItemCardTitle))
end

return ItemCardTitle