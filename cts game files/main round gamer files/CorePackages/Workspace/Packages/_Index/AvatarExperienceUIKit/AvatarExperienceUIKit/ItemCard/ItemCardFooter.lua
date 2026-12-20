-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.ItemCard.ItemCardFooter
-- Decompile time: 4.37 ms

local Parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local React = require(Parent.React)
local useTokens = require(Parent.Foundation).Hooks.useTokens
local ItemCardPriceLine = require(script.Parent.ItemCardPriceLine)
local ItemCardCreatorName = require(script.Parent.ItemCardCreatorName)
local ItemCardTitle = require(script.Parent.ItemCardTitle)
local FFlagAXItemCardComponentsMemo = (require(Parent.AvatarExperienceFlags)).FFlagAXItemCardComponentsMemo
local FFlagAXItemCardTitleMaxLines = (require(Parent.AvatarExperienceFlags)).FFlagAXItemCardTitleMaxLines

local function ItemCardFooter(a1)
    -- Line: 27
    -- upvalues: useTokens (val), React (val), ItemCardTitle (val), FFlagAXItemCardTitleMaxLines (val)
    -- upvalues: ItemCardCreatorName (val), ItemCardPriceLine (val)
    -- types: a1: table
    local createElement_3, v1, v2
    local v3 = useTokens()
    local createElement = React.createElement
    local v4 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        Size = UDim2.fromScale(1, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        LayoutOrder = a1.LayoutOrder,
    }
    local v5 = {}
    local createElement_2 = React.createElement
    local v6 = {
        SortOrder = Enum.SortOrder.LayoutOrder,
        FillDirection = Enum.FillDirection.Vertical,
        HorizontalAlignment = Enum.HorizontalAlignment.Left,
        Padding = UDim.new(0, v3.Gap.XSmall),
    }
    v5.ItemCardFooterLayout = createElement_2("UIListLayout", v6)

    if a1.title then
        createElement_3 = React.createElement
        v6 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
        }
        v2 = {
            ItemCardFooterInfoLayout = React.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    Padding = UDim.new(0, v3.Gap.XXSmall),
                }
            ),
        }
        v2.ItemCardFooterInfoTitle = if not a1.title then
            nil
        else
            React.createElement(
                ItemCardTitle,
                {
                    LayoutOrder = 1,
                    title = a1.title,
                    titleTextSize = a1.titleTextSize,
                    maxLines = if not FFlagAXItemCardTitleMaxLines then nil else a1.titleMaxLines,
                    TextXAlignment = a1.TextXAlignment,
                }
            )
        v2.ItemCardFooterInfoCreatorName = if not a1.creatorName then
            nil
        else
            React.createElement(
                ItemCardCreatorName,
                {
                    LayoutOrder = 2,
                    name = a1.creatorName,
                    hasVerifiedBadge = a1.creatorHasVerifiedBadge,
                    TextXAlignment = a1.TextXAlignment,
                }
            )
        v1 = createElement_3("Frame", v6, v2)
    elseif not a1.creatorName then
        v1 = nil
    else
        createElement_3 = React.createElement
        v6 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
        }
        v2 = {
            ItemCardFooterInfoLayout = React.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    Padding = UDim.new(0, v3.Gap.XXSmall),
                }
            ),
        }
        v2.ItemCardFooterInfoTitle = if not a1.title then
            nil
        else
            React.createElement(
                ItemCardTitle,
                {
                    LayoutOrder = 1,
                    title = a1.title,
                    titleTextSize = a1.titleTextSize,
                    maxLines = if not FFlagAXItemCardTitleMaxLines then nil else a1.titleMaxLines,
                    TextXAlignment = a1.TextXAlignment,
                }
            )
        v2.ItemCardFooterInfoCreatorName = if not a1.creatorName then
            nil
        else
            React.createElement(
                ItemCardCreatorName,
                {
                    LayoutOrder = 2,
                    name = a1.creatorName,
                    hasVerifiedBadge = a1.creatorHasVerifiedBadge,
                    TextXAlignment = a1.TextXAlignment,
                }
            )
        v1 = createElement_3("Frame", v6, v2)
    end

    v5.ItemCardFooterInfo = v1
    v5.ItemCardFooterPrice = if not a1.priceLineContent then
        nil
    else
        React.createElement(
            ItemCardPriceLine,
            {LayoutOrder = 2, content = a1.priceLineContent}
        )

    return createElement("Frame", v4, v5)
end

if FFlagAXItemCardComponentsMemo then
    return (React.memo(ItemCardFooter))
end

return ItemCardFooter