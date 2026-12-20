-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.shop_new.frame.options.products.options.opt1.pluspurchase
-- Decompile time: 0.92 ms

local MarketplaceService = game:GetService("MarketplaceService")
local LocalPlayer = game.Players.LocalPlayer
local text = (script.Parent:WaitForChild("amt")):WaitForChild("text")

local function premDo() -- Line: 6; upvalues: text (val)
    text.Text = " SUBSCRIBED"
end

if LocalPlayer.MembershipType == Enum.MembershipType.Premium then
    text.Text = " SUBSCRIBED"
end

script.Parent.MouseButton1Click:Connect(function() -- Line: 14; upvalues: LocalPlayer (val), MarketplaceService (val)
    if LocalPlayer.MembershipType ~= Enum.MembershipType.Premium then
        MarketplaceService:PromptRobloxSubscriptionPurchase(LocalPlayer)
    end
end)

MarketplaceService.PromptPremiumPurchaseFinished:Connect(function()
    -- Line: 20
    -- upvalues: LocalPlayer (val), text (val)
    if LocalPlayer.MembershipType == Enum.MembershipType.Premium
        or game:GetService("RunService"):IsStudio() then
        text.Text = " SUBSCRIBED"
    end
end)