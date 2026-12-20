-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceGifting.AvatarExperienceGifting.Components.AvatarGiftInfoPanel.AvatarGiftInfoPanelView
-- Decompile time: 3.49 ms

local Parent = script:FindFirstAncestor("AvatarExperienceGifting").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local InfoTooltip = (require(Parent.Gifting)).Components.InfoTooltip
local Image = Foundation.Image
local Text = Foundation.Text
local View = Foundation.View
local IconName = Foundation.Enums.IconName
local getIconRichText = Foundation.Utility.getIconRichText
local useTokens = Foundation.Hooks.useTokens

local function robuxText(a1) -- Line: 36; upvalues: getIconRichText (val), IconName (val); types: a1: string
    return (("%* %*"):format(getIconRichText(IconName.Robux), a1))
end

return React.memo(function(a1)
    -- Line: 40
    -- upvalues: useTokens (val), React (val), View (val), Image (val), Text (val), getIconRichText (val)
    -- upvalues: IconName (val), InfoTooltip (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local priceText = a1.priceText
    local originalPriceText = a1.originalPriceText
    local pricingNote = a1.pricingNote
    local thumbnailSize = a1.thumbnailSize or v2.Size.Size_1600
    local createElement = React.createElement
    local v3 = {
        tag = "col align-x-center gap-small size-full-0 auto-y padding-large radius-large bg-shift-100",
        testId = "AvatarGiftInfoPanelView",
        LayoutOrder = a1.LayoutOrder,
    }
    local v4 = {
        Thumbnail = React.createElement(
            Image,
            {
                tag = "aspect-1-1",
                testId = "avatar-gift-info-panel-thumbnail",
                LayoutOrder = 1,
                Image = a1.thumbnailUrl,
                Size = UDim2.fromOffset(thumbnailSize, thumbnailSize),
            }
        ),
    }
    local createElement_3 = React.createElement
    local v5 = {
        Title = React.createElement(
            Text,
            {
                tag = "size-full-0 auto-y text-title-medium text-wrap text-align-x-center content-emphasis",
                testId = "avatar-gift-info-panel-title",
                LayoutOrder = 1,
                Text = a1.itemName,
            }
        ),
    }

    if not priceText then
        v1 = nil
    else
        v1 = React.createElement(
            View,
            {tag = "row align-x-center align-y-center gap-small auto-xy", LayoutOrder = 2},
            {
                Current = React.createElement(
                    Text,
                    {
                        tag = "auto-xy text-title-large text-no-wrap content-emphasis",
                        RichText = true,
                        testId = "avatar-gift-info-panel-price",
                        LayoutOrder = 1,
                        Text = ("%* %*"):format(getIconRichText(IconName.Robux), priceText),
                    }
                ),
                Original = if not originalPriceText then
                    nil
                else
                    React.createElement(
                        Text,
                        {
                            tag = "auto-xy text-body-medium text-no-wrap content-muted",
                            RichText = true,
                            testId = "avatar-gift-info-panel-original-price",
                            LayoutOrder = 2,
                            Text = ("<s>%*</s>"):format((("%* %*"):format(getIconRichText(IconName.Robux), originalPriceText))),
                        }
                    ),
            }
        )
    end

    v5.Price = v1
    v5.PricingNote = if not pricingNote then
        nil
    else
        React.createElement(
            InfoTooltip,
            {
                testId = "avatar-gift-info-panel-pricing",
                LayoutOrder = 3,
                text = pricingNote.text,
                tooltipTitle = pricingNote.tooltipTitle,
                tooltipText = pricingNote.tooltipText,
            }
        )
    v5.Caption = if not a1.captionText then
        nil
    else
        React.createElement(
            Text,
            {
                tag = "size-full-0 auto-y text-caption-small text-wrap text-align-x-center content-default",
                testId = "avatar-gift-info-panel-caption",
                LayoutOrder = 4,
                Text = a1.captionText,
            }
        )
    v4.Details = createElement_3(
        View,
        {tag = "col align-x-center gap-xsmall size-full-0 auto-y", LayoutOrder = 2},
        v5
    )

    return createElement(View, v3, v4)
end)