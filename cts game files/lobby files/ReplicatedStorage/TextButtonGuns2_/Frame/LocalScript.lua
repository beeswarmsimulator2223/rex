-- Script path: game:GetService("ReplicatedStorage").TextButtonGuns2_.Frame.LocalScript
-- Decompile time: 4.58 ms

local u0 = 0
local u1 = 0
local RunService = game:GetService("RunService")

script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Changed:Connect(function(a1) -- Line: 5
    script.Parent.Parent.FrameBottom.UICorner.CornerRadius = UDim.new(0, script.Parent.AbsoluteSize.X / 20)
    script.Parent.Parent.UICorner.CornerRadius = UDim.new(0, script.Parent.AbsoluteSize.X / 20)
end)

local u22 = {}
script.Parent.MouseEnter:Connect(function() -- Line: 12; upvalues: RunService (val), u0 (ref), u1 (ref), u22 (val)
    _G.focused = script.Parent
    table.insert(
        u22,
        (RunService.Heartbeat:Connect(function(a1) -- Line: 15; upvalues: u0 (upval), u1 (upval)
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
        end))
    )
end)

script.Parent.MouseLeave:Connect(function() -- Line: 27; upvalues: u22 (val), u0 (ref), u1 (ref)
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

    for k, v in next, u22 do
        v:Disconnect()
    end

    u0 = 0
    u1 = 0
end)

script.Parent.Parent.FrameBottom.UICorner.CornerRadius = UDim.new(0, script.Parent.AbsoluteSize.X / 20)
script.Parent.Parent.UICorner.CornerRadius = UDim.new(0, script.Parent.AbsoluteSize.X / 20)
script.Parent.Parent.FrameBottom.UICorner.CornerRadius = UDim.new(0, script.Parent.AbsoluteSize.X / 20)
script.Parent.Parent.UICorner.CornerRadius = UDim.new(0, script.Parent.AbsoluteSize.X / 20)