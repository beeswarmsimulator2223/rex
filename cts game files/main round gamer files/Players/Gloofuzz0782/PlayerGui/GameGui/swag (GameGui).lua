-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.GameGui.swag
-- Decompile time: 14.69 ms

local Players = game:GetService("Players")
local Q = game:GetService("ReplicatedStorage"):WaitForChild("Q")
local u19 = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer
local u28 = require(script:WaitForChild("CameraShaker"))

require(script:WaitForChild("CameraShaker").CameraShakePresets)

local u41 = u28.new(
    Enum.RenderPriority.Camera.Value,
    function(a1) -- Line: 11
    end
)
local RunService = game:GetService("RunService")

local function getChassis() -- Line: 16; upvalues: LocalPlayer (val)
    local Vehicles = workspace:FindFirstChild("Vehicles") or workspace:FindFirstChild("VehiclesGarage")
    return Vehicles and Vehicles:FindFirstChild("Chassis" .. LocalPlayer.Name)
end

Q.OnClientEvent:Connect(function(a1, a2)
    -- Line: 22
    -- upvalues: u19 (val), LocalPlayer (val), u41 (val), u28 (val), RunService (val)
    local v1, v2, v3

    if a1 == 1 then
        v1 = Instance.new("BlurEffect", game.Lighting)
        v1.Size = 25

        u19:Create(
            v1,
            TweenInfo.new(10, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
            {Size = 0}
        ):Play()

        task.wait(10)
        v1:Destroy()

        return
    end

    if a1 == 2 then
        shared.currentammo = 0
        return
    end

    if a1 == 3 then
        local GameGui = LocalPlayer.PlayerGui:FindFirstChild("GameGui")
            or LocalPlayer.PlayerGui:FindFirstChild("Garage") or nil
        a2.Parent = GameGui

        if a2.Parent == nil then
            a2:Destroy()
        end

        a2.LocalScript.Disabled = false

        return
    end

    if a1 == 4 then
        local Sound = Instance.new("Sound")
        Sound.Parent = LocalPlayer.PlayerGui.Garage
        Sound.SoundId = "rbxassetid://4699563918"
        Sound.Looped = false
        Sound.PlaybackRegionsEnabled = true
        Sound.PlaybackRegion = NumberRange.new(0.35, Sound.PlaybackRegion.Max)

        Sound:Play()

        task.spawn(function() -- Line: 52; upvalues: Sound (val)
            repeat
                task.wait()
            until not Sound.Playing

            Sound:Destroy()
        end)

        return
    end

    if a1 == 5 then
        if a2 == false then
            u41:StopSustained(1)
            return
        end

        u41:ShakeSustain(u28.Presets.Earthquake)

        return
    end

    if a1 == 6 then
        game.StarterGui:SetCore(
            "SendNotification",
            {Title = "Server Tournament Mode", Duration = 5, Button1 = "OK", Text = tostring(a2)}
        )
        return
    end

    if a1 == 7 then
        game.StarterGui:SetCore(
            "SendNotification",
            {Title = "Tournament Tier", Duration = 5, Button1 = "OK", Text = tostring(a2)}
        )
        return
    end

    if a1 == 8 then
        game.StarterGui:SetCore(
            "SendNotification",
            {
                Title = "Kicked Player",
                Duration = 15,
                Button1 = "OK",
                Text = a2 .. " had incorrect tier",
            }
        )
        return
    end

    if a1 == 9 then
        game.StarterGui:SetCore(
            "SendNotification",
            {Title = "Server Lock", Duration = 15, Button1 = "OK", Text = tostring(a2)}
        )
        return
    end

    if a1 == 10 then
        game.StarterGui:SetCore(
            "SendNotification",
            {Title = "Ref", Duration = 5, Button1 = "OK", Text = tostring(a2)}
        )
        return
    end

    if a1 == 11 then
        game.StarterGui:SetCore(
            "SendNotification",
            {
                Title = "Spawn Ticket Drain Disabled",
                Duration = 5,
                Button1 = "OK",
                Text = tostring(a2),
            }
        )
        return
    end

    if a1 == 12 then
        for k, i2 in pairs(a2) do
            i2.Parent = workspace
            i2.AudioPlayer:Play()
        end

        return
    end

    if a1 == 20 then
        v1 = {
            god = {"QCONSOLE_GOD", "God Mode"},
            ammo = {"QCONSOLE_AMMO", "Infinite Ammo"},
            prot = {"QCONSOLE_PROT", "Spawn Protection"},
            heat = {"QCONSOLE_HEAT", "No Overheat"},
            quake = {"QCONSOLE_QUAKE", "Earthquake"},
            fly = {"QCONSOLE_FLY", "Fly"},
            clip = {"QCONSOLE_CLIP", "Noclip"},
            freeze = {"QCONSOLE_FREEZE", "Freeze"},
            tung = {"QCONSOLE_TUNG", "Tung"},
            shark = {"QCONSOLE_SHARK", "Shark"},
            build = {"QCONSOLE_BUILD", "Infinite Build"},
            mute = {"QCONSOLE_MUTE", "Shadow Mute"},
        }
        v2 = {"QCONSOLE_PLATGOD", "Platform God"}
        v1.platgod = v2

        if typeof(a2) == "table" and a2.who and v1[a2.cmd] then
            v2 = v1[a2.cmd][1]
            v3 = v1[a2.cmd][2]
            local __G = _G
            local v4 = _G[v2] or {}
            __G[v2] = v4
            local v5 = _G[v2]
            v5[a2.who] = a2.on or nil

            game.StarterGui:SetCore(
                "SendNotification",
                {
                    Duration = 4,
                    Button1 = "OK",
                    Title = ("%* %*"):format(v3, if not a2.on then "OFF" else "ON"),
                    Text = tostring(a2.who),
                }
            )

            return
        end

        return
    end

    if a1 == 26 then
        for i, v in ipairs((game:GetService("CollectionService")):GetTagged("QSmoke")) do
            v:Destroy()
        end

        return
    end

    if a1 == 25 then
        if typeof(a2) == "table" and a2.flag then
            local _shared = shared
            v2 = "q" .. a2.flag
            _shared[v2] = a2.on or nil

            if a2.speed then
                shared.qflyspeed = a2.speed
                return
            end
        end

        return
    end

    if a1 == 24 then
        game.StarterGui:SetCore(
            "SendNotification",
            {Title = "Qonsole", Duration = 6, Button1 = "OK", Text = tostring(a2)}
        )
        return
    end

    if a1 == 23 then
        if typeof(a2) ~= "table" then
            return
        end

        _G.QCONSOLE_MATCH = a2

        return
    end

    if a1 == 21 then
        local Vehicles = workspace:FindFirstChild("Vehicles") or workspace:FindFirstChild("VehiclesGarage")
        v1 = Vehicles and Vehicles:FindFirstChild("Chassis" .. LocalPlayer.Name)

        if v1 and v1.PrimaryPart and typeof(a2) == "CFrame" then
            local PrimaryPart = v1.PrimaryPart
            v3 = os.clock() + 0.35

            while os.clock() < v3 do
                if not v1.Parent then
                    break
                end

                v1:PivotTo(a2)

                PrimaryPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                PrimaryPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0)

                RunService.Heartbeat:Wait()
            end
        end
    elseif a1 == 22 then
        local Vehicles_2 = workspace:FindFirstChild("Vehicles") or workspace:FindFirstChild("VehiclesGarage")
        v1 = Vehicles_2 and Vehicles_2:FindFirstChild("Chassis" .. LocalPlayer.Name)
        local HullNode = v1 and (v1:FindFirstChild("HullNode") or v1.PrimaryPart)

        if HullNode and typeof(a2) == "table" then
            if a2.dir ~= "stop" then
                HullNode:ApplyImpulse((if a2.dir ~= "up" then HullNode.CFrame.LookVector else Vector3.new(0, 1, 0)) * HullNode.AssemblyMass * ((tonumber(a2.power)) or 100))
            else
                v3 = os.clock() + 0.25

                while os.clock() < v3 do
                    if not v1.Parent then
                        break
                    end

                    HullNode.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                    HullNode.AssemblyAngularVelocity = Vector3.new(0, 0, 0)

                    RunService.Heartbeat:Wait()
                end
            end
        end
    end
end)

