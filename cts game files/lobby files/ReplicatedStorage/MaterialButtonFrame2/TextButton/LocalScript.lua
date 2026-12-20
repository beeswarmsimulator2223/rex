-- Script path: game:GetService("ReplicatedStorage").MaterialButtonFrame2.TextButton.LocalScript
-- Decompile time: 8.61 ms

game:GetService("RunService")

local Left = game.Players.LocalPlayer.PlayerGui.Garage.InvFrame.Left
local u17 = require(game.ReplicatedStorage.MultModule)
local Name = script.Parent.Parent.Name

script.Parent.MouseButton1Click:Connect(function() -- Line: 9; upvalues: Left (val), Name (val), u17 (val)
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
    v2 = Name:gsub(" ", "_")

    if v2 == "Coal" then
        v1.Image = "rbxassetid://17113055678"
    elseif v2 == "Iron" then
        v1.Image = "rbxassetid://17113102868"
    elseif v2 == "Iron_Ore" then
        v1.Image = "rbxassetid://17113102581"
    elseif v2 == "Steel" then
        v1.Image = "rbxassetid://17113103928"
    elseif v2 == "Aluminium" then
        v1.Image = "rbxassetid://17113103736"
    elseif v2 == "Bauxite" then
        v1.Image = "rbxassetid://17113103304"
    elseif v2 == "Copper" then
        v1.Image = "rbxassetid://17113104482"
    elseif v2 == "Copper_Ore" then
        v1.Image = "rbxassetid://17113104176"
    elseif v2 == "Titanium" then
        v1.Image = "rbxassetid://17113104914"
    elseif v2 == "Titanium_Ore" then
        v1.Image = "rbxassetid://17113104737"
    elseif v2 == "Silicon" then
        v1.Image = "rbxassetid://17113105668"
    elseif v2 == "Chromium" then
        v1.Image = "rbxassetid://17122251256"
    elseif v2 == "Chromite" then
        v1.Image = "rbxassetid://17113073269"
    elseif v2 == "Resin" then
        v1.Image = "rbxassetid://17122211440"
    elseif v2 == "Gyroscope" then
        v1.Image = "rbxassetid://17125125466"
    elseif v2 == "Stabiliser" then
        v1.Image = "rbxassetid://17125241901"
    elseif v2 == "Carbon_Fibre" then
        v1.Image = "rbxassetid://17125242503"
    elseif v2 == "Circuitry" then
        v1.Image = "rbxassetid://17125125893"
    elseif v2 == "Ceramic" then
        v1.Image = "rbxassetid://17125242888"
    elseif v2 == "Composite" then
        v1.Image = "rbxassetid://17125589093"
    elseif v2 == "Camera_Module" then
        v1.Image = "rbxassetid://17122212199"
    elseif v2 == "Laser_Module" then
        v1.Image = "rbxassetid://17125589385"
    elseif v2 == "Radar_Module" then
        v1.Image = "rbxassetid://17125589665"
    elseif v2 == "IR_Camera_Module" then
        v1.Image = "rbxassetid://17122211790"
    elseif v2 == "Computer_Systems" then
        v1.Image = "rbxassetid://17125590038"
    elseif v2 == "Cyberware" then
        v1.Image = "rbxassetid://17122211115"
    elseif v2 ~= "Ultra Rare Item" then
        v1.Image = "rbxassetid://7227741150"
    end

    v1.BackgroundTransparency = 1
    Left.FrameRight.ForgeBtn10.Text = "Forge"
    v1 = Instance.new("TextLabel", Left.FrameRight.Frame)
    v1.TextXAlignment = Enum.TextXAlignment.Center
    v1.Size = UDim2.new(1, 0, 0.05, 0)
    v1.TextScaled = true
    v1.Text = v2:gsub("_", " ")
    v1.BackgroundTransparency = 1
    v1.Font = Enum.Font.GothamBold
    v1.TextColor3 = Color3.fromRGB(200, 200, 200)
    local v3, v4 = u17.ForgeReceipe(Name)

    if not v3 then
        Left.FrameRight.ForgeBtn.Visible = false
        Left.FrameRight.ForgeBtn10.Visible = false

        return
    end

    Left.FrameRight.ForgeBtn.Visible = true
    Left.FrameRight.ForgeBtn10.Visible = true

    Left.FrameRight.ForgeBtn:SetAttribute("Item", Name)
    Left.FrameRight.ForgeBtn10:SetAttribute("Item", Name)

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