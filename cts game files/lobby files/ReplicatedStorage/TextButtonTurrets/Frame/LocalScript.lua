-- Script path: game:GetService("ReplicatedStorage").TextButtonTurrets.Frame.LocalScript
-- Decompile time: 6.10 ms

local u0 = 0
local u1 = 0
local RunService = game:GetService("RunService")
local BoolValue = Instance.new("BoolValue")
BoolValue.Value = true

script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Changed:Connect(function(a1) -- Line: 7
    if script:IsDescendantOf(game.Players.LocalPlayer.PlayerGui.Dealership.CraftingBG) then
        script.Parent.Parent.BPBackground.UICorner.CornerRadius = UDim.new(0, script.Parent.AbsoluteSize.X / 20)
    end

    script.Parent.Parent.FrameBottom.UICorner.CornerRadius = UDim.new(0, script.Parent.AbsoluteSize.X / 20)
    script.Parent.Parent.UICorner.CornerRadius = UDim.new(0, script.Parent.AbsoluteSize.X / 20)
end)

local u24 = {}
script.Parent.MouseEnter:Connect(function()
    -- Line: 17
    -- upvalues: RunService (val), BoolValue (val), u0 (ref), u1 (ref), u24 (val)
    table.insert(
        u24,
        (RunService.Heartbeat:Connect(function(a1) -- Line: 18; upvalues: BoolValue (upval), u0 (upval), u1 (upval)
            if BoolValue.Value == true then
                u0 = u0 + a1

                if u0 >= 0.2 and u1 == 0 then
                    u1 = u1 + 1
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
            end
        end))
    )
end)

script.Parent.MouseLeave:Connect(function() -- Line: 31; upvalues: u24 (val), u0 (ref), u1 (ref)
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

    for k, v in next, u24 do
        v:Disconnect()
    end

    u0 = 0
    u1 = 0
end)

if script.Parent.Parent:FindFirstChild("ConfirmPurchase") then
    script.Parent.Parent.ConfirmPurchase.Changed:Connect(function() -- Line: 42; upvalues: BoolValue (val)
        if script.Parent.Parent.ConfirmPurchase.Position ~= UDim2.new(1, 0, 0, 0) then
            BoolValue.Value = false
            return
        end

        BoolValue.Value = true
    end)
end

BoolValue.Changed:Connect(function() -- Line: 51; upvalues: BoolValue (val)
    if BoolValue.Value == false then
        (game:GetService("TweenService")):Create(
            script.Parent,
            TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
            {Position = UDim2.new(0, 0, 1.7, 0)}
        ):Play()
    end
end)

if script:IsDescendantOf(game.Players.LocalPlayer.PlayerGui.Dealership.JoeBG) then
    script.Parent.Parent.BPBackground:Destroy()

    script.Parent.Parent.JoeBackground.UICorner.CornerRadius = UDim.new(0, script.Parent.AbsoluteSize.X / 20)
end

task.wait(1)

if script:IsDescendantOf(game.Players.LocalPlayer.PlayerGui.Dealership.CraftingBG) then
    script.Parent.Parent.JoeBackground:Destroy()

    script.Parent.Parent.BPBackground.UICorner.CornerRadius = UDim.new(0, script.Parent.AbsoluteSize.X / 20)
end

script.Parent.Parent.FrameBottom.UICorner.CornerRadius = UDim.new(0, script.Parent.AbsoluteSize.X / 20)
script.Parent.Parent.UICorner.CornerRadius = UDim.new(0, script.Parent.AbsoluteSize.X / 20)