;(game:GetService("RunService")).RenderStepped:Connect(function(a1) -- Line: 209; upvalues: u41 (val)
    local v1 = u41:Update(a1)
    local CurrentCamera = workspace.CurrentCamera
    CurrentCamera.CFrame = CurrentCamera.CFrame * v1
end)

local u68 = game:GetService("UserInputService")

local function aimLook(a1, a2) -- Line: 218
    if not a1:GetAttribute("heli")
        and not a1:GetAttribute("plane")
        and type(shared.xAngle) == "number"
        and type(shared.yAngle) == "number" then
        return ((CFrame.Angles(0, math.rad(shared.xAngle), 0)) * CFrame.Angles(math.rad(shared.yAngle), 0, 0)).LookVector
    end

    return a2.CFrame.LookVector
end

RunService.Heartbeat:Connect(function(a1) -- Line: 227; upvalues: LocalPlayer (val), aimLook (val), u68 (val)
    if not shared.qfly then
        return
    end

    local Vehicles = workspace:FindFirstChild("Vehicles") or workspace:FindFirstChild("VehiclesGarage")
    local v1 = Vehicles and Vehicles:FindFirstChild("Chassis" .. LocalPlayer.Name)
    local HullNode = v1 and (v1:FindFirstChild("HullNode") or v1.PrimaryPart)
    local CurrentCamera = workspace.CurrentCamera

    if HullNode and CurrentCamera then
        local v2 = aimLook(v1, CurrentCamera)
        v1 = Vector3.new(v2.X, 0, v2.Z)
        local RightVector = 0.001 < v1.Magnitude and v1.Unit:Cross((Vector3.new(0, 1, 0)))
            or CurrentCamera.CFrame.RightVector
        local v3 = Vector3.new(0, 0, 0)

        if u68:IsKeyDown(Enum.KeyCode.W) then
            v3 = v3 + v2
        end

        if u68:IsKeyDown(Enum.KeyCode.S) then
            v3 = v3 - v2
        end

        if u68:IsKeyDown(Enum.KeyCode.A) then
            v3 = v3 - RightVector
        end

        if u68:IsKeyDown(Enum.KeyCode.D) then
            v3 = v3 + RightVector
        end

        if u68:IsKeyDown(Enum.KeyCode.Space) then
            v3 = v3 + Vector3.new(0, 1, 0)
        end

        if u68:IsKeyDown(Enum.KeyCode.LeftControl) then
            v3 = v3 - Vector3.new(0, 1, 0)
        end

        local v4 = 0.01 < v3.Magnitude and v3.Unit * (tonumber(shared.qflyspeed) or 120)
            or Vector3.new(0, 0, 0)
        HullNode.AssemblyLinearVelocity = v4
        local v5 = Vector3.new(0, 0, 0)

        if not shared.cToggle and 0.001 < v1.Magnitude then
            v4 = math.clamp(math.asin((math.clamp(v2.Y, -1, 1))), -1.3089969389957472, 1.3089969389957472)
            v4 = (CFrame.Angles(0, math.atan2(-v1.X, -v1.Z), 0))
                * CFrame.Angles(v4, 0, 0)
            local v6, v7 = (v4 * HullNode.CFrame.Rotation:Inverse()):ToAxisAngle()

            if v7 > 3.141592653589793 then
                v6 = -v6
                v7 = 6.283185307179586 - v7
            end

            if v7 > 0.001 then
                v5 = v6 * math.min(v7 * 10, v7 / (math.max(a1, 0.004166666666666667)))
            end
        end

        HullNode.AssemblyAngularVelocity = v5
    end
end)

while task.wait(0.1) do
    if _G.showing1 or _G.showing2 or _G.showing3 or _G.showing4 then
        _G.showing = true
    elseif not _G.randomizeopen then
        _G.showing = false
    else
        _G.showing = true
    end
end