-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Utils.convertToDiscountInformationOrNil
-- Decompile time: 0.76 ms

local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
require(BulkPurchaseApp.Store.Types)

return function(a1) -- Line: 6
    if type(a1) ~= "table" or next(a1) == nil then
        return nil
    end

    return a1
end