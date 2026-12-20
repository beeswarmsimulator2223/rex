-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliHi.PerimeterHandler
-- Decompile time: 21.97 ms

local v1 = {}
local RunService = game:GetService("RunService")
local LocalPlayer = game:GetService("Players").LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local PerimeterSystem = require(script.PerimeterSystem)
local u20 = nil
local u21 = nil
local u22 = nil
local u23 = nil
local u24 = {}
local u25 = nil
local u26 = nil
local u27 = nil
local u28 = nil
local u29 = {}
local u30 = {}
local u31 = false
local u32 = false
local u33 = nil
local u34 = nil
local u35 = nil

local function smoothReposition(a1, a2) -- Line: 34; upvalues: u22 (ref), u23 (ref)
    local Magnitude_2, v1
    local PrimaryPart = u22.PrimaryPart or u23
    local v2 = {}

    for i, v in ipairs(u22:GetDescendants()) do
        if v:IsA("BasePart") then
            v1 = {linear = v.AssemblyLinearVelocity, angular = v.AssemblyAngularVelocity}
            v2[v] = v1
        end
    end

    local v3 = a1 * PrimaryPart.CFrame:ToObjectSpace(u23.CFrame):Inverse()
    u22:PivotTo(v3)
    task.wait()

    local Magnitude = a2.Magnitude
    local v4 = if not (Magnitude < 0.001) then a2 else Vector3.new(0, 0, 0)

    for k, i2 in pairs(v2) do
        if k and k.Parent then
            Magnitude_2 = i2.linear.Magnitude

            if not (Magnitude_2 > 0) or not (Magnitude >= 0.001) then
                k.AssemblyLinearVelocity = v4
            else
                k.AssemblyLinearVelocity = v4.Unit * Magnitude_2
            end

            k.AssemblyAngularVelocity = i2.angular * 0.5
        end
    end
end

local function stopCountdown() -- Line: 69; upvalues: u32 (ref), u26 (ref), u27 (ref), u33 (ref), u34 (ref), u35 (ref)
    u32 = false

    if u26 then
        u26.Visible = false
    end

    if u27 then
        u27:Stop()
    end

    local v1 = coroutine.running()

    if u33 and u33 ~= v1 then
        pcall(task.cancel, u33)
    end

    u33 = nil

    if u34 and u34 ~= v1 then
        pcall(task.cancel, u34)
    end

    u34 = nil
    u35 = nil
end

local function startCountdown()
    -- Line: 91
    -- upvalues: u32 (ref), u21 (ref), u23 (ref), u26 (ref), u27 (ref), u35 (ref), u34 (ref), u33 (ref), u22 (ref)
    -- upvalues: smoothReposition (val), u20 (ref), stopCountdown (val)
    if u32 then
        return
    end

    if u21 and u23 and u23.Parent then
        u32 = true
        u26.Visible = true

        u27:Play()

        u35 = {
            position = u23.Position,
            velocity = u23.AssemblyLinearVelocity,
            altitude = u23.Position.Y,
        }

        if u34 then
            pcall(task.cancel, u34)
        end

        u34 = task.spawn(function() -- Line: 113; upvalues: u32 (upval), u26 (upval)
            while u32 do
                u26.Visible = true
                task.wait(0.25)

                if not u32 then
                    break
                end

                u26.Visible = false
                task.wait(0.25)
            end
        end)

        if u33 then
            pcall(task.cancel, u33)
        end

        u33 = task.spawn(function()
            -- Line: 129
            -- upvalues: u32 (upval), u26 (upval), u21 (upval), u22 (upval), u23 (upval), u35 (upval)
            -- upvalues: smoothReposition (upval), u20 (upval), stopCountdown (upval)
            for i = 5, 1, -1 do
                if not u32 then
                    return
                end

                u26.Text = "RETURN TO BATTLE - " .. tostring(i)
                task.wait(1)
            end

            if not u32 then
                return
            end

            if u21 and u22 and u22:IsDescendantOf(workspace) and u23 and u23.Parent and u35 then
                local Position = u23.Position
                local v1 = u21

                if not v1:isInside(Position.X, Position.Z) then
                    local v2
                    v1, v2 = u21:findSafePointInside(u35.position.X, u35.position.Z, 20)
                    local v3 = Vector3.new(v1.X, u35.altitude, v1.Z)
                    v1 = Vector3.new(v2.X - v3.X, 0, v2.Z - v3.Z)
                    local Unit = Vector3.new(0, 0, -1)

                    if 0.001 < v1.Magnitude then
                        Unit = v1.Unit
                    end

                    local v4 = math.max(Vector3.new(u35.velocity.X, 0, u35.velocity.Z).Magnitude * 0.5, 20)
                    v1 = CFrame.new(v3, v3 + Unit)

                    smoothReposition(v1, Unit * v4)

                    if u20 then
                        u20._mouseAimCF = CFrame.lookAt(Vector3.new(0, 0, 0), Unit)
                        u20._cameraRigCF = u20._mouseAimCF

                        if u20._isFreeLook then
                            u20._frozenDirection = Unit
                        end
                    end
                end
            end

            stopCountdown()
        end)
    end
