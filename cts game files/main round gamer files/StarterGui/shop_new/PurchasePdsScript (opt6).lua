-- Script path: game:GetService("StarterGui").shop_new.frame.options.quid.options.opt6.PurchasePdsScript
-- Decompile time: 1.01 ms

local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")

local function promptPurchase() -- Line: 6; upvalues: Players (val), MarketplaceService (val)
    MarketplaceService:PromptProductPurchase(Players.LocalPlayer, 1275482418)
    print(15)
end

script.Parent.MouseButton1Click:Connect(function() -- Line: 12; upvalues: Players (val), MarketplaceService (val)
    MarketplaceService:PromptProductPurchase(Players.LocalPlayer, 1275482418)
    print(15)
end)