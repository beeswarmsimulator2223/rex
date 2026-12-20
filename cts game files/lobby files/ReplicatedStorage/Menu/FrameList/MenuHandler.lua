-- Script path: game:GetService("ReplicatedStorage").Menu.FrameList.MenuHandler
-- Decompile time: 3.92 ms

shared.usersopen = false
shared.friendsopen = false
shared.userlistCtr = 0
shared.friendslistCtr = 0
local Users = script.Parent.Users
local Friends = script.Parent.Friends

local function openUsers() -- Line: 9; upvalues: Users (val)
    shared.usersopen = true
    Users.TextBox.Position = UDim2.new(-1, 0, -0.5, 0)
    Users.Frame.Position = UDim2.new(-1, 0, -shared.userlistCtr, 0)

    ;(game:GetService("TweenService")):Create(
        Users.TextBox,
        TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
        {Position = UDim2.new(1.03, 0, -0.5, 0)}
    ):Play()

    ;(game:GetService("TweenService")):Create(
        Users.Frame,
        TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
        {Position = UDim2.new(1.03, 0, -1 - shared.userlistCtr, 0)}
    ):Play()

    spawn(function() -- Line: 15; upvalues: Users (upval)
        wait(0.15)

        ;(game:GetService("TweenService")):Create(
            Users.Frame,
            TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
            {Position = UDim2.new(1.03, 0, 0, 0)}
        ):Play()
    end)

    shared.friendsopen = false
end

local function closeUsers() -- Line: 22; upvalues: Users (val)
    shared.usersopen = false
    ;(game:GetService("TweenService")):Create(
        Users.TextBox,
        TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
        {Position = UDim2.new(1.03, 0, -2 - shared.userlistCtr, 0)}
    ):Play()

    ;(game:GetService("TweenService")):Create(
        Users.Frame,
        TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
        {Position = UDim2.new(1.03, 0, -1 - shared.userlistCtr, 0)}
    ):Play()
end

local function openFriends() -- Line: 28; upvalues: Friends (val)
    shared.friendsopen = true
    Friends.TextBox.Position = UDim2.new(-1, 0, 0.5, 0)
    Friends.Frame.Position = UDim2.new(-1, 0, 1 - shared.friendslistCtr, 0)

    ;(game:GetService("TweenService")):Create(
        Friends.TextBox,
        TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
        {Position = UDim2.new(1.03, 0, 0.5, 0)}
    ):Play()

    ;(game:GetService("TweenService")):Create(
        Friends.Frame,
        TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
        {Position = UDim2.new(1.03, 0, -shared.friendslistCtr, 0)}
    ):Play()

    spawn(function() -- Line: 34; upvalues: Friends (upval)
        wait(0.15)

        ;(game:GetService("TweenService")):Create(
            Friends.Frame,
            TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
            {Position = UDim2.new(1.03, 0, 1, 0)}
        ):Play()
    end)

    shared.usersopen = false
end

local function closeFriends() -- Line: 41; upvalues: Friends (val)
    shared.friendsopen = false
    ;(game:GetService("TweenService")):Create(
        Friends.TextBox,
        TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
        {Position = UDim2.new(1.03, 0, -1 - shared.friendslistCtr, 0)}
    ):Play()

    ;(game:GetService("TweenService")):Create(
        Friends.Frame,
        TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
        {Position = UDim2.new(1.03, 0, -shared.friendslistCtr, 0)}
    ):Play()
end

script.Parent.Users.MouseButton1Click:Connect(function()
    -- Line: 47
    -- upvalues: openUsers (val), closeFriends (val), closeUsers (val)
    if shared.usersopen ~= false then
        closeUsers()
        return
    end

    openUsers()
    closeFriends()
end)

script.Parent.Friends.MouseButton1Click:Connect(function()
    -- Line: 56
    -- upvalues: openFriends (val), closeUsers (val), closeFriends (val)
    if shared.friendsopen ~= false then
        closeFriends()
        return
    end

    openFriends()
    closeUsers()
end)