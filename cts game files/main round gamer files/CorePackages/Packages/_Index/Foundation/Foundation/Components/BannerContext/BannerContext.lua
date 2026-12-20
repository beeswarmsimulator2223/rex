-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.BannerContext.BannerContext
-- Decompile time: 2.04 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local BannerContextPresentation = require(Foundation.Enums.BannerContextPresentation)
local BannerContextVariant = require(Foundation.Enums.BannerContextVariant)
local InternalNotice = require(Foundation.Components.InternalNotice)

require(Foundation.Components.Types)

local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local useBannerContextVariants = require(script.Parent.useBannerContextVariants)
local u43 = {
    testId = "--foundation-banner-context",
    variant = BannerContextVariant.Standard,
    presentation = BannerContextPresentation.Inline,
}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 42
        -- upvalues: withDefaults (val), u43 (val), useTokens (val), useBannerContextVariants (val), React (val)
        -- upvalues: InternalNotice (val), withCommonProps (val)
        local v1 = withDefaults(a1, u43)
        return React.createElement(
            InternalNotice,
            withCommonProps(
                v1,
                {
                    truncation = true,
                    text = v1.text,
                    icon = v1.icon,
                    link = v1.link,
                    onClose = v1.onClose,
                    variantProps = useBannerContextVariants(useTokens(), v1.presentation, v1.variant),
                    ref = a2,
                }
            )
        )
    end)
)