-- Script path: game:GetService("ReplicatedStorage").TextButtonTurrets.ConfirmPurchase.Confirm
-- Decompile time: 7.65 ms

repeat
    task.wait()
until script.Parent.Parent.Name ~= "TextButton"

local Name = script.Parent.Parent.Name

local function comma_value(a1) -- Line: 4
    local v1, v2
    local v3 = a1

    repeat
        v1, v2 = string.gsub(v3, "^(-?%d+)(%d%d%d)", "%1,%2")
        k = v2
        v3 = v1
    until k == 0

    return v3
end

script.Parent.No.MouseButton1Click:Connect(function() -- Line: 15
    (game:GetService("TweenService")):Create(
        script.Parent,
        TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
        {Position = UDim2.new(1, 0, 0, 0)}
    ):Play()
end)

local UICorner = script.Parent.UICorner
UICorner.CornerRadius = UDim.new(0, script.Parent.AbsoluteSize.X / 20)
local u30 = false
local Position = (workspace.SpawnNode2.CFrame * CFrame.Angles(0.5235987755982988, 3.6651914291880923, 0) * CFrame.new(0, 0, 35)).Position
local u55, u56 = CFrame.new(Position, workspace.SpawnNode2.Position):ToOrientation()

script.Parent.Parent.MouseButton1Click:Connect(function()
    -- Line: 25
    -- upvalues: Name (val), Position (val), u56 (val), u55 (val)
    require(game.ReplicatedStorage.LocalFuncs).PlaySound("Click")

    if not script.Parent.Parent:GetAttribute("Owned")
        and not table.find(shared.invtbl.blueprints.turrets, Name) then
        (game:GetService("TweenService")):Create(
            script.Parent,
            TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
            {Position = UDim2.new(0, 0, 0, 0)}
        ):Play()
        return
    end

    shared.closeBtnClicked()

    shared.xPos = Position.X
    shared.yPos = Position.Y
    shared.zPos = Position.Z
    shared.xAngle = math.deg(u56)
    shared.yAngle = math.deg(u55)
    workspace.CurrentCamera.FieldOfView = 48
    _G.inspectmodel = Name

    ;(game:GetService("TweenService")):Create(
        script.Parent.Parent,
        TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
        {Position = UDim2.new(1, 0, 0, 0)}
    ):Play()

    game.ReplicatedStorage.CloneModules:FireServer(Name, "Turret")
end)

if script.Parent.Parent:GetAttribute("PreReq") then
    return
end

local TextLabel = script.Parent.TextLabel
TextLabel.Text = "Purchase <b>"
    .. Name
        .. "</b> for " .. (comma_value(script.Parent.Parent:GetAttribute("Yen"))) .. " 💴?"

if not string.find(script.Parent.Parent.Parent.Parent.Parent.Parent.Name, "Crafting") then
    local TextLabel_3 = script.Parent.TextLabel
    TextLabel_3.Text = "Purchase <b>"
        .. Name
            .. "</b> for " .. (comma_value(script.Parent.Parent:GetAttribute("Yen"))) .. " 💴?"
else
    local TextLabel_2 = script.Parent.TextLabel
    TextLabel_2.Text = "Purchase <b>"
        .. Name
            .. "</b> blueprint for "
                .. (comma_value(script.Parent.Parent:GetAttribute("Yen"))) .. " 💴?"
end

script.Parent.Yes.MouseButton1Click:Connect(function() -- Line: 53; upvalues: u30 (ref), Name (val)
    if u30 == false then
        u30 = true
        script.Parent.TextLabel.Text = "Working..."

        task.delay(
            3.5,
            function() -- Line: 57; upvalues: u30 (upval)
                u30 = false
            end
        )

        game.ReplicatedStorage.PurchaseHandler:FireServer(math.random(), "Turrets", Name)
    end
end)

game.ReplicatedStorage.Server2Client.OnClientEvent:Connect(function(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10)
    -- Line: 64
    -- upvalues: Name (val), comma_value (val)
    if a10 then
        return
    end

    if Name == a7 then
        if a1 == true then
            script.Parent.TextLabel.Text = "Success!"
            require(game.ReplicatedStorage.LocalFuncs).PlaySound("Success")

            task.delay(
                1,
                function() -- Line: 73
                    (game:GetService("TweenService")):Create(
                        script.Parent,
                        TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                        {Position = UDim2.new(1, 0, 0, 0)}
                    ):Play()
                end
            )

            return
        end

        local u66 = if not string.find(script.Parent.Parent.Parent.Parent.Parent.Parent.Name, "Crafting") then
            "Purchase <b>"
                .. Name
                    .. "</b> for "
                        .. (comma_value(script.Parent.Parent:GetAttribute("Yen"))) .. " 💴?"
        else
            "Purchase <b>"
                .. Name
                    .. "</b> blueprint for "
                        .. (comma_value(script.Parent.Parent:GetAttribute("Yen"))) .. " 💴?"
        script.Parent.TextLabel.Text = "Not enough currency!"

        require(game.ReplicatedStorage.LocalFuncs).PlaySound("Error")

        task.delay(
            3,
            function() -- Line: 86; upvalues: u66 (ref)
                (game:GetService("TweenService")):Create(
                    script.Parent,
                    TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                    {Position = UDim2.new(1, 0, 0, 0)}
                ):Play()

                task.wait(0.5)

                script.Parent.TextLabel.Text = u66
            end
        )
    end
end)