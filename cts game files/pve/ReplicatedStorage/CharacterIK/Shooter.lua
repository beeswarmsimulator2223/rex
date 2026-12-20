-- Script path: game:GetService("ReplicatedStorage").CharacterIK.Shooter
-- Decompile time: 111.50 ms

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local Workspace = game:GetService("Workspace")
local Rig = require(script.Parent.Rig)
local Skeleton = require(script.Parent.Skeleton)
local Legs = require(script.Parent.Legs)
local Space = require(script.Parent.Space)
local Gun = script.Parent:FindFirstChild("Gun")
local u54 = Gun

if u54 then
    u54 = require(Gun)
end

local v1 = {}
local new = Vector3.new
local fromEulerAnglesYXZ = CFrame.fromEulerAnglesYXZ
local identity = CFrame.identity
local u69 = (CFrame.new(0.55, -0.55, -0.15))
    * fromEulerAnglesYXZ(-0.03490658503988659, 0.03490658503988659, -0.15707963267948966)
local u80 = (CFrame.new(0.3, -0.12, -0.15)) * fromEulerAnglesYXZ(0, 0.026179938779914945, 0)
local u91 = (CFrame.new(-0.04, -0.06, 0.08))
    * fromEulerAnglesYXZ(-0.3490658503988659, 0.6981317007977318, 0.3839724354387525)
local u102 = (CFrame.new(0.02, -0.02, 0.18))
    * fromEulerAnglesYXZ(0.6981317007977318, -0.13962634015954636, -0.17453292519943295)
local u113 = (CFrame.new(-0.04, 0.02, 0.04))
    * fromEulerAnglesYXZ(0.17453292519943295, -0.17453292519943295, 0.5235987755982988)
local u114 = {}
u114.R = {
    len = 0.16,
    depth = 0.07,
    along = Vector3.new(0, -0.44999998807907104, -1).Unit,
    palm = Vector3.new(-1, 0, 0.10000000149011612).Unit,
}
u114.L = {
    len = 0.16,
    depth = 0.05,
    along = Vector3.new(0.30000001192092896, 0.25, -1).Unit,
    palm = Vector3.new(0.30000001192092896, 1, 0).Unit,
}
local u125 = {
    R = Vector3.new(0.3499999940395355, -1, 0.15000000596046448),
    L = Vector3.new(-0.5, -1, 0.10000000149011612),
}
local u130 = CFrame.new(0.05, -0.02, -0.45)

local function ease(a1) -- Line: 107; types: a1: number
    local v1 = math.clamp(a1, 0, 1)
    return v1 * v1 * (3 - v1 * 2)
end

local function damp(a1, a2, a3, a4) -- Line: 112; types: a3: number, a4: number
    return a1 + (a2 - a1) * (1 - math.exp(-a3 * a4))
end

local function lerp(a1, a2, a3) -- Line: 116; types: a1: number, a2: number, a3: number
    return a1 + (a2 - a1) * a3
end

local function spring(a1, a2, a3, a4, a5) -- Line: 121; types: a2: number, a3: number, a4: number, a5: number
    local v1 = 6.283185307179586 * a3
    a1.v = (a1.v + v1 * v1 * (a2 - a1.x) * a5)
        / (1 + a4 * 2 * v1 * a5 + v1 * v1 * a5 * a5)
    a1.x = a1.x + a1.v * a5

    if a1.x ~= a1.x or a1.v ~= a1.v then
        a1.x = a2
        a1.v = 0
    end

    return a1.x
end

local function pivotOf(a1) -- Line: 131; types: a1: userdata
    return a1:IsA("Model") and a1:GetPivot() or a1.CFrame
end

local function findAttachment(a1, a2) -- Line: 135; types: a1: userdata, a2: string
    for i, j in a1:GetDescendants() do
        if j.Name == a2 and j:IsA("Attachment") then
            return j
        end
    end

    return nil
end

local function cloneOf(a1) -- Line: 144; types: a1: userdata
    local Archivable = a1.Archivable
    a1.Archivable = true
    local v1 = a1:Clone()
    a1.Archivable = Archivable

    return v1
end

local function quiet(a1) -- Line: 153; types: a1: userdata
    a1.Anchored = true
    a1.CanCollide = false
    a1.CanQuery = false
    a1.CanTouch = false
    a1.CastShadow = false
    a1.Massless = true
    a1.LocalTransparencyModifier = 0
end

local u139 = {}
u139.__index = u139

