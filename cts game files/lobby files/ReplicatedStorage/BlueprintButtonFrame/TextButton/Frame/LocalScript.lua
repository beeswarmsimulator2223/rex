-- Script path: game:GetService("ReplicatedStorage").BlueprintButtonFrame.TextButton.Frame.LocalScript
-- Decompile time: 10.14 ms

local u0 = nil
local u1 = 0
local u2 = 0
local RunService = game:GetService("RunService")
local Left = game.Players.LocalPlayer.PlayerGui.Garage.InvFrame.Left

script.Parent.MouseEnter:Connect(function() -- Line: 8; upvalues: u0 (ref), RunService (val), u1 (ref), u2 (ref)
    u0 = RunService.Heartbeat:Connect(function(a1) -- Line: 9; upvalues: u1 (upval), u2 (upval)
        u1 = u1 + a1

        if u1 >= 0.2 and u2 == 0 then
            u2 = u2 + 1
            ;(game:GetService("TweenService")):Create(
                script.Parent,
                TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                {Position = UDim2.new(0, 0, 1, 0)}
            ):Play()

            ;(game:GetService("TweenService")):Create(
                script.Parent.Parent.FrameBottom,
                TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                {Size = UDim2.new(1, 0, 1, 0)}
            ):Play()
        end
    end)
end)

script.Parent.MouseLeave:Connect(function() -- Line: 19; upvalues: u0 (ref), u1 (ref), u2 (ref)
    (game:GetService("TweenService")):Create(
        script.Parent,
        TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
        {Position = UDim2.new(0, 0, 1.7, 0)}
    ):Play()

    ;(game:GetService("TweenService")):Create(
        script.Parent.Parent.FrameBottom,
        TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
        {Size = UDim2.new(1, 0, 0.3, 0)}
    ):Play()

    if u0 then
        u0:Disconnect()
    end

    u1 = 0
    u2 = 0
end)

