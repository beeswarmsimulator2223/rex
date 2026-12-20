-- Script path: game:GetService("ReplicatedStorage").Menu.FrameList.Friends.Friends
-- Decompile time: 3.45 ms

shared.friendsopen = false
shared.friendslistCtr = 0

script.Parent.MouseButton1Click:Connect(function() -- Line: 4
    if shared.friendsopen ~= false then
        shared.friendsopen = false
        ;(game:GetService("TweenService")):Create(
            script.Parent.TextBox,
            TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
            {Position = UDim2.new(1.03, 0, -1 - shared.countfriend, 0)}
        ):Play()

        ;(game:GetService("TweenService")):Create(
            script.Parent.Frame,
            TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
            {Position = UDim2.new(1.03, 0, -shared.countfriend, 0)}
        ):Play()

        return
    end

    shared.friendsopen = true
    script.Parent.TextBox.Position = UDim2.new(-1, 0, 0.5, 0)
    local Frame = script.Parent.Frame
    Frame.Position = UDim2.new(-1, 0, 1 - shared.friendslistCtr, 0)

    ;(game:GetService("TweenService")):Create(
        script.Parent.TextBox,
        TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
        {Position = UDim2.new(1.03, 0, 0.5, 0)}
    ):Play()

    ;(game:GetService("TweenService")):Create(
        script.Parent.Frame,
        TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
        {Position = UDim2.new(1.03, 0, -shared.countfriend, 0)}
    ):Play()

    spawn(function() -- Line: 11
        wait(0.15)

        ;(game:GetService("TweenService")):Create(
            script.Parent.Frame,
            TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
            {Position = UDim2.new(1.03, 0, 1, 0)}
        ):Play()
    end)

    shared.usersopen = false
    ;(game:GetService("TweenService")):Create(
        script.Parent.Parent.Users.TextBox,
        TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
        {Position = UDim2.new(1.03, 0, -2 - shared.countuser, 0)}
    ):Play()

    ;(game:GetService("TweenService")):Create(
        script.Parent.Parent.Users.Frame,
        TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
        {Position = UDim2.new(1.03, 0, -1 - shared.countuser, 0)}
    ):Play()
end)