function u139.new(a1, a2, a3)
    -- Line: 168
    -- upvalues: u139 (val), findAttachment (val), new (val)
    -- types: a1: userdata, a2: userdata, a3: number
    local v1
    local v2 = setmetatable(
        {},
        u139
    )
    v2.k = a3
    v2.folder = Instance.new("Folder")
    v2.folder.Name = "IKViewmodel"
    local Archivable = a2.Archivable
    a2.Archivable = true
    local v3 = a2:Clone()
    a2.Archivable = Archivable

    if v3:IsA("BasePart") then
        local Model = Instance.new("Model")
        Model.Name = v3.Name
        v3.Parent = Model
        Model.PrimaryPart = v3
        v3 = Model
    end

    for i, j in v3:GetDescendants() do
        if j.Parent
            and not j:IsA("BasePart")
            and not j:IsA("Attachment")
            and not j:IsA("DataModelMesh")
            and not j:IsA("SurfaceAppearance")
            and not j:IsA("Decal")
            and not j:IsA("Model")
            and not j:IsA("Folder") then
            j:Destroy()
        end
    end

    for k, n in v3:GetDescendants() do
        if n:IsA("BasePart") then
            n.Anchored = true
            n.CanCollide = false
            n.CanQuery = false
            n.CanTouch = false
            n.CastShadow = false
            n.Massless = true
            n.LocalTransparencyModifier = 0
        end
    end

    v3:ScaleTo((v3:GetScale()) * 0.35)

    v3.Parent = v2.folder
    v2.gun = v3
    local Pivot = a2:IsA("Model") and a2:GetPivot() or a2.CFrame
    local v4 = {}
    local v5 = nil

    for m, i5 in {"Grip", "Support", "Stock", "Muzzle", "Aim"}, v5 do
        v1 = findAttachment(a2, i5)

        if v1 then
            v4[i5] = (Pivot:ToObjectSpace(v1.WorldCFrame))
        end
    end

    local Grip = v4.Grip or CFrame.new(0, -0.25, 0.25)
    v4.Grip = Grip
    local Support = v4.Support or CFrame.new(0, -0.1, -0.45)
    v4.Support = Support
    local Muzzle = v4.Muzzle or CFrame.new(0, 0, -1.6)
    v4.Muzzle = Muzzle
    local Stock = v4.Stock or v4.Grip * CFrame.new(0, 0.2, 0.8)
    v4.Stock = Stock

    if not v4.Aim then
        local Sight = a2:FindFirstChild("Sight", true)

        if not Sight then
            v5 = 0.15

            for i6, i7 in a2:GetDescendants() do
                if i7:IsA("BasePart") then
                    v5 = math.max(v5, (Pivot:PointToObjectSpace(i7.Position)).Y + i7.Size.Y / 2)
                end
            end

            v4.Aim = CFrame.new(v4.Grip.X, v5 + 0.01, v4.Grip.Z)
        elseif not Sight:IsA("BasePart") then
            v5 = 0.15

            for i8, i9 in a2:GetDescendants() do
                if i9:IsA("BasePart") then
                    v5 = math.max(v5, (Pivot:PointToObjectSpace(i9.Position)).Y + i9.Size.Y / 2)
                end
            end

            v4.Aim = CFrame.new(v4.Grip.X, v5 + 0.01, v4.Grip.Z)
        else
            v4.Aim = CFrame.new(Pivot:PointToObjectSpace(Sight.CFrame * (new(0, Sight.Size.Y / 2 + 0.012, 0))))
        end
    end

    local Magazine = a2:FindFirstChild("Magazine", true)
    local Magazine_2 = v3:FindFirstChild("Magazine", true)

    if Magazine and Magazine:IsA("BasePart") and Magazine_2 and Magazine_2:IsA("BasePart") then
        v2.mag = Magazine_2
        v4.Mag = Pivot:ToObjectSpace(Magazine.CFrame)
        v4.MagBottom = Pivot:PointToObjectSpace(Magazine.CFrame * (new(0, -Magazine.Size.Y / 2, 0)))
    end

    v2.round = v3:FindFirstChild("Round", true)
    local Part = Instance.new("Part")
    Part.Name = "Fill"
    Part.Size = Vector3.new(0.05000000074505806, 0.05000000074505806, 0.05000000074505806)
    Part.Transparency = 1
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Massless = true
    Part.LocalTransparencyModifier = 0
    local v6 = Instance.new("PointLight")
    v6.Range = a3 * 2.4499999999999997
    v6.Brightness = 1.2
    v6.Color = Color3.fromRGB(255, 244, 230)
    v6.Shadows = false
    v6.Parent = Part
    Part.Parent = v2.folder
    v2.lamp = Part
    v2.rel = v4
    local success, err = pcall(v2.build, v2, a1, a3)

    if not success then
        warn("[CharacterIK] first person: the rifle without her arms - " .. tostring(err))

        if v2.arms then
            v2.arms:Destroy()
        end

        v2.arms = nil
        v2.root = nil
        v2.skel = nil
    end

    return v2
end

function u139.build(a1, a2, a3)
    -- Line: 260
    -- upvalues: Rig (val), Skeleton (val), Legs (val), u114 (val)
    -- types: a1: table, a2: userdata, a3: number
    local Archivable_2, Attribute, WeldConstraint, err, success, v1, v2, v3, v4
    local v5 = Rig.get(a2)
    local HumanoidRootPart = a2:FindFirstChild("HumanoidRootPart")

    assert(HumanoidRootPart and HumanoidRootPart:IsA("BasePart"), "no HumanoidRootPart")

    local v6 = Skeleton.new(HumanoidRootPart, a3)
    local v7 = {}
    local v8 = nil

    for i, j in v5.Arms, v8 do
        v1 = v6:bone(j.hand)

        if v1 then
            table.insert(v7, HumanoidRootPart.CFrame * (v1.P * a3))
        end
    end

    v6 = Instance.new("Model")
    v6.Name = "Arms"
    a1.arms = v6
    local Archivable = HumanoidRootPart.Archivable
    HumanoidRootPart.Archivable = true
    local v9 = HumanoidRootPart:Clone()
    HumanoidRootPart.Archivable = Archivable

    for k, n in v9:GetDescendants() do
        if n.Parent and not n:IsA("Bone") then
            n:Destroy()
        end
    end

    v9.Name = "Root"
    v9.Transparency = 1
    v9.Anchored = true
    v9.CanCollide = false
    v9.CanQuery = false
    v9.CanTouch = false
    v9.CastShadow = false
    v9.Massless = true
    v9.LocalTransparencyModifier = 0
    v9.Parent = v6
    local v10 = false
    local v11, v12 = a1, a3

    for m, i5 in a2:GetDescendants() do
        if i5:IsA("MeshPart") and i5.HasSkinnedMesh then
            Attribute = i5:GetAttribute("Viewmodel")

            if typeof(Attribute) ~= "boolean" then
                Attribute = false
                v2 = i5.Size / 2
                    + Vector3.new(0.15000000596046448, 0.15000000596046448, 0.15000000596046448) * v12

                for i6, i7 in v7 do
                    v4 = i5.CFrame:PointToObjectSpace(i7)

                    if (math.abs(v4.X)) <= v2.X
                        and (math.abs(v4.Y)) <= v2.Y
                        and (math.abs(v4.Z)) <= v2.Z then
                        Attribute = true
                        break
                    end
                end
            end

            if Attribute then
                Archivable_2 = i5.Archivable
                i5.Archivable = true
                v2 = i5:Clone()
                i5.Archivable = Archivable_2

                for i8, i9 in v2:GetDescendants() do
                    if i9.Parent and not i9:IsA("SurfaceAppearance") and not i9:IsA("Decal") then
                        i9:Destroy()
                    end
                end

                v2.Anchored = true
                v2.CanCollide = false
                v2.CanQuery = false
                v2.CanTouch = false
                v2.CastShadow = false
                v2.Massless = true
                v2.LocalTransparencyModifier = 0
                WeldConstraint = Instance.new("WeldConstraint")
                WeldConstraint.Part0 = v9
                WeldConstraint.Part1 = v2
                WeldConstraint.Parent = v2
                v2.Parent = v6
                v10 = true
            end
        end
    end

    assert(v10, "no skinned mesh with her arms in it")

    v6.PrimaryPart = v9
    v6:ScaleTo((v6:GetScale()) * 0.35)

    v6.Parent = v11.folder
    v7 = Skeleton.new(v9, v12 * 0.35)

    v7:reset()

    v6 = {}
    local v13 = nil
    local v14 = nil

    for i10, i11 in v5.Arms, v13, v14 do
        success, err = pcall(
            Legs.new,
            v7,
            {thigh = i11.upper, shin = i11.fore, foot = i11.hand},
            nil
        )

        if success and u114[i10] then
            v3 = v5.ArmTwist and math.rad(v5.ArmTwist) or nil
            err.maxTwist = v3
            err.restHand = Legs.frame((err.foot.P - err.shin.P).Unit, (Vector3.new(0, -1, 0))):Inverse()
            v6[i10] = err
        end
    end

    assert(next(v6), "no arm bones")

    local Eyes = v5.Eyes
    v13 = Eyes and v7:bone(Eyes.L)
    v14 = Eyes and v7:bone(Eyes.R)

    if not v13 or not v14 then
        local Body = v5.Body and v7:bone(v5.Body.head)
        v8 = Body and Body.P + Vector3.new(0, 0.14000000059604645, -0.18000000715255737)
            or Vector3.new(0, 1.9500000476837158, -0.17000000178813934)
    else
        v8 = (v13.P + v14.P) / 2
    end

    v11.root = v9
    v11.skel = v7
    v11.ik = v6
    v11.eye = v8
