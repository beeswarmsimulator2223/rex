-- Script path: game:GetService("ReplicatedStorage").SwapCrateFrame.SwapHandler
-- Decompile time: 10.43 ms

local u0 = {}
local Frame = script.Parent.Bottom.Frame
local Frame_2 = script.Parent.Top.Frame
local u9 = nil
local u10 = nil
local TradeBtn = script.Parent.TradeBtn
local LocalFuncs = require(game.ReplicatedStorage.LocalFuncs)
local Prompt = require(game.ReplicatedStorage:WaitForChild("Prompt"))
local u27 = {}
local u28 = {}
local _next = next
local Children, Children_2 = Frame:GetChildren()

for k2, v in _next, Children, Children_2 do
    if v:IsA("TextButton") then
        u27[v.LayoutOrder] = v
    end
end

local _next_2 = next
local Children_3, Children_4 = Frame_2:GetChildren()

for k3, i in _next_2, Children_3, Children_4 do
    if i:IsA("TextButton") then
        u28[i.LayoutOrder] = i
    end
end

local function comma_value(a1) -- Line: 23
    local v1, v2
    local v3 = a1

    repeat
        v1, v2 = string.gsub(v3, "^(-?%d+)(%d%d%d)", "%1,%2")
        k = v2
        v3 = v1
    until k == 0

    return v3
end

local function priceCrates() -- Line: 34; upvalues: u9 (ref), comma_value (val)
    local v1 = 1

    if tostring((typeof((tonumber(script.Parent.Qty.Text))))) == "number" then
        if u9 == "Common" then
            v1 = 15
        elseif u9 == "Uncommon" then
            v1 = 30
        elseif u9 == "Rare" then
            v1 = 45
        elseif u9 == "Epic" then
            v1 = 60
        elseif u9 == "Legendary" then
            v1 = 75
        elseif u9 == "Mythical" then
            v1 = 90
        end

        local pds = shared.pds

        if not (script.Parent.Qty.Text * v1 <= pds) then
            script.Parent.Top.Frame.Pounds.TextLabel.TextColor3 = Color3.fromRGB(202, 68, 67)
        else
            script.Parent.Top.Frame.Pounds.TextLabel.TextColor3 = Color3.fromRGB(17, 140, 79)
        end

        local TextLabel = script.Parent.Top.Frame.Pounds.TextLabel
        TextLabel.Text = (comma_value(tonumber(script.Parent.Qty.Text) * v1)) .. " 💷"
    end

    return v1
end

for k4, j in next, u28 do
    table.insert(
        u0,
        (j.MouseButton1Click:Connect(function()
            -- Line: 61
            -- upvalues: u28 (val), j (val), u10 (ref), u27 (val), u9 (ref), priceCrates (val)
            local _next = next
            local v1 = nil

            for k2, v in _next, u28, v1 do
                if k2 ~= j.LayoutOrder then
                    (game:GetService("TweenService")):Create(
                        v.UIStroke,
                        TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                        {Thickness = 0}
                    ):Play()
                elseif u10 ~= j.Name then
                    (game:GetService("TweenService")):Create(
                        v.UIStroke,
                        TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                        {Thickness = 3}
                    ):Play()

                    u10 = j.Name

                    for k3, i in next, u27 do
                        if k2 <= k3 then
                            (game:GetService("TweenService")):Create(
                                i.UIStroke,
                                TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                                {Thickness = 0}
                            ):Play()

                            if u9 == i.Name then
                                u9 = nil
                            end
                        end
                    end
                else
                    (game:GetService("TweenService")):Create(
                        v.UIStroke,
                        TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                        {Thickness = 0}
                    ):Play()

                    u10 = nil
                end
            end

            if u10 == "Pounds" and u9 then
                priceCrates()
                return
            end

            script.Parent.Top.Frame.Pounds.TextLabel.Text = " 💷"
        end))
    )
end

