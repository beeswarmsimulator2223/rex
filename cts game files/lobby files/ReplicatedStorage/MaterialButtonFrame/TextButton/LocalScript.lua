-- Script path: game:GetService("ReplicatedStorage").MaterialButtonFrame.TextButton.LocalScript
-- Decompile time: 8.46 ms

game:GetService("RunService")

local Left = game.Players.LocalPlayer.PlayerGui.Garage.InvFrame.Left
local u17 = require(game.ReplicatedStorage.MultModule)

script.Parent.MouseButton1Click:Connect(function() -- Line: 7; upvalues: Left (val), u17 (val)
    local _next = next
    local Children, Children_2 = Left.FrameRight.Frame:GetChildren()

    for k, v in _next, Children, Children_2 do
        if v:IsA("GuiObject") then
            v:Destroy()
        end
    end

    Left.FrameRight.InspectBtn.Visible = false
    Left.FrameRight.CraftBtn.Visible = false
    Left.FrameRight.CrateBtn1.Visible = false
    Left.FrameRight.CrateBtn10.Visible = false

    Left.FrameRight.ForgeBtn:SetAttribute("Item", nil)
    Left.FrameRight.ForgeBtn10:SetAttribute("Item", nil)

    local v1 = Instance.new("ImageLabel", Left.FrameRight.Frame)
    local v2 = Instance.new("UICorner", v1)
    v2.CornerRadius = UDim.new(0.05, 0)
    v1.Size = UDim2.new(1, 0, 1, 0)
    v1.SizeConstraint = Enum.SizeConstraint.RelativeXX
    local Name = script.Parent.Parent.Name

    if Name == "Coal" then
        v1.Image = "rbxassetid://17113055678"
    elseif Name == "Iron" then
        v1.Image = "rbxassetid://17113102868"
    elseif Name == "Iron_Ore" then
        v1.Image = "rbxassetid://17113102581"
    elseif Name == "Steel" then
        v1.Image = "rbxassetid://17113103928"
    elseif Name == "Aluminium" then
        v1.Image = "rbxassetid://17113103736"
    elseif Name == "Bauxite" then
        v1.Image = "rbxassetid://17113103304"
    elseif Name == "Copper" then
        v1.Image = "rbxassetid://17113104482"
    elseif Name == "Copper_Ore" then
        v1.Image = "rbxassetid://17113104176"
    elseif Name == "Titanium" then
        v1.Image = "rbxassetid://17113104914"
    elseif Name == "Titanium_Ore" then
        v1.Image = "rbxassetid://17113104737"
    elseif Name == "Silicon" then
        v1.Image = "rbxassetid://17113105668"
    elseif Name == "Chromium" then
        v1.Image = "rbxassetid://17122251256"
    elseif Name == "Chromite" then
        v1.Image = "rbxassetid://17113073269"
    elseif Name == "Resin" then
        v1.Image = "rbxassetid://17122211440"
    elseif Name == "Gyroscope" then
        v1.Image = "rbxassetid://17125125466"
    elseif Name == "Stabiliser" then
        v1.Image = "rbxassetid://17125241901"
    elseif Name == "Carbon_Fibre" then
        v1.Image = "rbxassetid://17125242503"
    elseif Name == "Circuitry" then
        v1.Image = "rbxassetid://17125125893"
    elseif Name == "Ceramic" then
        v1.Image = "rbxassetid://17125242888"
    elseif Name == "Composite" then
        v1.Image = "rbxassetid://17125589093"
    elseif Name == "Camera_Module" then
        v1.Image = "rbxassetid://17122212199"
    elseif Name == "Laser_Module" then
        v1.Image = "rbxassetid://17125589385"
    elseif Name == "Radar_Module" then
        v1.Image = "rbxassetid://17125589665"
    elseif Name == "IR_Camera_Module" then
        v1.Image = "rbxassetid://17122211790"
    elseif Name == "Computer_Systems" then
        v1.Image = "rbxassetid://17125590038"
    elseif Name == "Cyberware" then
        v1.Image = "rbxassetid://17122211115"
    elseif Name ~= "Ultra Rare Item" then
        v1.Image = "rbxassetid://7227741150"
    end

    v1.BackgroundTransparency = 1
    Left.FrameRight.ForgeBtn10.Text = "Forge"
    v1 = Instance.new("TextLabel", Left.FrameRight.Frame)
    v1.TextXAlignment = Enum.TextXAlignment.Center
    v1.Size = UDim2.new(1, 0, 0.05, 0)
    v1.TextScaled = true
    v1.Text = Name:gsub("_", " ")
    v1.BackgroundTransparency = 1
    v1.Font = Enum.Font.GothamBold
    v1.TextColor3 = Color3.fromRGB(200, 200, 200)
    local v3, v4 = u17.ForgeReceipe(script.Parent.Parent.Name)

    if not v3 then
        Left.FrameRight.ForgeBtn.Visible = false
        Left.FrameRight.ForgeBtn10.Visible = false

        return
    end

    Left.FrameRight.ForgeBtn.Visible = true
    Left.FrameRight.ForgeBtn10.Visible = true

    Left.FrameRight.ForgeBtn:SetAttribute("Item", script.Parent.Parent.Name)
    Left.FrameRight.ForgeBtn10:SetAttribute("Item", script.Parent.Parent.Name)

    local v5 = Instance.new("Frame", Left.FrameRight.Frame)
    v5.Size = UDim2.new(0.9, 0, 0, 1)
    v5.BackgroundColor3 = Color3.new(200, 200, 200)
    v5.BorderSizePixel = 0
    local _next_2 = next
    local v6 = nil

    for k2, i in _next_2, v4, v6 do
        v5 = Instance.new("Frame", Left.FrameRight.Frame)
        v5.Size = UDim2.new(0, Left.FrameRight.Frame.AbsoluteSize.X * 0.8, 0, Left.FrameRight.Frame.AbsoluteSize.Y * 0.04)
        v5.BackgroundTransparency = 1
        v5.Name = k2
        v2 = Instance.new("TextLabel", v5)
        v2.Size = UDim2.new(1, 0, 1, 0)
        v2.TextXAlignment = Enum.TextXAlignment.Left
        v2.BackgroundTransparency = 1
        v2.TextScaled = true
        v2.Text = k2:gsub("_", " ")
        v2.TextColor3 = Color3.fromRGB(200, 200, 200)
        v2.Font = Enum.Font.Gotham
        v2 = Instance.new("TextLabel", v5)
        v2.Size = UDim2.new(1, 0, 1, 0)
        v2.TextXAlignment = Enum.TextXAlignment.Right
        v2.BackgroundTransparency = 1
        v2.TextScaled = true
        v2.RichText = true
        v2.TextColor3 = Color3.fromRGB(200, 200, 200)
        v2.Name = "Qty"

        if not (i <= shared.invtbl.materials[k2]) then
            v2.Text = "<font color= \"rgb(209, 67, 54)\">"
                .. shared.invtbl.materials[k2] .. "</font>" .. "/" .. i
        else
            v2.Text = "<font color= \"rgb(117, 172, 35)\">"
                .. shared.invtbl.materials[k2] .. "</font>" .. "/" .. i
        end

        v2.Font = Enum.Font.Gotham
    end
end)