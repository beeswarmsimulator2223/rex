-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.QuidShop
-- Decompile time: 13.16 ms

local currency, inventory, plrdata, v1
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Notification = require(ReplicatedStorage:WaitForChild("Notification"))
local Prompt = require(ReplicatedStorage:WaitForChild("Prompt"))
local u27 = Players.LocalPlayer:WaitForChild("PlayerGui")
local shop_new = u27:WaitForChild("shop_new")
local close = (shop_new:WaitForChild("frame")):WaitForChild("close")
local u40 = {{1000000000000, "T"}, {1000000000, "B"}, {1000000, "M"}, {1000, "K"}}
local u53 = {spawn = true, gameplay = true}
local u54 = {booster = "Lifetime Booster", subscription = "Monthly Booster"}
local u55 = {}

local function comma(a1) -- Line: 19
    local v1, v2
    local v3 = tostring(a1)

    repeat
        v1, v2 = v3:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
        v3 = v1
    until v2 == 0

    return v3
end

local function short(a1) -- Line: 28; upvalues: u40 (val)
    local v1, v2, v3, v4
    local v5 = math.floor((tonumber(a1)) or 0)
    local v6 = math.abs(v5)

    if v6 < 10000 then
        v6 = tostring(v5)

        repeat
            v1, v2 = v6:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
            v6 = v1
        until v2 == 0

        return v6
    end

    for i, j in u40 do
        v3 = math.abs(v5)

        if j[1] * 0.9995 <= v3 then
            v3 = v5 / j[1]
            v4 = string.format(if not (100 <= (math.abs(v3))) then if not (10 <= (math.abs(v3))) then "%.2f" else "%.1f" else "%.0f", v3)

            if v4:find("%.") then
                v4 = (v4:gsub("0+$", "")):gsub("%.$", "")
            end

            return v4 .. j[2]
        end
    end

    v6 = tostring(v5)

    repeat
        v1, v2 = v6:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
        v6 = v1
    until v2 == 0

    return v6
end

local function quidOf(a1) -- Line: 46
    local inventory = false

    if type(a1) == "table" then
        inventory = a1.inventory
    end

    local currency = false

    if type(inventory) == "table" then
        currency = inventory.currency
    end

    return type(currency) == "table" and tonumber(currency.secondarycurr) or nil
end

local function quidLabel(a1) -- Line: 52
    local top = a1 and a1:FindFirstChild("top")
    local right = top and top:FindFirstChild("right")
    local v1 = right and right:FindFirstChild("quid")
    local TextLabel = v1 and v1:FindFirstChild("TextLabel")

    return TextLabel and TextLabel:IsA("TextLabel") and TextLabel or nil
end

local function setQuid(a1) -- Line: 60; upvalues: u53 (val), quidLabel (val), u27 (val), short (val)
    local v1
    local v2 = tonumber(a1)

    if not v2 then
        return
    end

    shared.pds = v2
    shared.totalPounds2 = v2
    local plrdata = shared.plrdata
    local inventory = false

    if type(plrdata) == "table" then
        inventory = plrdata.inventory
    end

    local currency = false

    if type(inventory) == "table" then
        currency = inventory.currency
    end

    if type(currency) == "table" and tonumber(currency.secondarycurr) or nil then
        plrdata.inventory.currency.secondarycurr = v2
    end

    for i in u53 do
        v1 = quidLabel(u27:FindFirstChild(i))

        if v1 then
            v1.Text = ("💷 %*"):format((short(v2)))
        end
    end
end

local u61 = {}

local function layer(a1) -- Line: 81; upvalues: u27 (val), u61 (val), shop_new (val)
    local Notifications = u27:FindFirstChild("Notifications")

    if Notifications and Notifications:IsA("ScreenGui") then
        if a1 then
            local DisplayOrder = u61[Notifications] or Notifications.DisplayOrder
            u61[Notifications] = DisplayOrder
            Notifications.DisplayOrder = math.max(u61[Notifications], shop_new.DisplayOrder + 1)
        elseif u61[Notifications] then
            Notifications.DisplayOrder = u61[Notifications]
            u61[Notifications] = nil
        end

        return Notifications:FindFirstChild("Notifications")
    end

    return nil
end

