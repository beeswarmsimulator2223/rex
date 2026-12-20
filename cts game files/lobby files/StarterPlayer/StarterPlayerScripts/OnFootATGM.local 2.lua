-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["OnFootATGM.local 2"]
-- Decompile time: 20.03 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Debris = game:GetService("Debris")
local LocalPlayer = Players.LocalPlayer
local VehicleModuleScripts = ReplicatedStorage:WaitForChild("VehicleModuleScripts")
local u30 = nil
local u31 = nil
local u32 = nil
local u33 = nil
local u34 = nil
local u35 = false

local function held() -- Line: 28; upvalues: LocalPlayer (val)
    local Character = LocalPlayer.Character
    local IKHold = Character and Character:FindFirstChild("IKHold")
    local Value = IKHold and IKHold:IsA("ObjectValue") and IKHold.Value

    if Value
        and Value:GetAttribute("Weapon") == "Launcher"
        and Value:GetAttribute("ExternalFire") == true then
        local GunBrick = Value:FindFirstChild("GunBrick", true)
        local Parent = GunBrick and GunBrick.Parent and GunBrick.Parent:FindFirstChild("Config")
        local Shells = Parent and Parent:FindFirstChild("Shells")
        local v1 = Shells and Shells:FindFirstChildWhichIsA("Folder")

        if GunBrick and GunBrick:IsA("BasePart") and v1 then
            return Value, GunBrick, v1
        end

        return nil
    end

    return nil
end

local function atgmType(a1) -- Line: 45; upvalues: VehicleModuleScripts (val); types: a1: userdata
    local ATGMType = a1:FindFirstChild("ATGMType")
    local ATGMTypes = VehicleModuleScripts:FindFirstChild("ATGMTypes")

    return ATGMType and ATGMTypes and ATGMTypes:FindFirstChild(ATGMType.Value) or nil
end

local function loaded(a1) -- Line: 51; types: a1: userdata
    return a1:GetAttribute("Ammo") ~= 0
end

local function setZoom(a1) -- Line: 55; upvalues: u34 (ref); types: a1: boolean
    if not a1 then
        if u34 ~= nil then
            if shared.zoomed then
                shared.zoomed.Value = u34
            end

            u34 = nil
        end

        return
    end

    if not shared.zoomed then
        local BoolValue = Instance.new("BoolValue")
        BoolValue.Name = "zoomed"
        shared.zoomed = BoolValue
    end

    if u34 == nil then
        u34 = shared.zoomed.Value
    end

    shared.zoomed.Value = true
end

local function stopSeeker() -- Line: 74; upvalues: u32 (ref), u33 (ref), u34 (ref)
    if u32 then
        pcall(function() -- Line: 76; upvalues: u32 (upval)
            u32:stop()
        end)

        u32 = nil
    end

    if u33 then
        local GunBrick = u33:FindFirstChild("GunBrick", true)

        if GunBrick then
            GunBrick:SetAttribute("warming", false)
            GunBrick:SetAttribute("warm", false)
        end

        u33 = nil
    end

    if u34 ~= nil then
        if shared.zoomed then
            shared.zoomed.Value = u34
        end

        u34 = nil
    end
end

local function startSeeker(a1, a2, a3)
    -- Line: 92
    -- upvalues: VehicleModuleScripts (val), u31 (ref), u34 (ref), LocalPlayer (val), u32 (ref), u33 (ref)
    -- types: a1: userdata, a2: userdata, a3: userdata
    local ATGMType = a3:FindFirstChild("ATGMType")
    local ATGMTypes = VehicleModuleScripts:FindFirstChild("ATGMTypes")
    local v1 = ATGMType and ATGMTypes and ATGMTypes:FindFirstChild(ATGMType.Value) or nil

    if v1 and u31 then
        if not shared.zoomed then
            local BoolValue = Instance.new("BoolValue")
            BoolValue.Name = "zoomed"
            shared.zoomed = BoolValue
        end

        if u34 == nil then
            u34 = shared.zoomed.Value
        end

        shared.zoomed.Value = true
        a2:SetAttribute("warming", true)
        a2:SetAttribute("warm", false)

        local u54 = u31.new(
            {chassis = LocalPlayer.Character},
            a2
        )
        u54.shellreference = v1

        u54:beginlock()

        u32 = u54
        u33 = a1
        local Attribute = a2:GetAttribute("WarmupTime")

        if typeof(Attribute) ~= "number" then
            Attribute = v1:GetAttribute("WarmupTime") or 3
        end

        if Attribute <= 0 then
            a2:SetAttribute("warm", true)
            return
        end

        task.delay(
            Attribute,
            function() -- Line: 114; upvalues: u32 (upval), u54 (val), a2 (val)
                if u32 == u54 then
                    a2:SetAttribute("warm", true)
                end
            end
        )
    end
end

