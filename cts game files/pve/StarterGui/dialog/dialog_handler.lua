-- Script path: game:GetService("StarterGui").dialog.dialog_handler
-- Decompile time: 7.24 ms

local v1
local UserInputService = game:GetService("UserInputService")

game:GetService("GuiService")
game:GetService("RunService")

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Parent = script.Parent
local dialog = ReplicatedStorage:WaitForChild("dialog")
local u40 = script.Parent:WaitForChild("dialog")
local prompt = u40:WaitForChild("prompt")
local focus = script.Parent:WaitForChild("focus")
local sprite = focus:WaitForChild("sprite")
local u59 = TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.In)
local u64 = TweenInfo.new(0.35, Enum.EasingStyle.Linear, Enum.EasingDirection.In)
local u69 = Parent:WaitForChild("s1")
local s2 = Parent:WaitForChild("s2")
local u74 = false

dialog.OnClientEvent:Connect(function(a1, a2, a3)
    -- Line: 25
    -- upvalues: u74 (ref), prompt (val), sprite (val), TweenService (val), u64 (val), u59 (val), u69 (val), s2 (val)
    -- upvalues: focus (val), u40 (val)
    if a1 and typeof(a1) == "string" then
        if u74 then
            repeat
                task.wait(1)
            until not u74

            task.wait(2)
        else
            u74 = true
        end

        prompt.Prompt.Text = a1
        sprite.Position = UDim2.new(0.7, 0, 0.1, -40)
        sprite.ImageTransparency = 1

        if a2 then
            prompt.UIStroke.Color = a2
            prompt.Folder.ImageLabel.UIGradient.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, a2),
                (ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))),
            })
        end

        TweenService:Create(
            sprite,
            u64,
            {ImageTransparency = 0}
        ):Play()

        task.spawn(function() -- Line: 48; upvalues: u59 (upval), u69 (upval), s2 (upval)
            task.wait(u59.Time * 0.2)
            u69:Play()
            task.wait(u69.TimeLength * 0.6)
            s2:Play()
        end)

        TweenService:Create(
            focus,
            u59,
            {Position = UDim2.new(0, 0, 1, 0)}
        ):Play()

        TweenService:Create(
            u40,
            u59,
            {Position = UDim2.new(0, 0, 0, 0)}
        ):Play()

        task.delay(
            (a3 or 7) - 0.3,
            function() -- Line: 58; upvalues: TweenService (upval), sprite (upval), u59 (upval)
                TweenService:Create(
                    sprite,
                    u59,
                    {Position = UDim2.new(0.7, 0, 0, -40)}
                ):Play()
            end
        )

        task.wait(a3 or 7)

        TweenService:Create(
            sprite,
            u64,
            {ImageTransparency = 1}
        ):Play()

        TweenService:Create(
            focus,
            u59,
            {Position = UDim2.new(0, 0, 1.345, 0)}
        ):Play()

        TweenService:Create(
            u40,
            u59,
            {Position = UDim2.new(0, 0, 1, 0)}
        ):Play()

        task.delay(
            u59.Time,
            function() -- Line: 68; upvalues: u74 (upval)
                u74 = false
            end
        )
    end
end)

repeat
    task.wait(1)

    if _G.LAST_INPUT == Enum.UserInputType.Touch then end

    if _G.LAST_INPUT == Enum.UserInputType.MouseMovement then end

    if _G.LAST_INPUT == Enum.UserInputType.Gamepad1 then end

    UDim2.new(0.225, 0, 0, 1)

    if UserInputService.TouchEnabled then
        v1 = 18
        UDim2.new(0.5, 0, 0, 1)
    else
        v1 = if not (2000 < Parent.AbsoluteSize.X) then
            if not (3500 < Parent.AbsoluteSize.X) then
                19
            else
                if not (1800 < Parent.AbsoluteSize.Y) then 19 else 40
        else
            if not (1200 < Parent.AbsoluteSize.Y) then
                if not (3500 < Parent.AbsoluteSize.X) then
                    19
                else
                    if not (1800 < Parent.AbsoluteSize.Y) then 19 else 40
            else
                if not (Parent.AbsoluteSize.X < 3500) then
                    if not (3500 < Parent.AbsoluteSize.X) then
                        19
                    else
                        if not (1800 < Parent.AbsoluteSize.Y) then 19 else 40
                else
                    if not (Parent.AbsoluteSize.Y < 1800) then
                        if not (3500 < Parent.AbsoluteSize.X) then
                            19
                        else
                            if not (1800 < Parent.AbsoluteSize.Y) then 19 else 40
                    else
                        23
    end

    for k, v in pairs(Parent:GetDescendants()) do
        if v:IsA("TextLabel") then
            v.TextSize = v1
        end
    end
until _G.STOP_DETAIL