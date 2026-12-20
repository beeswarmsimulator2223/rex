-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Features.BulkPurchaseSuccess.BulkPurchaseSuccessContainer
-- Decompile time: 0.69 ms

local Parent = (script:FindFirstAncestor("BulkPurchaseApp")).Parent
local React = require(Parent.React)
local BulkPurchaseSuccess = require(script.Parent.BulkPurchaseSuccess)
local useBulkPurchaseSuccessProps = require(script.Parent.useBulkPurchaseSuccessProps)

return function() -- Line: 8; upvalues: useBulkPurchaseSuccessProps (val), React (val), BulkPurchaseSuccess (val)
    return React.createElement(BulkPurchaseSuccess, (useBulkPurchaseSuccessProps()))
end