local function displayMod() -- Line: 29; upvalues: Left (val)
    local v1
    shared.ctC = 0
    local _next = next
    local Children, Children_2 = Left.FrameRight.Frame:GetChildren()

    for k, v in _next, Children, Children_2 do
        if v:IsA("GuiObject") then
            v:Destroy()
        end
    end

    local v2 = script.Parent.Parent.ViewportFrame:Clone()
    Left.FrameRight.CraftBtn:SetAttribute("cat", nil)
    Left.FrameRight.CraftBtn:SetAttribute("mod", nil)

    v2.Size = UDim2.new(1, 0, 0.5, 0)
    v2.SizeConstraint = Enum.SizeConstraint.RelativeXY
    v2.Parent = Left.FrameRight.Frame
    local v3 = script.Parent.ModuleName:Clone()
    v3.TextXAlignment = Enum.TextXAlignment.Center
    v3.Size = UDim2.new(1, 0, 0.05, 0)
    v3.Parent = Left.FrameRight.Frame

    if script.Parent.Parent.Parent.Parent.Name == "ScrollingFrameCra" then
        Left.FrameRight.InspectBtn.Visible = false
        Left.FrameRight.CraftBtn.Visible = false
        Left.FrameRight.CrateBtn1.Visible = true
        Left.FrameRight.CrateBtn10.Visible = true
        Left.FrameRight.ForgeBtn.Visible = false
        Left.FrameRight.ForgeBtn10.Visible = false
        v2.CurrentCamera = v2:FindFirstChild("Camera")
        v3 = (CFrame.new(v2:FindFirstChildWhichIsA("Model").PrimaryPart.CFrame.p))
            * CFrame.Angles(0, 3.6651914291880923, 0)
            * CFrame.Angles(-0.5235987755982988, 0, 0)
        v2.CurrentCamera.CFrame = v3 * CFrame.new(0, 0, 500)
    elseif script.Parent.Parent.Parent.Parent.Parent.Name ~= "ScrollingFrameBlu" then
        Left.FrameRight.InspectBtn.Visible = false
        Left.FrameRight.CraftBtn.Visible = false
        Left.FrameRight.CrateBtn1.Visible = false
        Left.FrameRight.CrateBtn10.Visible = false
        Left.FrameRight.ForgeBtn.Visible = false
        Left.FrameRight.ForgeBtn10.Visible = false
    else
        Left.FrameRight.InspectBtn.Visible = true

        if not string.find(script.Parent.ModuleName.Text, "✅") then
            Left.FrameRight.CraftBtn.Visible = true
            ;(game:GetService("TweenService")):Create(
                Left.FrameRight.CraftBtn,
                TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                {TextTransparency = 0}
            ):Play()

            ;(game:GetService("TweenService")):Create(
                Left.FrameRight.CraftBtn,
                TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                {Position = UDim2.new(0.75, 0, 1, 0)}
            ):Play()

            ;(game:GetService("TweenService")):Create(
                Left.FrameRight.InspectBtn,
                TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                {Position = UDim2.new(0.25, 0, 1, 0)}
            ):Play()
        else
            (game:GetService("TweenService")):Create(
                Left.FrameRight.CraftBtn,
                TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                {TextTransparency = 1}
            ):Play()

            task.delay(
                0.3,
                function() -- Line: 61; upvalues: Left (upval)
                    Left.FrameRight.CraftBtn.Visible = false
                end
            )

            ;(game:GetService("TweenService")):Create(
                Left.FrameRight.CraftBtn,
                TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                {Position = UDim2.new(0.5, 0, 1, 0)}
            ):Play()

            ;(game:GetService("TweenService")):Create(
                Left.FrameRight.InspectBtn,
                TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                {Position = UDim2.new(0.5, 0, 1, 0)}
            ):Play()
        end

        Left.FrameRight.CrateBtn1.Visible = false
        Left.FrameRight.CrateBtn10.Visible = false
        Left.FrameRight.ForgeBtn.Visible = false
        Left.FrameRight.ForgeBtn10.Visible = false
        v1 = script.Parent.Parent.Parent.Parent.Name .. "s"
        local Name = (script.Parent.Parent.ViewportFrame:FindFirstChildWhichIsA("Model")).Name

        Left.FrameRight.CraftBtn:SetAttribute("cat", v1)
        Left.FrameRight.CraftBtn:SetAttribute("mod", Name)
    end

    v2 = Instance.new("Frame", Left.FrameRight.Frame)
    v2.Size = UDim2.new(0.9, 0, 0, 1)
    v2.BackgroundColor3 = Color3.new(200, 200, 200)
    v2.BorderSizePixel = 0
    v2 = Instance.new("ScrollingFrame", Left.FrameRight.Frame)
    v2.BackgroundTransparency = 1
    v2.BorderSizePixel = 0
    v2.ScrollBarThickness = 0
    v2.Size = UDim2.new(0.8, 0, 0.419, 0)
    v2.CanvasSize = UDim2.new(0, 0, 0.7, 0)
    v2.AutomaticCanvasSize = Enum.AutomaticSize.Y
    v1 = Instance.new("UIListLayout", v2)
    v1.SortOrder = Enum.SortOrder.LayoutOrder
    v1.Padding = UDim.new(0, Left.FrameRight.Frame.AbsoluteSize.Y * 0.01)
    local _next_2 = next
    local Children_3, Children_4 = script.Parent.Frame.Container:GetChildren()

    for k2, i in _next_2, Children_3, Children_4 do
        if i:IsA("Frame") then
            v1 = i:Clone()
            v1.Parent = v2
            v1.Size = UDim2.new(0, Left.FrameRight.Frame.AbsoluteSize.X * 0.8, 0, Left.FrameRight.Frame.AbsoluteSize.Y * 0.04)
        end
    end
end

script.Parent.Parent.MouseButton1Click:Connect(function() -- Line: 111; upvalues: displayMod (val)
    displayMod()
end)