-- Script path: game:GetService("ReplicatedStorage").Menu.Menu
-- Decompile time: 3.04 ms

game:GetService("UserInputService")
game.Players.LocalPlayer:GetMouse()

local Parent = script.Parent
local FrameList = script.Parent.FrameList
local TweenService = game:GetService("TweenService")

Parent.MouseButton1Click:Connect(function() -- Line: 8; upvalues: Parent (val), TweenService (val), FrameList (val)
    if Parent.TextLabel.Font == Enum.Font.Gotham then
        Parent.TextLabel.Font = Enum.Font.GothamMedium
        TweenService:Create(
            FrameList,
            TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
            {Position = UDim2.new(0, 0, 1, 0)}
        ):Play()

        TweenService:Create(
            script.Parent.TextLabel,
            TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
            {BackgroundColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value}
        ):Play()

        TweenService:Create(
            script.Parent.TextLabel,
            TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
            {TextColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value}
        ):Play()

        return
    end

    Parent.TextLabel.Font = Enum.Font.Gotham
    TweenService:Create(
        script.Parent.TextLabel,
        TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
        {BackgroundColor3 = Color3.new(0.313725, 0.313725, 0.313725)}
    ):Play()

    TweenService:Create(
        script.Parent.TextLabel,
        TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
        {TextColor3 = Color3.fromRGB(200, 200, 200)}
    ):Play()

    TweenService:Create(
        FrameList,
        TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
        {Position = UDim2.new(0, 0, -3, 0)}
    ):Play()

    if shared.friendsopen then
        shared.friendsopen = false
        TweenService:Create(
            script.Parent.FrameList.Friends.TextBox,
            TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
            {Position = UDim2.new(1.03, 0, -1 - shared.countfriend, 0)}
        ):Play()

        TweenService:Create(
            script.Parent.FrameList.Friends.Frame,
            TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
            {Position = UDim2.new(1.03, 0, -shared.countfriend, 0)}
        ):Play()
    end

    if shared.usersopen then
        shared.usersopen = false
        TweenService:Create(
            script.Parent.FrameList.Users.TextBox,
            TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
            {Position = UDim2.new(1.03, 0, -2 - shared.countuser, 0)}
        ):Play()

        TweenService:Create(
            script.Parent.FrameList.Users.Frame,
            TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
            {Position = UDim2.new(1.03, 0, -1 - shared.countuser, 0)}
        ):Play()
    end
end)