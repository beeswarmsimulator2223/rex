-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.shop_new.frame.options.quid2.options.opt1.PurchasePdsScript
-- Decompile time: 0.74 ms

local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")

local function promptPurchase() -- Line: 6; upvalues: Players (val), MarketplaceService (val)
    MarketplaceService:PromptProductPurchase(Players.LocalPlayer, 3516863725)
    print(15)
end

script.Parent.MouseButton1Click:Connect(function() -- Line: 12; upvalues: Players (val), MarketplaceService (val)
    (game.ReplicatedStorage:WaitForChild("plrcheck")):InvokeServer(nil, true, true)
    MarketplaceService:PromptProductPurchase(Players.LocalPlayer, 3516863725)
    print(15)
end)