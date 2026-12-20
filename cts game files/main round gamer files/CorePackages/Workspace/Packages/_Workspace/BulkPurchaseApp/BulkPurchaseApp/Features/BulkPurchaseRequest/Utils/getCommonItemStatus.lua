-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Features.BulkPurchaseRequest.Utils.getCommonItemStatus
-- Decompile time: 0.66 ms

return function(a1) -- Line: 3; types: a1: table
    local v1 = nil
    local v2 = nil
    local v3 = nil

    for i, j in a1, v2, v3 do
        if v1 ~= nil and j ~= v1 then
            return nil
        end

        if v1 == nil then
            v1 = j
        end
    end

    return v1
end