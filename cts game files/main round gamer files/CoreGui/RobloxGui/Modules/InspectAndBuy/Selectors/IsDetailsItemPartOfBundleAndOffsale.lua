-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Selectors.IsDetailsItemPartOfBundleAndOffsale
-- Decompile time: 0.55 ms

return function(a1) -- Line: 4
    local assetId = a1.detailsInformation.assetId

    if assetId == nil then
        return nil
    end

    local v1 = a1.assets[assetId]

    return v1 and v1.parentBundleId ~= nil
end