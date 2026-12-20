-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.clearProductInfoCaches
-- Decompile time: 0.86 ms

local MarketplaceService = game:GetService("MarketplaceService")
return function() -- Line: 12; upvalues: MarketplaceService (val)
    pcall(function() -- Line: 14; upvalues: MarketplaceService (upval)
        MarketplaceService:clearProductInfoCaches()
    end)
end