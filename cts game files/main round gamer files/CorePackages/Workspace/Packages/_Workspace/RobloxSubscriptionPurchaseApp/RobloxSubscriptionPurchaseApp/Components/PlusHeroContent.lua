-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Components.PlusHeroContent
-- Decompile time: 14.21 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local View = Foundation.View
local Text = Foundation.Text
local Image = Foundation.Image
local Badge = Foundation.Badge
local BadgeVariant = Foundation.Enums.BadgeVariant
local BadgeSize = Foundation.Enums.BadgeSize
local useTokens = Foundation.Hooks.useTokens
local GuiService = game:GetService("GuiService")
local FFlagClaimSheetWaitForCampaignStrings = require(RobloxSubscriptionPurchaseApp.Flags.FFlagClaimSheetWaitForCampaignStrings)
local FFlagClaimSheetNoPaymentRequiredPill = require(RobloxSubscriptionPurchaseApp.Flags.FFlagClaimSheetNoPaymentRequiredPill)
local FFlagTTOnboardingSheet = require(RobloxSubscriptionPurchaseApp.Flags.FFlagTTOnboardingSheet)
local FFlagOnboardingSheetLayout = require(Parent.SharedFlags).FFlagOnboardingSheetLayout
local FFlagOnboardingSheetCompactHero = require(Parent.SharedFlags).FFlagOnboardingSheetCompactHero
local u50 = UDim2.fromScale(0.344, 0.574)
local u54 = UDim2.fromScale(0.626, 0.405)
local u58 = Vector2.new(280, 158)

