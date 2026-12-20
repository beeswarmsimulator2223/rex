-- Script path: game:GetService("ReplicatedStorage").BlueprintButtonFrame.TextButton.Frame.Frame.Container.Mater.TextLabel.MouseoverUltra
-- Decompile time: 10.23 ms

require(game.ReplicatedStorage:WaitForChild("PlusUltraModule"))

local LocalPlayer = game.Players.LocalPlayer
local u11 = ""

local function createTextLabel(a1, a2, a3) -- Line: 5
    local v1 = Instance.new("TextButton", a1)
    v1.RichText = true
    v1.TextScaled = true
    v1.ZIndex = 10000
    v1.BackgroundTransparency = 0.5
    v1.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
    v1.Text = " " .. a3 .. " "
    v1.Size = UDim2.new(1, 0, 0, 36)
    v1.Font = Enum.Font.Gotham
    v1.TextXAlignment = Enum.TextXAlignment.Left
    v1.TextColor3 = Color3.new(1, 0.172549, 0.85098)
    local v2 = Instance.new("UICorner", v1)
    v2.CornerRadius = UDim.new(0.1, 0)

    return v1
end

local function addModulePrefix(a1, a2) -- Line: 23
    local v1 = a1:sub(0, 1)
    local v2 = a2 or a1:sub(2, #a1)
    local v3 = a1:sub(2, #a1)

    if v1 == "1" then
        v2 = "Hull: " .. v2
    elseif v1 == "2" then
        v2 = "Turret: " .. v2
    elseif v1 == "3" then
        v2 = "Gun: " .. v2
    elseif v1 == "4" then
        v2 = "Decor: " .. v2
    elseif v1 == "5" then
        v2 = "Camo: " .. v2
    end

    return v2, v1, v3
end

local u14 = {}
local PlusUltraModule = require(game.ReplicatedStorage.PlusUltraModule)
local MouseoverModuleLocal = require(game.ReplicatedStorage.MouseoverModuleLocal)
local Position = (workspace.SpawnNode2.CFrame * CFrame.Angles(0.5235987755982988, 3.6651914291880923, 0) * CFrame.new(0, 0, 35)).Position
local u49, u50 = CFrame.new(Position, workspace.SpawnNode2.Position):ToOrientation()

script.Parent.MouseButton1Click:Connect(function()
    -- Line: 50
    -- upvalues: LocalPlayer (val), PlusUltraModule (val), MouseoverModuleLocal (val), u11 (ref), u14 (val)
    -- upvalues: addModulePrefix (val), createTextLabel (val), Position (val), u50 (val), u49 (val)
    if LocalPlayer.PlayerGui.Garage:FindFirstChild("PopFrame") then
        LocalPlayer.PlayerGui.Garage.PopFrame:Destroy()
    end

    if script.Parent.Parent.Name == "Ultra Rare Item" then
        local _next_6, _next_7, _next_8, v1, v2, v3, v4, v5, v6, v7, v8, v9
        local Attribute = script.Parent.Parent:GetAttribute("whar")
        local v10 = PlusUltraModule[Attribute]()
        local v11 = {}
        local v12 = {}
        local v13, v14, v15 = MouseoverModuleLocal.getTbls()
        local _next = next
        local v16 = nil

        for k, v in _next, v13, v16 do
            v9 = v[2]
            v8 = v[1]
            v1 = v[3]
            v2 = v[4]
            v2 = v[5]
            v2 = v[6]
            v2 = v[7]
            v2 = v[8]
            _next_8 = next
            v4 = nil

            for k2, i in _next_8, v10, v4 do
                if i:sub(0, 1) == "1" then
                    v6 = #i

                    if v8 ~= i:sub(2, v6) or not v1 then
                        v6 = #i

                        if v8 == i:sub(2, v6) and not v1 then
                            table.insert(
                                v11,
                                {i, v9.DisplayName}
                            )
                        end
                    else
                        table.insert(
                            v12,
                            {i, v9.DisplayName}
                        )
                    end
                end
            end
        end

        local _next_2 = next
        v16 = nil

        for k3, j in _next_2, v14, v16 do
            v13 = j[2]
            v1 = j[1]
            v2 = j[3]
            v3 = j[4]
            v3 = j[5]
            v3 = j[6]
            _next_7 = next
            v5 = nil

            for k4, k5 in _next_7, v10, v5 do
                if k5:sub(0, 1) == "2" then
                    v7 = #k5

                    if v1 ~= k5:sub(2, v7) or not v2 then
                        v7 = #k5

                        if v1 == k5:sub(2, v7) and not v2 then
                            table.insert(
                                v11,
                                {k5, v13.DisplayName}
                            )
                        end
                    else
                        table.insert(
                            v12,
                            {k5, v13.DisplayName}
                        )
                    end
                end
            end
        end

        local _next_3 = next
        local v17 = v15
        v16 = nil

        for k6, n in _next_3, v17, v16 do
            v14 = n[2]
            v1 = n[1]
            v2 = n[3]
            v3 = n[4]
            v3 = n[5]
            _next_6 = next
            v5 = nil

            for k7, m in _next_6, v10, v5 do
                if m:sub(0, 1) == "3" then
                    v7 = #m

                    if v1 ~= m:sub(2, v7) or not v2 then
                        v7 = #m

                        if v1 == m:sub(2, v7) and not v2 then
                            table.insert(
                                v11,
                                {m, v14.DisplayName}
                            )
                        end
                    else
                        table.insert(
                            v12,
                            {m, v14.DisplayName}
                        )
                    end
                end
            end
        end

        v15 = #v11 + #v12

        if u11 ~= Attribute then
            u11 = Attribute
            local u82 = Instance.new("Frame", LocalPlayer.PlayerGui.Garage)
            u82.Name = "PopFrame"
            u82.ZIndex = 10000
            u82.BackgroundTransparency = 0.5
            u82.Style = Enum.FrameStyle.RobloxRound
            u82.AnchorPoint = Vector2.new(0.5, 0.5)
            u82.Position = UDim2.new(0.5, 0, 0.5, 0)
            u82.Size = UDim2.new(0.3, 0, 0, v15 * 36 + 16)
            local v18 = Instance.new("TextButton", u82)
            v18.RichText = true
            v18.TextScaled = true
            v18.ZIndex = 10000
            v18.BackgroundTransparency = 1
            v18.Text = "❌"
            v18.Size = UDim2.new(0, 36, 0, -36)
            v18.Position = UDim2.new(1, 0, 0, 0)

            table.insert(
                u14,
                (v18.MouseButton1Click:Connect(function() -- Line: 137; upvalues: u82 (val)
                    u82:Destroy()
                end))
            )

            v17 = Instance.new("Frame", u82)
            v17.Size = UDim2.new(1, 0, 1, 0)
            v17.BackgroundTransparency = 1
            v17.ZIndex = 10000
            v18 = Instance.new("UIListLayout", v17)
            v18.Padding = UDim.new(0, 0)
            v18.FillDirection = Enum.FillDirection.Vertical

            for k8, i5 in next, v11 do
                v3, u209, u210 = addModulePrefix(i5[1], i5[2])
                table.insert(
                    u14,
                    ((createTextLabel(v17, v15, v3)).MouseButton1Click:Connect(function()
                        -- Line: 154
                        -- upvalues: Position (upval), u50 (upval), u49 (upval), u210 (val), LocalPlayer (upval)
                        -- upvalues: u209 (val)
                        shared.closeBtnClicked()

                        shared.xPos = Position.X
                        shared.yPos = Position.Y
                        shared.zPos = Position.Z
                        local _shared = shared
                        _shared.xAngle = math.deg(u50)
                        local _shared_2 = shared
                        _shared_2.yAngle = math.deg(u49)
                        _G.inspectmodel = u210
                        workspace.CurrentCamera.FieldOfView = 48

                        if LocalPlayer.PlayerGui.Garage:FindFirstChild("PopFrame") then
                            LocalPlayer.PlayerGui.Garage.PopFrame:Destroy()
                        end

                        if u209 == "1" then
                            game.ReplicatedStorage.CloneModules:FireServer(u210, "Hull")
                        elseif u209 == "2" then
                            game.ReplicatedStorage.CloneModules:FireServer(u210, "Turret")
                        elseif u209 == "3" then
                            game.ReplicatedStorage.CloneModules:FireServer(u210, "Gun")
                        end

                        return nil
                    end))
                )
            end

            for k9, i6 in next, v12 do
                v3, u181, u182 = addModulePrefix(i6[1], i6[2])
                table.insert(
                    u14,
                    ((createTextLabel(v17, v15, "<s>" .. v3 .. "</s>")).MouseButton1Click:Connect(function()
                        -- Line: 183
                        -- upvalues: Position (upval), u50 (upval), u49 (upval), u182 (val), LocalPlayer (upval)
                        -- upvalues: u181 (val)
                        shared.closeBtnClicked()

                        shared.xPos = Position.X
                        shared.yPos = Position.Y
                        shared.zPos = Position.Z
                        local _shared = shared
                        _shared.xAngle = math.deg(u50)
                        local _shared_2 = shared
                        _shared_2.yAngle = math.deg(u49)
                        _G.inspectmodel = u182
                        workspace.CurrentCamera.FieldOfView = 48

                        if LocalPlayer.PlayerGui.Garage:FindFirstChild("PopFrame") then
                            LocalPlayer.PlayerGui.Garage.PopFrame:Destroy()
                        end

                        if u181 == "1" then
                            game.ReplicatedStorage.CloneModules:FireServer(u182, "Hull")
                        elseif u181 == "2" then
                            game.ReplicatedStorage.CloneModules:FireServer(u182, "Turret")
                        elseif u181 == "3" then
                            game.ReplicatedStorage.CloneModules:FireServer(u182, "Gun")
                        end

                        return nil
                    end))
                )
            end

            return
        end

        u11 = ""
    end
end)

game.ReplicatedStorage.clrstuff.OnClientEvent:Once(function() -- Line: 215; upvalues: u14 (val)
    for k, v in next, u14 do
        v:Disconnect()

        u14[k] = nil
    end
end)