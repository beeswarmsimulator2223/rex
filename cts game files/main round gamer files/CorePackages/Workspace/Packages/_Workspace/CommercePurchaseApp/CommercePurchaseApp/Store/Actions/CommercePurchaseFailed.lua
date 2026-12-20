-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CommercePurchaseApp.CommercePurchaseApp.Store.Actions.CommercePurchaseFailed
-- Decompile time: 0.71 ms

local CommercePurchaseApp = script:FindFirstAncestor("CommercePurchaseApp")
local Parent = CommercePurchaseApp.Parent
local Rodux = require(Parent.Rodux)

require(CommercePurchaseApp.Enums.ErrorCodeEnum)

return Rodux.makeActionCreator(
    "CommercePurchaseFailed",
    function(a1) -- Line: 12
        return {errorCode = a1}
    end
)