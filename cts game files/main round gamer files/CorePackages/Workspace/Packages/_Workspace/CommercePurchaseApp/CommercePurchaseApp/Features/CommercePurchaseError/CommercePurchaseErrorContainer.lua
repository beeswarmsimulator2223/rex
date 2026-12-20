-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CommercePurchaseApp.CommercePurchaseApp.Features.CommercePurchaseError.CommercePurchaseErrorContainer
-- Decompile time: 0.90 ms

local Parent = (script:FindFirstAncestor("CommercePurchaseApp")).Parent
local React = require(Parent.React)
local CommercePurchaseError = require(script.Parent.CommercePurchaseError)
local useCommercePurchaseErrorProps = require(script.Parent.useCommercePurchaseErrorProps)

return function() -- Line: 8; upvalues: useCommercePurchaseErrorProps (val), React (val), CommercePurchaseError (val)
    return React.createElement(CommercePurchaseError, (useCommercePurchaseErrorProps()))
end