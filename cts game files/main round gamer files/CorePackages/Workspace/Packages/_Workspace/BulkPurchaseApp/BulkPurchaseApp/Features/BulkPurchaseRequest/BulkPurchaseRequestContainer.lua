-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Features.BulkPurchaseRequest.BulkPurchaseRequestContainer
-- Decompile time: 0.68 ms

local Parent = (script:FindFirstAncestor("BulkPurchaseApp")).Parent
local React = require(Parent.React)
local BulkPurchaseRequest = require(script.Parent.BulkPurchaseRequest)
local useBulkPurchaseRequestProps = require(script.Parent.useBulkPurchaseRequestProps)

return function() -- Line: 8; upvalues: useBulkPurchaseRequestProps (val), React (val), BulkPurchaseRequest (val)
    return React.createElement(BulkPurchaseRequest, (useBulkPurchaseRequestProps()))
end