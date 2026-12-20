-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.Checkout.CheckoutUnavailableButton
-- Decompile time: 0.72 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local React = require(Parent.React)
local tutils = require(Parent.tutils)
local Foundation = require(Parent.Foundation)

return React.memo(
    function(a1) -- Line: 15; upvalues: React (val), Foundation (val); types: a1: table
        return React.createElement(
            Foundation.View,
            {tag = "size-full-0 auto-y fill", LayoutOrder = a1.LayoutOrder},
            {
                UnavailableButton = React.createElement(
                    Foundation.Button,
                    {
                        text = a1.label,
                        onActivated = a1.onActivated,
                        variant = Foundation.Enums.ButtonVariant.Standard,
                        size = Foundation.Enums.ButtonSize.Medium,
                        fillBehavior = Foundation.Enums.FillBehavior.Fill,
                    }
                ),
            }
        )
    end,
    tutils.deepEqual
)