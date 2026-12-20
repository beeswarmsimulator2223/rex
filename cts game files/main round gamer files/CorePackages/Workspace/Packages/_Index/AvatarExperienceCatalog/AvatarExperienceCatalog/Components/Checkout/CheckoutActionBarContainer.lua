-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.Checkout.CheckoutActionBarContainer
-- Decompile time: 1.42 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local React = require(Parent.React)
local useCheckoutActionBarProps = require(AvatarExperienceCatalog.Components.Checkout.useCheckoutActionBarProps)
local CheckoutActionBar = require(AvatarExperienceCatalog.Components.Checkout.CheckoutActionBar)

return React.memo(
    (React.forwardRef(function(a1, a2)
        -- Line: 10
        -- upvalues: useCheckoutActionBarProps (val), React (val), CheckoutActionBar (val)
        return React.createElement(CheckoutActionBar, (useCheckoutActionBarProps(a1, a2)))
    end))
)