local function open() -- Line: 96; upvalues: shop_new (val), u27 (val), u61 (val), Notification (val)
    local v1

    if shop_new.Enabled then
        return
    end

    shop_new.Enabled = true
    local Notifications = u27:FindFirstChild("Notifications")

    if not Notifications then
        v1 = nil
    elseif Notifications:IsA("ScreenGui") then
        local DisplayOrder = u61[Notifications] or Notifications.DisplayOrder
        u61[Notifications] = DisplayOrder
        Notifications.DisplayOrder = math.max(u61[Notifications], shop_new.DisplayOrder + 1)
        v1 = Notifications:FindFirstChild("Notifications")
    else
        v1 = nil
    end

    if v1 and game.Name:find("test") then
        Notification.New(
            v1,
            "PURCHASES MADE IN TEST SERVER <u>WILL NOT</u> CARRY OVER INTO MAIN GAME!",
            true,
            {TextColor3 = Color3.fromRGB(234, 0, 0)}
        )
    end
end

local function wire(a1) -- Line: 112; upvalues: u55 (val), u53 (val), open (val), shop_new (val), u27 (val), u61 (val)
    if not u55[a1] and a1:IsA("ScreenGui") and u53[a1.Name] then
        u55[a1] = true
        task.spawn(function() -- Line: 117; upvalues: a1 (val), open (upval)
            local top = a1:WaitForChild("top", 10)
            local right = top and top:WaitForChild("right", 10)
            local v1 = right and right:WaitForChild("morequid", 10)

            if v1 and v1:IsA("GuiButton") then
                v1.Activated:Connect(open)
            end
        end)

        if a1.Name == "spawn" then
            (a1:GetPropertyChangedSignal("Enabled")):Connect(function()
                -- Line: 126
                -- upvalues: a1 (val), shop_new (upval), u27 (upval), u61 (upval)
                if not a1.Enabled then
                    shop_new.Enabled = false
                    local Notifications = u27:FindFirstChild("Notifications")

                    if Notifications then
                        if not Notifications:IsA("ScreenGui") then
                            return
                        end

                        if u61[Notifications] then
                            Notifications.DisplayOrder = u61[Notifications]
                            u61[Notifications] = nil
                        end

                        Notifications:FindFirstChild("Notifications")
                    end
                end
            end)
        end
    end
end

for i, j in u27:GetChildren() do
    wire(j)
end

u27.ChildAdded:Connect(wire)

close.Activated:Connect(function() -- Line: 107; upvalues: shop_new (val), u27 (val), u61 (val)
    shop_new.Enabled = false
    local Notifications = u27:FindFirstChild("Notifications")

    if Notifications then
        if not Notifications:IsA("ScreenGui") then
            return
        end

        if u61[Notifications] then
            Notifications.DisplayOrder = u61[Notifications]
            u61[Notifications] = nil
        end

        Notifications:FindFirstChild("Notifications")
    end
end)

;(ReplicatedStorage:WaitForChild("QuidUpdate")).OnClientEvent:Connect(function(a1, a2, a3)
    -- Line: 141
    -- upvalues: Prompt (val), setQuid (val), u54 (val)
    if a2 == true then
        Prompt.Send({Title = "Quid purchase", Text = "Rejoin to receive your Quid.", Duration = 8})
        return
    end

    setQuid(a1)

    local v1 = u54[a2]

    if v1 then
        local v2
        local v3 = tonumber(a3) or 0
        local Send = Prompt.Send
        local v4 = {Duration = 8, Title = v1}

        if not (v3 > 0) then
            v2 = "Booster active."
        else
            local v5, v6
            local v7 = tostring(v3)

            repeat
                v5, v6 = v7:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
                v7 = v5
            until v6 == 0

            v2 = ("Booster active, %* Quid added."):format(v7) or "Booster active."
        end

        v4.Text = v2
        Send(v4)
    end
end)

;(ReplicatedStorage:WaitForChild("Award")).OnClientEvent:Connect(function(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 162
    -- upvalues: setQuid (val)
    setQuid(a7)
end)

ReplicatedStorage:WaitForChild("Loaded").OnClientEvent:Connect(function(a1) -- Line: 166
    local inventory = false

    if type(a1) == "table" then
        inventory = a1.inventory
    end

    local currency = false

    if type(inventory) == "table" then
        currency = inventory.currency
    end

    local v1 = type(currency) == "table" and tonumber(currency.secondarycurr) or nil

    if v1 then
        shared.pds = v1
    end
end)

while shared.pds == nil do
    plrdata = shared.plrdata
    inventory = false

    if type(plrdata) == "table" then
        inventory = plrdata.inventory
    end

    currency = false

    if type(inventory) == "table" then
        currency = inventory.currency
    end

    v1 = type(currency) == "table" and tonumber(currency.secondarycurr) or nil

    if v1 then
        shared.pds = v1
        return
    end

    task.wait(0.5)
end