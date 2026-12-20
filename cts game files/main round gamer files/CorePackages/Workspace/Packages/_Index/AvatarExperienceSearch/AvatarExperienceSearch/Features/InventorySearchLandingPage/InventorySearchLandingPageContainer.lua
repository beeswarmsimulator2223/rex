-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSearch.AvatarExperienceSearch.Features.InventorySearchLandingPage.InventorySearchLandingPageContainer
-- Decompile time: 0.55 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceSearch")).Parent
local React = require(Parent.React)
local InventorySearchLandingPageView = require(script.Parent.InventorySearchLandingPageView)
local useInventorySearchLandingPageViewModel = require(script.Parent.useInventorySearchLandingPageViewModel)

return function(a1)
    -- Line: 12
    -- upvalues: useInventorySearchLandingPageViewModel (val), React (val), InventorySearchLandingPageView (val)
    return React.createElement(InventorySearchLandingPageView, (useInventorySearchLandingPageViewModel(a1)))
end