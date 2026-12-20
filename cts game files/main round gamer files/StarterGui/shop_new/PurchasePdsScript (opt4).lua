-- Script path: game:GetService("StarterGui").shop_new.frame.options.quid.options.opt4.PurchasePdsScript
-- Decompile time: 2.74 ms

local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")

local function promptPurchase() -- Line: 6; upvalues: Players (val), MarketplaceService (val)
    MarketplaceService:PromptProductPurchase(Players.LocalPlayer, 1275482420)
    print(15)
end

script.Parent.MouseButton1Click:Connect(function() -- Line: 12; upvalues: Players (val), MarketplaceService (val)
    MarketplaceService:PromptProductPurchase(Players.LocalPlayer, 1275482420)
    print(15)
end)