for k5, k6 in next, u27 do
    table.insert(
        u0,
        (k6.MouseButton1Click:Connect(function()
            -- Line: 93
            -- upvalues: k5 (val), u27 (val), k6 (val), u9 (ref), u28 (val), u10 (ref), priceCrates (val), Prompt (val)
            if not (k5 * 2 - 1 <= shared.maxTier) then
                Prompt.Send({
                    Title = "Not allowed!",
                    Text = "Crate tier above your max owned tier!",
                    Icon = "rbxassetid://5862224149",
                    Duration = 5,
                })
                return
            end

            local _next = next
            local v1 = nil

            for k2, v in _next, u27, v1 do
                if k2 ~= k6.LayoutOrder then
                    (game:GetService("TweenService")):Create(
                        v.UIStroke,
                        TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                        {Thickness = 0}
                    ):Play()
                elseif u9 ~= k6.Name then
                    (game:GetService("TweenService")):Create(
                        v.UIStroke,
                        TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                        {Thickness = 3}
                    ):Play()

                    u9 = k6.Name

                    for k3, i in next, u28 do
                        if k3 <= k2 then
                            (game:GetService("TweenService")):Create(
                                i.UIStroke,
                                TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                                {Thickness = 0}
                            ):Play()

                            if u10 == i.Name then
                                u10 = nil
                            end
                        end
                    end
                else
                    (game:GetService("TweenService")):Create(
                        v.UIStroke,
                        TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                        {Thickness = 0}
                    ):Play()

                    u9 = nil
                end
            end

            if u10 == "Pounds" and u9 then
                priceCrates()
                return
            end

            script.Parent.Top.Frame.Pounds.TextLabel.Text = " 💷"
        end))
    )
end

local u79 = true
local u80 = nil

table.insert(
    u0,
    (TradeBtn.MouseButton1Click:Connect(function()
        -- Line: 135
        -- upvalues: u79 (ref), u80 (ref), LocalFuncs (val), u9 (ref), u10 (ref), TradeBtn (val)
        if u79 then
            if u80 then
                u80:Disconnect()
            end

            LocalFuncs.PlaySound("Click")

            u79 = false

            if u9 and u10 then
                if tostring((typeof((tonumber(script.Parent.Qty.Text))))) ~= "number" then
                    TradeBtn.Text = "Input Qty!"
                    LocalFuncs.PlaySound("Error")
                else
                    TradeBtn.Text = "Working..."
                    game.ReplicatedStorage.TradeCrate:FireServer(math.random(), u9, u10, (tonumber(script.Parent.Qty.Text)))

                    u80 = game.ReplicatedStorage.TradeCrate.OnClientEvent:Connect(function(a1, a2)
                        -- Line: 144
                        -- upvalues: TradeBtn (upval), LocalFuncs (upval)
                        if a1 ~= "Success" then
                            TradeBtn.Text = "Error!"
                            LocalFuncs.PlaySound("Error")

                            return
                        end

                        for k2, v in next, a2 do
                            script.Parent.Parent.Parent.Parent.Frame.ScrollingFrameCra[k2].TextButton.Frame.Tier.Text = "Qty: "
                                .. v
                        end

                        TradeBtn.Text = "Success!"
                        LocalFuncs.PlaySound("Success")
                    end)
                end

                task.delay(
                    1,
                    function() -- Line: 160; upvalues: TradeBtn (upval), u79 (upval)
                        TradeBtn.Text = "Trade"
                        u79 = true

                        return nil
                    end
                )

                return
            end

            TradeBtn.Text = "Incomplete!"
            LocalFuncs.PlaySound("Error")

            task.delay(
                1,
                function() -- Line: 168; upvalues: TradeBtn (upval), u79 (upval)
                    TradeBtn.Text = "Trade"
                    u79 = true

                    return nil
                end
            )
        end
    end))
)

script.Parent.Qty.Changed:Connect(function(a1) -- Line: 178; upvalues: u9 (ref), u10 (ref), priceCrates (val)
    if tostring((typeof((tonumber(script.Parent.Qty.Text))))) == "number"
        and tostring(a1) == "Text" then
        if u9 and u10 == "Pounds" then
            priceCrates()
            return
        end

        script.Parent.Top.Frame.Pounds.TextLabel.Text = " 💷"
    end
end)

game.ReplicatedStorage.clrstuff.OnClientEvent:Once(function() -- Line: 188; upvalues: u0 (val)
    for k2, v in next, u0 do
        v:Disconnect()
    end
end)