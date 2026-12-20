-- Script path: game:GetService("StarterGui").SpawnGui.Return.RTB
-- Decompile time: 6.63 ms

local Other = game:GetService("Players").LocalPlayer.PlayerGui:WaitForChild("Other")
local u16 = game:GetService("TeleportService")
local u20 = 6608498361

if game.PlaceId == 9888471444 then
    u20 = 9888455725
end

local u21 = false
local u22 = true

script.Parent.MouseButton1Down:Connect(function() -- Line: 16; upvalues: u22 (ref), u21 (ref), Other (val)
    if u22 then
        local Frame
        u21 = true
        local v1 = 0

        repeat
            task.wait()

            v1 = v1 + 0.01
            script.Parent.Frame.UICorner.CornerRadius = UDim.new(0, script.Parent.Parent.AbsoluteSize.Y * 0.01)
            Frame = script.Parent.Frame
            Frame.Transparency = math.clamp(1 - v1 * 2, 0.5, 1)
            script.Parent.Frame.Size = UDim2.new(v1, 0, 1, 0)
        until u21 == false or v1 >= 1

        if v1 >= 1 then
            Other.warning.Visible = true
        end
    end
end)

Other.warning.frame.Buttons.Yes.MouseButton1Click:Connect(function()
    -- Line: 33
    -- upvalues: u22 (ref), u16 (val), u20 (ref)
    if not u22 then
        return
    end

    u22 = false
    script.Parent.TextLabel.Text = "Saving..."

    game.ReplicatedStorage.RTB:FireServer()

    game.ReplicatedStorage.RTB.OnClientEvent:Connect(function() -- Line: 39; upvalues: u16 (upval), u20 (upval)
        u16:Teleport(u20)

        script.Parent.TextLabel.Text = "Teleporting..."
        ;(game:GetService("TweenService")):Create(
            script.Parent.Frame,
            TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
            {Size = UDim2.new(0, 0, 1, 0)}
        ):Play()

        ;(game:GetService("TweenService")):Create(
            script.Parent.Frame,
            TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
            {Transparency = 1}
        ):Play()

        shared.RTB = true
    end)
end)

Other.warning.frame.Buttons.No.MouseButton1Click:Connect(function() -- Line: 48; upvalues: Other (val)
    Other.warning.Visible = false
end)

script.Parent.MouseButton1Up:Connect(function() -- Line: 52; upvalues: u21 (ref)
    u21 = false
    ;(game:GetService("TweenService")):Create(
        script.Parent.Frame,
        TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
        {Size = UDim2.new(0, 0, 1, 0)}
    ):Play()

    ;(game:GetService("TweenService")):Create(
        script.Parent.Frame,
        TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
        {Transparency = 1}
    ):Play()
end)

script.Parent.MouseLeave:Connect(function() -- Line: 58; upvalues: u21 (ref)
    u21 = false
    ;(game:GetService("TweenService")):Create(
        script.Parent.Frame,
        TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
        {Size = UDim2.new(0, 0, 1, 0)}
    ):Play()

    ;(game:GetService("TweenService")):Create(
        script.Parent.Frame,
        TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
        {Transparency = 1}
    ):Play()
end)