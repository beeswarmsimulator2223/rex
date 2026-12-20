-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.ShopHomePage.ShopHomePageContainer
-- Decompile time: 1.07 ms

local Parent = (script:FindFirstAncestor("InExperienceShop")).Parent
local React = require(Parent.React)
local ShopHomePageView = require(script.Parent.ShopHomePageView)
local useShopHomePageViewModel = require(script.Parent.useShopHomePageViewModel)

return React.memo(function(a1)
    -- Line: 10
    -- upvalues: useShopHomePageViewModel (val), React (val), ShopHomePageView (val)
    return React.createElement(ShopHomePageView, (useShopHomePageViewModel(a1)))
end)