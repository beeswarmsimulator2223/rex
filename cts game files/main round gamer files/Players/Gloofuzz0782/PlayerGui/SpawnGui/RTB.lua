-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.SpawnGui.Return.RTB
-- Decompile time: 3.97 ms

local TeleportService = game:GetService("TeleportService")
local u8 = 6608498361

if game.PlaceId == 9888471444 then
    u8 = 9888455725
end

local u9 = false
local u10 = true

script.Parent.MouseButton1Down:Connect(function()
    -- Line: 10
    -- upvalues: u10 (ref), u9 (ref), TeleportService (val), u8 (ref)
    if u10 then
        local Frame
        u9 = true
        local v1 = 0

        repeat
            task.wait()

            v1 = v1 + 0.01
            script.Parent.Frame.UICorner.CornerRadius = UDim.new(0, script.Parent.Parent.AbsoluteSize.Y * 0.01)
            Frame = script.Parent.Frame
            Frame.Transparency = math.clamp(1 - v1 * 2, 0.5, 1)
            script.Parent.Frame.Size = UDim2.new(v1, 0, 1, 0)
        until u9 == false or v1 >= 1

        if v1 >= 1 then
            u10 = false
            script.Parent.TextLabel.Text = "Saving..."

            game.ReplicatedStorage.RTB:FireServer()

            game.ReplicatedStorage.RTB.OnClientEvent:Connect(function()
                -- Line: 25
                -- upvalues: TeleportService (upval), u8 (upval)
                TeleportService:Teleport(u8)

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
        end
    end
end)

script.Parent.MouseButton1Up:Connect(function() -- Line: 36; upvalues: u9 (ref)
    u9 = false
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

script.Parent.MouseLeave:Connect(function() -- Line: 42; upvalues: u9 (ref)
    u9 = false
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