-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Models.CollectibleInstance
-- Decompile time: 0.40 ms

return {
    new = function() -- Line: 13
        return {}
    end,
    fromGetCollectibleItemInstances = function(a1) -- Line: 19
        return {
            collectibleInstanceId = a1.collectibleInstanceId,
            collectibleItemId = a1.collectibleItemId,
            collectibleProductId = a1.collectibleProductId,
            serialNumber = a1.serialNumber,
            instanceState = a1.instanceState,
            saleState = a1.saleState,
            price = a1.price,
        }
    end,
}