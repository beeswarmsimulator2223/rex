-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.killcam
-- Decompile time: 458.16 ms

local v1
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ContextActionService = game:GetService("ContextActionService")
local TweenService = game:GetService("TweenService")
local GuiService = game:GetService("GuiService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local PhysicsService = game:GetService("PhysicsService")
local LocalPlayer = Players.LocalPlayer
local u45 = LocalPlayer:WaitForChild("PlayerGui")
local CurrentCamera = workspace.CurrentCamera
local KillcamRemote = ReplicatedStorage:WaitForChild("KillcamRemote", 120)

if not KillcamRemote then
    return
end

local MultModule = require(ReplicatedStorage:WaitForChild("MultModule"))
local crewtbl = require(ReplicatedStorage:WaitForChild("crewtbl"))
local Intermission = ReplicatedStorage:WaitForChild("Intermission", 30)
local u72 = Enum.RenderPriority.Last.Value + 100
local u77 = Color3.fromRGB(255, 136, 0)
local u82 = Color3.fromRGB(252, 232, 140)
local u83 = {
    killcam = true,
    ScreenGui = true,
    Chat = true,
    BubbleChat = true,
    Freecam = true,
    QConsole = true,
    QonsoleTournament = true,
    Admin = true,
    Prompts = true,
}
local u84 = {
    HullNode = true,
    GunMount = true,
    RecoilMount = true,
    GunBrick = true,
    Part = true,
    TopPoint = true,
    alignturretweight = true,
    aligngunweight = true,
    Float = true,
    ["Bounding Box"] = true,
    GunnerSight = true,
    Pen = true,
    FollowHz = true,
    FollowVt = true,
    CrewSurrender = true,
}
local u100 = {}

for i, v in ipairs(crewtbl) do
    u100[v] = true
end

local u113 = nil
local u114 = nil
local u115 = nil
local u116 = 0
local u117 = {}

local function killcamEnabled() -- Line: 65
    local v1 = false

    if workspace:GetAttribute("killcam") == true then
        v1 = shared.Killcam ~= false
    end

    return v1
end

local function plain(a1) -- Line: 69
    return (((tostring(a1 or ""):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;"))
end

local function rgb(a1) -- Line: 73
    return string.format("rgb(%d, %d, %d)", math.round(a1.R * 255), math.round(a1.G * 255), (math.round(a1.B * 255)))
end

local function skipPrompt() -- Line: 77; upvalues: UserInputService (val), GuiService (val)
    local LastInputType = UserInputService:GetLastInputType()

    if not GuiService:IsTenFootInterface() and LastInputType ~= Enum.UserInputType.Gamepad1 then
        if UserInputService.GamepadEnabled
            and not UserInputService.KeyboardEnabled
            and not UserInputService.TouchEnabled then
            return "<font color=\"rgb(112, 240, 91)\">Ⓐ</font> TO SKIP"
        end

        if LastInputType == Enum.UserInputType.Touch then
            return "TAP TO SKIP"
        end

        if UserInputService.TouchEnabled
            and not UserInputService.KeyboardEnabled
            and not UserInputService.MouseEnabled then
            return "TAP TO SKIP"
        end

        return "SPACE TO SKIP"
    end

    return "<font color=\"rgb(112, 240, 91)\">Ⓐ</font> TO SKIP"
end

local function liveOwnChassis() -- Line: 88; upvalues: LocalPlayer (val)
    for i, v in ipairs(workspace.Vehicles:GetChildren()) do
        if v.Name == "Chassis" .. LocalPlayer.Name and v:GetAttribute("Dead") ~= true then
            return v
        end
    end

    return nil
end

local function findKillerChassis(a1) -- Line: 97
    local v1 = nil

    for i, v in ipairs(workspace.Vehicles:GetChildren()) do
        if v.Name == "Chassis" .. a1 then
            if v:GetAttribute("Dead") ~= true then
                return v
            end

            v1 = v
        end
    end

    return v1
end

local function getGui() -- Line: 110; upvalues: u45 (val)
    local killcam = u45:FindFirstChild("killcam")

    if not killcam then
        local killcam_2 = (game:GetService("StarterGui")):FindFirstChild("killcam")

        if not killcam_2 then
            return nil
        end

        killcam = killcam_2:Clone()
        killcam.ResetOnSpawn = false
        killcam.Enabled = false
        killcam.Parent = u45
    end

    return killcam
end

local function stopHeliCamera() -- Line: 125; upvalues: ReplicatedStorage (val)
    local VehicleModuleScripts = ReplicatedStorage:FindFirstChild("VehicleModuleScripts")
    local HeliHi = VehicleModuleScripts and VehicleModuleScripts:FindFirstChild("HeliHi")

    if not HeliHi then
        return
    end

    local success, err = pcall(require, HeliHi)

    if success and type(err) == "table" then
        local mouseController = err.mouseController

        if mouseController then
            pcall(function() -- Line: 137; upvalues: mouseController (val)
                mouseController:Stop()
            end)

            err.mouseController = nil
        end
    end
end

local function isCF(a1) -- Line: 144
    if typeof(a1) ~= "CFrame" then
        return false
    end

    local Position = a1.Position
    local v1 = false

    if Position.X == Position.X then
        v1 = false

        if Position.Y == Position.Y then
            v1 = false

            if Position.Z == Position.Z then
                v1 = Position.Magnitude < 1000000
            end
        end
    end

    return v1
end

local function isJunk(a1) -- Line: 152; upvalues: u84 (val)
    local Name = a1.Name
    local v1 = u84[Name]

    if not v1 then
        v1 = string.find(Name, "Hz")

        if not v1 then
            v1 = string.find(Name, "Vt")

            if not v1 then
                v1 = string.find(Name, "Antenna")

                if not v1 then
                    v1 = a1:IsA("Part")

                    if v1 then
                        v1 = false

                        if a1.Shape == Enum.PartType.Ball then
                            v1 = not string.find(Name, "Wheel")
                        end
                    end
                end
            end
        end
    end

    return v1
end

local u137 = setmetatable(
    {},
    {__mode = "k"}
)

local function recoilSet(a1, a2, a3, a4) -- Line: 160; upvalues: u137 (val)
    local Part1, v1
    local v2 = u137[a1]

    if v2 and v2.start == a2 then
        return v2.set
    end

    local v3 = {[a2] = true}
    local v4 = {a2}
    v2 = 1
    local v5, v6, v7, v8 = a3, a4, a2, a1

    while v2 <= #v4 do
        v1 = v4[v2]
        v2 = v2 + 1

        for i, v in ipairs(v1:GetJoints()) do
            if v ~= v5 then
                if not v:IsA("WeldConstraint") then
                    if v:IsA("JointInstance") then
                        Part1 = not (v.Part0 ~= v1) and v.Part1 or v.Part0

                        if Part1 and not v3[Part1] and Part1:IsDescendantOf(v6) then
                            v3[Part1] = true
                            v4[#v4 + 1] = Part1
                        end
                    end
                elseif v.Enabled or v:IsA("JointInstance") then
                    Part1 = not (v.Part0 ~= v1) and v.Part1 or v.Part0

                    if Part1 and not v3[Part1] and Part1:IsDescendantOf(v6) then
                        v3[Part1] = true
                        v4[#v4 + 1] = Part1
                    end
                end
            end
        end
    end

    u137[v8] = {start = v7, set = v3}

    return v3
end

local function recoilRest(a1, a2) -- Line: 184; upvalues: recoilSet (val)
    local Recoil = a1 and a1:FindFirstChild("Recoil")

    if Recoil and Recoil:IsA("PrismaticConstraint") then
        local Attachment0 = Recoil.Attachment0
        local Attachment1 = Recoil.Attachment1
        local Parent = Attachment0 and Attachment0.Parent
        local Parent_2 = Attachment1 and Attachment1.Parent

        if Parent and Parent_2 and Parent:IsA("BasePart") and Parent_2:IsA("BasePart") then
            local Attribute, CrewRecoil, WorldAxis, v1, v2
            local _ipairs = ipairs
            local v3 = a2

            for i, v in _ipairs({Parent_2, Parent}) do
                CrewRecoil = v:FindFirstChild("CrewRecoil")
                Attribute = CrewRecoil and CrewRecoil:IsA("Weld") and CrewRecoil:GetAttribute("BaseC0")

                if typeof(Attribute) == "CFrame"
                    and CrewRecoil.Part0
                    and CrewRecoil.Part1 == v then
                    v1 = CrewRecoil.Part0.CFrame * Attribute * CrewRecoil.C1:Inverse()
                    return (recoilSet(Recoil, v, CrewRecoil, v4)), v1 * v.CFrame:Inverse()
                end
            end

            local AssemblyRootPart = v3 and v3.AssemblyRootPart

            if Parent_2.AssemblyRootPart ~= AssemblyRootPart then
                WorldAxis = Attachment0.WorldAxis
                v2 = (Attachment1.WorldPosition - Attachment0.WorldPosition):Dot(WorldAxis)

                return (recoilSet(Recoil, Parent_2, nil, v4)), CFrame.new(WorldAxis * (-1 * v2))
            end

            if Parent.AssemblyRootPart == AssemblyRootPart then
                return nil
            end

            WorldAxis = Attachment0.WorldAxis
            v2 = (Attachment1.WorldPosition - Attachment0.WorldPosition):Dot(WorldAxis)

            return (recoilSet(Recoil, Parent, nil, v4)), CFrame.new(WorldAxis * (1 * v2))
        end

        return nil
    end

    return nil
end

local function vehiclePose(a1) -- Line: 216; upvalues: recoilRest (val)
    local HullNode = a1 and a1:FindFirstChild("HullNode")

    if HullNode and HullNode:IsA("BasePart") then
        local CFrame_2 = HullNode.CFrame
        local v1 = a1:FindFirstChild("TurretStr")
        local GunStr = a1:FindFirstChild("GunStr")
        local v2 = a1:FindFirstChild("Turret")
        local Gun = a1:FindFirstChild("Gun")
        local v3 = v1 and v2 and v2:FindFirstChild(v1.Value)
        v1 = GunStr and Gun and Gun:FindFirstChild(GunStr.Value)
        local v4 = v3 and v3:FindFirstChild("Mantlet")

        if v4 and not v4:IsA("Model") then
            v4 = nil
        end

        local PrimaryPart = v3 and v3:IsA("Model") and v3.PrimaryPart or nil
        local PrimaryPart_2 = v1 and v1:IsA("Model") and v1.PrimaryPart
            or v4 and v4.PrimaryPart or nil
        local AssemblyRootPart = HullNode.AssemblyRootPart
        local AssemblyRootPart_2 = PrimaryPart and PrimaryPart.AssemblyRootPart or nil
        local AssemblyRootPart_3 = PrimaryPart_2 and PrimaryPart_2.AssemblyRootPart or nil
        local success, err, v5 = pcall(recoilRest, v1, PrimaryPart_2)
        local v6 = {hull = CFrame_2}
        local v7 = PrimaryPart and CFrame_2:ToObjectSpace(PrimaryPart.CFrame) or nil
        v6.turret = v7
        v7 = PrimaryPart_2 and CFrame_2:ToObjectSpace(PrimaryPart_2.CFrame) or nil
        v6.gun = v7
        v6.turretFolder = v2
        v6.gunFolder = Gun
        v6.mantlet = v4
        v6.turretRoot = not (AssemblyRootPart_2 == AssemblyRootPart) and AssemblyRootPart_2 or nil
        v6.gunRoot = not (AssemblyRootPart_3 == AssemblyRootPart)
            and not (AssemblyRootPart_3 == AssemblyRootPart_2) and AssemblyRootPart_3
            or nil
        v6.recoilParts = success and err or nil
        v6.recoilFix = success and v5 or nil

        return v6
    end

    return nil
end

local function restCFrame(a1, a2) -- Line: 250
    local recoilParts = a2.recoilParts

    if recoilParts and recoilParts[a1] then
        return a2.recoilFix * a1.CFrame
    end

    return a1.CFrame
end

local function poseMaps(a1, a2) -- Line: 258
    local v1 = a1.hull:Inverse()
    local identity = CFrame.identity

    if a1.turret
        and a2.turret
        and (a1.turret.Position - a2.turret.Position).Magnitude < 12
        and 0.9 < (a1.turret.UpVector:Dot(a2.turret.UpVector)) then
        identity = a2.turret * a1.turret:Inverse()
    end

    local identity_2 = CFrame.identity

    if a1.gun and a2.gun then
        local v2 = identity * a1.gun

        if (v2.Position - a2.gun.Position).Magnitude < 12
            and 0.9 < (v2.RightVector:Dot(a2.gun.RightVector)) then
            identity_2 = a2.gun * v2:Inverse()
        end
    end

    return {
        hull = a2.hull * v1,
        turret = a2.hull * identity * v1,
        gun = a2.hull * identity_2 * identity * v1,
    }
end

local function classOf(a1, a2) -- Line: 278
    local AssemblyRootPart = a1.AssemblyRootPart

    if AssemblyRootPart and AssemblyRootPart == a2.gunRoot then
        return "gun"
    end

    if a2.gunFolder and a1:IsDescendantOf(a2.gunFolder) then
        return "gun"
    end

    if a2.mantlet and a1:IsDescendantOf(a2.mantlet) then
        return "gun"
    end

    if AssemblyRootPart and AssemblyRootPart == a2.turretRoot then
        return "turret"
    end

    if a2.turretFolder and a1:IsDescendantOf(a2.turretFolder) then
        return "turret"
    end

    return "hull"
end

local function cloneFiltered(a1, a2) -- Line: 292
    local u93 = {}
    local u3 = {}
    local u4 = {[a1] = true}
    local Archivable = a1.Archivable
    local success, err = pcall(function() -- Line: 296; upvalues: a1 (val), u4 (val), a2 (val), u93 (val), u3 (val)
        for i, v in ipairs(a1:GetDescendants()) do
            if u4[v.Parent] and v.Archivable then
                if not a2(v) then
                    v.Archivable = false
                    u3[#u3 + 1] = v
                else
                    u4[v] = true
                    u93[#u93 + 1] = v
                end
            end
        end

        a1.Archivable = true

        return a1:Clone()
    end)
    a1.Archivable = Archivable

    for i, v in ipairs(u3) do
        v.Archivable = true
    end

    if success and err then
        local v1
        local v2 = err:GetDescendants()

        if #v2 ~= #u93 then
            err:Destroy()
            return nil
        end

        for i2, i3 in ipairs(u93) do
            v1 = v2[i2]

            if v1.ClassName == i3.ClassName and v1.Name == i3.Name then
                continue
            end

            err:Destroy()

            return nil
        end

        table.insert(u93, 1, a1)
        table.insert(v2, 1, err)

        for i4, j in ipairs(v2) do
            for i5, k in ipairs(j:GetTags()) do
                j:RemoveTag(k)
            end
        end

        return err, u93, v2
    end

    return nil
end

local function chunkRoots(a1, a2) -- Line: 340
    local walk
    local u2 = {}

    function walk(a1, a2_2, a3) -- Line: 342; upvalues: a2 (val), walk (val), u2 (val)
        local v1
        local v2, v3 = a3, a2_2

        for i, v in ipairs(a1:GetChildren()) do
            if v:IsA("Folder") or v:IsA("Model") or v:IsA("BasePart") then
                if v2 ~= 0 or not a2 or not a2(v) then
                    if not (v2 < 3) or v:IsA("BasePart") then
                        u2[#u2 + 1] = {root = v, path = v3, top = v3[1] or v}
                    else
                        v1 = #v:GetDescendants()

                        if not (v1 > 150) then
                            u2[#u2 + 1] = {root = v, path = v3, top = v3[1] or v}
                        else
                            v1 = table.clone(v3)
                            v1[#v1 + 1] = v

                            walk(v, v1, v2 + 1)
                        end
                    end
                end
            end
        end
    end

    walk(
        a1,
        {},
        0
    )

    return u2
end

local function holderFor(a1, a2, a3) -- Line: 359
    local v1
    local v2 = a1
    local v3 = a3

    for i, v in ipairs(a2) do
        v1 = v3[v]

        if not v1 then
            v1 = Instance.new(if not v:IsA("Folder") then "Model" else "Folder")
            v1.Name = v.Name
            v1.Parent = v2
            v3[v] = v1
        end

        v2 = v1
    end

    return v2
end

local function snapshot(a1) -- Line: 374; upvalues: vehiclePose (val), classOf (val)
    local u61 = {}
    local u62 = vehiclePose(a1)

    if not u62 then
        return {parts = u61}
    end

    local function add(a1) -- Line: 380; upvalues: u61 (val), u62 (val), classOf (upval)
        local v1 = {}
        local recoilParts = u62.recoilParts
        local CFrame_2 = if not recoilParts then
            a1.CFrame
        else
            if not recoilParts[a1] then a1.CFrame else u62.recoilFix * a1.CFrame
        v1.cf = CFrame_2
        v1.health = a1:GetAttribute("Health")
        v1.transparency = a1.Transparency
        v1.color = a1.Color
        v1.material = a1.Material
        v1.query = a1.CanQuery
        v1.group = a1.CollisionGroup
        v1.cls = classOf(a1, u62)
        u61[a1] = v1
    end

    for i, v in ipairs(a1:GetChildren()) do
        if v.Name ~= "Tracks" then
            if v:IsA("BasePart") then
                add(v)
            end

            for i2, i3 in ipairs(v:GetDescendants()) do
                if i3:IsA("BasePart") then
                    add(i3)
                end
            end
        end
    end

    return {parts = u61, pose = u62}
end

local function ghostKeeper(a1, a2, a3) -- Line: 398; upvalues: isJunk (val)
    return function(a1_2) -- Line: 399; upvalues: a1 (val), a2 (val), a3 (val), isJunk (upval)
        if not a1_2:IsA("BasePart") then
            if a1_2:IsA("Model") then
                return a1_2.Name ~= "AWESOME FLAG"
            end

            return a1_2:IsA("Folder") or a1_2:IsA("DataModelMesh")
        end

        local v1 = a1.parts[a1_2]

        if v1 and a1_2.Name ~= "HullNode" then
            local Name = a1_2.Name
            local health = v1.health
            local Attribute = a1_2:GetAttribute("PartRef")
            local v2 = false

            if Attribute ~= nil then
                v2 = true

                if a2[Attribute] == nil then
                    v2 = Attribute == a3
                end
            end

            local transparency = tonumber((a1_2:GetAttribute("OrigTransp"))) or v1.transparency
            v1 = a1_2:GetAttribute("RestOffset") ~= nil
            local v3 = false

            if health ~= nil then
                v3 = string.find(Name, "Track") ~= nil
            end

            if isJunk(a1_2) and not v2 then
                return false
            end

            if health == nil and transparency >= 1 then
                return false
            end

            if v1 and transparency >= 1 and not v3 and not v2 then
                return false
            end

            if string.find(Name, "Ammunition")
                and not v2
                and (a1_2:GetAttribute("Ammo") or 1) <= 0 then
                return false
            end

            return true
        end

        return false
    end
end

local function replicaKeep(a1) -- Line: 433; upvalues: u100 (val)
    if not a1:IsA("BasePart") then
        if a1:IsA("Model") then
            return a1.Name ~= "AWESOME FLAG"
        end

        return a1:IsA("Folder")
            or a1:IsA("DataModelMesh")
                or a1:IsA("SurfaceAppearance") or a1:IsA("Decal") or a1:IsA("Texture")
    end

    local v1 = false

    if a1.Transparency < 0.99 then
        v1 = false

        if a1.LocalTransparencyModifier < 0.99 then
            v1 = false

            if a1.Name ~= "HullNode" then
                v1 = false

                if a1.Name ~= "Pen" then
                    v1 = not u100[a1.Name]
                end
            end
        end
    end

    return v1
end

local u151 = {}

local function shellCanHit(a1) -- Line: 445; upvalues: u151 (val), PhysicsService (val)
    local v1 = u151[a1]

    if v1 == nil then
        local success, err = pcall(function() -- Line: 448; upvalues: PhysicsService (upval), a1 (val)
            return PhysicsService:CollisionGroupsAreCollidable("Default", a1)
        end)
        u151[a1] = success and err == true
    end

    return v1
end

local function styleGhost(a1, a2, a3, a4, a5) -- Line: 457; upvalues: u151 (val), PhysicsService (val)
    local dead
    local Name = a1.Name
    local health = a2.health
    local transparency = tonumber((a1:GetAttribute("OrigTransp"))) or a2.transparency
    local v1 = a1:GetAttribute("RestOffset") ~= nil
    local v2 = false

    if health ~= nil then
        v2 = string.find(Name, "Track") ~= nil
    end

    a1.Anchored = true
    a1.CanCollide = false
    a1.CanTouch = false
    a1.CanQuery = false
    a1.CastShadow = false
    a1.LocalTransparencyModifier = 1
    a1.CollisionGroup = "Default"
    a4.parts[#a4.parts + 1] = a1

    if a3 or a5 then
        a4.query[#a4.query + 1] = a1
    elseif a2.query then
        local group = a2.group
        local v3 = u151[group]

        if v3 == nil then
            local success, err = pcall(function() -- Line: 448; upvalues: PhysicsService (upval), group (val)
                return PhysicsService:CollisionGroupsAreCollidable("Default", group)
            end)
            u151[group] = success and err == true
        end

        if v3 then
            a4.query[#a4.query + 1] = a1
        end
    end

    if a1.Material ~= a2.material then
        a1.Material = a2.material
    end

    a1.Color = a2.color
    local v4 = false

    if health ~= nil then
        v4 = not v1 and not v2
    end

    if v4 then
        a1.Transparency = 0
        v2 = a1:GetAttribute("TotalHealth") or health

        if not v2 or not (v2 > 0) then
            if transparency >= 1 then
                a1.Color = Color3.fromRGB(190, 190, 190)

                if a1:IsA("MeshPart") then
                    a1.TextureID = ""
                end
            end
        elseif health < v2 then
            if a1:IsA("MeshPart") then
                a1.TextureID = ""
            end

            if not (health <= 0) then
                a1.Color = Color3.fromHSV(health / v2 / 3, 1, 1)
            else
                a1.Color = Color3.fromRGB(61, 0, 0)
            end
        elseif transparency >= 1 then
            a1.Color = Color3.fromRGB(190, 190, 190)

            if a1:IsA("MeshPart") then
                a1.TextureID = ""
            end
        end

        if a3 then
            dead = health <= 0 and a4.dead or a4.damaged
            dead[#dead + 1] = a1

            return
        end

        return
    end

    if a3 and health ~= nil then
        a1.Transparency = 0
        v2 = a1:GetAttribute("TotalHealth") or health

        if not v2 or not (v2 > 0) then
            if transparency >= 1 then
                a1.Color = Color3.fromRGB(190, 190, 190)

                if a1:IsA("MeshPart") then
                    a1.TextureID = ""
                end
            end
        elseif health < v2 then
            if a1:IsA("MeshPart") then
                a1.TextureID = ""
            end

            if not (health <= 0) then
                a1.Color = Color3.fromHSV(health / v2 / 3, 1, 1)
            else
                a1.Color = Color3.fromRGB(61, 0, 0)
            end
        elseif transparency >= 1 then
            a1.Color = Color3.fromRGB(190, 190, 190)

            if a1:IsA("MeshPart") then
                a1.TextureID = ""
            end
        end

        if not a3 then
            return
        end

        dead = health <= 0 and a4.dead or a4.damaged
        dead[#dead + 1] = a1

        return
    end

    a1.Transparency = math.max(transparency, 0.72)
end

local function neutralizers(a1, a2) -- Line: 506
    local v1 = a1:FindFirstChild("HullStr")
    local TurretStr = a1:FindFirstChild("TurretStr")
    local Hull = v1 and a1:FindFirstChild("Hull") and a1.Hull:FindFirstChild(v1.Value)
    v1 = TurretStr
        and a1:FindFirstChild("Turret") and a1.Turret:FindFirstChild(TurretStr.Value)
    local v2 = Hull and Hull:FindFirstChild("Config") and Hull.Config:FindFirstChild("HzPos")
    local Config = v1 and v1:FindFirstChild("Config") and v1.Config:FindFirstChild("VtPos")
    local identity = CFrame.identity
    local v3 = nil

    if a2.turret and v2 and typeof(v2.Value) == "Vector3" then
        local Value_4 = v2.Value
        identity = (CFrame.new(Value_4)) * a2.turret.Rotation:Inverse()
            * CFrame.new(-Value_4)
        v3 = identity * a2.turret
    end

    local identity_2 = CFrame.identity

    if v3 and a2.gun and Config and typeof(Config.Value) == "Vector3" then
        local v4 = v3:ToObjectSpace(identity * a2.gun)
        local v5 = v3 * CFrame.new(Config.Value)
        identity_2 = v5 * v4.Rotation:Inverse() * v5:Inverse()
    end

    return identity, identity_2
end

local function destroyScene(a1) -- Line: 528
    if not a1 then
        return
    end

    for i, v in ipairs({a1.wreckBag or false, a1.killerBag or false}) do
        if v and v.pending then
            v.pending:Disconnect()

            v.pending = nil
        end
    end

    if a1.folder then
        a1.folder:Destroy()
    end

    if a1.view then
        a1.view:Destroy()
    end
end

local function buildScene(a1)
    -- Line: 546
    -- upvalues: poseMaps (val), isJunk (val), chunkRoots (val), cloneFiltered (val), styleGhost (val), holderFor (val)
    -- upvalues: findKillerChassis (val), vehiclePose (val), replicaKeep (val), classOf (val), neutralizers (val)
    local Attribute, root_2, u1198, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10
    local payload = a1.payload
    local hit_2 = not (type(payload.hit) ~= "table") and payload.hit or nil
    local snap = a1.snap
    local chassis = a1.chassis
    local pose = snap and snap.pose

    if not pose or not chassis or not chassis.Parent then
        error("wreck missing", 0)
    end

    local v11 = {hull = pose.hull}

    if hit_2 then
        local v12
        local victimCF = hit_2.victimCF

        if typeof(victimCF) == "CFrame" then
            local Position = victimCF.Position
            v12 = false

            if Position.X == Position.X then
                v12 = false

                if Position.Y == Position.Y then
                    v12 = false

                    if Position.Z == Position.Z then
                        v12 = Position.Magnitude < 1000000
                    end
                end
            end
        else
            v12 = false
        end

        if v12 then
            local v13
            v11.hull = hit_2.victimCF
            local vTurret = hit_2.vTurret

            if typeof(vTurret) == "CFrame" then
                local Position_2 = vTurret.Position
                v13 = false

                if Position_2.X == Position_2.X then
                    v13 = false

                    if Position_2.Y == Position_2.Y then
                        v13 = false

                        if Position_2.Z == Position_2.Z then
                            v13 = Position_2.Magnitude < 1000000
                        end
                    end
                end
            else
                v13 = false
            end

            v11.turret = v13 and hit_2.vTurret or nil
            local vGun = hit_2.vGun

            if typeof(vGun) == "CFrame" then
                local Position_3 = vGun.Position
                v13 = false

                if Position_3.X == Position_3.X then
                    v13 = false

                    if Position_3.Y == Position_3.Y then
                        v13 = false

                        if Position_3.Z == Position_3.Z then
                            v13 = Position_3.Magnitude < 1000000
                        end
                    end
                end
            else
                v13 = false
            end

            v11.gun = v13 and hit_2.vGun or nil
        end
    end

    if not hit_2 then
        u1198 = nil
    else
        u1198 = tonumber(hit_2.hitRef)

        if not u1198 then
            u1198 = nil
        end
    end

    local u1200 = {}

    if hit_2 and type(hit_2.dmg) == "table" then
        for k in pairs(hit_2.dmg) do
            v1 = tonumber(k)

            if v1 then
                u1200[v1] = true
            end
        end
    end

    local Folder = Instance.new("Folder")
    Folder.Name = "KillcamScene"
    local Model = Instance.new("Model")
    Model.Name = "KillcamGhost"
    Model.Parent = Folder
    local v14 = {folder = Folder, ghost = Model, wreck = chassis, hullCF = v11.hull}
    v14.dead = {}
    v14.damaged = {}
    v14.contact = {}
    v14.parts = {}
    v14.query = {}
    a1.wip = v14
    Folder.Parent = workspace
    local u1138 = os.clock()

    local function pace() -- Line: 580; upvalues: u1138 (ref), a1 (val)
        if 0.002 <= os.clock() - u1138 then
            task.wait()

            u1138 = os.clock()
        end

        if a1.cancelled then
            error("cancelled", 0)
        end
    end

    v1 = poseMaps(pose, v11)

    function v11(a1) -- Line: 399; upvalues: snap (val), u1200 (val), u1198 (val), isJunk (upval)
        if not a1:IsA("BasePart") then
            if a1:IsA("Model") then
                return a1.Name ~= "AWESOME FLAG"
            end

            return a1:IsA("Folder") or a1:IsA("DataModelMesh")
        end

        local v1 = snap.parts[a1]

        if v1 and a1.Name ~= "HullNode" then
            local Name = a1.Name
            local health = v1.health
            local Attribute = a1:GetAttribute("PartRef")
            local v2 = false

            if Attribute ~= nil then
                v2 = true

                if u1200[Attribute] == nil then
                    v2 = Attribute == u1198
                end
            end

            local transparency = tonumber((a1:GetAttribute("OrigTransp"))) or v1.transparency
            v1 = a1:GetAttribute("RestOffset") ~= nil
            local v3 = false

            if health ~= nil then
                v3 = string.find(Name, "Track") ~= nil
            end

            if isJunk(a1) and not v2 then
                return false
            end

            if health == nil and transparency >= 1 then
                return false
            end

            if v1 and transparency >= 1 and not v3 and not v2 then
                return false
            end

            if string.find(Name, "Ammunition") and not v2 and (a1:GetAttribute("Ammo") or 1) <= 0 then
                return false
            end

            return true
        end

        return false
    end

    local v15 = {}

    for i, v in ipairs(
        (chunkRoots(
            chassis,
            function(a1) -- Line: 593
                local v1

                if a1.Name == "Tracks" then
                    v1 = true
                else
                    v1 = false
                end

                return v1
            end
        ))
    ) do
        root_2 = v.root

        if v11(root_2) then
            v3, v4, v5 = cloneFiltered(root_2, v11)

            if v3 then
                v6 = {}
                v7 = {}

                for i2, i3 in ipairs(v4) do
                    v2 = v5[i2]

                    if v2:IsA("BasePart") then
                        v8 = snap.parts[i3]
                        Attribute = v2:GetAttribute("PartRef")
                        v9 = false

                        if u1198 ~= nil then
                            v9 = Attribute == u1198
                        end

                        v10 = false

                        if Attribute ~= nil then
                            v10 = u1200[Attribute] ~= nil
                        end

                        styleGhost(v2, v8, v10, v14, v9)

                        if v9 then
                            v14.contact[#v14.contact + 1] = v2
                        end

                        v6[#v6 + 1] = v2
                        v7[#v7 + 1] = v1[v8.cls] * v8.cf
                    end
                end

                workspace:BulkMoveTo(v6, v7, Enum.BulkMoveMode.FireCFrameChanged)

                v3.Parent = holderFor(Model, v.path, v15)
            end

            if 0.002 <= os.clock() - u1138 then
                task.wait()

                u1138 = os.clock()
            end

            if a1.cancelled then
                error("cancelled", 0)
            end
        end
    end

    v1 = findKillerChassis(payload.name)
    v14.killer = v1

    if v1 and v1.Parent and v1 ~= chassis then
        local CFrame_2, Descendants, Descendants_2, Parent, recoilParts, root, v16, v17, v18, v19, v20, v21, v22, v23,
            v24, v25, v26
        local v27 = nil

        if hit_2 then
            local shooterCF = hit_2.shooterCF

            if typeof(shooterCF) == "CFrame" then
                local Position_4 = shooterCF.Position
                v16 = false

                if Position_4.X == Position_4.X then
                    v16 = false

                    if Position_4.Y == Position_4.Y then
                        v16 = false

                        if Position_4.Z == Position_4.Z then
                            v16 = Position_4.Magnitude < 1000000
                        end
                    end
                end
            else
                v16 = false
            end

            if v16 then
                v16 = {hull = hit_2.shooterCF}
                local sTurret = hit_2.sTurret

                if typeof(sTurret) == "CFrame" then
                    local Position_5 = sTurret.Position
                    v18 = false

                    if Position_5.X == Position_5.X then
                        v18 = false

                        if Position_5.Y == Position_5.Y then
                            v18 = false

                            if Position_5.Z == Position_5.Z then
                                v18 = Position_5.Magnitude < 1000000
                            end
                        end
                    end
                else
                    v18 = false
                end

                v16.turret = v18 and hit_2.sTurret or nil
                local sGun = hit_2.sGun

                if typeof(sGun) == "CFrame" then
                    local Position_6 = sGun.Position
                    v18 = false

                    if Position_6.X == Position_6.X then
                        v18 = false

                        if Position_6.Y == Position_6.Y then
                            v18 = false

                            if Position_6.Z == Position_6.Z then
                                v18 = Position_6.Magnitude < 1000000
                            end
                        end
                    end
                else
                    v18 = false
                end

                v16.gun = v18 and hit_2.sGun or nil
                v27 = v16
            end
        end

        v15 = v27 or vehiclePose(v1)

        if not v15 then
            return
        end

        local v28 = Instance.new("Model")
        v28.Name = "KillcamKiller"
        v28.Parent = Folder
        local v29 = {}
        local v30 = {}

        for i4, j in ipairs((chunkRoots(v1))) do
            root = j.root

            if replicaKeep(root) then
                Parent = v1.Parent and vehiclePose(v1)

                if not Parent then
                    break
                end

                v2, v3, v4 = cloneFiltered(root, replicaKeep)

                if v2 then
                    v19 = poseMaps(Parent, v15)
                    v5 = {}
                    v6 = {}
                    v7 = {}

                    for i5, k2 in ipairs(v3) do
                        v8 = v4[i5]

                        if v8:IsA("BasePart") then
                            v25 = classOf(k2, Parent)
                            v8.Anchored = true
                            v8.CanCollide = false
                            v8.CanQuery = false
                            v8.CanTouch = false
                            v8.LocalTransparencyModifier = 1
                            v14.parts[#v14.parts + 1] = v8
                            v5[#v5 + 1] = v8
                            v9 = #v6 + 1
                            v26 = v19[v25]
                            recoilParts = Parent.recoilParts
                            CFrame_2 = if not recoilParts then
                                k2.CFrame
                            else
                                if not recoilParts[k2] then
                                    k2.CFrame
                                else
                                    Parent.recoilFix * k2.CFrame
                            v6[v9] = v26 * CFrame_2
                            v7[i5] = v25
                        end
                    end

                    workspace:BulkMoveTo(v5, v6, Enum.BulkMoveMode.FireCFrameChanged)

                    v2.Parent = holderFor(v28, j.path, v30)
                    v20 = #v29 + 1
                    v21 = {copy = v2, classes = v7}
                    v22 = false

                    if j.top.Name ~= "Tracks" then
                        v23 = v2:IsA("BasePart") and isJunk(v2)
                        v22 = not v23
                    end

                    v21.side = v22
                    v29[v20] = v21
                end

                if 0.002 <= os.clock() - u1138 then
                    task.wait()

                    u1138 = os.clock()
                end

                if a1.cancelled then
                    error("cancelled", 0)
                end
            end
        end

        v30 = Instance.new("Model")
        v30.Name = "KillerView"
        v14.view = v30
        v16 = {}
        v17, v18 = neutralizers(v1, v15)
        v1 = v15.hull:Inverse()

        for i6, n in ipairs(v29) do
            if n.side then
                v15 = n.copy:Clone()
                Descendants = v15:GetDescendants()

                table.insert(Descendants, 1, v15)

                Descendants_2 = n.copy:GetDescendants()
                table.insert(Descendants_2, 1, n.copy)

                for i7, m in ipairs(Descendants) do
                    if m == v15 or m:IsDescendantOf(v15) then
                        if not m:IsA("BasePart") then
                            if m:IsA("SurfaceAppearance") or m:IsA("Decal") or m:IsA("Texture") then
                                m:Destroy()
                            end
                        elseif m == v15 or not isJunk(m) then
                            m.Transparency = 0
                            m.Reflectance = 0
                            m.Material = Enum.Material.SmoothPlastic
                            m.Color = Color3.new(1, 1, 1)

                            if m:IsA("MeshPart") then
                                m.TextureID = ""
                            end

                            m.CastShadow = false
                            m.LocalTransparencyModifier = 0
                            v24 = n.classes[i7] or "hull"
                            v8 = v1 * Descendants_2[i7].CFrame

                            if v24 ~= "hull" then
                                v8 = v17 * v8
                            end

                            if v24 == "gun" then
                                v8 = v18 * v8
                            end

                            m.CFrame = v8
                            v16[#v16 + 1] = m
                        else
                            m:Destroy()
                        end
                    end
                end

                v15.Parent = v30

                if 0.002 <= os.clock() - u1138 then
                    task.wait()

                    u1138 = os.clock()
                end

                if a1.cancelled then
                    error("cancelled", 0)
                end
            end
        end

        v14.viewParts = v16

        if not v27 then
            v28:Destroy()
        else
            v14.replica = v28
            v14.firePose = v27
        end
    end
end

local function localExtents(a1, a2) -- Line: 738
    local v1, v2, v3
    local v4 = Vector3.new((1 / 0), (1 / 0), (1 / 0))
    local v5 = Vector3.new((-1 / 0), (-1 / 0), (-1 / 0))

    for i, v in ipairs(a1) do
        v3 = a2:ToObjectSpace(v.CFrame)
        v1 = v.Size * 0.5
        v2 = Vector3.new((math.abs(v3.XVector.X)) * v1.X + (math.abs(v3.YVector.X)) * v1.Y + (math.abs(v3.ZVector.X)) * v1.Z, (math.abs(v3.XVector.Y)) * v1.X + (math.abs(v3.YVector.Y)) * v1.Y + (math.abs(v3.ZVector.Y)) * v1.Z, (math.abs(v3.XVector.Z)) * v1.X + (math.abs(v3.YVector.Z)) * v1.Y + (math.abs(v3.ZVector.Z)) * v1.Z)
        v4 = Vector3.new(math.min(v4.X, v3.Position.X - v2.X), math.min(v4.Y, v3.Position.Y - v2.Y), (math.min(v4.Z, v3.Position.Z - v2.Z)))
        v5 = Vector3.new(math.max(v5.X, v3.Position.X + v2.X), math.max(v5.Y, v3.Position.Y + v2.Y), (math.max(v5.Z, v3.Position.Z + v2.Z)))
    end

    return v4, v5
end

local function mountSideView(a1, a2, a3) -- Line: 753; upvalues: localExtents (val)
    for i, v in ipairs(a3:GetChildren()) do
        v:Destroy()
    end

    if #a2 == 0 then
        a1:Destroy()
        return nil
    end

    local v1, v2 = localExtents(a2, CFrame.identity)
    a1.Parent = a3
    local Camera = Instance.new("Camera")
    Camera.FieldOfView = 30
    Camera.Parent = a3
    a3.CurrentCamera = Camera
    local u35 = (v1 + v2) * 0.5
    local u37 = (v2 - v1) * 0.5

    local function fit() -- Line: 769; upvalues: a3 (val), Camera (val), u37 (val), u35 (val)
        local AbsoluteSize = a3.AbsoluteSize
        local v1 = 0 < AbsoluteSize.X
            and 0 < AbsoluteSize.Y and AbsoluteSize.X / AbsoluteSize.Y
            or 1.6
        local v2 = math.tan((math.rad(Camera.FieldOfView * 0.5)))
        Camera.CFrame = CFrame.lookAt(u35 + Vector3.new(math.max(u37.Y / v2, u37.Z / (v2 * v1)) * 1.08 + u37.X, 0, 0), u35)
    end

    fit()

    return fit
end

local function queryGroup() -- Line: 802; upvalues: PhysicsService (val)
    if PhysicsService:CollisionGroupsAreCollidable("Default", "Default") then
        return "Default"
    end

    for i, v in ipairs(PhysicsService:GetRegisteredCollisionGroups()) do
        if PhysicsService:CollisionGroupsAreCollidable(v.name, "Default") then
            return v.name
        end
    end

    return "Default"
end

local function analysePen(a1, a2, a3, a4, a5, a6) -- Line: 814; upvalues: MultModule (val)
    local v1 = RaycastParams.new()
    v1.FilterType = Enum.RaycastFilterType.Include
    v1.CollisionGroup = a5
    local v2 = nil

    if a6 and #a6 > 0 then
        v1.FilterDescendantsInstances = a6
        v2 = workspace:Raycast(a2 - a3 * 4, a3 * 30, v1)
    end

    if not v2 then
        v1.FilterDescendantsInstances = {a1}
        v2 = workspace:Raycast(a2 - a3 * 4, a3 * 30, v1)
    end

    if not v2 then
        return nil
    end

    local Instance_2 = v2.Instance
    local Position = v2.Position
    local Normal = v2.Normal
    v2 = math.deg((math.acos((math.clamp(a3:Dot(-Normal), -1, 1)))))
    v1 = RaycastParams.new()
    v1.FilterType = Enum.RaycastFilterType.Include
    v1.FilterDescendantsInstances = {Instance_2}
    v1.CollisionGroup = a5
    local v3 = workspace:Raycast(Position + a3 * 12, -a3 * 12, v1)
    local Magnitude = v3 and (v3.Position - Position).Magnitude or nil
    local shell = a4 and a4.shell or ""
    local u88 = true

    if shell ~= "HEAT" then
        u88 = true

        if shell ~= "HE" then
            u88 = true

            if shell ~= "HESH" then
                u88 = shell == "ATGM"
            end
        end
    end

    local success, err = pcall(function() -- Line: 840; upvalues: u88 (val), MultModule (upval), Instance_2 (val)
        return u88 and MultModule.MultThingChem(Instance_2)
            or MultModule.MultThing(Instance_2)
    end)

    if not success or type(err) ~= "number" or err <= 0 then
        err = 1
    end

    local v4 = {
        part = Instance_2,
        entry = Position,
        normal = Normal,
        angle = v2,
        effective = Magnitude and math.floor(Magnitude * 280.112 / err + 0.5) or nil,
        los = Magnitude,
    }
    v4.exit = v3 and v3.Position or nil

    return v4
end

local function makeLine(a1, a2, a3, a4, a5) -- Line: 850
    local Magnitude = (a2 - a1).Magnitude

    if Magnitude < 0.05 then
        return nil
    end

    local Part = Instance.new("Part")
    Part.Shape = Enum.PartType.Cylinder
    Part.Material = Enum.Material.Neon
    Part.Color = a3
    Part.Size = Vector3.new(Magnitude, a4, a4)
    Part.CFrame = (CFrame.lookAt(a1, a2)) * CFrame.new(0, 0, -Magnitude * 0.5)
        * CFrame.Angles(0, 1.5707963267948966, 0)
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Parent = a5

    return Part
end

local function setLine(a1, a2, a3) -- Line: 870
    local Magnitude = (a3 - a2).Magnitude

    if Magnitude < 0.02 then
        a1.Size = Vector3.new(0.02, a1.Size.Y, a1.Size.Z)
        a1.CFrame = CFrame.new(a2)

        return
    end

    a1.Size = Vector3.new(Magnitude, a1.Size.Y, a1.Size.Z)
    a1.CFrame = (CFrame.lookAt(a2, a3)) * CFrame.new(0, 0, -Magnitude * 0.5)
        * CFrame.Angles(0, 1.5707963267948966, 0)
end

local function makeImpact(a1, a2, a3) -- Line: 881
    local v1 = math.max((a2 or 100) * 0.00357, 0.35)
    local Part = Instance.new("Part")
    Part.Name = "KillcamImpact"
    Part.Shape = Enum.PartType.Ball
    Part.Material = Enum.Material.Neon
    Part.Color = Color3.fromRGB(255, 163, 83)
    Part.Size = Vector3.new(v1, v1, v1)
    Part.Position = a1
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Parent = a3

    return Part, v1
end

local function buildShellModel(a1, a2) -- Line: 899; upvalues: ReplicatedStorage (val)
    local v1 = a1 and tostring(a1.shell or "") or ""
    local alt_2 = a1
        and not (type(a1.alt) ~= "string") and not (a1.alt == "") and a1.alt
        or nil
    local v2 = nil
    local v3 = 1

    if v1 == "ATGM" and a1 and type(a1.atgmType) == "string" then
        local VehicleModuleScripts = ReplicatedStorage:FindFirstChild("VehicleModuleScripts")
        local ATGMTypes = VehicleModuleScripts and VehicleModuleScripts:FindFirstChild("ATGMTypes")
        v2 = ATGMTypes and ATGMTypes:FindFirstChild(a1.atgmType)

        if v2 then
            v3 = tonumber((v2:GetAttribute("SizeMult"))) or 1
        end
    end

    if not v2 then
        v2 = ReplicatedStorage:FindFirstChild((alt_2 or v1) .. "Shell")
    end

    if v2 and v2:IsA("BasePart") then
        local v4 = v2:Clone()

        for i, v in ipairs(v4:GetChildren()) do
            v:Destroy()
        end

        local v5 = tonumber(a1 and a1.caliber) or 100

        if alt_2 == "Hyperlaser" then
            v4.Size = Vector3.new(0.20000000298023224, 0.20000000298023224, 3)
        elseif v1 == "ATGM" then
            v4.Size = v2.Size * v3
        elseif v1 == "APDS" then
            v4.Size = Vector3.new(v5 / 560, v5 / 560, 2.3 * v5 / 280)
        elseif v1 ~= "APFSDS" then
            v4.Size = Vector3.new(v5 / 280, v5 / 280, 3.5 * v5 / 280)
        else
            v4.Size = Vector3.new(v5 / 560, v5 / 560, 3.5 * v5 / 280)
        end

        if v4.Size.Z < 1.6 then
            v4.Size = v4.Size * (1.6 / v4.Size.Z)
        end

        v4.Name = "KillcamShell"
        v4.Anchored = true
        v4.CanCollide = false
        v4.CanQuery = false
        v4.CanTouch = false
        v4.CastShadow = false
        v4.Transparency = 1
        v4.Material = Enum.Material.Metal
        v4.Parent = a2

        return v4
    end

    return nil
end

local function sideOf(a1) -- Line: 949
    local v1 = a1:Cross((Vector3.new(0, 1, 0)))

    if v1.Magnitude < 0.05 then
        v1 = a1:Cross((Vector3.new(1, 0, 0)))
    end

    return v1.Unit
end

local function polyline(a1) -- Line: 957
    local v1
    local u1 = #a1
    local u5 = table.create(u1, 0)

    for i = 2, u1 do
        v1 = u5[i - 1]
        u5[i] = v1 + (a1[i] - a1[i - 1]).Magnitude
    end

    local u29 = u5[u1]

    return function(a1_2) -- Line: 964; upvalues: a1 (val), u29 (val), u1 (val), u5 (val)
        local v1

        if a1_2 <= 0 then
            return a1[1]
        end

        if u29 <= a1_2 then
            return a1[u1]
        end

        local v2 = 1
        local v3 = u1
        local v4 = a1_2

        while 1 < v3 - v2 do
            v1 = (v2 + v3) // 2

            if not (u5[v1] <= v4) then
                v3 = v1
            else
                v2 = v1
            end
        end

        v1 = u5[v3] - u5[v2]
        local v5 = a1[v2]
        local v6 = a1[v3]

        return v5:Lerp(v6, v1 > 1e-06 and (v4 - u5[v2]) / v1 or 0)
    end, u29, u5
end

local function spallThickness(a1) -- Line: 986
    return (math.clamp((tonumber(a1) or 80) / 280.112 * 0.3, 0.08, 0.16))
end

local function showInertSpall() -- Line: 990
    local Attribute = workspace:GetAttribute("ShowNonDamagingSpall")

    if Attribute ~= nil then
        return Attribute == true
    end

    local ShowNonDamagingSpall = shared.ShowNonDamagingSpall

    if typeof(ShowNonDamagingSpall) == "Instance" then
        ShowNonDamagingSpall = ShowNonDamagingSpall.Value
    end

    return ShowNonDamagingSpall ~= false
end

local function spallLine(a1, a2, a3, a4, a5, a6) -- Line: 1002; upvalues: makeLine (val), u77 (val), u82 (val)
    local v1 = a5 and a2 or a1
    local v2 = makeLine(a3, a4, a5 and u77 or u82, a5 and a6 or a6 * 0.7, v1)

    if not v2 then
        return nil
    end

    v2.Transparency = 1
    local v3 = a4 - a3

    return {
        part = v2,
        from = a3,
        to = a4,
        dir = v3.Unit,
        len = v3.Magnitude,
        hit = a5,
        alpha = if not a5 then 0.35 else 0,
        marks = {},
    }
end

local function recordedSpall(a1, a2, a3, a4, a5) -- Line: 1012; upvalues: spallLine (val)
    local Magnitude, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14
    local spall = a3.spall
    local spallKind = a3.spallKind
    local Attribute = workspace:GetAttribute("ShowNonDamagingSpall")

    if Attribute == nil then
        local ShowNonDamagingSpall = shared.ShowNonDamagingSpall

        if typeof(ShowNonDamagingSpall) == "Instance" then
            ShowNonDamagingSpall = ShowNonDamagingSpall.Value
        end

        v14 = ShowNonDamagingSpall ~= false
    else
        v14 = Attribute == true
    end

    local v15 = {}
    local v16 = #spallKind

    for i = 1, v16 do
        v3 = spall[i * 2 - 1]
        v4 = spall[i * 2]
        v5 = string.sub(spallKind, i, i) == "1"

        if typeof(v3) == "Vector3" and typeof(v4) == "Vector3" then
            if v5 then
                v6 = v11:PointToWorldSpace(v3)
                v7 = v11:PointToWorldSpace(v4)
                v8 = v7 - v6
                Magnitude = v8.Magnitude

                if Magnitude > 0.05 then
                    v9 = v8 / Magnitude
                    v10 = nil

                    for i2, v in ipairs(v15) do
                        if (v.from - v6).Magnitude < 0.02 and 0.9995 < (v.dir:Dot(v9)) then
                            v10 = v
                            break
                        end
                    end

                    if not v10 then
                        v10 = {
                            len = 0,
                            hit = false,
                            from = v6,
                            dir = v9,
                            ends = {},
                        }
                        v15[#v15 + 1] = v10
                    end

                    if v10.len < Magnitude then
                        v10.len = Magnitude
                        v10.to = v7
                    end

                    v10.hit = v10.hit or v5

                    if v5 then
                        v10.ends[#v10.ends + 1] = {d = Magnitude, at = v7}
                    end
                end
            elseif v14 then
                v6 = v11:PointToWorldSpace(v3)
                v7 = v11:PointToWorldSpace(v4)
                v8 = v7 - v6
                Magnitude = v8.Magnitude

                if Magnitude > 0.05 then
                    v9 = v8 / Magnitude
                    v10 = nil

                    for i3, j in ipairs(v15) do
                        if (j.from - v6).Magnitude < 0.02 and 0.9995 < (j.dir:Dot(v9)) then
                            v10 = j
                            break
                        end
                    end

                    if not v10 then
                        v10 = {
                            len = 0,
                            hit = false,
                            from = v6,
                            dir = v9,
                            ends = {},
                        }
                        v15[#v15 + 1] = v10
                    end

                    if v10.len < Magnitude then
                        v10.len = Magnitude
                        v10.to = v7
                    end

                    v10.hit = v10.hit or v5

                    if v5 then
                        v10.ends[#v10.ends + 1] = {d = Magnitude, at = v7}
                    end
                end
            end
        end
    end

    v14 = {}

    for i4, k in ipairs(v15) do
        v13 = spallLine(v1, v2, k.from, k.to, k.hit, v12)

        if v13 then
            v13.marks = k.ends
            v14[#v14 + 1] = v13
        end
    end

    return v14
end

local function spallRays(a1, a2, a3, a4, a5, a6, a7, a8) -- Line: 1058; upvalues: spallLine (val)
    local LookVector, Position, v1, v2, v3, v4
    local shell = a5 and a5.shell or ""
    local v5 = a5 and tonumber(a5.caliber) or 100
    local v6 = true

    if shell ~= "HEAT" then
        v6 = true

        if shell ~= "HE" then
            v6 = true

            if shell ~= "HESH" then
                v6 = shell == "ATGM"
            end
        end
    end

    local penAtDist = if not a5 then 300 else a5.penAtDist or a5.pen or 300
    local v7 = math.clamp((penAtDist - (a6 and a6.effective or 0)) / math.max(penAtDist, 1), 0, 1)
        + 0.5
    local v8 = math.clamp(if not v6 then math.floor((math.clamp((a6 and a6.los or 0.3) / 0.19607843137254902 * (v5 / 20) ^ 2 * v7 + 5, 20, 10000))) else math.floor((math.clamp(((v5 / 30) ^ 2 + 13) * v7, 10, 10000))), 12, 48)
    local v9 = math.min((if shell == "AP" then (v5 * 0.24) ^ 1.11 else if shell ~= "APHE" then if shell ~= "APDS" then if not v6 then (v5 * 0.18) ^ 1.11 else (v5 * 0.1) ^ 1.11 else (v5 * 0.21) ^ 1.11 else (v5 * 0.24) ^ 1.11) * (math.clamp(a6 and a6.angle or 0, 0, 90) * 0.5 / 90 + 1), 90)
    v7 = RaycastParams.new()
    v7.FilterType = Enum.RaycastFilterType.Include
    v7.FilterDescendantsInstances = {a1}
    v7.CollisionGroup = a7
    v6 = workspace:GetAttribute("ShowNonDamagingSpall")

    if v6 == nil then
        local ShowNonDamagingSpall = shared.ShowNonDamagingSpall

        if typeof(ShowNonDamagingSpall) == "Instance" then
            ShowNonDamagingSpall = ShowNonDamagingSpall.Value
        end

        v1 = ShowNonDamagingSpall ~= false
    else
        v1 = v6 == true
    end

    v5 = {}
    local v10 = Random.new((math.floor(a3.X * 13 + a3.Z * 7)))

    for i = 1, v8 do
        v2 = math.rad(((v10:NextNumber()) * 2 - 1) * v9)
        v3 = math.rad(((v10:NextNumber()) * 2 - 1) * 180)
        LookVector = ((CFrame.new(Vector3.new(0, 0, 0), a4)) * CFrame.Angles(0, 0, v3) * CFrame.Angles(0, v2, 0)).LookVector
        v3 = workspace:Raycast(a3 - LookVector * 0.2, LookVector * 30, v7)
        v2 = false

        if v3 ~= nil then
            v2 = v3.Instance:GetAttribute("Health") ~= nil
        end

        if v2 or v1 then
            Position = v3 and v3.Position or a3 + LookVector * 6
            v4 = spallLine(a1, a2, a3, Position, v2, a8)

            if v4 then
                if v2 then
                    v4.marks = {{d = v4.len, at = Position}}
                end

                v5[#v5 + 1] = v4
            end
        end
    end

    return v5
end

local function munitionText(a1) -- Line: 1113
    local shell = a1.shell

    if type(shell) ~= "table" then
        shell = {not (type(shell) ~= "string") and shell or nil}
    end

    local hit = a1.hit
    local shell_2 = not (not hit or not hit.shell) and hit.shell ~= "" and hit.shell
        or shell[1] ~= nil and tostring(shell[1]) or ""
    local gunType = not (not hit or not hit.gunType)
        and hit.gunType ~= "nil" and hit.gunType
        or shell[2] ~= nil and tostring(shell[2]) or nil
    local v1 = hit and tonumber(hit.caliber)
    local v2 = v1 and v1 > 0 and tostring((math.floor(v1 * 10 + 0.5)) / 10)
        or shell[3] ~= nil and tostring(shell[3]) or nil
    local loadout_2 = not (not hit or type(hit.loadout) ~= "string" or hit.loadout == "")
        and hit.loadout
        or not (type(shell[4]) ~= "string") and not (shell[4] == "") and shell[4] or nil

    if loadout_2 then
        return loadout_2
    end

    if gunType == "Missile" then
        return (v2 or "?") .. "mm Missile"
    end

    if v2 and v2 ~= "" and v2 ~= "0" then
        if gunType and gunType ~= "Main" and gunType ~= "nil" then
            return gunType .. " " .. v2 .. "mm " .. shell_2
        end

        return v2 .. "mm " .. shell_2
    end

    return not (shell_2 == "") and shell_2 or "Unknown"
end

local function fillUi(a1, a2, a3) -- Line: 1139; upvalues: munitionText (val), skipPrompt (val)
    local main = a1.main
    local top = main.top
    local bottom = main.bottom
    local info = top.info
    local v1 = ""

    if type(a2.tag) == "string" and a2.tag ~= "" then
        v1 = string.format("<b><font color=\"rgb(%s)\">[%s]</font></b> ", if not a2.redTag then "175, 175, 175" else "255, 75, 75", (((tostring(a2.tag or ""):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")))
    end

    local enemycolor = _G.enemycolor or _G.enemycolordefault or Color3.fromRGB(240, 70, 70)
    local v2 = ((tostring((tostring(a2.name or ""):gsub("BOT__", "")) or ""):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")
    local v3 = tostring(a2.display or ""):gsub("BOT__", "")

    if v3 == "" then
        v3 = v2
    end

    local v4 = ((tostring((if not a2.bot then "" else "🤖 ") .. v3 or ""):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")
    info.plrname.Text = string.format("%s<font color=\"%s\"><b>%s</b></font>%s", v1, string.format("rgb(%d, %d, %d)", math.round(enemycolor.R * 255), math.round(enemycolor.G * 255), (math.round(enemycolor.B * 255))), v4, not (v3 == v2) and string.format(" <font color=\"rgb(170, 170, 170)\">(@%s)</font>", v2) or "")
    local title = a2.title
    info.title.Text = not (type(title) ~= "string")
        and not (title == "") and not (title == "No Title") and title
        or ""
    local v5 = tonumber(a2.userId)

    if not a2.bot and v5 and v5 > 0 then
        top.plrimg.Image = string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150", v5)
    end

    local vehicle = a2.vehicle or {}
    local hull = vehicle.hull
    local turret = vehicle.turret
    local gun = vehicle.gun

    if not hull and a3 then
        local v6
        local v7 = a3:FindFirstChild("HullStr")
        v1 = a3:FindFirstChild("TurretStr")
        local v8 = a3:FindFirstChild("GunStr")
        hull = v7 and v7.Value
        turret = v1 and v1.Value
        gun = v8 and v8.Value
        v7 = a3:FindFirstChild("Hull") and a3.Hull:FindFirstChildWhichIsA("Model")
        v1 = a3:FindFirstChild("Turret") and a3.Turret:FindFirstChildWhichIsA("Model")

        if not v7 then
            v6 = false
        else
            v6 = true

            if v7:GetAttribute("TD") ~= true then
                v6 = false
            end
        end

        vehicle.td = v6

        if not v1 then
            v6 = false
        else
            v6 = true

            if v1:GetAttribute("Dealer") ~= "WS" then
                v6 = false
            end
        end

        vehicle.ws = v6
        local Attribute = a3:GetAttribute("heli") or a3:GetAttribute("plane")
        vehicle.heli = Attribute == true
    end

    local info_2 = bottom.info
    info_2.hull.Text = hull or ""
    info_2.hull.Visible = hull ~= nil
    local v9 = false

    if turret ~= nil then
        v9 = false

        if turret ~= "No turret" then
            v9 = false

            if turret ~= hull then
                local heli = vehicle.heli or vehicle.plane
                v9 = not heli
            end
        end
    end

    local v10 = v9 and turret or ""
    info_2.turret.Text = v10
    info_2.turret.Visible = v9
    v4 = false

    if gun ~= nil then
        v4 = false

        if gun ~= "No gun" then
            v4 = not vehicle.ws

            if v4 then
                local heli_2 = vehicle.heli or vehicle.plane
                v4 = not heli_2
            end
        end
    end

    v10 = v4 and gun or ""
    info_2.gun.Text = v10
    info_2.gun.Visible = v4
    info_2.munition.Text = munitionText(a2)
    main.skip.label.Text = skipPrompt()
end

local function suppressGuis(a1) -- Line: 1193; upvalues: u45 (val), u83 (val)
    a1.suppressed = {}

    for i, v in ipairs(u45:GetChildren()) do
        if v:IsA("ScreenGui") and not u83[v.Name] then
            local u31 = {gui = v}
            u31.wanted = v.Enabled
            v.Enabled = false
            u31.conn = (v:GetPropertyChangedSignal("Enabled")):Connect(function()
                -- Line: 1199
                -- upvalues: a1 (val), v (val), u31 (val)
                if a1.running and v.Enabled then
                    u31.wanted = true
                    v.Enabled = false
                end
            end)
            a1.suppressed[#a1.suppressed + 1] = u31
        end
    end

    a1.addConn = u45.ChildAdded:Connect(function(a1_2) -- Line: 1208; upvalues: a1 (val), u83 (upval)
        if a1.running and a1_2:IsA("ScreenGui") and not u83[a1_2.Name] then
            local u10 = {wanted = true, gui = a1_2}
            task.defer(function() -- Line: 1211; upvalues: a1 (upval), u10 (val), a1_2 (val)
                if a1.running then
                    u10.wanted = a1_2.Enabled
                    a1_2.Enabled = false
                end
            end)

            u10.conn = (a1_2:GetPropertyChangedSignal("Enabled")):Connect(function()
                -- Line: 1217
                -- upvalues: a1 (upval), a1_2 (val), u10 (val)
                if a1.running and a1_2.Enabled then
                    u10.wanted = true
                    a1_2.Enabled = false
                end
            end)
            a1.suppressed[#a1.suppressed + 1] = u10
        end
    end)
end

local function restoreGuis(a1) -- Line: 1228
    local gui, wanted

    if a1.addConn then
        a1.addConn:Disconnect()

        a1.addConn = nil
    end

    local _ipairs = ipairs
    local suppressed = a1.suppressed or {}

    for i, v in _ipairs(suppressed) do
        if v.conn then
            v.conn:Disconnect()
        end

        if v.gui and v.gui.Parent then
            gui = v.gui
            wanted = v.wanted or v.gui.Enabled
            gui.Enabled = wanted
        end
    end

    a1.suppressed = nil
end

local function newBag() -- Line: 1244
    return {parts = {}, sequences = {}, toggled = {}, conns = {}}
end

local u182 = {ParticleEmitter = true, Beam = true, Trail = true}
local u183 = {
    Fire = true,
    Smoke = true,
    Sparkles = true,
    PointLight = true,
    SpotLight = true,
    SurfaceLight = true,
    Highlight = true,
    BillboardGui = true,
    SurfaceGui = true,
}

local function hideItem(a1, a2, a3) -- Line: 1251; upvalues: u182 (val), u183 (val)
    local v1
    local ClassName = a2.ClassName

    if u182[ClassName] then
        local sequences = a1.sequences
        v1 = #a1.sequences + 1
        sequences[v1] = {a2, a2.Transparency}
        a2.Transparency = NumberSequence.new(1)

        if ClassName == "ParticleEmitter" then
            a2:Clear()
        end

        if a3 and a2.Enabled then
            a2.Enabled = false
            a1.toggled[#a1.toggled + 1] = a2

            return
        end

        return
    end

    if u183[ClassName] then
        if a3 and a2.Enabled then
            a2.Enabled = false
            a1.toggled[#a1.toggled + 1] = a2

            return
        end

        return
    end

    if a2:IsA("BasePart") then
        local parts = a1.parts
        v1 = #a1.parts + 1
        parts[v1] = {a2, a2.LocalTransparencyModifier}
        a2.LocalTransparencyModifier = 1
    end
end

local function collectHide(a1) -- Line: 1274; upvalues: newBag (val), u182 (val), u183 (val)
    local v1 = newBag()

    if a1 and a1.Parent then
        local u37 = {}
        local v2 = a1

        for i, v in ipairs(a1:GetDescendants()) do
            if u182[v.ClassName] or u183[v.ClassName] or v:IsA("BasePart") then
                u37[#u37 + 1] = v
            end
        end

        v1.model = v2
        v1.items = u37
        v1.pending = v2.DescendantAdded:Connect(function(a1) -- Line: 1287; upvalues: u37 (val)
            u37[#u37 + 1] = a1
        end)

        return v1
    end

    return v1
end

local function applyHide(a1, a2) -- Line: 1293; upvalues: hideItem (val)
    if a1.pending then
        a1.pending:Disconnect()

        a1.pending = nil
    end

    local model = a1.model

    if model and model.Parent and a1.items then
        for i, v in ipairs(a1.items) do
            if v.Parent then
                hideItem(a1, v, a2)
            end
        end

        a1.items = nil
        local conns = a1.conns
        local v1 = #a1.conns + 1
        conns[v1] = (model.DescendantAdded:Connect(function(a1_2)
            -- Line: 1308
            -- upvalues: a1 (val), hideItem (upval), a2 (val)
            if not a1.released then
                hideItem(a1, a1_2, a2)
            end
        end))
    end
end

local function showModel(a1) -- Line: 1315
    if a1 and not a1.released then
        a1.released = true

        if a1.pending then
            a1.pending:Disconnect()

            a1.pending = nil
        end

        for i, v in ipairs(a1.conns) do
            v:Disconnect()
        end

        for i2, i3 in ipairs(a1.parts) do
            if i3[1].Parent then
                i3[1].LocalTransparencyModifier = i3[2]
            end
        end

        for i4, j in ipairs(a1.sequences) do
            if j[1].Parent then
                j[1].Transparency = j[2]
            end
        end

        for i5, k in ipairs(a1.toggled) do
            if k.Parent then
                k.Enabled = true
            end
        end
    end
end

local function fadeTo(a1, a2, a3) -- Line: 1344; upvalues: TweenService (val)
    local v1 = TweenService:Create(
        a1,
        TweenInfo.new(a3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
        {BackgroundTransparency = a2}
    )
    v1:Play()

    return v1
end

local function smooth(a1) -- Line: 1350
    local v1 = math.clamp(a1, 0, 1)
    return v1 * v1 * (3 - 2 * v1)
end

local function finish(a1, a2)
    -- Line: 1355
    -- upvalues: u114 (ref), ContextActionService (val), RunService (val), showModel (val), CurrentCamera (val)
    -- upvalues: restoreGuis (val), fadeTo (val)
    if not a1.running then
        return
    end

    a1.running = false
    a1.ending = true

    if u114 == a1 then
        u114 = nil
    end

    pcall(function() -- Line: 1364; upvalues: ContextActionService (upval)
        ContextActionService:UnbindAction("KillcamSkip")
    end)

    local _ipairs = ipairs
    local conns = a1.conns or {}

    for i, v in _ipairs(conns) do
        v:Disconnect()
    end

    a1.conns = nil
    local gui = a1.gui
    local fade = a1.fade

    local function teardown()
        -- Line: 1373
        -- upvalues: a1 (val), RunService (upval), showModel (upval), gui (val), a2 (val), CurrentCamera (upval)
        -- upvalues: restoreGuis (upval)
        a1.ending = false
        pcall(function() -- Line: 1375; upvalues: RunService (upval)
            RunService:UnbindFromRenderStep("KillcamCamera")
        end)

        if a1.folder then
            a1.folder:Destroy()

            a1.folder = nil
        end

        if a1.view then
            a1.view:Destroy()

            a1.view = nil
        end

        if a1.viewportFit then
            a1.viewportFit = nil
        end

        if a1.viewport then
            for i, v in ipairs(a1.viewport:GetChildren()) do
                v:Destroy()
            end
        end

        showModel(a1.wreckBag)
        showModel(a1.killerBag)

        if a1.woFrame and a1.woFrame.Parent then
            if a1.woPos then
                a1.woFrame.Position = a1.woPos
            end

            if a1.woVisible ~= nil then
                a1.woFrame.Visible = a1.woVisible
            end
        end

        if gui and gui.Parent and gui:FindFirstChild("main") then
            gui.main.Visible = false
            gui.Enabled = false
        end

        if a1.touchButton then
            a1.touchButton:Destroy()

            a1.touchButton = nil
        end

        if a2 then
            local v1 = CurrentCamera
            local prevType = a1.prevType or Enum.CameraType.Custom
            v1.CameraType = prevType
            CurrentCamera.FieldOfView = a1.prevFov or 70
            v1 = CurrentCamera
            local prevCF = a1.prevCF or CurrentCamera.CFrame
            v1.CFrame = prevCF

            if a1.prevSubject and a1.prevSubject.Parent then
                CurrentCamera.CameraSubject = a1.prevSubject
            end
        end

        restoreGuis(a1)
    end

    if fade and gui and gui.Parent then
        fadeTo(fade, 0, 0.2)

        task.delay(
            0.2,
            function() -- Line: 1424; upvalues: teardown (val), fade (val), fadeTo (upval)
                teardown()

                if fade.Parent then
                    fadeTo(fade, 1, 0.35)

                    task.delay(
                        0.4,
                        function() -- Line: 1428; upvalues: fade (upval)
                            if fade.Parent then
                                fade:Destroy()
                            end
                        end
                    )
                end
            end
        )

        return
    end

    teardown()

    if fade then
        fade:Destroy()
    end
end

local function prepareShot(a1, a2)
    -- Line: 1443
    -- upvalues: localExtents (val), CurrentCamera (val), queryGroup (val), analysePen (val), makeImpact (val)
    -- upvalues: makeLine (val), polyline (val), buildShellModel (val), recordedSpall (val), spallRays (val), u77 (val)
    local Position_4, Unit, entry, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12
    local hit_2 = not (type(a2.hit) ~= "table") and a2.hit or nil
    local hullCF = a1.hullCF
    local v13 = hit_2
        and typeof(hit_2.rel) == "Vector3" and hullCF:PointToWorldSpace(hit_2.rel)
        or nil

    if not hit_2
        or typeof(hit_2.dirRel) ~= "Vector3"
        or not (0.5 < hit_2.dirRel.Magnitude) then
        Unit = nil
    else
        Unit = hullCF:VectorToWorldSpace(hit_2.dirRel).Unit

        if not Unit then
            Unit = nil
        end
    end

    local folder = a1.folder
    local ghost = a1.ghost
    local Model = Instance.new("Model")
    Model.Name = "KillcamDead"
    local Model_2 = Instance.new("Model")
    Model_2.Name = "KillcamDamaged"

    for i, v in ipairs(a1.dead) do
        v.Parent = Model
    end

    for i2, i3 in ipairs(a1.damaged) do
        i3.Parent = Model_2
    end

    local v14 = {}

    if not (#Model:GetChildren() > 0) then
        Model:Destroy()
    else
        Model.Parent = folder
        local Highlight = Instance.new("Highlight")
        Highlight.FillColor = Color3.fromRGB(210, 30, 30)
        Highlight.OutlineColor = Color3.fromRGB(255, 90, 90)
        Highlight.FillTransparency = 0.35
        Highlight.OutlineTransparency = 0
        Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        Highlight.Enabled = false
        Highlight.Adornee = Model
        Highlight.Parent = Model
        v14[#v14 + 1] = Highlight
    end

    if not (#Model_2:GetChildren() > 0) then
        Model_2:Destroy()
    else
        Model_2.Parent = folder
        local Highlight_2 = Instance.new("Highlight")
        Highlight_2.FillColor = Color3.fromRGB(255, 150, 40)
        Highlight_2.OutlineColor = Color3.fromRGB(255, 200, 90)
        Highlight_2.FillTransparency = 0.5
        Highlight_2.OutlineTransparency = 0.1
        Highlight_2.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        Highlight_2.Enabled = false
        Highlight_2.Adornee = Model_2
        Highlight_2.Parent = Model_2
        v14[#v14 + 1] = Highlight_2
    end

    local v15 = {}

    for i4, j in ipairs({ghost, Model, Model_2}) do
        if j.Parent then
            for i5, k in ipairs(j:GetDescendants()) do
                if k:IsA("BasePart") then
                    v15[#v15 + 1] = k
                end
            end
        end
    end

    local Position = hullCF.Position
    local v16 = 14
    local v17 = 3

    if #v15 > 0 then
        local v18, v19 = localExtents(v15, hullCF)
        Position = hullCF:PointToWorldSpace((v18 + v19) * 0.5)
        v16 = math.max(((v19 - v18) * 0.5).Magnitude * 1.35, 12)
        v17 = math.max((v19 - v18).Y * 0.5, 2)
    end

    if not v13 then
        v13 = Position
    end

    local killer = a1.killer
    local HullNode = killer and killer.Parent and killer:FindFirstChild("HullNode") or nil
    local hull = a1.replica and a1.firePose and a1.firePose.hull or nil
    local shooterCF_2 = hull

    if not shooterCF_2 then
        if not hit_2 then
            shooterCF_2 = HullNode and HullNode.CFrame or nil
        else
            local shooterCF = hit_2.shooterCF

            if typeof(shooterCF) == "CFrame" then
                local Position_2 = shooterCF.Position
                v1 = false

                if Position_2.X == Position_2.X then
                    v1 = false

                    if Position_2.Y == Position_2.Y then
                        v1 = false

                        if Position_2.Z == Position_2.Z then
                            v1 = Position_2.Magnitude < 1000000
                        end
                    end
                end
            else
                v1 = false
            end

            shooterCF_2 = v1 and hit_2.shooterCF or HullNode and HullNode.CFrame or nil
        end
    end

    if not shooterCF_2 then
        shooterCF_2 = CFrame.lookAt(Position - (Unit or (Position - CurrentCamera.CFrame.Position).Unit) * 120, Position)
    end

    if not Unit then
        v1 = v13 - shooterCF_2.Position
        Unit = 0.5 < v1.Magnitude and v1.Unit or hullCF.LookVector
    end

    for i6, n in ipairs(a1.query) do
        n.CanQuery = true
    end

    v1 = queryGroup()
    local v20 = analysePen(folder, v13, Unit, hit_2, v1, a1.contact)

    if not v20 then
        entry = v13
    else
        entry = v20.entry

        if not entry then
            entry = v13
        end
    end

    local v21, v22 = makeImpact(entry, hit_2 and hit_2.caliber, folder)
    v21.Transparency = 1
    local v23 = if not v20 then
        entry + Unit * 4
    else
        if not v20.exit then entry + Unit * 4 else v20.exit + Unit * 3
    local v24 = math.max((hit_2 and hit_2.caliber or 80) / 280.112 * 0.6, 0.12)
    local v25 = hit_2

    if v25 then
        v25 = false

        if type(hit_2.dmg) == "table" then
            v25 = next(hit_2.dmg) ~= nil
        end
    end

    local v26 = v25 and v23 or entry
    local v27 = v25 and Color3.new(0, 1, 0) or Color3.new(1, 0.25, 0.25)
    local v28 = makeLine(entry - Unit * 3, v26, v27, v24, folder)

    if v28 then
        v28.Transparency = 1
    end

    if not hit_2 then
        Position_4 = nil
    else
        local gunCF = hit_2.gunCF

        if typeof(gunCF) == "CFrame" then
            local Position_3 = gunCF.Position
            v26 = false

            if Position_3.X == Position_3.X then
                v26 = false

                if Position_3.Y == Position_3.Y then
                    v26 = false

                    if Position_3.Z == Position_3.Z then
                        v26 = Position_3.Magnitude < 1000000
                    end
                end
            end
        else
            v26 = false
        end

        Position_4 = v26 and hit_2.gunCF.Position or nil
    end

    local Magnitude = Position_4 and (entry - Position_4).Magnitude or 0

    if Magnitude < 1 then
        Position_4 = nil
        Magnitude = 0
    end

    v27 = nil

    if Position_4 and type(hit_2.path) == "table" and #hit_2.path >= 2 then
        v27 = {}

        for i7, m in ipairs(hit_2.path) do
            if typeof(m) == "Vector3" and m.X == m.X then
                v27[#v27 + 1] = m
                continue
            end

            v27 = nil
            break
        end

        if v27 then
            if not (8 < (v27[#v27] - entry).Magnitude) then
                v27[#v27] = entry
            else
                v27 = nil
            end
        end
    end

    if Position_4 and not v27 then
        local Unit_4 = (entry - Position_4).Unit
        local LookVector = hit_2.gunCF.LookVector

        if (LookVector:Dot(Unit_4)) < 0.2 then
            LookVector = Unit_4
        end

        v2 = true

        if hit_2.shell ~= "ATGM" then
            v2 = hit_2.topAttack == true
        end

        if not v2 then
            v27 = {Position_4, entry}
        else
            v3 = LookVector:Dot(Unit_4)

            if v3 < 0.995 then
                v3 = Position_4 + LookVector * (Magnitude / 3)
                v4 = entry - Unit * (Magnitude / 3)
                v27 = {}

                for i52 = 0, 24 do
                    v7 = i52 / 24
                    v8 = 1 - v7
                    v27[#v27 + 1] = Position_4 * (v8 * v8 * v8) + v3 * (v8 * 3 * v8 * v7)
                        + v4 * (v8 * 3 * v7 * v7)
                        + entry * (v7 * v7 * v7)
                end
            else
                v3 = Unit:Dot(Unit_4)

                if not (v3 < 0.995) then
                    v27 = {Position_4, entry}
                else
                    v3 = Position_4 + LookVector * (Magnitude / 3)
                    v4 = entry - Unit * (Magnitude / 3)
                    v27 = {}

                    for i62 = 0, 24 do
                        v7 = i62 / 24
                        v8 = 1 - v7
                        v27[#v27 + 1] = Position_4 * (v8 * v8 * v8)
                            + v3 * (v8 * 3 * v8 * v7)
                            + v4 * (v8 * 3 * v7 * v7)
                            + entry * (v7 * v7 * v7)
                    end
                end
            end
        end
    end

    local u2527 = nil
    local u2540 = 0
    v2 = nil

    if v27 then
        v3, v4, v5 = polyline(v27)
        u2527 = v3
        u2540 = v4
        v2 = v5

        if u2540 < 1 then
            v27 = nil
            u2527 = nil
            u2540 = 0
            v2 = nil
            Position_4 = nil
        end
    end

    local function pathPoint(a1) -- Line: 1601; upvalues: u2527 (ref), entry (val), u2540 (ref)
        if not u2527 then
            return entry
        end

        return u2527((math.clamp(a1, 0, 1)) * u2540)
    end

    local function pathTangent(a1) -- Line: 1607; upvalues: u2527 (ref), Unit (ref), u2540 (ref)
        if not u2527 then
            return Unit
        end

        local v1 = (math.clamp(a1, 0, 1)) * u2540
        local v2 = math.min(2, u2540 * 0.05)
        local v3 = (u2527(v1 + v2)) - u2527(v1 - v2)

        return 0.01 < v3.Magnitude and v3.Unit or Unit
    end

    v5 = false

    if Position_4 ~= nil then
        v5 = Magnitude > 200
    end

    local v29 = math.clamp(6 / math.max(u2540 * (1 - (if not v5 then 0 else 0.5)), 1), 0.05, 0.5)
    v7 = {}

    if v27 then
        local v30
        v8 = math.max(v24 * 0.5, 0.08)
        local v31 = v6 * u2540
        v9 = #v27

        for i72 = 2, v9 do
            if v31 < v2[i72] then
                v30 = makeLine(v2[i72 - 1] < v31 and u2527(v31) or v27[i72 - 1], v27[i72], Color3.fromRGB(255, 235, 150), v8, folder)

                if v30 then
                    v30.Transparency = 1
                    v7[#v7 + 1] = v30
                end
            end
        end
    end

    v2 = buildShellModel(hit_2, folder)

    if not v2 then
        v2 = Instance.new("Part")
        v2.Name = "KillcamShell"
        v2.Shape = Enum.PartType.Ball
        v2.Material = Enum.Material.Neon
        v2.Color = Color3.fromRGB(255, 220, 120)
        v2.Size = Vector3.new(0.5, 0.5, 0.5)
        v2.Anchored = true
        v2.CanCollide = false
        v2.CanQuery = false
        v2.CanTouch = false
        v2.CastShadow = false
        v2.Transparency = 1
        v2.Parent = folder
    end

    if not Position_4 then
        v2.CFrame = CFrame.lookAt(entry - Unit * 3, entry)
    else
        local Unit_5
        local lookAt_2 = CFrame.lookAt
        v10 = if u2527 then u2527(math.clamp(v6, 0, 1) * u2540) else entry

        if u2527 then
            v27 = math.clamp(v6, 0, 1) * u2540
            v24 = math.min(2, u2540 * 0.05)
            v11 = (u2527(v27 + v24)) - u2527(v27 - v24)
            Unit_5 = 0.01 < v11.Magnitude and v11.Unit or Unit
        else
            Unit_5 = Unit
        end

        v2.CFrame = lookAt_2(if u2527 then u2527(math.clamp(v6, 0, 1) * u2540) else entry, v10 + Unit_5)
    end

    v4 = v6 + (1 - v6) * (1 - v29)
    v8 = Position_4 and (if u2527 then u2527(math.clamp(v4, 0, 1) * u2540) else entry)
        or entry - Unit * 6
    local Magnitude_2 = (entry - v8).Magnitude
    local Unit_6 = Magnitude_2 > 0.01 and (entry - v8).Unit or Unit
    local Magnitude_3 = v25 and (v23 - entry).Magnitude or 0
    v9 = math.max(Magnitude_2 + Magnitude_3, 0.5)
    local Model_3 = Instance.new("Model")
    Model_3.Name = "KillcamSpall"
    Model_3.Parent = folder
    local v32 = math.clamp((tonumber(hit_2 and hit_2.caliber) or 80) / 280.112 * 0.3, 0.08, 0.16)
    v11 = {}

    if not hit_2 or type(hit_2.spall) ~= "table" then
        if v25 then
            if not hit_2 or not hit_2.exact then
                v11 = spallRays(folder, Model_3, v20 and v20.exit or entry + Unit * 0.5, Unit, hit_2, v20, v1, v32)
            end
        end
    elseif type(hit_2.spallKind) == "string" then
        v11 = recordedSpall(folder, Model_3, hit_2, hullCF, v32)
    elseif v25 then
        if not hit_2 or not hit_2.exact then
            v11 = spallRays(folder, Model_3, v20 and v20.exit or entry + Unit * 0.5, Unit, hit_2, v20, v1, v32)
        end
    end

    for i8, i82 in ipairs(a1.query) do
        i82.CanQuery = false
    end

    v32 = 0.5
    v20 = Magnitude_3

    for i9, i92 in ipairs(v11) do
        v32 = math.max(v32, i92.len)
        v20 = math.min(v20, (math.clamp((i92.from - entry):Dot(Unit), 0, Magnitude_3)))
    end

    v1 = v32 / math.max(Magnitude_3 - v20, 0.5)
    v32 = nil

    if #Model_3:GetChildren() > 0 then
        v32 = Instance.new("Highlight")
        v32.FillColor = u77
        v32.FillTransparency = 0
        v32.OutlineTransparency = 1
        v32.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        v32.Enabled = false
        v32.Adornee = Model_3
        v32.Parent = Model_3
    end

    v10 = Instance.new("Model")
    v10.Name = "KillcamPending"
    v10.Parent = folder
    local v33 = {}

    for i10, i102 in ipairs({Model, Model_2}) do
        if i102.Parent then
            for i11, i112 in ipairs(i102:GetChildren()) do
                if i112:IsA("BasePart") then
                    v12 = {group = i102, color = i112.Color}
                    v33[i112] = v12
                    i112.Color = Color3.fromRGB(150, 150, 150)
                    i112.Parent = v10
                end
            end
        end
    end

    a1.shot = {
        hitWorld = v13,
        dirWorld = Unit,
        centre = Position,
        radius = v16,
        ghostHalfY = v17,
        killerCF = shooterCF_2,
        replayCF = hull,
        entry = entry,
        impact = v21,
        impactSize = v22,
        pathEnd = v23,
        penetrated = v25,
        pathLine = v28,
        gunPos = Position_4,
        flightDist = Magnitude,
        pathAt = u2527,
        pathLen = u2540,
        ranged = v5,
        pathFrom = v6,
        slowFrac = v29,
        approach = v7,
        tracer = v2,
        slowStart = v8,
        slowA = Magnitude_2,
        slowDirA = Unit_6,
        slowB = Magnitude_3,
        slowL = v9,
        spall = v11,
        spallFrom = v20,
        spallRate = v1,
        spallLight = v32,
        staged = v33,
        highlights = v14,
    }
end

local function prepareStage(a1)
    -- Line: 1745
    -- upvalues: collectHide (val), newBag (val), u114 (ref), u45 (val), mountSideView (val)
    a1.wreckBag = collectHide(a1.wreck)
    local v1 = a1.replica and a1.killer and collectHide(a1.killer) or newBag()
    a1.killerBag = v1

    if a1.view and not u114 then
        local killcam = u45:FindFirstChild("killcam")

        if killcam then
            v1 = killcam
        else
            local killcam_2 = (game:GetService("StarterGui")):FindFirstChild("killcam")

            if killcam_2 then
                killcam = killcam_2:Clone()
                killcam.ResetOnSpawn = false
                killcam.Enabled = false
                killcam.Parent = u45
                v1 = killcam
            else
                v1 = nil
            end
        end

        local tankview = v1 and v1.main.bottom.tankview

        if tankview then
            a1.viewport = tankview
            a1.viewFit = mountSideView(
                a1.view,
                a1.viewParts or {},
                tankview
            )
        end
    end
end

local function runKillcam(a1)
    -- Line: 1758
    -- upvalues: u114 (ref), Intermission (val), u45 (val), newBag (val), CurrentCamera (val), findKillerChassis (val)
    -- upvalues: setLine (val), fillUi (val), mountSideView (val), stopHeliCamera (val), suppressGuis (val)
    -- upvalues: applyHide (val), UserInputService (val), skipPrompt (val), finish (val), ContextActionService (val)
    -- upvalues: LocalPlayer (val), liveOwnChassis (val), fadeTo (val), TweenService (val), RunService (val), u72 (val)
    -- upvalues: showModel (val)
    if u114 then
        return
    end

    local v1 = false

    if workspace:GetAttribute("killcam") == true then
        v1 = shared.Killcam ~= false
    end

    if not v1 then
        return
    end

    if Intermission and Intermission.Value then
        return
    end

    local payload = a1.payload
    local scene = a1.scene

    if type(payload) == "table"
        and type(payload.name) == "string"
        and scene
        and scene.shot then
        local u176, u50, u521, u527, u533, v2
        local killcam = u45:FindFirstChild("killcam")

        if killcam then
            u50 = killcam
        else
            local killcam_2 = (game:GetService("StarterGui")):FindFirstChild("killcam")

            if killcam_2 then
                killcam = killcam_2:Clone()
                killcam.ResetOnSpawn = false
                killcam.Enabled = false
                killcam.Parent = u45
                u50 = killcam
            else
                u50 = nil
            end
        end

        if not u50 then
            return
        end

        a1.scene = nil
        local u55 = {running = true, conns = {}, gui = u50}
        local wreckBag = scene.wreckBag or newBag()
        u55.wreckBag = wreckBag
        local killerBag = scene.killerBag or newBag()
        u55.killerBag = killerBag
        u114 = u55
        u55.folder = scene.folder
        u55.view = scene.view
        u55.prevType = CurrentCamera.CameraType
        u55.prevCF = CurrentCamera.CFrame
        u55.prevFov = CurrentCamera.FieldOfView
        u55.prevSubject = CurrentCamera.CameraSubject
        u50.DisplayOrder = 50
        u50.Enabled = true
        local Frame = Instance.new("Frame")
        Frame.Name = "fade"
        Frame.BackgroundColor3 = Color3.new(0, 0, 0)
        Frame.BackgroundTransparency = 1
        Frame.BorderSizePixel = 0
        Frame.Size = UDim2.new(1, 0, 1, 0)
        Frame.ZIndex = 100
        Frame.Parent = u50
        u55.fade = Frame
        local shot = scene.shot

        if type(payload.hit) == "table" and payload.hit then end

        local folder = scene.folder

        for i, v in ipairs(scene.parts) do
            if v.Parent then
                v.LocalTransparencyModifier = 0
            end
        end

        local hitWorld = shot.hitWorld
        local dirWorld = shot.dirWorld
        local centre = shot.centre
        local radius = shot.radius
        local ghostHalfY = shot.ghostHalfY
        local killerCF = shot.killerCF
        local replayCF = shot.replayCF
        local entry = shot.entry
        local impact = shot.impact
        local impactSize = shot.impactSize
        local pathEnd = shot.pathEnd
        local penetrated = shot.penetrated
        local pathLine = shot.pathLine
        local gunPos = shot.gunPos
        local pathAt = shot.pathAt
        local pathLen = shot.pathLen
        local ranged = shot.ranged
        local pathFrom = shot.pathFrom
        local slowFrac = shot.slowFrac
        local approach = shot.approach
        local tracer = shot.tracer
        local slowStart = shot.slowStart
        local slowA = shot.slowA
        local slowDirA = shot.slowDirA
        local slowB = shot.slowB
        local slowL = shot.slowL
        local spall = shot.spall
        local spallFrom = shot.spallFrom
        local spallRate = shot.spallRate
        local spallLight = shot.spallLight
        local staged = shot.staged
        local highlights = shot.highlights
        local killer = scene.killer

        if not killer or not killer.Parent then
            killer = findKillerChassis(payload.name)
        end

        if not killer then
            u176 = nil
        else
            u176 = killer:FindFirstChild("HullNode")

            if not u176 then
                u176 = nil
            end
        end

        local function pathPoint(a1) -- Line: 1820; upvalues: pathAt (val), entry (val), pathLen (val)
            if not pathAt then
                return entry
            end

            return pathAt((math.clamp(a1, 0, 1)) * pathLen)
        end

        local function pathTangent(a1) -- Line: 1826; upvalues: pathAt (val), dirWorld (val), pathLen (val)
            if not pathAt then
                return dirWorld
            end

            local v1 = (math.clamp(a1, 0, 1)) * pathLen
            local v2 = math.min(2, pathLen * 0.05)
            local v3 = (pathAt(v1 + v2)) - pathAt(v1 - v2)

            return 0.01 < v3.Magnitude and v3.Unit or dirWorld
        end

        local function revealPart(a1) -- Line: 1835; upvalues: staged (val)
            local v1 = staged[a1]

            if v1 then
                staged[a1] = nil
                a1.Color = v1.color
                a1.Parent = v1.group
            end
        end

        local function revealAllParts() -- Line: 1843; upvalues: staged (val)
            local v1

            for k in pairs(staged) do
                v1 = staged[k]

                if v1 then
                    staged[k] = nil
                    k.Color = v1.color
                    k.Parent = v1.group
                end
            end
        end

        local function revealAt(a1) -- Line: 1848; upvalues: staged (val)
            local v1, v2, v3

            for k in pairs(staged) do
                v1 = k.CFrame:PointToObjectSpace(a1)
                v2 = k.Size * 0.5
                    + Vector3.new(0.4000000059604645, 0.4000000059604645, 0.4000000059604645)
                v3 = math.abs(v1.X)

                if v3 <= v2.X then
                    v3 = math.abs(v1.Y)

                    if v3 <= v2.Y then
                        v3 = math.abs(v1.Z)

                        if v3 <= v2.Z then
                            v3 = staged[k]

                            if v3 then
                                staged[k] = nil
                                k.Color = v3.color
                                k.Parent = v3.group
                            end
                        end
                    end
                end
            end
        end

        local u202 = false

        local function growSpall(a1)
            -- Line: 1858
            -- upvalues: spallLight (val), spall (val), setLine (upval), revealAt (val)
            if spallLight and not spallLight.Enabled then
                spallLight.Enabled = true
            end

            local v1 = a1

            for i, v in ipairs(spall) do
                v.part.Transparency = v.alpha
                setLine(v.part, v.from, v.from + v.dir * (v.len * math.clamp(v1 / v.len, 0, 1)))

                for i2, i3 in ipairs(v.marks) do
                    if not i3.done and i3.d <= v1 then
                        i3.done = true
                        revealAt(i3.at)
                    end
                end
            end
        end

        fillUi(u50, payload, killer)

        u55.viewport = u50.main.bottom.tankview

        if scene.view then
            local viewFit = scene.viewFit

            if not viewFit
                or scene.viewport ~= u55.viewport
                or scene.view.Parent ~= u55.viewport then
                viewFit = mountSideView(
                    scene.view,
                    scene.viewParts or {},
                    u55.viewport
                )
            end

            if viewFit then
                u55.viewportFit = viewFit
                task.delay(
                    0.3,
                    function() -- Line: 1883; upvalues: u55 (val)
                        if u55.running and u55.viewportFit then
                            u55.viewportFit()
                        end
                    end
                )
            end
        end

        if a1.heli or a1.plane then
            stopHeliCamera()
        end

        suppressGuis(u55)
        applyHide(u55.wreckBag, true)

        local u299 = replayCF == nil

        if not u299 then
            applyHide(u55.killerBag, false)
        end

        local function parkWiped(a1) -- Line: 1900; upvalues: u55 (val)
            if a1.Name == "WOFrame" and a1:IsA("GuiObject") and not u55.woFrame then
                u55.woFrame = a1
                u55.woPos = a1.Position
                u55.woVisible = a1.Visible
                a1.Position = UDim2.new(0.5, 0, 0.175, 0)
                a1.Visible = false
            end
        end

        local ScreenGui = u45:FindFirstChild("ScreenGui")

        if ScreenGui then
            for i2, i3 in ipairs(ScreenGui:GetChildren()) do
                parkWiped(i3)
            end

            local conns = u55.conns
            v2 = #u55.conns + 1
            conns[v2] = (ScreenGui.ChildAdded:Connect(parkWiped))
        end

        local conns_2 = u55.conns
        v2 = #u55.conns + 1
        conns_2[v2] = (UserInputService.LastInputTypeChanged:Connect(function()
            -- Line: 1917
            -- upvalues: u50 (val), skipPrompt (upval)
            if u50.Parent then
                u50.main.skip.label.Text = skipPrompt()
            end
        end))

        local function skip() -- Line: 1922; upvalues: u55 (val), finish (upval)
            if u55.running then
                finish(u55, true)

                shared.killcamSkippedAt = os.clock()
                local KillcamRemote = game.ReplicatedStorage:FindFirstChild("KillcamRemote")

                if KillcamRemote then
                    KillcamRemote:FireServer("skip")
                end
            end
        end

        local conns_3 = u55.conns
        v2 = #u55.conns + 1
        conns_3[v2] = (UserInputService.InputBegan:Connect(function(a1)
            -- Line: 1933
            -- upvalues: u55 (val), finish (upval)
            if a1.UserInputType == Enum.UserInputType.Touch and u55.running then
                finish(u55, true)

                shared.killcamSkippedAt = os.clock()
                local KillcamRemote = game.ReplicatedStorage:FindFirstChild("KillcamRemote")

                if KillcamRemote then
                    KillcamRemote:FireServer("skip")
                end
            end
        end))
        local Space = Enum.KeyCode.Space
        local ButtonA = Enum.KeyCode.ButtonA

        ContextActionService:BindActionAtPriority(
            "KillcamSkip",
            function(a1, a2) -- Line: 1938; upvalues: u55 (val), finish (upval)
                if a2 == Enum.UserInputState.Begin and u55.running then
                    finish(u55, true)

                    shared.killcamSkippedAt = os.clock()
                    local KillcamRemote = game.ReplicatedStorage:FindFirstChild("KillcamRemote")

                    if KillcamRemote then
                        KillcamRemote:FireServer("skip")
                    end
                end

                return Enum.ContextActionResult.Sink
            end,
            false,
            5000,
            Space,
            ButtonA
        )

        if UserInputService.TouchEnabled then
            local v3 = Instance.new("TextButton")
            v3.Name = "touchskip"
            v3.BackgroundTransparency = 1
            v3.Text = ""
            v3.Size = UDim2.new(1, 0, 1, 0)
            v3.ZIndex = 90
            v3.Modal = false
            v3.Selectable = false
            v3.Parent = u50
            u55.touchButton = v3
            local conns_4 = u55.conns
            v2 = #u55.conns + 1
            conns_4[v2] = (v3.Activated:Connect(function() -- Line: 1955; upvalues: u55 (val), finish (upval)
                if u55.running then
                    finish(u55, true)

                    shared.killcamSkippedAt = os.clock()
                    local KillcamRemote = game.ReplicatedStorage:FindFirstChild("KillcamRemote")

                    if KillcamRemote then
                        KillcamRemote:FireServer("skip")
                    end
                end
            end))
        end

        if Intermission then
            local conns_5 = u55.conns
            v2 = #u55.conns + 1
            conns_5[v2] = ((Intermission:GetPropertyChangedSignal("Value")):Connect(function()
                -- Line: 1960
                -- upvalues: Intermission (upval), finish (upval), u55 (val)
                if Intermission.Value then
                    finish(u55, true)
                end
            end))
        end

        local conns_6 = u55.conns
        v2 = #u55.conns + 1
        conns_6[v2] = ((workspace:GetAttributeChangedSignal("killcam")):Connect(function()
            -- Line: 1966
            -- upvalues: finish (upval), u55 (val)
            local v1 = false

            if workspace:GetAttribute("killcam") == true then
                v1 = shared.Killcam ~= false
            end

            if not v1 then
                finish(u55, true)
            end
        end))
        local conns_7 = u55.conns
        v2 = #u55.conns + 1
        conns_7[v2] = (workspace.Vehicles.ChildAdded:Connect(function(a1)
            -- Line: 1971
            -- upvalues: LocalPlayer (upval), u55 (val), liveOwnChassis (upval), finish (upval)
            if a1.Name == "Chassis" .. LocalPlayer.Name then
                task.defer(function() -- Line: 1973; upvalues: u55 (upval), liveOwnChassis (upval), finish (upval)
                    if u55.running and liveOwnChassis() then
                        finish(u55, true)
                    end
                end)
            end
        end))
        local conns_8 = u55.conns
        v2 = #u55.conns + 1
        conns_8[v2] = ((LocalPlayer:GetPropertyChangedSignal("Team")):Connect(function()
            -- Line: 1980
            -- upvalues: finish (upval), u55 (val)
            finish(u55, true)
        end))
        local u479 = tonumber(payload.respawn) or 10
        v2 = math.clamp((u479 - 1 - (math.max(os.clock() - a1.t, 2.5)) - 0.3) / 11.6, 0.5, 1)
        local u503 = v2 * 2

        if not gunPos then
            u521 = 0
        else
            u521 = v2 * 0.4

            if not u521 then
                u521 = 0
            end
        end

        if not gunPos then
            u527 = 0
        else
            u527 = v2 * 1

            if not u527 then
                u527 = 0
            end
        end

        if not gunPos then
            u533 = 0
        else
            u533 = v2 * 3.4

            if not u533 then
                u533 = 0
            end
        end

        local u536 = v2 * 4.8
        local u555 = u503 + u521 + u527 + u533 + u536
        local u556 = 0
        local u557 = false
        local u558 = false
        local u559 = 0
        local u560 = false
        local u561 = false

        local function blackout() -- Line: 2000; upvalues: Frame (val), u55 (val), fadeTo (upval)
            Frame.BackgroundTransparency = 0
            task.delay(
                0.45,
                function() -- Line: 2002; upvalues: Frame (upval), u55 (upval), fadeTo (upval)
                    if Frame.Parent then
                        if u55.running or u55.ending then
                            fadeTo(Frame, 1, 0.6)
                        end
                    end
                end
            )
        end

        local function killerPos() -- Line: 2009; upvalues: u299 (ref), replayCF (val), u176 (val), killerCF (val)
            if not u299 then
                return replayCF.Position
            end

            if u176 and u176.Parent then
                return u176.Position
            end

            return killerCF.Position
        end

        local function orbitEye(a1)
            -- Line: 2018
            -- upvalues: u299 (ref), replayCF (val), u176 (val), killerCF (val), centre (val), u503 (val)
            local Position = if u299 then
                if not u176 then
                    killerCF.Position
                else
                    if not u176.Parent then killerCF.Position else u176.Position
            else
                replayCF.Position
            local v1 = centre - Position
            v1 = Vector3.new(v1.X, 0, v1.Z)
            v1 = 0.5 < v1.Magnitude and v1.Unit
                or Vector3.new(killerCF.LookVector.X, 0, killerCF.LookVector.Z).Unit
            local v2 = math.clamp(a1 / u503, 0, 1)
            local v3 = v2 * v2 * (3 - 2 * v2)
            v2 = math.rad(-30 + 6 * v3)

            return Position
                + (CFrame.fromAxisAngle(Vector3.new(0, 1, 0), v2)):VectorToWorldSpace(-v1)
                    * (24 - 5 * v3)
                + Vector3.new(0, 1, 0) * (10 - v3), Position + Vector3.new(0, 2, 0) + v1 * 3
        end

        local function xrayEye(a1) -- Line: 2028; upvalues: dirWorld (val), hitWorld (val), radius (val)
            local v1 = Vector3.new(dirWorld.X, 0, dirWorld.Z)
            v1 = 0.1 < v1.Magnitude and v1.Unit or Vector3.new(0, 0, 1)

            return hitWorld
                + (CFrame.fromAxisAngle(Vector3.new(0, 1, 0), a1)):VectorToWorldSpace(-v1)
                    * radius
                + Vector3.new(0, 1, 0) * radius * 0.6
        end

        local u749 = (centre:Lerp(hitWorld, 0.6)) + Vector3.new(0, 0.5, 0)
        local v4 = Vector3.new(dirWorld.X, 0, dirWorld.Z)
        v4 = 0.1 < v4.Magnitude and v4.Unit or Vector3.new(0, 0, 1)
        local u778 = hitWorld
            + (CFrame.fromAxisAngle(Vector3.new(0, 1, 0), 0.5235987755982988)):VectorToWorldSpace(-v4)
                * radius
            + Vector3.new(0, 1, 0) * radius * 0.6
        local u808 = centre + Vector3.new(0, 1, 0) * (ghostHalfY + 2.5)
        local u813 = killerCF.Position + Vector3.new(0, 1.5, 0)

        local function povView(a1, a2) -- Line: 2038; upvalues: u808 (val), u813 (val)
            local lookAt = CFrame.lookAt
            return (lookAt(u808, a2 or u813)), 58 + -42 * a1
        end

        local u816 = RaycastParams.new()
        u816.FilterType = Enum.RaycastFilterType.Exclude
        local v5 = {}
        local Vehicles_2 = workspace.Vehicles
        local Projectiles = workspace.Projectiles
        local v6 = workspace:FindFirstChild("VehiclesSim") or folder
        local v7 = workspace:FindFirstChild("Drones") or folder
        v5[1] = Vehicles_2
        v5[2] = Projectiles
        v5[3] = folder
        v5[4] = v6
        v5[5] = v7
        v5[6] = workspace:FindFirstChild("_temp") or folder
        u816.FilterDescendantsInstances = v5

        local function clampEye(a1, a2) -- Line: 2044; upvalues: u816 (val)
            local v1 = a2 - a1

            if v1.Magnitude < 1 then
                return a2
            end

            local v2 = workspace:Raycast(a1, v1, u816)

            if v2 and v2.Instance.CanCollide then
                return a1
                    + v1.Unit * math.max((v2.Position - a1).Magnitude - 0.8, 1)
            end

            return a2
        end

        local function reveal()
            -- Line: 2056
            -- upvalues: u557 (ref), pathLine (val), penetrated (val), setLine (upval), entry (val), dirWorld (val)
            -- upvalues: impact (val), impactSize (val), TweenService (upval), highlights (val), approach (val)
            u557 = true

            if pathLine then
                pathLine.Transparency = 0

                if penetrated then
                    setLine(pathLine, entry - dirWorld * 3, entry)
                end
            end

            impact.Size = Vector3.new(impactSize * 4, impactSize * 4, impactSize * 4)
            impact.Transparency = 0.1

            TweenService:Create(
                impact,
                TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
                {
                    Size = Vector3.new(0.05000000074505806, 0.05000000074505806, 0.05000000074505806),
                    Transparency = 1,
                }
            ):Play()

            for i, v in ipairs(highlights) do
                v.Enabled = true
            end

            for i2, i3 in ipairs(approach) do
                i3.Transparency = 0.35
            end
        end

        local u1037 = nil

        local function tailView(a1)
            -- Line: 2075
            -- upvalues: u299 (ref), replayCF (val), u176 (val), killerCF (val), centre (val), u816 (val), u1037 (ref)
            local v1
            local Position = if u299 then
                if not u176 then
                    killerCF.Position
                else
                    if not u176.Parent then killerCF.Position else u176.Position
            else
                replayCF.Position
            local v2 = centre - Position
            v2 = Vector3.new(v2.X, 0, v2.Z)
            v2 = 0.5 < v2.Magnitude and v2.Unit
                or Vector3.new(killerCF.LookVector.X, 0, killerCF.LookVector.Z).Unit
            local v3 = Position + Vector3.new(0, 3, 0)
            local v4 = Position - v2 * 26 + Vector3.new(0, 9, 0)
            local v5 = v4 - v3

            if not (v5.Magnitude < 1) then
                local v6 = workspace:Raycast(v3, v5, u816)
                v1 = if not v6 or not v6.Instance.CanCollide then
                    v4
                else
                    v3 + v5.Unit * math.max((v6.Position - v3).Magnitude - 0.8, 1)
            else
                v1 = v4
            end

            v3 = 1 - math.exp(-a1 * 10)
            u1037 = u1037 and u1037:Lerp(v1, v3) or v1

            return (CFrame.lookAt(u1037, Position + Vector3.new(0, 2, 0) + v2 * 4)), 58
        end

        fadeTo(Frame, 0, 0.25)

        task.delay(
            0.25,
            function() -- Line: 2087; upvalues: u55 (val), u50 (val), fadeTo (upval), Frame (val)
                if u55.running then
                    u50.main.Visible = true
                    fadeTo(Frame, 1, 0.35)
                end
            end
        )

        RunService:BindToRenderStep(
            "KillcamCamera",
            u72,
            function(a1_2)
                -- Line: 2094
                -- upvalues: u55 (val), CurrentCamera (upval), a1 (val), u556 (ref), u50 (val), u555 (val), u503 (val)
                -- upvalues: u560 (ref), fadeTo (upval), Frame (val), u561 (ref), ranged (val), u808 (val), u813 (val)
                -- upvalues: orbitEye (val), u299 (ref), replayCF (val), u176 (val), killerCF (val), u816 (val)
                -- upvalues: u521 (val), u527 (val), u533 (val), u558 (ref), tracer (val), pathFrom (val), pathAt (val)
                -- upvalues: entry (val), pathLen (val), dirWorld (val), slowFrac (val), slowL (val), slowA (val)
                -- upvalues: slowStart (val), slowDirA (val), u557 (ref), reveal (val), penetrated (val), pathLine (val)
                -- upvalues: setLine (upval), revealAt (val), spall (val), spallFrom (val), growSpall (val)
                -- upvalues: spallRate (val), u778 (val), u749 (val), u536 (val), u202 (ref), staged (val)
                -- upvalues: hitWorld (val), radius (val), u559 (ref), folder (val), showModel (upval)
                -- upvalues: LocalPlayer (upval), u479 (val), finish (upval), tailView (val)
                local v1, v2, v3, v4, v5, v6, v7, v8, v9

                if u55.ending then
                    if u55.lastCF then
                        CurrentCamera.CameraType = Enum.CameraType.Scriptable
                        CurrentCamera.CFrame = u55.lastCF
                        CurrentCamera.FieldOfView = u55.lastFov or 58
                    end

                    return
                end

                if not u55.running then
                    return
                end

                if u55.lastCF and not u55.camWarned and workspace:GetAttribute("killcam_debug") then
                    local Magnitude = (CurrentCamera.CFrame.Position - u55.lastCF.Position).Magnitude

                    if Magnitude > 0.25 then
                        u55.camWarned = true
                        warn((("[killcam] camera overridden by another writer, drift=%* heli=%*"):format(string.format("%.2f", Magnitude), (tostring(a1.heli or a1.plane)))))
                    end
                end

                u556 = u556 + a1_2

                if u50.Parent and not u50.main.Visible and u556 > 0.3 then
                    u50.main.Visible = true
                end

                if u55.skipRequested then
                    u55.skipRequested = nil

                    if u556 < u555 then
                        u556 = u555
                    end
                end

                local v10 = u556

                if u503 - 0.6 <= v10 and not u560 then
                    u560 = true
                    fadeTo(Frame, 0, 0.6)
                end

                v10 = u556

                if u555 - 0.6 <= v10 and not u561 then
                    u561 = true
                    fadeTo(Frame, 0, 0.6)
                end

                if u556 < u503 then
                    if not ranged then
                        v10, v4 = orbitEye(u556)
                        local Position = if u299 then
                            if not u176 then
                                killerCF.Position
                            else
                                if not u176.Parent then killerCF.Position else u176.Position
                        else
                            replayCF.Position
                        v5 = Position + Vector3.new(0, 3, 0)
                        v6 = v10
                        v7 = v6 - v5

                        if not (v7.Magnitude < 1) then
                            v8 = workspace:Raycast(v5, v7, u816)
                            v10 = if not v8 or not v8.Instance.CanCollide then
                                v6
                            else
                                v5
                                    + v7.Unit
                                        * math.max((v8.Position - v5).Magnitude - 0.8, 1)
                        else
                            v10 = v6
                        end

                        v1 = CFrame.lookAt(v10, v4)
                        v3 = 58
                    else
                        v6 = math.clamp(u556 / u503, 0, 1)
                        v5 = v6 * v6 * (3 - 2 * v6)
                        v1 = (CFrame.lookAt(u808, u813))
                        v3 = 58 + -42 * v5
                    end

                    u55.lastCF = v1
                    u55.lastFov = v3
                    CurrentCamera.CameraType = Enum.CameraType.Scriptable
                    CurrentCamera.CFrame = v1
                    CurrentCamera.FieldOfView = v3

                    return
                end

                v10 = u556
                v5 = u503 + u521 + u527

                if not (v10 < v5 + u533) then
                    if u556 < u555 then
                        if not u558 then
                            u558 = true
                            Frame.BackgroundTransparency = 0

                            task.delay(
                                0.45,
                                function() -- Line: 2002; upvalues: Frame (upval), u55 (upval), fadeTo (upval)
                                    if Frame.Parent then
                                        if u55.running or u55.ending then
                                            fadeTo(Frame, 1, 0.6)
                                        end
                                    end
                                end
                            )
                        end

                        if not u557 then
                            reveal()
                        end

                        if not u202 then
                            u202 = true

                            if #spall > 0 then
                                growSpall((1 / 0))
                            end
                        end

                        for k in pairs(staged) do
                            v9 = staged[k]

                            if v9 then
                                staged[k] = nil
                                k.Color = v9.color
                                k.Parent = v9.group
                            end
                        end

                        tracer.Transparency = 1
                        v2 = math.clamp((u556 - u503 - u521 - u527 - u533) / u536, 0, 1)
                        v4 = math.rad(30 + 50 * (v2 * v2 * (3 - 2 * v2)))
                        local lookAt = CFrame.lookAt
                        v7 = hitWorld
                        v10 = Vector3.new(dirWorld.X, 0, dirWorld.Z)
                        v10 = 0.1 < v10.Magnitude and v10.Unit or Vector3.new(0, 0, 1)
                        v8 = hitWorld
                            + ((CFrame.fromAxisAngle(Vector3.new(0, 1, 0), v4)):VectorToWorldSpace(-v10))
                                * radius
                            + Vector3.new(0, 1, 0) * radius * 0.6
                        v9 = v8 - v7

                        if not (v9.Magnitude < 1) then
                            v2 = workspace:Raycast(v7, v9, u816)
                            v6 = if not v2 or not v2.Instance.CanCollide then
                                v8
                            else
                                v7
                                    + v9.Unit
                                        * math.max((v2.Position - v7).Magnitude - 0.8, 1)
                        else
                            v6 = v8
                        end

                        v1 = lookAt(v6, u749)
                        u55.lastCF = v1
                        u55.lastFov = 50
                        CurrentCamera.CameraType = Enum.CameraType.Scriptable
                        CurrentCamera.CFrame = v1
                        CurrentCamera.FieldOfView = v3

                        return
                    end

                    if not u55.tail then
                        u55.tail = true
                        u559 = os.clock()
                        Frame.BackgroundTransparency = 0

                        task.delay(
                            0.45,
                            function() -- Line: 2002; upvalues: Frame (upval), u55 (upval), fadeTo (upval)
                                if Frame.Parent then
                                    if u55.running or u55.ending then
                                        fadeTo(Frame, 1, 0.6)
                                    end
                                end
                            end
                        )

                        folder.Parent = nil
                        showModel(u55.wreckBag)
                        showModel(u55.killerBag)

                        u299 = true
                    end

                    local SpawnGui = LocalPlayer.PlayerGui:FindFirstChild("SpawnGui")

                    if a1.chassis and a1.chassis.Parent == workspace.Vehicles then
                        if SpawnGui and SpawnGui.Enabled then
                            finish(u55, true)
                            return
                        end

                        v4 = os.clock() - a1.t

                        if not (u479 + 2 < v4) then
                            v4 = os.clock() - u559

                            if not (v4 > 4) then
                                if not ranged then
                                    v4, v5 = tailView(a1_2)
                                    v1 = v4
                                    v3 = v5
                                else
                                    v1 = CFrame.lookAt(u808, (if u299 then if not u176 then killerCF.Position else if not u176.Parent then killerCF.Position else u176.Position else replayCF.Position) + Vector3.new(0, 1.5, 0) or u813)
                                    v3 = 16
                                end

                                u55.lastCF = v1
                                u55.lastFov = v3
                                CurrentCamera.CameraType = Enum.CameraType.Scriptable
                                CurrentCamera.CFrame = v1
                                CurrentCamera.FieldOfView = v3

                                return
                            end
                        end
                    end

                    finish(u55, true)

                    return
                end

                if not u558 then
                    u558 = true
                    Frame.BackgroundTransparency = 0

                    task.delay(
                        0.45,
                        function() -- Line: 2002; upvalues: Frame (upval), u55 (upval), fadeTo (upval)
                            if Frame.Parent then
                                if u55.running or u55.ending then
                                    fadeTo(Frame, 1, 0.6)
                                end
                            end
                        end
                    )

                    tracer.Transparency = 0
                end

                v10 = u556 - u503 - u521

                if not (v10 <= 0) then
                    local Unit_4
                    v6 = 0

                    if not (v10 < u527) then
                        v7 = (math.clamp((v10 - u527) / u533, 0, 1)) * slowL

                        if not (v7 < slowA) then
                            v4 = entry + dirWorld * (v7 - slowA)
                            Unit_4 = dirWorld

                            if not u557 then
                                reveal()
                            end

                            if penetrated and pathLine then
                                setLine(pathLine, entry - dirWorld * 3, v4)
                            end

                            revealAt(v4)

                            v8 = v7 - slowA

                            if #spall > 0 and spallFrom < v8 then
                                growSpall((v8 - spallFrom) * spallRate)
                            end
                        else
                            v4 = slowStart + slowDirA * v7
                            Unit_4 = slowDirA
                        end
                    else
                        v7 = pathFrom + (1 - pathFrom) * (1 - slowFrac) * (v10 / u527)
                        v4 = if pathAt then pathAt((math.clamp(v7, 0, 1)) * pathLen) else entry

                        if pathAt then
                            v8 = (math.clamp(v7, 0, 1)) * pathLen
                            v9 = math.min(2, pathLen * 0.05)
                            v2 = (pathAt(v8 + v9)) - pathAt(v8 - v9)
                            Unit_4 = 0.01 < v2.Magnitude and v2.Unit or dirWorld
                        else
                            Unit_4 = dirWorld
                        end
                    end

                    tracer.CFrame = CFrame.lookAt(v4, v4 + Unit_4)
                    v9 = Unit_4:Cross((Vector3.new(0, 1, 0)))

                    if v9.Magnitude < 0.05 then
                        v9 = Unit_4:Cross((Vector3.new(1, 0, 0)))
                    end

                    v9 = v4 + v9.Unit * 5 + Vector3.new(0, 3, 0)
                    v8 = v9 - Unit_4 * 3
                    v9 = math.clamp(v6 / 0.3, 0, 1)
                    v7 = v9 * v9 * (3 - 2 * v9)
                    v2 = v8:Lerp(u778, v7)
                    local v11 = v2 - v4

                    if not (v11.Magnitude < 1) then
                        local v12 = workspace:Raycast(v4, v11, u816)
                        v6 = if not v12 or not v12.Instance.CanCollide then
                            v2
                        else
                            v4
                                + v11.Unit
                                    * math.max((v12.Position - v4).Magnitude - 0.8, 1)
                    else
                        v6 = v2
                    end

                    v1 = CFrame.lookAt(v6, ((v4 + Unit_4 * 4):Lerp(u749, v7)))
                    v3 = 55 - 5 * v7
                else
                    local Unit_2
                    v4 = if pathAt then pathAt((math.clamp(pathFrom, 0, 1)) * pathLen) else entry

                    if pathAt then
                        v7 = (math.clamp(pathFrom, 0, 1)) * pathLen
                        v8 = math.min(2, pathLen * 0.05)
                        v9 = (pathAt(v7 + v8)) - pathAt(v7 - v8)
                        Unit_2 = 0.01 < v9.Magnitude and v9.Unit or dirWorld
                    else
                        Unit_2 = dirWorld
                    end

                    v7 = Unit_2:Cross((Vector3.new(0, 1, 0)))

                    if v7.Magnitude < 0.05 then
                        v7 = Unit_2:Cross((Vector3.new(1, 0, 0)))
                    end

                    v8 = v4 + v7.Unit * 5 + Vector3.new(0, 3, 0) - Unit_2 * 3
                    v9 = v8 - v4

                    if not (v9.Magnitude < 1) then
                        v2 = workspace:Raycast(v4, v9, u816)
                        v7 = if not v2 or not v2.Instance.CanCollide then
                            v8
                        else
                            v4
                                + v9.Unit
                                    * math.max((v2.Position - v4).Magnitude - 0.8, 1)
                    else
                        v7 = v8
                    end

                    v1 = CFrame.lookAt(v7, v4 + Unit_2 * 4)
                    v3 = 55
                end

                u55.lastCF = v1
                u55.lastFov = v3
                CurrentCamera.CameraType = Enum.CameraType.Scriptable
                CurrentCamera.CFrame = v1
                CurrentCamera.FieldOfView = v3
            end
        )
    end
end

local function cancelPending(a1) -- Line: 2242; upvalues: u113 (ref), destroyScene (val)
    if u113 == a1 then
        u113 = nil
    end

    a1.cancelled = true

    if a1.scene then
        destroyScene(a1.scene)

        a1.scene = nil
    end

    a1.snap = nil
end

local function startBuild(a1)
    -- Line: 2254
    -- upvalues: buildScene (val), prepareShot (val), prepareStage (val), destroyScene (val)
    if not a1.buildState and not a1.cancelled and a1.payload and a1.snap then
        a1.buildState = "running"
        task.spawn(function()
            -- Line: 2259
            -- upvalues: buildScene (upval), a1 (val), prepareShot (upval), prepareStage (upval), destroyScene (upval)
            local success, err = pcall(function()
                -- Line: 2260
                -- upvalues: buildScene (upval), a1 (upval), prepareShot (upval), prepareStage (upval)
                buildScene(a1)
                task.wait()

                if a1.cancelled then
                    error("cancelled", 0)
                end

                prepareShot(a1.wip, a1.payload)
                task.wait()

                if a1.cancelled then
                    error("cancelled", 0)
                end

                prepareStage(a1.wip)
            end)
            local wip = a1.wip
            a1.wip = nil

            if not a1.cancelled and success then
                a1.scene = wip
                a1.snap = nil
                a1.buildState = "done"

                return
            end

            if not success and not a1.cancelled then
                warn("killcam build failed: " .. tostring(err))
            end

            destroyScene(wip)

            a1.buildState = "failed"
        end)
    end
end

local function schedule(a1)
    -- Line: 2289
    -- upvalues: u113 (ref), destroyScene (val), buildScene (val), prepareShot (val), prepareStage (val)
    -- upvalues: runKillcam (val), u114 (ref), finish (val)
    task.delay(
        2.5,
        function()
            -- Line: 2290
            -- upvalues: u113 (upval), a1 (val), destroyScene (upval), buildScene (upval), prepareShot (upval)
            -- upvalues: prepareStage (upval), runKillcam (upval), u114 (upval), finish (upval)
            local v1

            if u113 ~= a1 then
                return
            end

            local v2 = 0

            while u113 == a1 do
                if a1.payload or not (v2 < 1.5) then
                    break
                end

                v2 = v2 + task.wait(0.1)
            end

            if u113 ~= a1 then
                return
            end

            if not a1.payload then
                v1 = a1

                if u113 == v1 then
                    u113 = nil
                end

                v1.cancelled = true

                if v1.scene then
                    destroyScene(v1.scene)

                    v1.scene = nil
                end

                v1.snap = nil

                return
            end

            local u29 = a1

            if not u29.buildState and not u29.cancelled and u29.payload and u29.snap then
                u29.buildState = "running"
                task.spawn(function()
                    -- Line: 2259
                    -- upvalues: buildScene (upval), u29 (val), prepareShot (upval), prepareStage (upval)
                    -- upvalues: destroyScene (upval)
                    local success, err = pcall(function()
                        -- Line: 2260
                        -- upvalues: buildScene (upval), u29 (upval), prepareShot (upval), prepareStage (upval)
                        buildScene(u29)
                        task.wait()

                        if u29.cancelled then
                            error("cancelled", 0)
                        end

                        prepareShot(u29.wip, u29.payload)
                        task.wait()

                        if u29.cancelled then
                            error("cancelled", 0)
                        end

                        prepareStage(u29.wip)
                    end)
                    local wip = u29.wip
                    u29.wip = nil

                    if not u29.cancelled and success then
                        u29.scene = wip
                        u29.snap = nil
                        u29.buildState = "done"

                        return
                    end

                    if not success and not u29.cancelled then
                        warn("killcam build failed: " .. tostring(err))
                    end

                    destroyScene(wip)

                    u29.buildState = "failed"
                end)
            end

            v2 = 0

            while u113 == a1 do
                if a1.buildState ~= "running" or not (v2 < 1) then
                    break
                end

                v2 = v2 + task.wait()
            end

            if u113 ~= a1 then
                return
            end

            u113 = nil

            if a1.buildState == "done" and not (9 < os.clock() - a1.t) then
                local success, err = pcall(runKillcam, a1)

                if not success then
                    warn("killcam failed: " .. tostring(err))

                    if u114 then
                        finish(u114, true)
                    end
                end

                if a1.scene then
                    destroyScene(a1.scene)

                    a1.scene = nil
                end

                return
            end

            v1 = a1

            if u113 == v1 then
                u113 = nil
            end

            v1.cancelled = true

            if v1.scene then
                destroyScene(v1.scene)

                v1.scene = nil
            end

            v1.snap = nil
        end
    )
end

local function onDeath(a1)
    -- Line: 2332
    -- upvalues: u113 (ref), destroyScene (val), snapshot (val), u115 (ref), u116 (ref), buildScene (val)
    -- upvalues: prepareShot (val), prepareStage (val), runKillcam (val), u114 (ref), finish (val)
    local v1 = false

    if workspace:GetAttribute("killcam") == true then
        v1 = shared.Killcam ~= false
    end

    if not v1 then
        return
    end

    if u113 then
        v1 = u113

        if u113 == v1 then
            u113 = nil
        end

        v1.cancelled = true

        if v1.scene then
            destroyScene(v1.scene)

            v1.scene = nil
        end

        v1.snap = nil
    end

    local success, err = pcall(snapshot, a1)

    if success and err and err.pose then
        local u35 = {chassis = a1, snap = err}
        u35.t = os.clock()
        local v2 = true
        local Attribute = a1:GetAttribute("heli") or a1:GetAttribute("plane")

        if Attribute ~= true then
            v2 = a1:FindFirstChild("HeliControls") ~= nil
        end

        u35.heli = v2

        if u115 and os.clock() - u116 < 6 then
            u35.payload = u115
            u115 = nil
        end

        u113 = u35

        if not u35.buildState and not u35.cancelled and u35.payload and u35.snap then
            u35.buildState = "running"
            task.spawn(function()
                -- Line: 2259
                -- upvalues: buildScene (upval), u35 (val), prepareShot (upval), prepareStage (upval)
                -- upvalues: destroyScene (upval)
                local success, err = pcall(function()
                    -- Line: 2260
                    -- upvalues: buildScene (upval), u35 (upval), prepareShot (upval), prepareStage (upval)
                    buildScene(u35)
                    task.wait()

                    if u35.cancelled then
                        error("cancelled", 0)
                    end

                    prepareShot(u35.wip, u35.payload)
                    task.wait()

                    if u35.cancelled then
                        error("cancelled", 0)
                    end

                    prepareStage(u35.wip)
                end)
                local wip = u35.wip
                u35.wip = nil

                if not u35.cancelled and success then
                    u35.scene = wip
                    u35.snap = nil
                    u35.buildState = "done"

                    return
                end

                if not success and not u35.cancelled then
                    warn("killcam build failed: " .. tostring(err))
                end

                destroyScene(wip)

                u35.buildState = "failed"
            end)
        end

        task.delay(
            2.5,
            function()
                -- Line: 2290
                -- upvalues: u113 (upval), u35 (val), destroyScene (upval), buildScene (upval), prepareShot (upval)
                -- upvalues: prepareStage (upval), runKillcam (upval), u114 (upval), finish (upval)
                local v1

                if u113 ~= u35 then
                    return
                end

                local v2 = 0

                while u113 == u35 do
                    if u35.payload or not (v2 < 1.5) then
                        break
                    end

                    v2 = v2 + task.wait(0.1)
                end

                if u113 ~= u35 then
                    return
                end

                if not u35.payload then
                    v1 = u35

                    if u113 == v1 then
                        u113 = nil
                    end

                    v1.cancelled = true

                    if v1.scene then
                        destroyScene(v1.scene)

                        v1.scene = nil
                    end

                    v1.snap = nil

                    return
                end

                local u29 = u35

                if not u29.buildState
                    and not u29.cancelled
                    and u29.payload
                    and u29.snap then
                    u29.buildState = "running"
                    task.spawn(function()
                        -- Line: 2259
                        -- upvalues: buildScene (upval), u29 (val), prepareShot (upval), prepareStage (upval)
                        -- upvalues: destroyScene (upval)
                        local success, err = pcall(function()
                            -- Line: 2260
                            -- upvalues: buildScene (upval), u29 (upval), prepareShot (upval), prepareStage (upval)
                            buildScene(u29)
                            task.wait()

                            if u29.cancelled then
                                error("cancelled", 0)
                            end

                            prepareShot(u29.wip, u29.payload)
                            task.wait()

                            if u29.cancelled then
                                error("cancelled", 0)
                            end

                            prepareStage(u29.wip)
                        end)
                        local wip = u29.wip
                        u29.wip = nil

                        if not u29.cancelled and success then
                            u29.scene = wip
                            u29.snap = nil
                            u29.buildState = "done"

                            return
                        end

                        if not success and not u29.cancelled then
                            warn("killcam build failed: " .. tostring(err))
                        end

                        destroyScene(wip)

                        u29.buildState = "failed"
                    end)
                end

                v2 = 0

                while u113 == u35 do
                    if u35.buildState ~= "running" or not (v2 < 1) then
                        break
                    end

                    v2 = v2 + task.wait()
                end

                if u113 ~= u35 then
                    return
                end

                u113 = nil

                if u35.buildState == "done" and not (9 < os.clock() - u35.t) then
                    local success, err = pcall(runKillcam, u35)

                    if not success then
                        warn("killcam failed: " .. tostring(err))

                        if u114 then
                            finish(u114, true)
                        end
                    end

                    if u35.scene then
                        destroyScene(u35.scene)

                        u35.scene = nil
                    end

                    return
                end

                v1 = u35

                if u113 == v1 then
                    u113 = nil
                end

                v1.cancelled = true

                if v1.scene then
                    destroyScene(v1.scene)

                    v1.scene = nil
                end

                v1.snap = nil
            end
        )
    end
end

local function watchChassis(a1) -- Line: 2354; upvalues: LocalPlayer (val), u117 (val), onDeath (val)
    if a1.Name ~= "Chassis" .. LocalPlayer.Name
        or u117[a1]
        or a1:GetAttribute("Dead") == true then
        return
    end

    u117[a1] = ((a1:GetAttributeChangedSignal("Dead")):Connect(function()
        -- Line: 2364
        -- upvalues: a1 (val), u117 (upval), onDeath (upval)
        if a1:GetAttribute("Dead") == true then
            if u117[a1] then
                u117[a1]:Disconnect()

                u117[a1] = nil
            end

            onDeath(a1)
        end
    end))
    a1.AncestryChanged:Connect(function(a1_2, a2) -- Line: 2373; upvalues: u117 (upval), a1 (val)
        if a2 == nil and u117[a1] then
            u117[a1]:Disconnect()

            u117[a1] = nil
        end
    end)
end

KillcamRemote.OnClientEvent:Connect(function(a1)
    -- Line: 2381
    -- upvalues: u113 (ref), buildScene (val), prepareShot (val), prepareStage (val), destroyScene (val), u115 (ref)
    -- upvalues: u116 (ref)
    if type(a1) ~= "table" then
        return
    end

    if u113 and not u113.payload then
        u113.payload = a1
        local u8 = u113

        if not u8.buildState and not u8.cancelled and u8.payload then
            if not u8.snap then
                return
            end

            u8.buildState = "running"
            task.spawn(function()
                -- Line: 2259
                -- upvalues: buildScene (upval), u8 (val), prepareShot (upval), prepareStage (upval)
                -- upvalues: destroyScene (upval)
                local success, err = pcall(function()
                    -- Line: 2260
                    -- upvalues: buildScene (upval), u8 (upval), prepareShot (upval), prepareStage (upval)
                    buildScene(u8)
                    task.wait()

                    if u8.cancelled then
                        error("cancelled", 0)
                    end

                    prepareShot(u8.wip, u8.payload)
                    task.wait()

                    if u8.cancelled then
                        error("cancelled", 0)
                    end

                    prepareStage(u8.wip)
                end)
                local wip = u8.wip
                u8.wip = nil

                if not u8.cancelled and success then
                    u8.scene = wip
                    u8.snap = nil
                    u8.buildState = "done"

                    return
                end

                if not success and not u8.cancelled then
                    warn("killcam build failed: " .. tostring(err))
                end

                destroyScene(wip)

                u8.buildState = "failed"
            end)
        end

        return
    end

    u115 = a1
    u116 = os.clock()
end)

for i2, i3 in ipairs(workspace.Vehicles:GetChildren()) do
    watchChassis(i3)
end

workspace.Vehicles.ChildAdded:Connect(watchChassis)