local function enemies() -- Line: 122; upvalues: RunService (val), Players (val), LocalPlayer (val)
    local Attribute, HullNode, v1
    local v2 = {}
    local v3 = RunService:IsStudio()

    for i, j in workspace.Vehicles:GetChildren() do
        HullNode = j:FindFirstChild("HullNode")
        Attribute = HullNode and HullNode:GetAttribute("Owner")
        v1 = Attribute and Players:FindFirstChild(Attribute)

        if v3 or not v1 or not v1.Team or v1.Team ~= LocalPlayer.Team then
            table.insert(v2, j)
        end
    end

    return v2
end

local function effects(a1, a2, a3)
    -- Line: 137
    -- upvalues: Debris (val), VehicleModuleScripts (val), LocalPlayer (val)
    -- types: a1: userdata, a2: userdata, a3: userdata
    local Attribute, ShellCasingType
    local Attachment = a2:FindFirstChild("Attachment")
    local v1 = Attachment and Attachment:GetChildren() or {}

    for i, j in v1 do
        if j:IsA("ParticleEmitter") then
            Attribute = j:GetAttribute("EmitCount")
            j:Emit(Attribute or 8)
        elseif j:IsA("PointLight") then
            j.Enabled = true
            task.delay(
                0.08,
                function() -- Line: 144; upvalues: j (val)
                    j.Enabled = false
                end
            )
        end
    end

    for k, n in a1:GetDescendants() do
        if n.Name == "Backblast" and n:IsA("Attachment") then
            for m, i5 in n:GetChildren() do
                if i5:IsA("ParticleEmitter") then
                    i5:Emit(5)
                elseif i5:IsA("PointLight") then
                    i5.Enabled = true
                    task.delay(
                        0.12,
                        function() -- Line: 156; upvalues: i5 (val)
                            i5.Enabled = false
                        end
                    )
                end
            end
        end
    end

    local CannonFire = a3:FindFirstChild("CannonFire")

    if CannonFire and CannonFire:IsA("Sound") then
        v1 = CannonFire:Clone()
        v1.Parent = a2

        v1:Play()
        Debris:AddItem(v1, (math.max(v1.TimeLength, 3)) + 1)
    end

    local CasingTypes = VehicleModuleScripts:FindFirstChild("CasingTypes")
    local Character = LocalPlayer.Character

    if Character then
        Character = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    end

    for i6, i7 in a1:GetDescendants() do
        ShellCasingType = false

        if i7.Name == "Eject" then
            ShellCasingType = i7:IsA("Attachment") and i7:FindFirstChild("ShellCasingType")
        end

        local u107 = ShellCasingType

        if u107 then
            u107 = CasingTypes

            if u107 then
                u107 = CasingTypes:FindFirstChild(ShellCasingType.Value)
            end
        end

        if u107 then
            task.delay(
                i7:GetAttribute("Delay") or 0,
                function() -- Line: 176; upvalues: u107 (val), i7 (val), Character (val), Debris (upval)
                    local v1 = u107:Clone()
                    v1.Size = v1.Size * 0.5
                    v1.CFrame = i7.WorldCFrame
                    v1.CanCollide = true
                    v1.Anchored = false
                    v1.CollisionGroup = "1IGNORED"
                    local Attribute = i7:GetAttribute("Velocity")
                    local v2 = (not (typeof(Attribute) ~= "Vector3")
                        and i7.WorldCFrame:VectorToWorldSpace(Attribute)
                        or Vector3.new(0, 0, 0))
                        * 0.35
                    v1.AssemblyLinearVelocity = v2
                        + (Character and Character.AssemblyLinearVelocity or Vector3.new(0, 0, 0))
                    local Projectiles = workspace:FindFirstChild("Projectiles") or workspace
                    v1.Parent = Projectiles

                    Debris:AddItem(v1, 8)
                end
            )
        end
    end
end

