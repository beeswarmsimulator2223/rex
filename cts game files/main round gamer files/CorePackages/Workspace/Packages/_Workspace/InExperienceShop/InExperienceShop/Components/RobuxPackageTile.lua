-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.RobuxPackageTile
-- Decompile time: 8.58 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local View = Foundation.View
local Text = Foundation.Text
local Image = Foundation.Image
local Icon = Foundation.Icon
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local IconSize = Foundation.Enums.IconSize
local formatPrice = require(InExperienceShop.Utils.formatPrice)
local MEDIA_HEIGHT_SCALE_FALLBACK = (require(InExperienceShop.Components.computeShopRowTileWidths)).MEDIA_HEIGHT_SCALE_FALLBACK
local u40 = UDim2.fromOffset(50, 50)
local u41 = {
    buy = "Feature.Catalog.Action.Buy",
    bonusItem = "Feature.InExperienceShop.Label.BonusItem",
    robux = "Feature.Home.Robux",
}

local function getTitleText(a1, a2, a3) -- Line: 46; types: a1: boolean?, a2: string, a3: string
    if a1 then
        return (("%* + %*"):format(a2, a3))
    end

    return a2
end

local function renderMediaContent(a1)
    -- Line: 54
    -- upvalues: formatPrice (val), React (val), View (val), Icon (val), IconSize (val), Text (val), Image (val)
    -- upvalues: u40 (val)
    -- types: a1: table
    local v1 = formatPrice(a1.robuxAmount)
    local v2 = a1.hasBonusItem == true
    local v3 = {
        RobuxGroup = React.createElement(
            View,
            {
                tag = "row align-y-center gap-xsmall auto-xy",
                testId = "RobuxPackageTile-RobuxGroup",
                LayoutOrder = 1,
            },
            {
                RobuxIcon = React.createElement(
                    Icon,
                    {
                        testId = "RobuxPackageTile-RobuxIcon",
                        LayoutOrder = 1,
                        name = a1.robuxImage,
                        size = IconSize.Medium,
                    }
                ),
                RobuxAmount = React.createElement(
                    Text,
                    {
                        tag = "auto-xy text-heading-medium content-emphasis",
                        testId = "RobuxPackageTile-MediaRobuxAmount",
                        LayoutOrder = 2,
                        Text = v1,
                    }
                ),
            }
        ),
    }
    v3.PlusSign = if not v2 or not a1.bonusItemThumbnail then
        nil
    else
        React.createElement(
            Text,
            {
                tag = "auto-xy text-heading-medium content-emphasis",
                Text = "+",
                testId = "RobuxPackageTile-PlusSign",
                LayoutOrder = 2,
            }
        )
    v3.BonusItemImage = if not v2 or not a1.bonusItemThumbnail then
        nil
    else
        React.createElement(
            Image,
            {
                tag = "radius-medium bg-shift-200",
                testId = "RobuxPackageTile-BonusItemImage",
                LayoutOrder = 3,
                Size = u40,
                Image = a1.bonusItemThumbnail,
                ScaleType = Enum.ScaleType.Fit,
            }
        )

    return v3
end

return React.memo(function(a1)
    -- Line: 99
    -- upvalues: useLocalization (val), u41 (val), MEDIA_HEIGHT_SCALE_FALLBACK (val), React (val), View (val)
    -- upvalues: renderMediaContent (val), Text (val), Button (val), ButtonVariant (val), InputSize (val)
    -- types: a1: table
    local v1 = useLocalization(u41)
    local hasBonusItem = a1.hasBonusItem
    local robux = v1.robux
    local bonusItem = v1.bonusItem
    local v2 = if not hasBonusItem then robux else ("%* + %*"):format(robux, bonusItem)
    local mediaHeightScale = a1.mediaHeightScale or MEDIA_HEIGHT_SCALE_FALLBACK
    local createElement = React.createElement
    local v3 = {
        tag = "col fill size-full-0 auto-y radius-medium clip bg-shift-200",
        testId = "RobuxPackageTile",
        LayoutOrder = a1.LayoutOrder,
        onActivated = a1.onTileActivated,
    }
    local v4 = {
        MediaWrapper = React.createElement(
            View,
            {
                tag = "row align-x-center align-y-center gap-small size-full-0 bg-shift-200",
                testId = "RobuxPackageTile-MediaWrapper",
                LayoutOrder = 1,
                Size = UDim2.fromScale(1, mediaHeightScale),
                SizeConstraint = Enum.SizeConstraint.RelativeXX,
            },
            (renderMediaContent(a1))
        ),
    }
    local createElement_3 = React.createElement
    local v5 = {
        ContentHeader = React.createElement(
            View,
            {tag = "col size-full-0 auto-y", LayoutOrder = 1},
            {
                Title = React.createElement(
                    Text,
                    {
                        tag = "size-full-0 auto-y text-title-medium text-align-x-left text-truncate-end content-emphasis",
                        testId = "RobuxPackageTile-Title",
                        LayoutOrder = 1,
                        Text = v2,
                    }
                ),
                RobuxAmount = React.createElement(
                    View,
                    {
                        tag = "row align-y-center auto-xy",
                        testId = "RobuxPackageTile-RobuxAmount",
                        LayoutOrder = 2,
                    },
                    {
                        PriceLabel = React.createElement(
                            Text,
                            {
                                tag = "auto-xy text-body-medium text-truncate-end content-default",
                                testId = "RobuxPackageTile-PriceLabel",
                                LayoutOrder = 1,
                                Text = a1.currencyAmountStr,
                            }
                        ),
                    }
                ),
            }
        ),
    }
    local createElement_8 = React.createElement
    local v6 = {testId = "RobuxPackageTile-BuyButton", LayoutOrder = 2, text = v1.buy}
    local SoftEmphasis = if a1.isPrimaryRobuxPackage ~= true then
        ButtonVariant.Standard
    else
        ButtonVariant.SoftEmphasis
    v6.variant = SoftEmphasis
    v6.size = InputSize.Small
    v6.width = UDim.new(1, 0)
    local onBuyActivated = a1.onBuyActivated
        or function() -- Line: 152
        end
    v6.onActivated = onBuyActivated
    v6.isLoading = a1.isBuyLoading
    v5.Footer = createElement_8(Button, v6)
    v4.TileContent = createElement_3(
        View,
        {tag = "col gap-medium size-full-0 auto-y padding-medium", LayoutOrder = 2},
        v5
    )

    return createElement(View, v3, v4)
end)