end

function u139:place(a2, a3, a4, a5, a6)
    -- Line: 350
    -- upvalues: u130 (val), u114 (val), Legs (val), u125 (val)
    -- types: self: table, a2: Vector2, a3: Vector2, a4: vector?, a5: Vector2?, a6: boolean
    local rel, solve, v1, v2, v3, v4, v5, v6, v7, v8, v9

    local function out(a1) -- Line: 352; upvalues: a2 (val); types: a1: Vector2
        return a2 * ((CFrame.new(a1.Position * 0.35)) * a1.Rotation)
    end

    self.camCF = a2
    self.gunCam = a3

    self.gun:PivotTo(a2 * ((CFrame.new(a3.Position * 0.35)) * a3.Rotation))

    local lamp = self.lamp
    local v10 = CFrame.new(Vector3.new(0.15000000596046448, 0.30000001192092896, 0.25) * self.k)
    lamp.CFrame = a2 * ((CFrame.new(v10.Position * 0.35)) * v10.Rotation)

    if self.mag then
        local mag = self.mag
        v10 = a5 or a3 * self.rel.Mag
        mag.CFrame = a2 * ((CFrame.new(v10.Position * 0.35)) * v10.Rotation)
    end

    if self.round then
        v9 = if not a6 then 1 else 0
        self.round.LocalTransparencyModifier = v9
    end

    if not self.root then
        return
    end

    local k = self.k
    v9 = (CFrame.new(u130.Position * k)) * CFrame.new(-self.eye * k)

    self.arms:PivotTo(a2 * ((CFrame.new(v9.Position * 0.35)) * v9.Rotation))

    local skel = self.skel
    skel:begin()

    local v11 = nil
    local v12 = nil

    for i, j in self.ik, v11, v12 do
        v1 = u114[i]
        rel = self.rel
        v2 = rel[if i ~= "R" then "Support" else "Grip"]
        v3 = not (i ~= "L") and a4 or a3 * v2.Position
        v2 = a3:VectorToWorldSpace(v1.along)
        v4 = a3:VectorToWorldSpace(v1.palm)
        v5 = v3 - v2 * v1.len * k - v4 * v1.depth * k
        solve = Legs.solve
        v6 = v9:PointToObjectSpace(v5) / k
        v7 = (Legs.frame(v2, v4)) * j.restHand
        v8 = u125[i]

        solve(skel, j, v6, v7, v8, 1, 0.15)
    end

    skel:write()
end

function u139:muzzle() -- Line: 389
    local camCF = self.camCF
    local gunCam = self.gunCam

    return camCF * (gunCam * self.rel.Muzzle.Position), camCF:VectorToWorldSpace(gunCam.LookVector)
end

function u139:show(a2) -- Line: 394; types: self: table, a2: userdata?
    if self.folder.Parent ~= a2 then
        self.folder.Parent = a2
    end
end

function u139:destroy() -- Line: 400
    self.folder:Destroy()
end

