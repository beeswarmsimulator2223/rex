-- Script path: game:GetService("MaterialService")["Stepped Camo"].LockFrame.ConfirmPurchase.Confirm
-- Decompile time: 11.91 ms

repeat
    wait()
until shared.invtbl

local Parent = script.Parent.Parent.Parent
Parent.Visible = Parent:GetAttribute("Available")

local function findCamo() -- Line: 7; upvalues: Parent (val)
    local v1 = false
    local _next = next
    local misc2 = shared.invtbl.misctbl.misc2

    for k2, v in _next, misc2 do
        if Parent.Name == v then
            v1 = true
        end
    end

    if v1 then
        Parent.Visible = true
        Parent.LockFrame:Destroy()
    end

    return v1
end

local v1 = false
local _next = next
local misc2 = shared.invtbl.misctbl.misc2

for k2, v in _next, misc2 do
    if Parent.Name == v then
        v1 = true
    end
end

if v1 then
    Parent.Visible = true
    Parent.LockFrame:Destroy()
end

if not v1 then
    local function comma_value(a1) -- Line: 24
        local v1, v2
        local v3 = a1

        repeat
            v1, v2 = string.gsub(v3, "^(-?%d+)(%d%d%d)", "%1,%2")
            k = v2
            v3 = v1
        until k == 0

        return v3
    end

    local TextLabel = script.Parent.TextLabel
    TextLabel.Text = "Purchase <b>"
        .. Parent.Name .. "</b> for " .. (comma_value(Parent:GetAttribute("Pounds"))) .. " 💷?"
    local u53 = false

    Parent.MouseButton1Click:Connect(function() -- Line: 39; upvalues: Parent (val)
        require(game.ReplicatedStorage.LocalFuncs).PlaySound("Click")

        if not table.find(shared.invtbl.misctbl.misc2, Parent.Name) then
            (game:GetService("TweenService")):Create(
                script.Parent,
                TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                {Position = UDim2.new(0, 0, 0, 0)}
            ):Play()
        end
    end)

    script.Parent.No.MouseButton1Click:Connect(function() -- Line: 47
        (game:GetService("TweenService")):Create(
            script.Parent,
            TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
            {Position = UDim2.new(1, 0, 0, 0)}
        ):Play()
    end)

    script.Parent.Yes.MouseButton1Click:Connect(function() -- Line: 51; upvalues: u53 (ref), Parent (val)
        if u53 == false then
            u53 = true
            script.Parent.TextLabel.Text = "Working..."

            spawn(function() -- Line: 55; upvalues: u53 (upval)
                wait(3.5)

                u53 = false
            end)

            game.ReplicatedStorage.PurchaseHandler:FireServer(math.random(), "Camo", Parent.Name)
        end
    end)

    game.ReplicatedStorage.Server2Client.OnClientEvent:Connect(function(a1, a2, a3, a4, a5, a6, a7)
        -- Line: 63
        -- upvalues: Parent (val), comma_value (val)
        if Parent.Name == a7 then
            if a1 == true then
                script.Parent.TextLabel.Text = "Success!"
                require(game.ReplicatedStorage.LocalFuncs).PlaySound("Success")

                spawn(function() -- Line: 69; upvalues: Parent (upval)
                    wait(1)

                    ;(game:GetService("TweenService")):Create(
                        script.Parent,
                        TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                        {Position = UDim2.new(1, 0, 0, 0)}
                    ):Play()

                    local v1 = false
                    local _next = next
                    local misc2 = shared.invtbl.misctbl.misc2

                    for k2, v in _next, misc2 do
                        if Parent.Name == v then
                            v1 = true
                        end
                    end

                    if v1 then
                        Parent.Visible = true
                        Parent.LockFrame:Destroy()
                    end
                end)

                return
            end

            script.Parent.TextLabel.Text = "Not enough currency!"
            require(game.ReplicatedStorage.LocalFuncs).PlaySound("Error")

            spawn(function() -- Line: 78; upvalues: Parent (upval), comma_value (upval)
                wait(3)

                ;(game:GetService("TweenService")):Create(
                    script.Parent,
                    TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                    {Position = UDim2.new(1, 0, 0, 0)}
                ):Play()

                wait(0.5)

                local TextLabel = script.Parent.TextLabel
                TextLabel.Text = "Purchase <b>"
                    .. Parent.Name
                        .. "</b> for " .. (comma_value(Parent:GetAttribute("Pounds"))) .. " 💷?"
            end)
        end
    end)
end