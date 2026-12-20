-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.shop_new.frame.options.quid.options.opt3.PurchasePdsScript
-- Decompile time: 0.73 ms

local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")

local function promptPurchase() -- Line: 6; upvalues: Players (val), MarketplaceService (val)
    MarketplaceService:PromptProductPurchase(Players.LocalPlayer, 1275482423)
    print(15)
end

script.Parent.MouseButton1Click:Connect(function() -- Line: 12; upvalues: Players (val), MarketplaceService (val)
    MarketplaceService:PromptProductPurchase(Players.LocalPlayer, 1275482423)
    print(15)
end)