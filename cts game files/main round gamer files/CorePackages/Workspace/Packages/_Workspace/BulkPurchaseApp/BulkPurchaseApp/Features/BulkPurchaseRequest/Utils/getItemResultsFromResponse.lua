-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Features.BulkPurchaseRequest.Utils.getItemResultsFromResponse
-- Decompile time: 2.65 ms

local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
require(BulkPurchaseApp.Store.Types)

local filterPurchasableItems = require(script.Parent.filterPurchasableItems)
local getLineItemsFromPurchaseResponse = require(script.Parent.getLineItemsFromPurchaseResponse)
local lineItemToStatus = require(script.Parent.lineItemToStatus)

return function(a1, a2)
    -- Line: 32
    -- upvalues: filterPurchasableItems (val), getLineItemsFromPurchaseResponse (val), lineItemToStatus (val)
    -- types: a1: table, a2: table
    local v1
    local v2 = filterPurchasableItems(a2)
    local v3 = getLineItemsFromPurchaseResponse(a1)
    local v4 = {}

    for i, j in v2 do
        v1 = v3[i]

        if v1 then
            v4[j.id] = (lineItemToStatus(v1))
        end
    end

    return v4
end