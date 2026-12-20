-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliHi.AutoFlip
-- Decompile time: 10.53 ms

local u0 = {ENABLED = true}
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local u17 = {
    Enum.KeyCode.W,
    Enum.KeyCode.S,
    Enum.KeyCode.A,
    Enum.KeyCode.D,
    Enum.KeyCode.Q,
    Enum.KeyCode.E,
    Enum.KeyCode.LeftShift,
    Enum.KeyCode.LeftControl,
}

local function isPlayerFlying() -- Line: 21; upvalues: u17 (val), UserInputService (val)
    for i, v in ipairs(u17) do
        if UserInputService:IsKeyDown(v) then
            return true
        end
    end

    return false
end

local function getAGL(a1) -- Line: 28
    local v1 = RaycastParams.new()
    v1.FilterType = Enum.RaycastFilterType.Exclude
    v1.FilterDescendantsInstances = {a1.Parent}
    local v2 = workspace:Raycast(a1.Position, Vector3.new(0, -500, 0), v1)

    if v2 then
        return a1.Position.Y - v2.Position.Y
    end

    return (1 / 0)
end

local function isOnGround(a1) -- Line: 39; upvalues: getAGL (val)
    if 6 < (getAGL(a1)) or 2 < a1.AssemblyLinearVelocity.Magnitude then
        return false
    end

    return true
end

local function doFlip(a1, a2) -- Line: 45
    local v1
    local v2 = a1.PrimaryPart or a2
    local v3 = {}

    for i, v in ipairs(a1:GetDescendants()) do
        if v:IsA("BasePart") then
            v1 = {linear = v.AssemblyLinearVelocity, angular = v.AssemblyAngularVelocity}
            v3[v] = v1
        end
    end

    local LookVector = a2.CFrame.LookVector
    local v4 = Vector3.new(LookVector.X, 0, LookVector.Z)

    if v4.Magnitude < 0.01 then
        v4 = Vector3.new(0, 0, -1)
    end

    a1:PivotTo((CFrame.new(a2.Position, a2.Position + v4.Unit)) * (v2.CFrame:ToObjectSpace(a2.CFrame):Inverse()))
    task.wait()

    for k in pairs(v3) do
        if k and k.Parent then
            k.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
            k.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
        end
    end
end

local function buildWarningGui(a1) -- Line: 77
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "AutoFlipWarning"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.Parent = a1
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Size = UDim2.new(1, 0, 0, 48)
    TextLabel.Position = UDim2.new(0, 0, 0.35, 0)
    TextLabel.BackgroundTransparency = 1
    TextLabel.Text = "AUTOFLIP"
    TextLabel.TextColor3 = Color3.fromRGB(255, 60, 60)
    TextLabel.TextStrokeTransparency = 0.4
    TextLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    TextLabel.TextSize = 26
    TextLabel.Font = Enum.Font.GothamBold
    TextLabel.TextXAlignment = Enum.TextXAlignment.Center
    TextLabel.Visible = false
    TextLabel.Parent = ScreenGui

    return ScreenGui, TextLabel
end