local function fire()
    -- Line: 193
    -- upvalues: held (val), LocalPlayer (val), u35 (ref), u30 (ref), u32 (ref), ReplicatedStorage (val), u33 (ref)
    -- upvalues: effects (val), enemies (val)
    local v1, v2, v3 = held()
    local Character = LocalPlayer.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    if not u35 and v1 and v2 and v3 and HumanoidRootPart and u30 then
        local v4 = v1:GetAttribute("Ammo") ~= 0

        if v4 then
            local OnFoot, Parent, err, err_2, lockedobj, success, success_3, v5, v6
            v4 = v2:GetAttribute("irlock") == true
            local u31 = u32

            if not v4 then
                OnFoot = ReplicatedStorage:FindFirstChild("OnFoot")
                u35 = true
                success, err = pcall(OnFoot.InvokeServer, OnFoot, "atgm")
                u35 = false

                if success and err == true then
                    Parent = v3.Parent.Parent
                    lockedobj = nil
                    v5 = nil

                    if v4 and u31 and u31.lockedobj then
                        lockedobj = u31.lockedobj
                        lockedobj:SetAttribute("irlocked", true)

                        v5 = lockedobj.CFrame:ToObjectSpace((CFrame.new(shared.isTracking and not (shared.trackedTargetOffsetFor ~= lockedobj) and shared.trackedTargetOffset or u31.bestpos)))
                        pcall(function() -- Line: 219; upvalues: u31 (val)
                            u31:stop()
                        end)

                        u31.lockedobj = nil
                    end

                    u32 = nil
                    u33 = nil

                    v2:SetAttribute("warming", false)
                    v2:SetAttribute("warm", false)
                    effects(v1, v2, Parent)

                    v6 = v3.ShellSpeed.Value * (workspace:GetAttribute("shellspeedmult") or 1)
                    v4 = v3.BulletGravity.Value * workspace.Gravity / 35
                    success_3, err_2 = pcall(u30.Trajectory, Character, v2.CFrame.LookVector, v6, v2.Position, Parent.GunCaliber.Value, v4, HumanoidRootPart.AssemblyLinearVelocity, v3.Penetration.Value, v2.Orientation, false, v3, v2, enemies(), "Missile", lockedobj, v5, u31)

                    if not success_3 then
                        warn("[OnFootATGM] " .. tostring(err_2))
                    end

                    return
                end

                return
            end

            if u31 and v2:GetAttribute("warm") and u31.lockedobj and not u31.jammed then
                OnFoot = ReplicatedStorage:FindFirstChild("OnFoot")
                u35 = true
                success, err = pcall(OnFoot.InvokeServer, OnFoot, "atgm")
                u35 = false

                if success and err == true then
                    Parent = v3.Parent.Parent
                    lockedobj = nil
                    v5 = nil

                    if v4 and u31 and u31.lockedobj then
                        lockedobj = u31.lockedobj
                        lockedobj:SetAttribute("irlocked", true)

                        v5 = lockedobj.CFrame:ToObjectSpace((CFrame.new(shared.isTracking and not (shared.trackedTargetOffsetFor ~= lockedobj) and shared.trackedTargetOffset or u31.bestpos)))
                        pcall(function() -- Line: 219; upvalues: u31 (val)
                            u31:stop()
                        end)

                        u31.lockedobj = nil
                    end

                    u32 = nil
                    u33 = nil

                    v2:SetAttribute("warming", false)
                    v2:SetAttribute("warm", false)
                    effects(v1, v2, Parent)

                    v6 = v3.ShellSpeed.Value * (workspace:GetAttribute("shellspeedmult") or 1)
                    v4 = v3.BulletGravity.Value * workspace.Gravity / 35
                    success_3, err_2 = pcall(u30.Trajectory, Character, v2.CFrame.LookVector, v6, v2.Position, Parent.GunCaliber.Value, v4, HumanoidRootPart.AssemblyLinearVelocity, v3.Penetration.Value, v2.Orientation, false, v3, v2, enemies(), "Missile", lockedobj, v5, u31)

                    if not success_3 then
                        warn("[OnFootATGM] " .. tostring(err_2))
                    end
                end
            end
        end
    end
end

UserInputService.InputBegan:Connect(function(a1, a2) -- Line: 238; upvalues: held (val), fire (val)
    if a2 then
        return
    end

    if a1.UserInputType == Enum.UserInputType.MouseButton1 then
        if held() then
            task.spawn(fire)
        end
    elseif a1.KeyCode == Enum.KeyCode.ButtonR2 and held() then
        task.spawn(fire)
    end
end)

RunService.Heartbeat:Connect(function()
    -- Line: 250
    -- upvalues: held (val), LocalPlayer (val), u30 (ref), VehicleModuleScripts (val), u31 (ref), u32 (ref), u33 (ref)
    -- upvalues: stopSeeker (val), startSeeker (val)
    local v1, v2, v3 = held()
    local Character = LocalPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    local v4 = false

    if v1 ~= nil then
        v4 = false

        if Character:GetAttribute("IKAiming") == true then
            v4 = false

            if Humanoid ~= nil then
                v4 = false

                if 0 < Humanoid.Health then
                    v4 = v1:GetAttribute("Ammo") ~= 0
                end
            end
        end
    end

    if v1 and u30 == nil then
        shared.baseFov = shared.baseFov or 48
        local _shared = shared
        local turretConns = shared.turretConns or {}
        _shared.turretConns = turretConns
        local success, err = pcall(require, (VehicleModuleScripts:WaitForChild("Trajectory")))
        local success_2, err_2 = pcall(require, (((VehicleModuleScripts:WaitForChild("GunControls")):WaitForChild("Fire")):WaitForChild("IRLock")))

        if not success or not success_2 then
            local v5 = success and err_2 or err
            warn("[OnFootATGM] " .. tostring(v5))

            u30 = false
        else
            u30 = err
            u31 = err_2
        end
    end

    if not v4 then
        if u32 or u33 then
            stopSeeker()
        end

        return
    end

    if u33 ~= v1 or not v2:GetAttribute("warming") and not v2:GetAttribute("warm") then
        stopSeeker()
        startSeeker(v1, v2, v3)
    end
end)

LocalPlayer.CharacterRemoving:Connect(stopSeeker)