-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.shop_new.frame.options.products.options.opt2.subscriptionpurchase
-- Decompile time: 3.32 ms

local v1
local MarketplaceService = game:GetService("MarketplaceService")
local LocalPlayer = game.Players.LocalPlayer
local SubscriptionStatus = game:GetService("ReplicatedStorage"):WaitForChild("SubscriptionStatus")
local u112 = (script.Parent:WaitForChild("amt")):WaitForChild("text")
local u115 = nil

local function formatHours(a1) -- Line: 13
    if a1 < 1 then
        return string.format("%dm", (math.floor(a1 * 60)))
    end

    local v1 = math.floor(a1 / 24)
    local v2 = math.floor(a1 % 24)

    if v1 > 0 then
        return string.format("%dd, %dh", v1, v2)
    end

    return string.format("%dh", v2)
end

local function premDo() -- Line: 30; upvalues: u112 (val), u115 (ref), formatHours (val)
    local v1 = u115 and (" (%*)"):format((formatHours(u115))) or ""
    u112.Text = "SUBSCRIBED" .. v1
end

local function nosub() -- Line: 34; upvalues: u112 (val)
    u112.Text = "<font color=\"rgb(0, 255, 0)\"><i>$</i></font> SUBSCRIPTION"
end

function ownssubscription() -- Line: 38; upvalues: SubscriptionStatus (val), u115 (ref)
    local v1, v2 = SubscriptionStatus:InvokeServer()
    u115 = v2

    return {v1, v2}
end

if not ownssubscription()[1] then
    u112.Text = "<font color=\"rgb(0, 255, 0)\"><i>$</i></font> SUBSCRIPTION"
else
    v1 = u115 and (" (%*)"):format((formatHours(u115))) or ""
    u112.Text = "SUBSCRIBED" .. v1
end

script.Parent.MouseButton1Click:Connect(function() -- Line: 52; upvalues: MarketplaceService (val), LocalPlayer (val)
    if not ownssubscription()[1] then
        MarketplaceService:PromptSubscriptionPurchase(LocalPlayer, "EXP-2974243236280533262")
        warn("Prompted Subscription purchase")
    end
end)

MarketplaceService.PromptSubscriptionPurchaseFinished:Connect(function(a1, a2, a3)
    -- Line: 59
    -- upvalues: u112 (val), u115 (ref), formatHours (val)
    if not ownssubscription()[1] then
        u112.Text = "<font color=\"rgb(0, 255, 0)\"><i>$</i></font> SUBSCRIPTION"
        return
    end

    local v1 = u115 and (" (%*)"):format((formatHours(u115))) or ""
    u112.Text = "SUBSCRIBED" .. v1
end)

;(game:GetService("Players")).UserSubscriptionStatusChanged:Connect(function(a1, a2)
    -- Line: 67
    -- upvalues: u112 (val), u115 (ref), formatHours (val)
    if not ownssubscription()[1] then
        u112.Text = "<font color=\"rgb(0, 255, 0)\"><i>$</i></font> SUBSCRIPTION"
        return
    end

    local v1 = u115 and (" (%*)"):format((formatHours(u115))) or ""
    u112.Text = "SUBSCRIBED" .. v1
end)

while task.wait(5) do
    if not ownssubscription()[1] then
        u112.Text = "<font color=\"rgb(0, 255, 0)\"><i>$</i></font> SUBSCRIPTION"
    else
        v1 = u115 and (" (%*)"):format((formatHours(u115))) or ""
        u112.Text = "SUBSCRIBED" .. v1
    end
end