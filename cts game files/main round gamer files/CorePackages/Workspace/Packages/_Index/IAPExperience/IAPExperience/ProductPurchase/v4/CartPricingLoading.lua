-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.ProductPurchase.v4.CartPricingLoading
-- Decompile time: 0.69 ms

local Parent = script.Parent.Parent.Parent.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Skeleton = Foundation.Skeleton
local View = Foundation.View
local Radius = Foundation.Enums.Radius

return function(a1) -- Line: 16; upvalues: React (val), View (val), Skeleton (val), Radius (val); types: a1: table
    if not a1.isLoading then
        return nil
    end

    return React.createElement(
        View,
        {tag = "size-full-0 auto-y padding-xxsmall", LayoutOrder = a1.LayoutOrder or 2},
        {
            LoadingSkeleton = React.createElement(
                Skeleton,
                {
                    Name = "CartPricingLoadingSkeleton",
                    Size = UDim2.new(1, 0, 0, 44),
                    radius = Radius.Circle,
                }
            ),
        }
    )
end