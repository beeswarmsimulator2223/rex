-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Features.BulkPurchaseRequest.Utils.getLineItemsFromPurchaseResponse
-- Decompile time: 0.88 ms

local u5 = game:DefineFastFlag("BulkPurchaseHandleMissingFulfillmentGroupsKey", false)
return function(a1) -- Line: 17; upvalues: u5 (val); types: a1: table
    if not u5 then
        if a1.fulfillmentGroups[1] then
            return a1.fulfillmentGroups[1].lineItems
        end

        return {}
    end

    if a1.fulfillmentGroups
        and a1.fulfillmentGroups[1]
        and a1.fulfillmentGroups[1].lineItems then
        return a1.fulfillmentGroups[1].lineItems
    end

    return {}
end