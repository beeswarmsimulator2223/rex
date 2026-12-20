-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.Checkout.CheckoutPageContainer
-- Decompile time: 0.61 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local React = require(Parent.React)
local CheckoutPage = require(AvatarExperienceCatalog.Components.Checkout.CheckoutPage)
local useCheckoutPageViewModel = require(AvatarExperienceCatalog.Components.Checkout.useCheckoutPageViewModel)

return function(a1) -- Line: 10; upvalues: useCheckoutPageViewModel (val), React (val), CheckoutPage (val)
    return React.createElement(CheckoutPage, (useCheckoutPageViewModel(a1)))
end