function v1.client()
    -- Line: 406
    -- upvalues: Players (val), Workspace (val), Space (val), UserInputService (val), GuiService (val), Rig (val)
    -- upvalues: Skeleton (val), u54 (val), u80 (val), u69 (val), identity (val), u91 (val), u102 (val), u113 (val)
    -- upvalues: new (val), fromEulerAnglesYXZ (val), RunService (val), u139 (val)
    local LocalPlayer = Players.LocalPlayer
    local u2 = "TPS"
    local u3 = 1
    local u4 = 1
    local u5 = 6.5
    local u6 = false
    local u7 = nil
    local u8 = false
    local u9 = 0
    local u10 = 0
    local zero = Vector2.zero
    local zero_2 = Vector2.zero
    local u13 = 0
    local u14 = nil
    local u15 = nil
    local u16 = nil
    local u17 = nil
    local u21 = setmetatable(
        {},
        {__mode = "k"}
    )
    local u22 = false
    local u23 = {}
    local u24 = nil
    local u25 = 1
    local u26 = nil
    local u27 = nil
    local u28 = 0
    local u29 = 0
    local u30 = 0
    local u31 = 0
    local u32 = 0
    local u33 = 0
    local u34 = 1
    local u35 = {x = 0, v = 0}
    local u36 = {x = 0, v = 0}
    local u37 = {x = 0, v = 0}
    local u38 = {x = 0, v = 0}
    local u39 = {x = 0, v = 0}
    local u40 = 0
    local u41 = {x = 0, v = 0}
    local u42 = 0
    local u43 = 0
    local u44 = 0
    local u45 = true
    local u46 = 0
    local u47 = 1
    local u48 = {}

    function u48.muzzle() -- Line: 436; upvalues: u17 (ref)
        return u17:muzzle()
    end

    local u51 = RaycastParams.new()
    u51.FilterType = Enum.RaycastFilterType.Exclude
    u51.RespectCanCollide = true
    u51.IgnoreWater = true
    local u55 = (-1 / 0)

    local function refreshParams(a1, a2) -- Line: 446; upvalues: Workspace (upval), Players (upval), u51 (val)
        local v1 = {a1, a2, Workspace.CurrentCamera}
        local IKGunFx = Workspace:FindFirstChild("IKGunFx")

        if IKGunFx then
            table.insert(v1, IKGunFx)
        end

        for i, j in Players:GetPlayers() do
            if j.Character and j.Character ~= a1 then
                table.insert(v1, j.Character)
            end
        end

        u51.FilterDescendantsInstances = v1
    end

    local function clear(a1, a2, a3)
        -- Line: 461
        -- upvalues: Space (upval), u51 (val)
        -- types: a1: vector, a2: vector, a3: number
        local v1 = a2 - a1
        local Magnitude = v1.Magnitude

        if Magnitude < 0.001 then
            return a2, Magnitude
        end

        local v2 = Space.sphere(a1, a3, v1, u51)

        if not v2 then
            return a2, Magnitude
        end

        local v3 = math.max(v2.Distance - 0.02, 0)

        return a1 + v1.Unit * v3, v3
    end

    local function setMode(a1)
        -- Line: 475
        -- upvalues: u2 (ref), Workspace (upval), u24 (ref), u25 (ref)
        -- types: a1: string
        if a1 ~= u2 then
            u2 = a1
            local CurrentCamera = Workspace.CurrentCamera
            u24 = CurrentCamera and CurrentCamera.CFrame.Position
            u25 = 0
        end
    end

    UserInputService.InputChanged:Connect(function(a1, a2) -- Line: 483; upvalues: zero (ref), zero_2 (ref), u13 (ref)
        local UserInputType = a1.UserInputType

        if UserInputType == Enum.UserInputType.MouseMovement then
            zero = zero + Vector2.new(a1.Delta.X, a1.Delta.Y)
            return
        end

        if a1.KeyCode == Enum.KeyCode.Thumbstick2 then
            zero_2 = Vector2.new(a1.Position.X, a1.Position.Y)
            return
        end

        if UserInputType == Enum.UserInputType.MouseWheel and not a2 then
            u13 = u13 + a1.Position.Z
        end
    end)

    UserInputService.InputBegan:Connect(function(a1, a2)
        -- Line: 493
        -- upvalues: u6 (ref), u2 (ref), Workspace (upval), u24 (ref), u25 (ref), u3 (ref)
        if not a2 and u6 then
            local v1

            if a1.KeyCode ~= Enum.KeyCode.V
                and a1.KeyCode ~= Enum.KeyCode.ButtonR3 then
                if a1.KeyCode == Enum.KeyCode.Q and u2 == "TPS" then
                    u3 = -u3
                end

                return
            end

            if (if u2 ~= "FPS" then "FPS" else "TPS") == u2 then
                return
            end

            u2 = v1
            local CurrentCamera = Workspace.CurrentCamera
            u24 = CurrentCamera and CurrentCamera.CFrame.Position
            u25 = 0
        end
    end)

    local function cursorFree()
        -- Line: 505
        -- upvalues: UserInputService (upval), GuiService (upval), LocalPlayer (val)
        local v1 = UserInputService

        if not v1:IsKeyDown(Enum.KeyCode.LeftAlt)
            and not GuiService.MenuIsOpen
            and not shared.freeCursor then
            local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
            local CharacterSelect = PlayerGui and PlayerGui:FindFirstChild("CharacterSelect")
            v1 = CharacterSelect and CharacterSelect:FindFirstChild("Panel")
            local Visible = false

            if v1 ~= nil then
                Visible = v1:IsA("GuiObject") and v1.Visible and CharacterSelect.Enabled
            end

            return Visible
        end

        return true
    end

    local function heldItem(a1) -- Line: 515; types: a1: userdata?
        local IKHold = a1 and a1:FindFirstChild("IKHold")

        if IKHold
            and IKHold:IsA("ObjectValue")
            and IKHold.Value
            and IKHold.Value.Parent
            and IKHold:GetAttribute("HoldStyle") == "Rifle" then
            return IKHold.Value
        end

        return nil
    end

    local function wanted(a1, a2, a3, a4, a5) -- Line: 524
        if a1 and a2 and a3 and a4 and a5 and not (a2.Health <= 0) and not a2.Sit then
            if a1:GetAttribute("IKBusy") then
                return false
            end

            local AssemblyRootPart = a3.AssemblyRootPart

            if AssemblyRootPart and not AssemblyRootPart:IsDescendantOf(a1) then
                return false
            end

            return a5.CameraSubject == a2
        end

        return false
    end

    local function measure(a1, a2)
        -- Line: 539
        -- upvalues: Rig (upval), Skeleton (upval)
        -- types: a1: userdata, a2: userdata
        local v1 = Rig.get(a1)
        local success, err = pcall(Rig.scale, a1, v1)
        local v2 = success and not (type(err) ~= "number") and err > 0 and err or 1
        local v3 = Skeleton.new(a2, v2)
        local Body = v1.Body and v3:bone(v1.Body.head)
        local Eyes = v1.Eyes
        local v4 = Eyes and v3:bone(Eyes.L)
        local v5 = Eyes and v3:bone(Eyes.R)
        local v6 = (if not v4 then
            if not Body then
                Vector3.new(0, 1.9500000476837158, -0.17000000178813934)
            else
                Body.P + Vector3.new(0, 0.14000000059604645, -0.18000000715255737)
        else
            if not v5 then
                if not Body then
                    Vector3.new(0, 1.9500000476837158, -0.17000000178813934)
                else
                    Body.P + Vector3.new(0, 0.14000000059604645, -0.18000000715255737)
            else
                (v4.P + v5.P) / 2)
            * v2
        local v7 = {k = v2}
        v7.head = Body and Body.inst
        local Y = Body and v6.Y - Body.P.Y * v2 or v6.Y
        v7.up = Y
        v7.fwd = -v6.Z + 0.05 * v2

        return v7
    end

    local function fade(a1) -- Line: 564; upvalues: u14 (ref), u15 (ref), u23 (val); types: a1: boolean
        if not a1 then
            if next(u23) then
                for i in u23 do
                    i.LocalTransparencyModifier = 0
                end

                table.clear(u23)
            end

            return
        end

        local v1 = {
            u14 and u14:GetDescendants() or {},
            u15 and u15:GetDescendants() or {},
            {u15},
        }
        local v2 = nil
        local v3 = nil

        for j, k in v1, v2, v3 do
            for n, m in k do
                if m and m:IsA("BasePart") then
                    m.LocalTransparencyModifier = 1
                    u23[m] = true
                end
            end
        end
    end

    local function dropViewmodel() -- Line: 582; upvalues: u17 (ref), u54 (upval)
        if u17 then
            u17:destroy()

            u17 = nil
        end

        if u54 then
            u54.view = nil
        end
    end

    local function release(a1)
        -- Line: 594
        -- upvalues: u6 (ref), u22 (ref), u23 (val), u17 (ref), u54 (upval), u14 (ref), Workspace (upval), u7 (ref)
        -- upvalues: UserInputService (upval), u8 (ref)
        -- types: a1: boolean
        u6 = false
        u22 = false

        if next(u23) then
            for i in u23 do
                i.LocalTransparencyModifier = 0
            end

            table.clear(u23)
        end

        if u17 then
            u17:destroy()

            u17 = nil
        end

        if u54 then
            u54.view = nil
        end

        if u14 then
            u14:SetAttribute("IKCam", nil)
        end

        local CurrentCamera = Workspace.CurrentCamera

        if a1 and CurrentCamera then
            if CurrentCamera.CameraType == Enum.CameraType.Scriptable then
                CurrentCamera.CameraType = Enum.CameraType.Custom
            end

            if u7 then
                CurrentCamera.FieldOfView = u7
            end
        end

        u7 = nil
        UserInputService.MouseBehavior = Enum.MouseBehavior.Default

        if u8 then
            UserInputService.MouseIconEnabled = true
            u8 = false
        end
    end

    local function gunPose(a1, a2, a3, a4, a5, a6, a7)
        -- Line: 621
        -- upvalues: u17 (ref), u80 (upval), u69 (upval), u30 (ref), identity (upval), u91 (upval), u31 (ref)
        -- upvalues: u102 (upval), u32 (ref), u113 (upval), u33 (ref), u37 (val), u38 (val), u43 (ref), u42 (ref)
        -- upvalues: u44 (ref), u39 (val), u34 (ref), u41 (val), new (upval), fromEulerAnglesYXZ (upval), u40 (ref)
        -- upvalues: u54 (upval), u47 (ref)
        -- types: a1: number, a2: userdata, a3: number, a4: userdata, a5: number, a6: number, a7: boolean
        local rel = u17.rel
        local Position = rel.Grip.Position
        local v1 = not (a2:GetAttribute("Weapon") ~= "Launcher") and u80 or u69
        local v2 = (CFrame.new(v1.Position * a3)) * v1.Rotation
            * CFrame.new(-rel.Stock.Position)
        v1 = (CFrame.new(0, 0, a3 * -0.65)) * CFrame.new(-rel.Aim.Position)

        local function about(a1, a2) -- Line: 627; upvalues: Position (val); types: a1: Vector2, a2: Vector2
            return a1 * CFrame.new(Position) * a2 * CFrame.new(-Position)
        end

        local v3 = v2:Lerp(v1, u30)
        local v4 = identity:Lerp(u91, u31 * (1 - u30))
        v3 = v3 * CFrame.new(Position) * v4 * (CFrame.new(-Position))
        v4 = identity:Lerp(u102, u32)
        v3 = v3 * CFrame.new(Position) * v4 * (CFrame.new(-Position))
        v4 = identity:Lerp(u113, u33)
        v3 = v3 * CFrame.new(Position) * v4 * CFrame.new(-Position)
        local v5 = 1 - u30 * 0.75
        v4 = u37
        local v6 = math.clamp(-a4.X * 0.035, -0.12217304763960307, 0.12217304763960307)
        v4.v = (v4.v + 986.9604401089358 * (v6 - v4.x) * a1)
            / (1 + 43.982297150257104 * a1 + 986.9604401089358 * a1 * a1)
        v4.x = v4.x + v4.v * a1

        if v4.x ~= v4.x or v4.v ~= v4.v then
            v4.x = v6
            v4.v = 0
        end

        v2 = v4.x * v5
        v4 = u38
        v6 = math.clamp(-a4.Y * 0.035, -0.12217304763960307, 0.12217304763960307)
        v4.v = (v4.v + 986.9604401089358 * (v6 - v4.x) * a1)
            / (1 + 43.982297150257104 * a1 + 986.9604401089358 * a1 * a1)
        v4.x = v4.x + v4.v * a1

        if v4.x ~= v4.x or v4.v ~= v4.v then
            v4.x = v6
            v4.v = 0
        end

        v1 = v4.x * v5
        local v7 = math.clamp((a5 - 3) / 21, 0, 1) * 1.4 + 1.7
        v6 = u43
        local v8 = a7 and a5 > 0.4 and (math.clamp(a5 / 3, 0, 1)) * (u31 * 1.4 + 1) or 0
        u43 = v6 + (v8 - v6) * (1 - math.exp(a1 * -7))
        u42 = (u42 + 3.141592653589793 * v7 * a1) % 6.283185307179586
        v7 = a3 * 0.014 * u43 * v5
        v4 = math.sin(u42) * v7
        v6 = (0.5 - math.abs((math.sin(u42)))) * v7 * 1.5
        v7 = os.clock()
        v8 = (1 - u30 * 0.5) * (1 - math.min(u43, 1) * 0.6)
        local v9 = u44
        u44 = v9 + ((math.clamp(a6 / 8, -1, 1)) - v9) * (1 - math.exp(a1 * -6))
        local v10 = u39
        v10.v = (v10.v + 3197.751825952952 * (0 - v10.x) * a1)
            / (1 + 62.20353454107791 * a1 + 3197.751825952952 * a1 * a1)
        v10.x = v10.x + v10.v * a1

        if v10.x ~= v10.x or v10.v ~= v10.v then
            v10.x = 0
            v10.v = 0
        end

        local x = v10.x
        u39.x = math.clamp(u39.x, -1, 2.5)
        local x_3 = u39.x
        v9 = 1 - u30 * 0.4
        u34 = math.min(u34 + a1 / 0.4, 1)
        local v11 = 1 - u34
        v11 = v11 * v11 * v11
        local v12 = v4 - v2 * 0.25 * a3
        local v13 = v6 + v1 * 0.25 * a3 + u41.x
            + math.sin(v7 * 1.4) * 0.004 * a3 * v8
            - a3 * 0.3 * v11
        local v14 = a3 * 0.045 * x_3 * v9 + a3 * 0.1 * v11
        local v15 = new(v12, v13, v14)
        v12 = fromEulerAnglesYXZ(v1 + math.sin(v7 * 1.1 + 0.6) * 0.25 * 0.017453292519943295 * v8 + 0.038397243543875255 * x_3 * v9 - 0.8726646259971648 * v11, v2 + 0.10471975511965978 * v11, math.sin(u42) * 0.019198621771937627 * u43 * v5 - u44 * 0.06981317007977318 * v5 + 0.024434609527920613 * u40 * x_3 * v9 + 0.3141592653589793 * v11)
        v11 = v3 * Position
        v9 = (CFrame.new(v15)) * CFrame.new(v11) * v12 * CFrame.new(-v11)
            * v3
        v15 = u54 and u54.reloading(a2)
        v13 = u33
        v14 = v15 and math.clamp(math.min(v15, 1 - v15) * 6, 0, 1) or 0
        u33 = v13 + (v14 - v13) * (1 - math.exp(a1 * -12))
        v12 = nil
        v13 = nil

        if v15 then
            local v16
            v11 = v9 * rel.Support.Position
            local MagBottom = rel.MagBottom or rel.Support.Position
            v10 = v9 * MagBottom
            v8 = v10 + Vector3.new(-0.11999999731779099, -0.6000000238418579, 0.18000000715255737) * a3

            if v15 < 0.15 then
                v16 = math.clamp(v15 / 0.15, 0, 1)
                v14 = v11:Lerp(v10, v16 * v16 * (3 - v16 * 2))
            elseif v15 < 0.4 then
                v16 = math.clamp((v15 - 0.15) / 0.25, 0, 1)
                v14 = v10:Lerp(v8, v16 * v16 * (3 - v16 * 2))
            elseif v15 < 0.62 then
                v16 = math.clamp((v15 - 0.4) / 0.22, 0, 1)
                v14 = v8:Lerp(v10, v16 * v16 * (3 - v16 * 2))
            elseif not (v15 < 0.8) then
                v16 = math.clamp((v15 - 0.8) / 0.2, 0, 1)
                v14 = v10:Lerp(v11, v16 * v16 * (3 - v16 * 2))
            else
                v16 = a3 * 0.05 * math.sin((v15 - 0.62) / 0.18 * 3.141592653589793)
                v14 = v10 + v9:VectorToWorldSpace((new(0, v16, 0)))
            end

            v12 = v14

            if rel.Mag and v15 > 0.17 and v15 < 0.6 then
                v13 = CFrame.new(v14 - v10) * v9 * rel.Mag
            end
        end

        u47 = (v9 * rel.Muzzle.Position).Magnitude

        return v9, v12, v13
    end

    RunService:BindToRenderStep(
        "IKShooter",
        Enum.RenderPriority.Camera.Value - 11,
        function(a1)
            -- Line: 701
            -- upvalues: LocalPlayer (val), Workspace (upval), wanted (val), u6 (ref), release (val), zero (ref)
            -- upvalues: u13 (ref), u14 (ref), u15 (ref), u16 (ref), u23 (val), u17 (ref), u54 (upval), u28 (ref)
            -- upvalues: u34 (ref), measure (val), refreshParams (val), u55 (ref), u7 (ref), u9 (ref), u10 (ref)
            -- upvalues: u24 (ref), u25 (ref), u26 (ref), u27 (ref), UserInputService (upval), u2 (ref)
            -- upvalues: cursorFree (val), zero_2 (ref), u30 (ref), u35 (val), u36 (val), u39 (val), u40 (ref), u5 (ref)
            -- upvalues: new (upval), u29 (ref), u31 (ref), u45 (ref), u41 (val), u46 (ref), fromEulerAnglesYXZ (upval)
            -- upvalues: u44 (ref), u4 (ref), u3 (ref), Space (upval), u51 (val), u22 (ref), u21 (val), u139 (upval)
            -- upvalues: u47 (ref), u32 (ref), gunPose (val), u48 (val)
            local k, v1, v2, v3, v4, v5
            local v6 = math.min(a1, 0.1)
            local Character = LocalPlayer.Character
            local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
            local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
            local IKHold = Character and Character:FindFirstChild("IKHold")
            local Value = if not IKHold then
                nil
            else
                if not IKHold:IsA("ObjectValue") then
                    nil
                else
                    if not IKHold.Value then
                        nil
                    else
                        if not IKHold.Value.Parent then
                            nil
                        else
                            if IKHold:GetAttribute("HoldStyle") ~= "Rifle" then nil else IKHold.Value
            local CurrentCamera = Workspace.CurrentCamera

            if not wanted(Character, Humanoid, HumanoidRootPart, Value, CurrentCamera) then
                if u6 then
                    v4 = false

                    if CurrentCamera ~= nil then
                        v4 = false

                        if Humanoid ~= nil then
                            v4 = CurrentCamera.CameraSubject == Humanoid
                        end
                    end

                    release(v4)
                end

                zero = Vector2.zero
                u13 = 0

                return
            end

            local v7 = os.clock()

            if Character ~= u14 then
                k = u16 and u16.k

                if Character ~= u14 then
                    if u14 and u14 ~= Character then
                        u14:SetAttribute("IKCam", nil)
                    end

                    if next(u23) then
                        for i in u23 do
                            i.LocalTransparencyModifier = 0
                        end

                        table.clear(u23)
                    end

                    if u17 then
                        u17:destroy()

                        u17 = nil
                    end

                    if u54 then
                        u54.view = nil
                    end

                    u14 = Character
                    u15 = Value
                    v5 = u54 and u54.kicks[Value]
                    u28 = v5 and v5.n or 0
                    u34 = 0
                elseif Value ~= u15 then
                    if u14 and u14 ~= Character then
                        u14:SetAttribute("IKCam", nil)
                    end

                    if next(u23) then
                        for j in u23 do
                            j.LocalTransparencyModifier = 0
                        end

                        table.clear(u23)
                    end

                    if u17 then
                        u17:destroy()

                        u17 = nil
                    end

                    if u54 then
                        u54.view = nil
                    end

                    u14 = Character
                    u15 = Value
                    v5 = u54 and u54.kicks[Value]
                    u28 = v5 and v5.n or 0
                    u34 = 0
                end

                u16 = measure(Character, HumanoidRootPart)
                u16.at = v7

                if k then
                    v5 = math.abs(u16.k - k)

                    if 0.01 * k < v5 then
                        if u17 then
                            u17:destroy()

                            u17 = nil
                        end

                        if u54 then
                            u54.view = nil
                        end
                    end
                end

                refreshParams(Character, Value)

                u55 = v7
            elseif Value ~= u15 then
                k = u16 and u16.k

                if Character ~= u14 then
                    if u14 and u14 ~= Character then
                        u14:SetAttribute("IKCam", nil)
                    end

                    if next(u23) then
                        for k2 in u23 do
                            k2.LocalTransparencyModifier = 0
                        end

                        table.clear(u23)
                    end

                    if u17 then
                        u17:destroy()

                        u17 = nil
                    end

                    if u54 then
                        u54.view = nil
                    end

                    u14 = Character
                    u15 = Value
                    v5 = u54 and u54.kicks[Value]
                    u28 = v5 and v5.n or 0
                    u34 = 0
                elseif Value ~= u15 then
                    if u14 and u14 ~= Character then
                        u14:SetAttribute("IKCam", nil)
                    end

                    if next(u23) then
                        for n2 in u23 do
                            n2.LocalTransparencyModifier = 0
                        end

                        table.clear(u23)
                    end

                    if u17 then
                        u17:destroy()

                        u17 = nil
                    end

                    if u54 then
                        u54.view = nil
                    end

                    u14 = Character
                    u15 = Value
                    v5 = u54 and u54.kicks[Value]
                    u28 = v5 and v5.n or 0
                    u34 = 0
                end

                u16 = measure(Character, HumanoidRootPart)
                u16.at = v7

                if k then
                    v5 = math.abs(u16.k - k)

                    if 0.01 * k < v5 then
                        if u17 then
                            u17:destroy()

                            u17 = nil
                        end

                        if u54 then
                            u54.view = nil
                        end
                    end
                end

                refreshParams(Character, Value)

                u55 = v7
            elseif 2 < v7 - (u16 and u16.at or 0) then
                k = u16 and u16.k

                if Character ~= u14 then
                    if u14 and u14 ~= Character then
                        u14:SetAttribute("IKCam", nil)
                    end

                    if next(u23) then
                        for m in u23 do
                            m.LocalTransparencyModifier = 0
                        end

                        table.clear(u23)
                    end

                    if u17 then
                        u17:destroy()

                        u17 = nil
                    end

                    if u54 then
                        u54.view = nil
                    end

                    u14 = Character
                    u15 = Value
                    v5 = u54 and u54.kicks[Value]
                    u28 = v5 and v5.n or 0
                    u34 = 0
                elseif Value ~= u15 then
                    if u14 and u14 ~= Character then
                        u14:SetAttribute("IKCam", nil)
                    end

                    if next(u23) then
                        for i5 in u23 do
                            i5.LocalTransparencyModifier = 0
                        end

                        table.clear(u23)
                    end

                    if u17 then
                        u17:destroy()

                        u17 = nil
                    end

                    if u54 then
                        u54.view = nil
                    end

                    u14 = Character
                    u15 = Value
                    v5 = u54 and u54.kicks[Value]
                    u28 = v5 and v5.n or 0
                    u34 = 0
                end

                u16 = measure(Character, HumanoidRootPart)
                u16.at = v7

                if k then
                    v5 = math.abs(u16.k - k)

                    if 0.01 * k < v5 then
                        if u17 then
                            u17:destroy()

                            u17 = nil
                        end

                        if u54 then
                            u54.view = nil
                        end
                    end
                end

                refreshParams(Character, Value)

                u55 = v7
            end

            if 1 < v7 - u55 then
                u55 = v7
                refreshParams(Character, Value)
            end

            local k_3 = u16.k

            if not u6 then
                u6 = true
                u7 = CurrentCamera.FieldOfView
                local LookVector = CurrentCamera.CFrame.LookVector
                u9 = math.atan2(-LookVector.X, -LookVector.Z)
                u10 = math.clamp(math.asin((math.clamp(LookVector.Y, -1, 1))), -1.3962634015954636, 1.3962634015954636)
                u24 = CurrentCamera.CFrame.Position
                u25 = 0
                u26 = nil
                u27 = nil
                u34 = 0
                UserInputService.MouseDeltaSensitivity = 1 * (shared.ThirdPersonSens or 1)
            end

            if CurrentCamera.CameraType ~= Enum.CameraType.Scriptable then
                CurrentCamera.CameraType = Enum.CameraType.Scriptable
            end

            v5 = (math.tan((math.rad(CurrentCamera.FieldOfView)) / 2))
                / math.tan((math.rad(if u2 ~= "FPS" then 64 else 105)) / 2)
            local v8 = u9
            local v9 = u10

            if not cursorFree() then
                v4 = v5 * 0.008726646259971648
                u9 = u9 - zero.X * v4
                u10 = u10 - zero.Y * v4
            end

            zero = Vector2.zero
            local Attribute = Character:GetAttribute("IKTestTurn")

            if typeof(Attribute) == "Vector2" then
                Character:SetAttribute("IKTestTurn", nil)

                u9 = u9 + Attribute.X * 0.017453292519943295
                u10 = u10 + Attribute.Y * 0.017453292519943295
            end

            if 0.15 < zero_2.Magnitude then
                local v10 = (zero_2.Magnitude - 0.15) / 0.85
                v1 = zero_2.Unit * v10 * v10 * 4.2 * v5 * v6
                u9 = u9 - v1.X
                u10 = u10 + v1.Y
            end

            v5 = u54 and u54.kicks[Value]

            if v5 and v5.n ~= u28 then
                v1 = math.clamp(v5.n - u28, 0, 3)
                u28 = v5.n
                local v11 = u30 * -0.44999999999999996 + 1
                v2 = v11 * (if u2 ~= "FPS" then 0.6 else 1)

                for i6 = 1, v1 do
                    u35.x = u35.x + 0.014835298641951801 * v2
                    u36.x = u36.x
                        + (math.random() * 2 - 1) * 0.3 * 0.017453292519943295 * v2
                    u10 = u10 + 0.004886921905584123 * v2
                    u39.v = u39.v + (1 - u30 * 0.4) * 60
                    u40 = math.random() * 2 - 1
                end
            end

            u10 = math.clamp(u10, -1.3962634015954636, 1.3962634015954636)
            v5 = Vector2.new((u9 - v8) / v6, (u10 - v9) / v6)
            v1 = u35
            v1.v = (v1.v + 799.437956488238 * (0 - v1.x) * v6)
                / (1 + 45.23893421169302 * v6 + 799.437956488238 * v6 * v6)
            v1.x = v1.x + v1.v * v6

            if v1.x ~= v1.x or v1.v ~= v1.v then
                v1.x = 0
                v1.v = 0
            end

            local x = v1.x
            v1 = u36
            v1.v = (v1.v + 799.437956488238 * (0 - v1.x) * v6)
                / (1 + 45.23893421169302 * v6 + 799.437956488238 * v6 * v6)
            v1.x = v1.x + v1.v * v6

            if v1.x ~= v1.x or v1.v ~= v1.v then
                v1.x = 0
                v1.v = 0
            end

            local x_2 = v1.x

            if u13 ~= 0 then
                if u2 == "TPS" then
                    v9 = u5 - u13 * 1.1

                    if v9 < 3.1500000000000004 and u2 ~= "FPS" then
                        u2 = "FPS"
                        local CurrentCamera_2 = Workspace.CurrentCamera
                        u24 = CurrentCamera_2 and CurrentCamera_2.CFrame.Position
                        u25 = 0
                    end

                    u5 = math.clamp(v9, 3.2, 12)
                elseif u13 < 0 then
                    if u2 ~= "TPS" then
                        u2 = "TPS"
                        local CurrentCamera_3 = Workspace.CurrentCamera
                        u24 = CurrentCamera_3 and CurrentCamera_3.CFrame.Position
                        u25 = 0
                    end

                    u5 = 4.2
                end

                u13 = 0
            end

            v1 = HumanoidRootPart.AssemblyLinearVelocity / k_3
            local X = v1.X
            local Z_2 = v1.Z
            v2 = new(X, 0, Z_2)
            local Magnitude = v2.Magnitude
            local v12 = Humanoid.FloorMaterial ~= Enum.Material.Air
            local v13 = -math.sin(u9)
            local v14 = -(math.cos(u9))
            local v15 = new(v13, 0, v14)
            v13 = math.cos(u9)
            v14 = -(math.sin(u9))
            local v16 = new(v13, 0, v14)
            v13 = Character:GetAttribute("IKAiming") == true
            local v17 = not (Character:GetAttribute("IKADS") ~= true) and v6 or -v6
            u29 = math.clamp(u29 + v17 / 0.2, 0, 1)
            v14 = math.clamp(u29, 0, 1)
            u30 = v14 * v14 * (3 - v14 * 2)
            v14 = u31
            u31 = v14
                + ((if not v12 then 0 else if not (Magnitude > 9) then 0 else if v13 then 0 else 1) - v14)
                    * (1 - math.exp(v6 * -9))

            if not v12 then
                if not v12 and u45 and 2 < v1.Y then
                    u41.v = u41.v + 0.5 * k_3
                end
            elseif not u45 then
                u41.v = u41.v - math.clamp(-u46 / 25, 0, 1.5) * 1.6 * k_3
            elseif not v12 and u45 and 2 < v1.Y then
                u41.v = u41.v + 0.5 * k_3
            end

            local Y_2 = v1.Y
            u45 = v12
            u46 = Y_2
            local v18 = u41
            v18.v = (v18.v + 404.2589962686201 * (0 - v18.x) * v6)
                / (1 + 20.106192982974676 * v6 + 404.2589962686201 * v6 * v6)
            v18.x = v18.x + v18.v * v6

            if v18.x ~= v18.x or v18.v ~= v18.v then
                v18.x = 0
                v18.v = 0
            end

            local x_3 = v18.x
            v13 = u16.head
                and u16.head.TransformedWorldCFrame.Position.Y + u16.up
                or HumanoidRootPart.Position.Y + u16.up

            if not u26 then
                v18 = v13
            else
                v14 = u26
                v18 = v14 + (v13 - v14) * (1 - math.exp(v6 * -22)) or v13
            end

            local X_2 = HumanoidRootPart.Position.X
            v14 = v18
            local Z_3 = HumanoidRootPart.Position.Z
            v13 = new(X_2, v14, Z_3)
            v1 = v13 + v15 * u16.fwd
            v18 = fromEulerAnglesYXZ
            v14 = u10 + u35.x
            local v19 = u9 + u36.x
            local v20 = not (u2 ~= "FPS") and -u44 * 0.6 * 0.017453292519943295 or 0
            local v21 = v18(v14, v19, v20)

            if u2 ~= "FPS" then
                v19 = u4
                u4 = v19 + (u3 - v19) * (1 - math.exp(v6 * -9))
                v20 = v13 + v16 * ((u30 * -0.5499999999999998 + 1.9) * u4 * k_3)
                local v22 = 0.35 * k_3
                v19 = v20 + new(0, v22, 0)
                v20 = 0.3 * k_3
                v17 = v19 - v13

                if not (v17.Magnitude < 0.001) then
                    v22 = Space.sphere(v13, v20, v17, u51)
                    v14 = if not v22 then
                        v19
                    else
                        v13 + v17.Unit * (math.max(v22.Distance - 0.02, 0))
                else
                    v14 = v19
                end

                v20 = u5
                v17 = u30
                v17 = v14 - v21.LookVector * ((v20 + (3.4 - v20) * v17) * k_3)
                v3 = 0.3 * k_3
                v22 = v17 - v14
                local Magnitude_2 = v22.Magnitude

                if not (Magnitude_2 < 0.001) then
                    local v23 = Space.sphere(v14, v3, v22, u51)

                    if not v23 then
                        v20 = Magnitude_2
                    else
                        local v24 = math.max(v23.Distance - 0.02, 0)
                        v19 = v14 + v22.Unit * v24
                        v20 = v24
                    end
                else
                    v20 = Magnitude_2
                end

                if not u27 or not (u27 < v20) then
                    v17 = v20
                else
                    v3 = u27
                    v17 = v3 + (v20 - v3) * (1 - math.exp(v6 * -5)) or v20
                end

                v18 = v14 - v21.LookVector * v17
            else
                v20 = u41.x * 0.6
                v18 = v1 + new(0, v20, 0)
            end

            if u25 < 1 and u24 then
                u25 = math.min(u25 + v6 / 0.28, 1)
                v14 = u24
                v3 = math.clamp(u25, 0, 1)
                v18 = v14:Lerp(v18, v3 * v3 * (3 - v3 * 2))
            end

            v13 = CFrame.new(v18) * v21
            CurrentCamera.CFrame = v13
            CurrentCamera.Focus = CFrame.new(v1)
            v14 = not (u2 ~= "FPS") and u30 * -35 + 105 or u30 * -16 + 64
            v14 = v14 + u31 * 4 * (1 - u30)
            local FieldOfView_2 = CurrentCamera.FieldOfView
            CurrentCamera.FieldOfView = FieldOfView_2
                + (v14 - FieldOfView_2) * (1 - math.exp(v6 * -14))
            v14 = (v18 - v1).Magnitude < 0.6 * k_3

            if v14 ~= u22 then
                u22 = v14
                u34 = 0
            end

            v1 = if not v14 then "TPS" else "FPS"

            if Character:GetAttribute("IKCam") ~= v1 then
                Character:SetAttribute("IKCam", v1)
            end

            if v14 and not u17 and not u21[Value] then
                local success, err = pcall(u139.new, Character, Value, k_3)

                if not success then
                    u21[Value] = true
                    warn("[CharacterIK] first person: no viewmodel - " .. tostring(err))
                else
                    u17 = err
                end
            end

            if u17 then
                if not v14 then
                    u17:show(nil)

                    if u54 then
                        u54.view = nil
                    end
                else
                    v1 = Space.cast(v18, v21.LookVector * (u47 * 0.35 + 0.35 * k_3), u51)
                    local v25 = v1
                        and math.clamp((u47 * 0.35 + 0.15 * k_3 - v1.Distance) / (0.3 * k_3), 0, 1)
                        or 0
                    v20 = u32
                    u32 = v20 + (v25 - v20) * (1 - math.exp(v6 * -10))
                    v19, v20, v17 = gunPose(v6, Value, k_3, v5, Magnitude, v2:Dot(v16), v12)
                    v1 = Value:GetAttribute("Ammo")
                    v3 = u17
                    local v26 = true

                    if typeof(v1) == "number" then
                        v26 = v1 > 0
                    end

                    v3:place(v13, v19, v20, v17, v26)
                    u17:show(CurrentCamera)

                    if u54 then
                        u48.item = Value
                        u54.view = u48
                    end
                end
            end
        end
    )

    RunService:BindToRenderStep(
        "IKShooterLate",
        Enum.RenderPriority.Camera.Value + 1,
        function()
            -- Line: 908
            -- upvalues: u6 (ref), cursorFree (val), UserInputService (upval), u8 (ref), fade (val), u22 (ref)
            if not u6 then
                return
            end

            if not cursorFree() then
                UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter

                if UserInputService.MouseIconEnabled then
                    UserInputService.MouseIconEnabled = false
                    u8 = true
                end
            else
                UserInputService.MouseBehavior = Enum.MouseBehavior.Default

                if u8 then
                    UserInputService.MouseIconEnabled = true
                    u8 = false
                end
            end

            fade(u22)
        end
    )
end

return v1