function u0.init(a1, a2)
    -- Line: 100
    -- upvalues: u0 (val), Players (val), buildWarningGui (val), RunService (val), getAGL (val), u17 (val)
    -- upvalues: UserInputService (val), doFlip (val)
    if not u0.ENABLED then
        return
    end

    local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
    local u14 = a2:WaitForChild("HullNode")
    local u17_2, u18 = buildWarningGui(PlayerGui)
    local u19 = 0
    local u20 = false
    local u21 = nil

    local function setWarning(a1) -- Line: 113; upvalues: u21 (ref), u18 (val)
        if a1 and not u21 then
            u21 = task.spawn(function() -- Line: 115; upvalues: u18 (upval)
                while u18.Parent do
                    u18.Visible = true
                    task.wait(0.2)

                    u18.Visible = false
                    task.wait(0.2)
                end
            end)
            return
        end

        if not a1 and u21 then
            task.cancel(u21)

            u21 = nil
            u18.Visible = false
        end
    end

    local u28 = RunService.Heartbeat:Connect(function(a1)
        -- Line: 130
        -- upvalues: u20 (ref), a2 (val), u14 (val), getAGL (upval), u17 (upval), UserInputService (upval), u19 (ref)
        -- upvalues: u21 (ref), u18 (val), doFlip (upval)
        if u20 or not a2.Parent then
            return
        end

        local Y = u14.CFrame.UpVector.Y
        local v1 = u14
        local v2 = if not (6 < (getAGL(v1))) then
            not (2 < v1.AssemblyLinearVelocity.Magnitude)
        else
            false

        for i, v in ipairs(u17) do
            if UserInputService:IsKeyDown(v) then
                if v2 and false then
                    if not (Y < 0.8660254037844387) then
                        if Y < 0.8660254037844387 then
                            u19 = 0

                            if u21 then
                                return
                            end

                            u21 = task.spawn(function() -- Line: 115; upvalues: u18 (upval)
                                while u18.Parent do
                                    u18.Visible = true
                                    task.wait(0.2)

                                    u18.Visible = false
                                    task.wait(0.2)
                                end
                            end)

                            return
                        end

                        u19 = 0

                        if u21 then
                            task.cancel(u21)

                            u21 = nil
                            u18.Visible = false
                        end

                        return
                    end

                    u19 = u19 + a1

                    if not u21 then
                        u21 = task.spawn(function() -- Line: 115; upvalues: u18 (upval)
                            while u18.Parent do
                                u18.Visible = true
                                task.wait(0.2)

                                u18.Visible = false
                                task.wait(0.2)
                            end
                        end)
                    end

                    if not (u19 >= 1.2) then
                        return
                    end

                    u20 = true

                    if u21 then
                        task.cancel(u21)

                        u21 = nil
                        u18.Visible = false
                    end

                    u19 = 0
                    task.spawn(function() -- Line: 153; upvalues: doFlip (upval), a2 (upval), u14 (upval), u20 (upval)
                        doFlip(a2, u14)

                        u20 = false
                    end)

                    return
                end

                u19 = 0

                if u21 then
                    task.cancel(u21)

                    u21 = nil
                    u18.Visible = false
                end

                return
            end
        end

        if v2 and true then
            if not (Y < 0.8660254037844387) then
                if Y < 0.8660254037844387 then
                    u19 = 0

                    if u21 then
                        return
                    end

                    u21 = task.spawn(function() -- Line: 115; upvalues: u18 (upval)
                        while u18.Parent do
                            u18.Visible = true
                            task.wait(0.2)

                            u18.Visible = false
                            task.wait(0.2)
                        end
                    end)

                    return
                end

                u19 = 0

                if u21 then
                    task.cancel(u21)

                    u21 = nil
                    u18.Visible = false
                end

                return
            end

            u19 = u19 + a1

            if not u21 then
                u21 = task.spawn(function() -- Line: 115; upvalues: u18 (upval)
                    while u18.Parent do
                        u18.Visible = true
                        task.wait(0.2)

                        u18.Visible = false
                        task.wait(0.2)
                    end
                end)
            end

            if not (u19 >= 1.2) then
                return
            end

            u20 = true

            if u21 then
                task.cancel(u21)

                u21 = nil
                u18.Visible = false
            end

            u19 = 0
            task.spawn(function() -- Line: 153; upvalues: doFlip (upval), a2 (upval), u14 (upval), u20 (upval)
                doFlip(a2, u14)

                u20 = false
            end)

            return
        end

        u19 = 0

        if u21 then
            task.cancel(u21)

            u21 = nil
            u18.Visible = false
        end
    end)
    local u29 = nil
    u29 = (a2.AncestryChanged:Connect(function()
        -- Line: 168
        -- upvalues: a2 (val), u28 (val), u29 (ref), u21 (ref), u18 (val), u17_2 (val)
        if not a2.Parent then
            u28:Disconnect()
            u29:Disconnect()

            if u21 then
                task.cancel(u21)

                u21 = nil
                u18.Visible = false
            end

            u17_2:Destroy()
        end
    end))
end

return u0