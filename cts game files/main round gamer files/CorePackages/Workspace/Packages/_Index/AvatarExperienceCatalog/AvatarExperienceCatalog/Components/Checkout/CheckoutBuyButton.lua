-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.Checkout.CheckoutBuyButton
-- Decompile time: 3.60 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local React = require(Parent.React)
local tutils = require(Parent.tutils)
local Foundation = require(Parent.Foundation)
local ReactOtter = require(Parent.ReactOtter)
local FFlagAXMISWithBlackbird = (require(Parent.SharedFlags)).FFlagAXMISWithBlackbird
local u28 = (game:DefineFastInt("AXBuyDelayMilliseconds", 1000)) / 1000

return React.memo(
    function(a1)
        -- Line: 22
        -- upvalues: Foundation (val), React (val), ReactOtter (val), u28 (val), FFlagAXMISWithBlackbird (val)
        -- types: a1: table
        local v1 = Foundation.Hooks.useTokens()
        local u8, u9 = React.useState(false)
        local v2 = {u8}
        local v3 = React.useCallback(
            function() -- Line: 26; upvalues: u9 (val)
                u9(true)
            end,
            v2
        )
        local v4, u21 = ReactOtter.useAnimatedBinding(1, v3)
        local v5 = {u8}

        React.useEffect(
            function() -- Line: 31; upvalues: u8 (val), u21 (val), ReactOtter (upval), u28 (upval)
                if not u8 then
                    u21(
                        ReactOtter.ease(
                            0,
                            {duration = u28, easingStyle = Enum.EasingStyle.Linear}
                        )
                    )
                end
            end,
            v5
        )

        return React.createElement(
            Foundation.View,
            {
                tag = "size-full-0 auto-y fill",
                LayoutOrder = if not FFlagAXMISWithBlackbird then nil else a1.LayoutOrder,
            },
            {
                BuyButton = React.createElement(
                    Foundation.Button,
                    {
                        testId = "CheckoutBuyButton_BuyButton",
                        text = a1.label,
                        onActivated = a1.onCheckoutButtonActivated,
                        variant = Foundation.Enums.ButtonVariant.Emphasis,
                        size = Foundation.Enums.ButtonSize.Medium,
                        fillBehavior = Foundation.Enums.FillBehavior.Fill,
                        isDisabled = not u8 or a1.isPurchasing,
                        isLoading = a1.isPurchasing,
                    }
                ),
                CooldownBar = React.createElement(
                    Foundation.View,
                    {
                        isDisabled = true,
                        backgroundStyle = {
                            Transparency = 0.5,
                            Color3 = v1.Color.Surface.Surface_0.Color3,
                        },
                        Position = UDim2.fromScale(1, 0),
                        Size = v4:map(function(a1) -- Line: 61
                            return UDim2.fromScale(-a1, 1)
                        end),
                    }
                ),
            }
        )
    end,
    tutils.deepEqual
)