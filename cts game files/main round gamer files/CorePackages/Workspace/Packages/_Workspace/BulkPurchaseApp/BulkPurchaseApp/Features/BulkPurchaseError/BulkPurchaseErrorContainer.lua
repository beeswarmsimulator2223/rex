-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Features.BulkPurchaseError.BulkPurchaseErrorContainer
-- Decompile time: 1.00 ms

local Parent = (script:FindFirstAncestor("BulkPurchaseApp")).Parent
local React = require(Parent.React)
local BulkPurchaseError = require(script.Parent.BulkPurchaseError)
local useBulkPurchaseErrorProps = require(script.Parent.useBulkPurchaseErrorProps)

return function() -- Line: 8; upvalues: useBulkPurchaseErrorProps (val), React (val), BulkPurchaseError (val)
    return React.createElement(BulkPurchaseError, (useBulkPurchaseErrorProps()))
end