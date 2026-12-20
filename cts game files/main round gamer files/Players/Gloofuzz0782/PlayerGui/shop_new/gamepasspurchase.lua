-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.shop_new.frame.options.products.options.opt3.gamepasspurchase
-- Decompile time: 1.03 ms

local MarketplaceService = game:GetService("MarketplaceService")
local LocalPlayer = game.Players.LocalPlayer
local text = (script.Parent:WaitForChild("amt")):WaitForChild("text")

local function premDo() -- Line: 8; upvalues: text (val)
    text.Text = "OWNED"
end

if MarketplaceService:UserOwnsGamePassAsync(LocalPlayer.UserId, 21359067) then
    text.Text = "OWNED"
end

script.Parent.MouseButton1Click:Connect(function() -- Line: 16; upvalues: MarketplaceService (val), LocalPlayer (val)
    MarketplaceService:PromptGamePassPurchase(LocalPlayer, 21359067)
    warn("Prompted Gamepass purchase")
end)

MarketplaceService.PromptGamePassPurchaseFinished:Connect(function(a1, a2, a3) -- Line: 21; upvalues: text (val)
    if a2 == 21359067 and a3 then
        text.Text = "OWNED"
    end
end)