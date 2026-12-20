-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Features.BulkPurchasePartialSuccess.BulkPurchasePartialSuccessContainer
-- Decompile time: 1.05 ms

local Parent = (script:FindFirstAncestor("BulkPurchaseApp")).Parent
local React = require(Parent.React)
local BulkPurchasePartialSuccess = require(script.Parent.BulkPurchasePartialSuccess)
local useBulkPurchasePartialSuccessProps = require(script.Parent.useBulkPurchasePartialSuccessProps)

return function()
    -- Line: 8
    -- upvalues: useBulkPurchasePartialSuccessProps (val), React (val), BulkPurchasePartialSuccess (val)
    return React.createElement(BulkPurchasePartialSuccess, (useBulkPurchasePartialSuccessProps()))
end