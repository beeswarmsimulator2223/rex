-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.GameGui.vkf_backup.contents.vkh_backup
-- Decompile time: 11.80 ms

local v1
local Players = game:GetService("Players")

game:GetService("TweenService")

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")

game:GetService("StarterGui")

local LocalPlayer = Players.LocalPlayer
local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local plr = Parent_2:WaitForChild("plr")
local u46 = Parent_2:WaitForChild("for")
local submit = Parent_2:WaitForChild("submit")
local u55 = plr:WaitForChild("dropdown")
local dropdown = u46:WaitForChild("dropdown")
local u64 = u55:WaitForChild("template")
local template = dropdown:WaitForChild("template")
local u69 = 0
local u70 = 0
local u93 = nil
local u74 = nil
local u75 = {}
local u76 = {"Exploiting", "Griefing", "Farming", "Spamming", "Chats", "Other"}

function getvalidplrs() -- Line: 38; upvalues: RunService (val), Players (val), LocalPlayer (val)
    local v1 = {}
    local v2 = 0

    if RunService:IsStudio() then
        return {{Name = "test1"}, {Name = "test2"}, {Name = "test3"}, {Name = "test4"}}, 4
    end

    for k, v in pairs(Players:GetPlayers()) do
        if v ~= LocalPlayer and not v:GetAttribute("zonky") then
            table.insert(v1, v)

            v2 = v2 + 1
        end
    end

    return v1, v2
end

local v2, v3 = getvalidplrs()
local u87 = v2
local u88 = v3

if u87 and next(u87) and u88 > 0 then
    u93 = u87[1]
end

Players.PlayerRemoving:Connect(function(a1) -- Line: 65; upvalues: u87 (ref), u88 (ref), u93 (ref), plr (val)
    local v1 = table.find(u87, a1)

    if v1 then
        table.remove(u87, v1)

        u88 = math.max(u88 - 1, 0)
    end

    if u93 == a1 then
        u93 = nil
        plr.Text = "..."
    end
end)

function clearlist(a1) -- Line: 79; upvalues: u75 (val)
    for k, v in pairs(a1:GetChildren()) do
        if v:IsA("TextButton") and v.Name ~= "template" then
            if u75[v] then
                for k2, i in pairs(u75[v]) do
                    i:Disconnect()
                end

                u75[v] = nil
            end

            v:Destroy()
        end
    end
end