return function(a1)
    -- Line: 69
    -- upvalues: useTokens (val), GuiService (val), FFlagOnboardingSheetLayout (val)
    -- upvalues: FFlagClaimSheetWaitForCampaignStrings (val), FFlagClaimSheetNoPaymentRequiredPill (val)
    -- upvalues: FFlagTTOnboardingSheet (val), u58 (val), FFlagOnboardingSheetCompactHero (val), React (val), Text (val)
    -- upvalues: View (val), u54 (val), Image (val), u50 (val), Badge (val), BadgeVariant (val), BadgeSize (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local v3 = GuiService.ViewportDisplaySize ~= Enum.DisplaySize.Small
    local v4 = FFlagOnboardingSheetLayout
        or FFlagClaimSheetWaitForCampaignStrings and a1.omitsMissingTitle == true
    local v5 = FFlagClaimSheetNoPaymentRequiredPill and a1.badgeText ~= nil
    local v6 = if not v3 then 158 else 90
    local v7 = UDim2.fromOffset((if not v3 then 280 else 160) * v2.Config.UI.Scale, v6 * v2.Config.UI.Scale)
    local accentPictogram = if not FFlagTTOnboardingSheet then nil else a1.accentPictogram
    local zero = Vector2.zero
    local v8 = 0
    local v9 = UDim2.fromOffset(0, 0)
    local v10 = UDim.new(0, 0)
    local v11 = 0

    if accentPictogram then
        zero = u58 * v2.Config.UI.Scale

        if FFlagOnboardingSheetLayout and a1.twoCardPictogramSize then
            zero = a1.twoCardPictogramSize * v2.Config.UI.Scale
        end

        v8 = zero.Y * 0.55
        v9 = UDim2.fromOffset(v8, v8)
        v10 = UDim.new(0, v8 * 0.044)
        v11 = 0.859375
    end

    local v12 = FFlagOnboardingSheetCompactHero and a1.widensTitleGap == true
    local v13 = if a1.title then
        React.createElement(
            Text,
            {
                LayoutOrder = 2,
                Text = a1.title,
                tag = {
                    ["size-full-0 auto-y text-heading-medium text-wrap text-align-x-left content-emphasis"] = v3,
                    ["size-full-0 auto-y text-heading-large text-wrap text-align-x-left content-emphasis"] = not v3,
                },
                RichText = a1.titleRichText,
            }
        )
    else
        if v4 then
            nil
        else
            React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    Text = a1.title,
                    tag = {
                        ["size-full-0 auto-y text-heading-medium text-wrap text-align-x-left content-emphasis"] = v3,
                        ["size-full-0 auto-y text-heading-large text-wrap text-align-x-left content-emphasis"] = not v3,
                    },
                    RichText = a1.titleRichText,
                }
            )
    local createElement_2 = React.createElement
    local v14 = {LayoutOrder = a1.layoutOrder}
    v14.tag = {["col gap-small size-full-0 auto-y"] = v12, ["col gap-xsmall size-full-0 auto-y"] = not v12}
    local v15 = {}

    if not a1.pictogram then
        v1 = nil
    else
        local v16
        local createElement_3 = React.createElement
        local v17 = {}

        if not accentPictogram then
            v16 = React.createElement(
                Image,
                {
                    Image = a1.pictogram.assetId,
                    imageStyle = v2.Color.Content.Emphasis,
                    ScaleType = Enum.ScaleType.Fit,
                    Size = v7,
                }
            )
        else
            local v18
            local createElement_4 = React.createElement
            local v19 = {Size = UDim2.fromOffset(zero.X, zero.Y)}
            local v20 = {
                AccentCard = React.createElement(
                    View,
                    {
                        tag = "anchor-center-center",
                        Rotation = 15,
                        ZIndex = 1,
                        Position = u54,
                        Size = v9,
                        cornerRadius = v10,
                        stroke = {
                            Transparency = 0.835,
                            Color = v2.Color.Content.Emphasis.Color3,
                            Thickness = v8 * 0.012,
                        },
                    },
                    {
                        Accent = React.createElement(
                            Image,
                            {
                                tag = "position-center-center anchor-center-center",
                                Image = accentPictogram.assetId,
                                imageStyle = v2.Color.Content.Emphasis,
                                ScaleType = Enum.ScaleType.Fit,
                                Size = UDim2.fromScale(0.8, 0.8),
                            }
                        ),
                    }
                ),
            }
            v20.PrimaryFill = if not FFlagOnboardingSheetLayout then
                React.createElement(
                    View,
                    {
                        tag = "anchor-center-center bg-surface-100",
                        Rotation = -15,
                        ZIndex = 2,
                        Position = u50,
                        Size = v9,
                        cornerRadius = v10,
                    }
                )
            else
                nil

            if not FFlagOnboardingSheetLayout then
                v18 = React.createElement(
                    Image,
                    {
                        tag = "anchor-center-center",
                        ZIndex = 3,
                        Image = a1.pictogram.assetId,
                        imageStyle = v2.Color.Content.Emphasis,
                        ScaleType = Enum.ScaleType.Fit,
                        Position = u50,
                        Size = UDim2.fromScale(v11, v11),
                    }
                )
            else
                v18 = React.createElement(
                    View,
                    {
                        tag = "anchor-center-center bg-surface-100",
                        Rotation = -15,
                        ZIndex = 2,
                        Position = u50,
                        Size = v9,
                        cornerRadius = v10,
                        stroke = {
                            Transparency = 0.835,
                            Color = v2.Color.Content.Emphasis.Color3,
                            Thickness = v8 * 0.012,
                        },
                    },
                    {
                        BandFill = if not FFlagOnboardingSheetCompactHero then
                            nil
                        else
                            React.createElement(
                                View,
                                {tag = "size-full bg-shift-100", ZIndex = 0, cornerRadius = v10}
                            ),
                        Glyph = React.createElement(
                            Image,
                            {
                                tag = "position-center-center anchor-center-center",
                                Image = a1.pictogram.assetId,
                                imageRect = {
                                    offset = Vector2.new(360, 150),
                                    size = Vector2.new(240, 240),
                                },
                                imageStyle = v2.Color.Content.Emphasis,
                                ScaleType = Enum.ScaleType.Fit,
                                Size = UDim2.fromScale(0.6944444444444444, 0.6944444444444444),
                            }
                        ),
                    }
                )
            end

            v20.Primary = v18
            v16 = createElement_4(View, v19, v20)
        end

        v17.PictogramImage = v16
        v1 = createElement_3(
            View,
            {LayoutOrder = 1, tag = "align-x-center size-full-0 auto-y"},
            v17
        )
    end

    v15.HeroPictogram = v1
    v15.HeroTitle = if not v5 then v13 else nil
    v15.TitleWithPill = if not v5 then
        nil
    else
        React.createElement(
            View,
            {LayoutOrder = 2, tag = "col gap-xsmall size-full-0 auto-y"},
            {
                NoPaymentPill = React.createElement(
                    Badge,
                    {
                        LayoutOrder = 1,
                        testId = "ClaimSheet--no-payment-required",
                        text = a1.badgeText,
                        variant = BadgeVariant.Standard,
                        size = BadgeSize.Small,
                    }
                ),
                HeroTitle = v13,
            }
        )
    v15.HeroSubtitle = if not a1.subtitle then
        nil
    else
        React.createElement(
            Text,
            {
                LayoutOrder = 3,
                tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
                Text = a1.subtitle,
            }
        )

    return createElement_2(View, v14, v15)
end