end

local function clearBeams() -- Line: 176; upvalues: u30 (val)
    for i, v in ipairs(u30) do
        if v and v.Parent then
            v:Destroy()
        end
    end

    table.clear(u30)
end

local function nodeOrder(a1, a2) -- Line: 185
    local v1 = tonumber((string.match(a1.Name, "(%d+)%s*$")))
    local v2 = tonumber((string.match(a2.Name, "(%d+)%s*$")))

    if v1 and v2 and v1 ~= v2 then
        return v1 < v2
    end

    return a1.Name < a2.Name
end

local function buildPerimeter(a1)
    -- Line: 194
    -- upvalues: clearBeams (val), u24 (val), u21 (ref), nodeOrder (val), u30 (val), PerimeterSystem (val)
    local Attachment, Attachment_2, v1, v2
    clearBeams()
    table.clear(u24)

    for i, v in ipairs(a1:GetChildren()) do
        if v:IsA("BasePart") then
            table.insert(u24, v)
        end
    end

    if #u24 < 3 then
        u21 = nil
        return
    end

    table.sort(u24, nodeOrder)

    local v3 = #u24

    for i2 = 1, v3 do
        v1 = u24[i2]
        v2 = u24[i2 % #u24 + 1]
        Attachment = Instance.new("Attachment")
        Attachment.Parent = v1
        Attachment_2 = Instance.new("Attachment")
        Attachment_2.Parent = v2
        v2 = Instance.new("Beam")
        v2.Attachment0 = Attachment
        v2.Attachment1 = Attachment_2
        v2.Color = ColorSequence.new(Color3.fromRGB(255, 176, 0))
        v2.Width0 = 0.5
        v2.Width1 = 0.5
        v2.FaceCamera = true
        v2.Transparency = NumberSequence.new(0.3)
        v2.Parent = v1

        table.insert(u30, Attachment)
        table.insert(u30, Attachment_2)
        table.insert(u30, v2)
    end

    u21 = PerimeterSystem.new(u24)
end

local function startMonitor()
    -- Line: 240
    -- upvalues: u28 (ref), u22 (ref), RunService (val), u21 (ref), stopCountdown (val), startCountdown (val)
    if u28 then
        u28:Disconnect()

        u28 = nil
    end

    local u6 = 0
    local u7 = true
    local u8 = true
    local u9 = 0
    local u10 = u22
    u28 = RunService.Heartbeat:Connect(function(a1)
        -- Line: 252
        -- upvalues: u6 (ref), u10 (val), u22 (upval), u28 (upval), u21 (upval), u8 (ref), u9 (ref), u7 (ref)
        -- upvalues: stopCountdown (upval), startCountdown (upval)
        u6 = u6 + a1

        if u6 < 0.1 then
            return
        end

        u6 = 0

        if u10 == u22 and u10:IsDescendantOf(workspace) then
            local HullNode = u10:FindFirstChild("HullNode")

            if not HullNode then
                return
            end

            local Position = HullNode.Position
            local v1 = true

            if u21 then
                v1 = u21:isInside(Position.X, Position.Z)
            end

            if v1 ~= u8 then
                u8 = v1
                u9 = 1
            else
                u9 = u9 + 1
            end

            if u8 ~= u7 and u9 >= 3 then
                u7 = u8

                if u7 then
                    stopCountdown()
                    return
                end

                startCountdown()
            end

            return
        end

        if u28 then
            u28:Disconnect()

            u28 = nil
        end
    end)
end

local function teardown()
    -- Line: 296
    -- upvalues: u28 (ref), u29 (val), stopCountdown (val), clearBeams (val), u24 (val), u21 (ref), u25 (ref), u26 (ref)
    -- upvalues: u27 (ref)
    if u28 then
        u28:Disconnect()

        u28 = nil
    end

    for i, v in ipairs(u29) do
        v:Disconnect()
    end

    table.clear(u29)
    stopCountdown()
    clearBeams()
    table.clear(u24)

    u21 = nil

    if u25 then
        u25:Destroy()

        u25 = nil
    end

    u26 = nil
    u27 = nil
end

function v1.init(a1)
    -- Line: 319
    -- upvalues: teardown (val), u20 (ref), u22 (ref), LocalPlayer (val), u23 (ref), buildPerimeter (val), u31 (ref)
    -- upvalues: stopCountdown (val), u28 (ref), RunService (val), u21 (ref), startCountdown (val), u29 (val), u25 (ref)
    -- upvalues: PlayerGui (val), u26 (ref), u27 (ref)
    teardown()

    u20 = a1
    u22 = workspace.Vehicles:WaitForChild("Chassis" .. LocalPlayer.Name)
    u23 = u22:WaitForChild("HullNode")
    local Boundary = workspace:WaitForChild("Boundary")

    buildPerimeter(Boundary)

    local function scheduleRebuild()
        -- Line: 332
        -- upvalues: u31 (upval), Boundary (val), stopCountdown (upval), buildPerimeter (upval), u28 (upval)
        -- upvalues: u22 (upval), RunService (upval), u21 (upval), startCountdown (upval)
        if u31 then
            return
        end

        u31 = true
        task.delay(
            0.5,
            function()
                -- Line: 337
                -- upvalues: u31 (upval), Boundary (upval), stopCountdown (upval), buildPerimeter (upval), u28 (upval)
                -- upvalues: u22 (upval), RunService (upval), u21 (upval), startCountdown (upval)
                u31 = false

                if not Boundary.Parent then
                    return
                end

                stopCountdown()
                buildPerimeter(Boundary)

                if u28 then
                    u28:Disconnect()

                    u28 = nil
                end

                local u14 = 0
                local u15 = true
                local u16 = true
                local u17 = 0
                local u18 = u22
                u28 = RunService.Heartbeat:Connect(function(a1)
                    -- Line: 252
                    -- upvalues: u14 (ref), u18 (val), u22 (upval), u28 (upval), u21 (upval), u16 (ref), u17 (ref)
                    -- upvalues: u15 (ref), stopCountdown (upval), startCountdown (upval)
                    u14 = u14 + a1

                    if u14 < 0.1 then
                        return
                    end

                    u14 = 0

                    if u18 == u22 and u18:IsDescendantOf(workspace) then
                        local HullNode = u18:FindFirstChild("HullNode")

                        if not HullNode then
                            return
                        end

                        local Position = HullNode.Position
                        local v1 = true

                        if u21 then
                            v1 = u21:isInside(Position.X, Position.Z)
                        end

                        if v1 ~= u16 then
                            u16 = v1
                            u17 = 1
                        else
                            u17 = u17 + 1
                        end

                        if u16 ~= u15 and u17 >= 3 then
                            u15 = u16

                            if u15 then
                                stopCountdown()
                                return
                            end

                            startCountdown()
                        end

                        return
                    end

                    if u28 then
                        u28:Disconnect()

                        u28 = nil
                    end
                end)
            end
        )
    end

    table.insert(u29, (Boundary.ChildAdded:Connect(scheduleRebuild)))
    table.insert(u29, (Boundary.ChildRemoved:Connect(scheduleRebuild)))

    u25 = Instance.new("ScreenGui")
    u25.Name = "PerimeterWarning"
    u25.ResetOnSpawn = false
    u25.Parent = PlayerGui
    u26 = Instance.new("TextLabel")
    u26.Size = UDim2.new(1, 0, 1, 0)
    u26.Position = UDim2.new(0, 0, 0, 0)
    u26.BackgroundTransparency = 1
    u26.Text = "RETURN TO BATTLE - 5"
    u26.TextColor3 = Color3.fromRGB(255, 50, 50)
    u26.TextSize = 32
    u26.Font = Enum.Font.GothamBold
    u26.TextStrokeTransparency = 0.5
    u26.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    u26.Visible = false
    u26.Parent = u25
    u27 = Instance.new("Sound")
    u27.SoundId = "rbxassetid://134715752966496"
    u27.Volume = 0.5
    u27.Looped = true
    u27.Parent = u25

    if u28 then
        u28:Disconnect()

        u28 = nil
    end

    local u111 = 0
    local u112 = true
    local u113 = true
    local u114 = 0
    local u115 = u22
    u28 = RunService.Heartbeat:Connect(function(a1)
        -- Line: 252
        -- upvalues: u111 (ref), u115 (val), u22 (upval), u28 (upval), u21 (upval), u113 (ref), u114 (ref), u112 (ref)
        -- upvalues: stopCountdown (upval), startCountdown (upval)
        u111 = u111 + a1

        if u111 < 0.1 then
            return
        end

        u111 = 0

        if u115 == u22 and u115:IsDescendantOf(workspace) then
            local HullNode = u115:FindFirstChild("HullNode")

            if not HullNode then
                return
            end

            local Position = HullNode.Position
            local v1 = true

            if u21 then
                v1 = u21:isInside(Position.X, Position.Z)
            end

            if v1 ~= u113 then
                u113 = v1
                u114 = 1
            else
                u114 = u114 + 1
            end

            if u113 ~= u112 and u114 >= 3 then
                u112 = u113

                if u112 then
                    stopCountdown()
                    return
                end

                startCountdown()
            end

            return
        end

        if u28 then
            u28:Disconnect()

            u28 = nil
        end
    end)
end

return v1