;(Parent:GetPropertyChangedSignal("Visible")):Connect(function()
    -- Line: 95
    -- upvalues: Parent (val), u69 (ref), Players (val), u87 (ref), u88 (ref), u93 (ref), u70 (ref), plr (val)
    -- upvalues: u46 (val), u74 (ref)
    local v1, v2

    if not Parent.Visible then
        u69 = 0
        u70 = 0
        plr.Text = "..."
        u46.Text = "..."
        u93 = nil
        u74 = nil

        return
    end

    if u69 ~= 0 then
        v1 = u69

        if not (#Players:GetPlayers() < v1) then
            return
        end
    end

    v1, v2 = getvalidplrs()

    if not (v2 > 0) then
        return
    end

    u69 = 1
    u93 = v1[u69]
end)

plr.MouseButton1Click:Connect(function()
    -- Line: 116
    -- upvalues: u87 (ref), u88 (ref), u55 (val), u64 (val), u93 (ref), plr (val), u75 (val)
    local v1, v2 = getvalidplrs()
    u87 = v1

    clearlist(u55)

    if not u87 or not next(u87) or not (v2 > 0) then
        u55.none.Visible = true
        u93 = nil
    else
        local v3, v4
        u55.none.Visible = false

        for k, v in pairs(u87) do
            v3 = u64:Clone()
            v3.Name = v.Name
            v3.ImageLabel.Image = ("rbxthumb://type=AvatarHeadShot&id=%*&w=420&h=420"):format(v.UserId)
            v3.TextLabel.Text = ("%*%*"):format(v.Name, v.DisplayName ~= v.Name and (" (@%*)"):format(v.DisplayName) or "")
            v4 = v3.MouseButton1Click:Once(function()
                -- Line: 130
                -- upvalues: u93 (upval), v (val), u55 (upval), plr (upval)
                u55.Visible = false
                plr.Text = v.Name
                plr.list.Rotation = if not u55.Visible then 180 else 270
            end)
            u75[v3] = {}

            table.insert(u75[v3], v4)

            v3.Visible = true
            v3.Parent = u55
        end
    end

    u55.Visible = not u55.Visible
    plr.list.Rotation = if not u55.Visible then 180 else 270
end)

u46.MouseButton1Click:Connect(function()
    -- Line: 154
    -- upvalues: dropdown (val), u76 (val), template (val), u46 (val), u74 (ref), u75 (val)
    local v1, v2
    clearlist(dropdown)

    for k, v in pairs(u76) do
        v1 = template:Clone()
        v1.Name = k
        v1.TextLabel.Text = v
        v2 = v1.MouseButton1Click:Once(function()
            -- Line: 162
            -- upvalues: u46 (upval), v (val), u74 (upval), dropdown (upval)
            u46.Text = v
            u74 = v
            dropdown.Visible = false
            u46.list.Rotation = if not dropdown.Visible then 180 else 270
        end)
        u75[v1] = {}

        table.insert(u75[v1], v2)

        v1.Visible = true
        v1.Parent = dropdown
    end

    dropdown.Visible = not dropdown.Visible
    u46.list.Rotation = if not dropdown.Visible then 180 else 270
end)

submit.MouseButton1Click:Connect(function()
    -- Line: 182
    -- upvalues: u93 (ref), Players (val), plr (val), u74 (ref), ReplicatedStorage (val), Parent (val)
    if u93 and Players:FindFirstChild(plr.Text) and u74 then
        ReplicatedStorage.startvote:FireServer(u93, u74)

        Parent.Visible = false
    end
end)

task.spawn(function() -- Line: 190; upvalues: u93 (ref), plr (val)
    while task.wait(0.1) do
        if u93 then
            plr.Text = u93.Name
        end
    end
end)

while task.wait(1) do
    v1 = UserInputService:GetLastInputType()

    if v1 == Enum.UserInputType.MouseButton1
        or v1 == Enum.UserInputType.MouseButton2
        or v1 == Enum.UserInputType.MouseButton3
        or v1 == Enum.UserInputType.MouseWheel
        or v1 == Enum.UserInputType.MouseMovement then
        _G.LAST_INPUT = Enum.UserInputType.MouseMovement
        isPC = true
    elseif not UserInputService.MouseEnabled then
        if v1 == Enum.UserInputType.Keyboard
            or v1 == Enum.UserInputType.Focus
            or not v1 then
            _G.LAST_INPUT = Enum.UserInputType.Keyboard
            isPC = true
        elseif not UserInputService.TouchEnabled then
            if GuiService:IsTenFootInterface() then
                _G.LAST_INPUT = Enum.UserInputType.Gamepad1
                isConsole = true
            elseif v1 ~= Enum.UserInputType.Gamepad1 then
                if v1 == Enum.UserInputType.Touch
                    or v1 == Enum.UserInputType.Gyro
                    or v1 == Enum.UserInputType.Accelerometer then
                    _G.LAST_INPUT = Enum.UserInputType.Touch
                    isMobile = true
                end
            elseif Enum.UserInputType.Gamepad2 then
                _G.LAST_INPUT = Enum.UserInputType.Gamepad1
                isConsole = true
            elseif v1 == Enum.UserInputType.Touch
                or v1 == Enum.UserInputType.Gyro
                or v1 == Enum.UserInputType.Accelerometer then
                _G.LAST_INPUT = Enum.UserInputType.Touch
                isMobile = true
            end
        elseif not UserInputService.MouseEnabled then
            _G.LAST_INPUT = Enum.UserInputType.Touch
            isMobile = true
        elseif GuiService:IsTenFootInterface() then
            _G.LAST_INPUT = Enum.UserInputType.Gamepad1
            isConsole = true
        elseif v1 ~= Enum.UserInputType.Gamepad1 then
            if v1 == Enum.UserInputType.Touch
                or v1 == Enum.UserInputType.Gyro
                or v1 == Enum.UserInputType.Accelerometer then
                _G.LAST_INPUT = Enum.UserInputType.Touch
                isMobile = true
            end
        elseif Enum.UserInputType.Gamepad2 then
            _G.LAST_INPUT = Enum.UserInputType.Gamepad1
            isConsole = true
        elseif v1 == Enum.UserInputType.Touch
            or v1 == Enum.UserInputType.Gyro
            or v1 == Enum.UserInputType.Accelerometer then
            _G.LAST_INPUT = Enum.UserInputType.Touch
            isMobile = true
        end
    elseif not UserInputService.TouchEnabled then
        _G.LAST_INPUT = Enum.UserInputType.MouseMovement
        isPC = true
    elseif v1 == Enum.UserInputType.Keyboard
        or v1 == Enum.UserInputType.Focus
        or not v1 then
        _G.LAST_INPUT = Enum.UserInputType.Keyboard
        isPC = true
    elseif not UserInputService.TouchEnabled then
        if GuiService:IsTenFootInterface() then
            _G.LAST_INPUT = Enum.UserInputType.Gamepad1
            isConsole = true
        elseif v1 ~= Enum.UserInputType.Gamepad1 then
            if v1 == Enum.UserInputType.Touch
                or v1 == Enum.UserInputType.Gyro
                or v1 == Enum.UserInputType.Accelerometer then
                _G.LAST_INPUT = Enum.UserInputType.Touch
                isMobile = true
            end
        elseif Enum.UserInputType.Gamepad2 then
            _G.LAST_INPUT = Enum.UserInputType.Gamepad1
            isConsole = true
        elseif v1 == Enum.UserInputType.Touch
            or v1 == Enum.UserInputType.Gyro
            or v1 == Enum.UserInputType.Accelerometer then
            _G.LAST_INPUT = Enum.UserInputType.Touch
            isMobile = true
        end
    elseif not UserInputService.MouseEnabled then
        _G.LAST_INPUT = Enum.UserInputType.Touch
        isMobile = true
    elseif GuiService:IsTenFootInterface() then
        _G.LAST_INPUT = Enum.UserInputType.Gamepad1
        isConsole = true
    elseif v1 ~= Enum.UserInputType.Gamepad1 then
        if v1 == Enum.UserInputType.Touch
            or v1 == Enum.UserInputType.Gyro
            or v1 == Enum.UserInputType.Accelerometer then
            _G.LAST_INPUT = Enum.UserInputType.Touch
            isMobile = true
        end
    elseif Enum.UserInputType.Gamepad2 then
        _G.LAST_INPUT = Enum.UserInputType.Gamepad1
        isConsole = true
    elseif v1 == Enum.UserInputType.Touch
        or v1 == Enum.UserInputType.Gyro
        or v1 == Enum.UserInputType.Accelerometer then
        _G.LAST_INPUT = Enum.UserInputType.Touch
        isMobile = true
    end

    if not isMobile then
        Parent.Size = UDim2.new(0.25, 0, 0.2, 0)
    else
        Parent.Size = UDim2.new(0.5, 0, 0.4, 0)
    end
end