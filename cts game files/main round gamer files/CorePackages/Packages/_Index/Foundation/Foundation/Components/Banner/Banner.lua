-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Banner.Banner
-- Decompile time: 4.44 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Button = require(Foundation.Components.Button)
local Card = require(Foundation.Components.Card)

require(Foundation.Components.Types)

local BannerSize = require(Foundation.Enums.BannerSize)
local BannerVariant = require(Foundation.Enums.BannerVariant)
local ButtonVariant = require(Foundation.Enums.ButtonVariant)
local CardDensity = require(Foundation.Enums.CardDensity)
local CardHeaderSize = require(Foundation.Enums.CardHeaderSize)
local CardVariant = require(Foundation.Enums.CardVariant)
local InputSize = require(Foundation.Enums.InputSize)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)

require(script.Parent.Subcomponents.Thumbnail)

local UpsellContent = require(script.Parent.Subcomponents.UpsellContent)
local u69 = {}
u69[BannerVariant.Standard] = CardVariant.Standard
u69[BannerVariant.Emphasis] = CardVariant.Emphasis
local u74 = {
    testId = "--foundation-banner",
    size = BannerSize.Medium,
    variant = BannerVariant.Emphasis,
    density = CardDensity.Default,
}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 104
        -- upvalues: withDefaults (val), u74 (val), u69 (val), CardDensity (val), CardHeaderSize (val), BannerSize (val)
        -- upvalues: React (val), UpsellContent (val), Button (val), ButtonVariant (val), InputSize (val), Card (val)
        -- upvalues: withCommonProps (val)
        local v1
        local v2 = withDefaults(a1, u74)
        local primary = if not a1.actions then nil else a1.actions.primary
        local v3 = {variant = u69[v2.variant], density = v2.density}
        local Small = if v2.density ~= CardDensity.Compact then
            CardHeaderSize.Medium
        else
            CardHeaderSize.Small
        v3.headerSize = Small
        v3.onActivated = if not primary then nil else primary.onActivated
        v3.ref = a2

        if a1.size ~= BannerSize.Small then
            local secondary = if not a1.actions then nil else a1.actions.secondary

            if a1.onClose then
                v3.onClose = a1.onClose
            end

            v3.title = v2.title
            v3.description = v2.description
            v3.lineClamp = {description = if v2.density ~= CardDensity.Compact then 3 else 2}
            v3.media = if typeof(a1.media) ~= "table" then
                a1.media
            else
                {image = a1.media.image, width = a1.media.width}
            v1 = if not secondary then
                nil
            else
                {
                    SecondaryAction = React.createElement(
                        Button,
                        {
                            LayoutOrder = 1,
                            text = secondary.text,
                            onActivated = secondary.onActivated,
                            variant = ButtonVariant.SoftEmphasis,
                            size = InputSize.Small,
                            testId = ("%*--secondary-action"):format(v2.testId),
                        }
                    ),
                }
        else
            v1 = {
                UpsellContent = React.createElement(
                    UpsellContent,
                    {
                        density = v2.density,
                        title = v2.title,
                        description = v2.description,
                        thumbnail = a1.thumbnail,
                        onActivated = if not primary then nil else primary.onActivated,
                        onClose = if not primary then a1.onClose else nil,
                        testId = v2.testId,
                    }
                ),
            }
        end

        return React.createElement(Card, withCommonProps(v2, v3), v1)
    end)
)