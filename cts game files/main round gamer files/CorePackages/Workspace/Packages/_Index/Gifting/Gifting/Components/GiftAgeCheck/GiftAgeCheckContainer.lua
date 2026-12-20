-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Gifting.Gifting.Components.GiftAgeCheck.GiftAgeCheckContainer
-- Decompile time: 0.53 ms

local Parent = (script:FindFirstAncestor("Gifting")).Parent
local React = require(Parent.React)
local GiftAgeCheckView = require(script.Parent.GiftAgeCheckView)
local useGiftAgeCheckViewModel = require(script.Parent.useGiftAgeCheckViewModel)

return function(a1) -- Line: 10; upvalues: useGiftAgeCheckViewModel (val), React (val), GiftAgeCheckView (val)
    return React.createElement(GiftAgeCheckView, (useGiftAgeCheckViewModel(a1)))
end