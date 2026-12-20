-- Script path: game:GetService("ReplicatedStorage").CharacterIK.Hold
-- Decompile time: 106.79 ms

local Net = require(script.Parent.Net)
local Gun = script.Parent:FindFirstChild("Gun")
local u14 = Gun

if u14 then
    u14 = require(Gun)
end

local u15 = {}
u15.__index = u15
local new = Vector3.new
local identity = CFrame.identity
local u18 = {-32, 14, -6}
local u22 = {38, 42, -24}
local u26 = {22, 6, 0}
local u30 = {34, 10, 0}
local u34 = {-14, 6, 24}

local function ease(a1) -- Line: 94
    local v1 = math.clamp(a1, 0, 1)
    return v1 * v1 * v1 * (v1 * (v1 * 6 - 15) + 10)
end

local function damp(a1, a2, a3, a4) -- Line: 99
    return a1 + (a2 - a1) * (1 - math.exp(-a3 * a4))
end

local function find(a1, a2) -- Line: 103; types: a1: userdata, a2: string
    for i, j in a1:GetDescendants() do
        if j.Name == a2 and j:IsA("Attachment") then
            return j
        end
    end

    return nil
end

local function pivotOf(a1) -- Line: 113; types: a1: userdata
    return a1:IsA("Model") and a1:GetPivot() or a1.CFrame
end

local function moveTo(a1, a2) -- Line: 117; types: a1: userdata, a2: userdata
    if a1:IsA("Model") then
        a1:PivotTo(a2)
        return
    end

    a1.CFrame = a2
end

function u15.new(a1, a2, a3)
    -- Line: 125
    -- upvalues: u15 (val), find (val), new (val)
    -- types: a2: userdata, a3: userdata
    local rel_2, v1, v2
    local v3 = setmetatable(
        {},
        u15
    )
    v3.item = a2
    v3.hold = a3
    v3.style = a3:GetAttribute("HoldStyle") or "Toolbox"
    v3.hand = if a3:GetAttribute("Hand") ~= "L" then "R" else "L"
    v3.mass = a3:GetAttribute("Mass") or 1
    v3.phase = "reach"
    v3.t = 0
    v3.w = 0
    local space = a1.space
    v3.start = space:cf(a2:IsA("Model") and a2:GetPivot() or a2.CFrame)
    local start = v3.start
    v3.rel = {}

    for i, j in {"Grip", "Support", "Stock", "Muzzle", "Handle"} do
        v1 = find(a2, j)

        if v1 then
            rel_2 = v3.rel
            v2 = space:cf(v1.WorldCFrame)
            rel_2[j] = (start:ToObjectSpace(v2))
        end
    end

    local Magazine = a2:FindFirstChild("Magazine", true)

    if Magazine and Magazine:IsA("BasePart") then
        v3.magPart = Magazine
        v3.rel.MagBottom = CFrame.new(start:PointToObjectSpace((space:p(Magazine.CFrame * (new(0, -Magazine.Size.Y / 2, 0))))))
    end

    if v3.style ~= "Rifle" then
        v3.grips = {[v3.hand] = "Handle"}
    else
        v3.hand = "R"
        v3.grips = {R = "Grip", L = "Support"}
    end

    if not a2:IsA("Model") then
        v3.size = space:p(a2.Size)
    else
        local BoundingBox_2
        _, BoundingBox_2 = a2:GetBoundingBox()
        v3.size = space:p(BoundingBox_2)
    end

    a1.stance.wantChest = true

    return v3
end

function u15.release(a1, a2) -- Line: 170
    a2.stance.wantChest = nil

    if a1.magPart then
        a1.magPart.LocalTransparencyModifier = 0
    end

    if a2.isLocal then
        a2.model:SetAttribute("IKWalkTo", nil)
        a2.model:SetAttribute("IKFace", nil)
        a2.model:SetAttribute("IKBusy", nil)
        a2.model:SetAttribute("IKPutDown", nil)
        a2.model:SetAttribute("IKAiming", nil)
    end
end

function u15:handleInv() -- Line: 185
    local Handle = self.rel.Handle
    return Handle and Handle:Inverse() or CFrame.new(0, -0.5, 0)
end

function u15:holdPose(a2, a3, a4)
    -- Line: 191
    -- upvalues: identity (val), new (val), u14 (val), u26 (val), u30 (val), u18 (val), u22 (val), u34 (val)
    -- types: self: table, a3: userdata, a4: number
    local P, v1, v2, v3
    local chestXf = a2.stance.chestXf

    if not chestXf then
        chestXf = identity
    end

    local arms = a2.stance.arms

    if self.style ~= "Rifle" then
        local v4 = arms and arms[self.hand]
        local v5 = if self.hand ~= "L" then 1 else -1
        local P_2 = v4 and v4.thigh.P or new(v5 * 0.5, 1.3, 0)
        v2 = v4 and v4.l1 + v4.l2 or 1.7
        v4 = (a2.locoW or 0) * (math.clamp((a2.speed or 0) / 3, 0, 1.3))
        v3 = v5 * 0.2 * v4 * math.cos(6.283185307179586 * (a2.phase or 0))

        return (CFrame.new(chestXf * P_2 + new(v5 * 0.2, -v2 * 0.96, 0.04 - v3)))
            * self:handleInv()
    end

    if not arms or not arms.R then
        P = Vector3.new(0.5, 1.2999999523162842, 0)
    else
        P = arms.R.thigh.P

        if not P then
            P = Vector3.new(0.5, 1.2999999523162842, 0)
        end
    end

    local v6 = math.clamp((a2.runW or 0) * math.min((a2.speed or 0) / 10, 1), 0, 1)

    if not a2.isLocal then
        v2 = a2.model:GetAttribute("IKAiming") == true
        local Attribute_2 = a2.model:GetAttribute("IKAimDir")
        v3 = not (typeof(Attribute_2) ~= "Vector3") and a3:VectorToObjectSpace(Attribute_2)
            or Vector3.new(0, 0, -1)
    else
        v2 = a2.model:GetAttribute("IKAiming") == true
        local CurrentCamera = workspace.CurrentCamera
        local Attribute = a2.model:GetAttribute("IKTestAimDir")
        local LookVector = not (typeof(Attribute) ~= "Vector3") and Attribute
            or CurrentCamera and CurrentCamera.CFrame.LookVector
        v3 = LookVector and a3:VectorToObjectSpace(LookVector) or Vector3.new(0, 0, -1)
    end

    local v7 = self.aimW or 0
    self.aimW = v7 + ((if not v2 then 0 else 1) - v7) * (1 - math.exp(-9 * a4))
    local aimW = self.aimW
    local v8 = chestXf:VectorToObjectSpace(v3)
    v7 = math.atan2(v8.X, -v8.Z)
    local v9 = math.atan2(v8.Y, (math.sqrt(v8.X * v8.X + v8.Z * v8.Z)))
    v8 = math.clamp(v7, -0.6981317007977318, 1.0471975511965976)
    local v10 = math.clamp(v9, -1.0471975511965976, (if self.item:GetAttribute("Weapon") ~= "Launcher" then 70 else 40) * 0.017453292519943295)
    self.aimUp = math.atan2(v3.Y, (math.sqrt(v3.X * v3.X + v3.Z * v3.Z)))

    if v8 ~= v7 or v10 ~= v9 then
        v3 = chestXf:VectorToWorldSpace((new((math.sin(v8)) * math.cos(v10), math.sin(v10), -math.cos(v8) * (math.cos(v10)))))
    end

    if u14 then
        local offAim = u14.offAim
        local item = self.item
        local v11 = true

        if not (0.10471975511965978 < (math.abs(v7 - v8)) + math.abs(v9 - v10)) then
            v11 = nil
        end

        offAim[item] = v11
    end

    local Attribute_3 = a2.model:GetAttribute("IKChestFront")
    v7 = type(Attribute_3) == "number" and math.clamp(Attribute_3 - 0.26, -0.1, 0.3) or 0

    if self.item:GetAttribute("Weapon") ~= "Launcher" then
        P = P + new(0, 0, -v7)
    end

    local function pose(a1, a2) -- Line: 233; upvalues: chestXf (val), P (ref)
        return (CFrame.new(chestXf * (P + a1))) * chestXf.Rotation
            * CFrame.fromEulerAnglesYXZ(a2[1] * 0.017453292519943295, a2[2] * 0.017453292519943295, a2[3] * 0.017453292519943295)
    end

    v9 = if self.item:GetAttribute("Weapon") ~= "Launcher" then
        ((CFrame.new(chestXf * (P + Vector3.new(-0.11999999731779099, -0.14000000059604645, -0.20000000298023224)))) * chestXf.Rotation * CFrame.fromEulerAnglesYXZ(u18[1] * 0.017453292519943295, u18[2] * 0.017453292519943295, u18[3] * 0.017453292519943295)):Lerp((CFrame.new(chestXf * (P + Vector3.new(0.07999999821186066, -0.6200000047683716, -0.18000000715255737)))) * chestXf.Rotation * CFrame.fromEulerAnglesYXZ(u22[1] * 0.017453292519943295, u22[2] * 0.017453292519943295, u22[3] * 0.017453292519943295), v6 * (1 - aimW))
    else
        ((CFrame.new(chestXf * (P + Vector3.new(-0.20000000298023224, 0.019999999552965164, -0.14000000059604645)))) * chestXf.Rotation * CFrame.fromEulerAnglesYXZ(u26[1] * 0.017453292519943295, u26[2] * 0.017453292519943295, u26[3] * 0.017453292519943295)):Lerp((CFrame.new(chestXf * (P + Vector3.new(-0.20000000298023224, 0.019999999552965164, -0.14000000059604645)))) * chestXf.Rotation * CFrame.fromEulerAnglesYXZ(u30[1] * 0.017453292519943295, u30[2] * 0.017453292519943295, u30[3] * 0.017453292519943295), v6 * (1 - aimW))

    if self.item:GetAttribute("Weapon") ~= "Launcher" then
        v1 = CFrame.lookAt(chestXf * (P + Vector3.new(-0.20000000298023224, 0.019999999552965164, -0.14000000059604645)), chestXf * (P + Vector3.new(-0.20000000298023224, 0.019999999552965164, -0.14000000059604645)) + v3)
    else
        v7 = CFrame.lookAt(Vector3.new(0, 0, 0), v3.Unit)
        local Stock = self.rel.Stock
        local Muzzle = self.rel.Muzzle
        v8 = Stock and Muzzle and Muzzle.Position - Stock.Position
            or Vector3.new(0, 0, 0)
        v8 = new(v8.X, v8.Y, 0)
        v1 = CFrame.new(chestXf * (P + Vector3.new(0.14000000059604645, 0.49000000953674316, 0)) + v3.Unit * 0.5 - v7:VectorToWorldSpace(v8))
            * v7
    end

    v3 = v9:Lerp(v1, aimW)
    local recoil = self.recoil
    v9 = u14 and u14.kicks[self.item]

    if not recoil then
        self.recoil = {x = 0, v = 0, roll = 0, n = v9 and v9.n or 0}
    end

    if v9 and v9.n ~= recoil.n then
        recoil.v = recoil.v + math.min(v9.n - recoil.n, 3) * 60
        recoil.n = v9.n
        recoil.roll = math.random() * 2 - 1
    end

    recoil.v = (recoil.v - 1934.4424626135142 * recoil.x * a4)
        / (1 + 48.38052686528282 * a4 + 1934.4424626135142 * a4 * a4)
    recoil.x = math.clamp(recoil.x + recoil.v * a4, -1, 2.5)

    if recoil.x ~= recoil.x or recoil.v ~= recoil.v then
        recoil.x = 0
        recoil.v = 0
    end

    if 0.001 < (math.abs(recoil.x)) then
        v3 = v3
            * ((CFrame.new(0, 0, 0.09 * recoil.x))
                * CFrame.Angles(0.061086523819801536 * recoil.x, 0, 0.020943951023931952 * recoil.roll * recoil.x))
    end

    v1 = u14 and u14.reloading(self.item)
    self.reloadU = v1
    local v12 = self.reloadW or 0
    local v13 = v1 and math.clamp(math.min(v1, 1 - v1) * 6, 0, 1) or 0
    self.reloadW = v12 + (v13 - v12) * (1 - math.exp(-14 * a4))
    local reloadW = self.reloadW

    if reloadW > 0.001 then
        v3 = v3
            * ((CFrame.new(0, -0.06 * reloadW, 0))
                * CFrame.fromEulerAnglesYXZ(u34[1] * 0.017453292519943295 * reloadW, u34[2] * 0.017453292519943295 * reloadW, u34[3] * 0.017453292519943295 * reloadW))
    end

    return v3
        * (CFrame.new(-(self.rel.Stock and self.rel.Stock.Position or Vector3.new(0, 0, 1.2000000476837158))))
end

function u15:restSpot(a2, a3) -- Line: 301; upvalues: new (val), identity (val); types: self: table, a3: userdata
    local v1, v2, v3, v4
    local Unit = new(a3.LookVector.X, 0, a3.LookVector.Z).Unit
    local v5 = new(-Unit.Z, 0, Unit.X)

    if self.style ~= "Rifle" then
        v2 = a3.Position + v5 * (if self.hand ~= "L" then 1 else -1) * 0.95 + Unit * 0.25
        _, v1 = (self.rel.Handle or identity):ToEulerAnglesYXZ()
        v3 = (CFrame.lookAt(Vector3.new(0, 0, 0), Unit)) * CFrame.Angles(0, -v1, 0)
        v4 = self.size.Y / 2
    else
        v2 = a3.Position + Unit * 1.6 + v5 * 0.2
        v3 = (CFrame.lookAt(Vector3.new(0, 0, 0), v5))
            * CFrame.Angles(0, 0, 1.5707963267948966)
        v4 = self.size.X / 2
    end

    local space = a2.space
    v1 = v2 + Vector3.new(0, 1, 0)
    local params = a2.stance.params
    v5 = space:raycast(v1, Vector3.new(0, -12, 0), params)
    local v6 = v5 and v5.Position.Y + v4 + 0.02 or v2.Y - 2.5

    return CFrame.new(v2.X, v6, v2.Z) * v3
end

function u15.update(a1, a2, a3, a4, a5, a6)
    -- Line: 325
    -- upvalues: new (val), Net (val), identity (val), u14 (val)
    -- types: a1: table, a3: userdata, a4: number
    local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14
    a1.t = a1.t + a4
    local model = a2.model
    local v15 = 0
    local v16 = 0
    local v17 = 0
    local space = a2.space
    local Attribute = a1.hold:GetAttribute("Rest")

    if a2.isLocal and a1.phase == "hold" and model:GetAttribute("IKPutDown") then
        model:SetAttribute("IKPutDown", nil)

        a1.phase = "settle"
        a1.t = 0
    end

    if a1.phase == "settle" then
        v3 = space:v(a2.root.AssemblyLinearVelocity)

        if new(v3.X, 0, v3.Z).Magnitude < 0.6 or 1.2 < a1.t then
            a1.rest = a1:restSpot(a2, a3)
            local IKGrab = Net.get("IKGrab")

            if IKGrab then
                IKGrab:FireServer("lower", (space:outCF(a1.rest)))
            end

            local cur = a1.cur
            a1.phase = "lower"
            a1.t = 0
            a1.from = cur
        end
    elseif typeof(Attribute) == "CFrame" and a1.phase == "hold" then
        a1.rest = space:cf(Attribute)
        local cur_2 = a1.cur
        a1.phase = "lower"
        a1.t = 0
        a1.from = cur_2
    end

    local v18 = a1:holdPose(a2, a3, a4)

    if a1.phase == "reach" and a2.isLocal and not a1.stepped then
        a1.stepped = true
        local hand = if a1.style ~= "Rifle" then a1.hand else "R"
        local item = a1.item
        v5 = space:cf(item:IsA("Model") and item:GetPivot() or item.CFrame)
        v6 = a1.rel[a1.grips[hand]] or identity
        v4 = v5 * v6.Position
        v5 = new(a3.Position.X - v4.X, 0, a3.Position.Z - v4.Z)
        v5 = 0.001 < v5.Magnitude and v5.Unit
            or -new(a3.LookVector.X, 0, a3.LookVector.Z).Unit
        v6 = new(v5.Z, 0, -v5.X)
        v7 = if hand ~= "L" then 1 else -1
        a1.stand = v4 + v5 * 0.75 - v6 * v7 * 0.4
        a1.faceAt = v4

        if 0.45
            < new(a1.stand.X - a3.Position.X, 0, a1.stand.Z - a3.Position.Z).Magnitude then
            a1.phase = "approach"
            a1.t = 0
        end
    end

    if a1.phase == "approach" then
        v3 = new(a1.stand.X - a3.Position.X, 0, a1.stand.Z - a3.Position.Z)

        if v3.Magnitude < (a1.best or (1 / 0)) - 0.02 then
            local Magnitude = v3.Magnitude
            local t = a1.t
            a1.best = Magnitude
            a1.bestT = t
        end

        v4 = false

        if 0.25 < a1.t - (a1.bestT or 0) then
            v4 = v3.Magnitude < 1
        end

        if v3.Magnitude < 0.3 or v4 then
            model:SetAttribute("IKWalkTo", nil)
            model:SetAttribute("IKFace", (space:out(a1.faceAt)))

            a1.phase = "reach"
            a1.t = 0
        elseif not (3 < a1.t) then
            model:SetAttribute("IKWalkTo", (space:out((new(a1.stand.X, a3.Position.Y, a1.stand.Z)))))
            model:SetAttribute("IKFace", (space:out(a1.faceAt)))
        else
            model:SetAttribute("IKWalkTo", nil)
            model:SetAttribute("IKFace", (space:out(a1.faceAt)))

            a1.phase = "reach"
            a1.t = 0
        end

        local item_2 = a1.item
        v14 = a3:ToObjectSpace((space:cf(item_2:IsA("Model") and item_2:GetPivot() or item_2.CFrame)))
        a1.only = "none"
        v1, v2, v11, v12 = a1, a2, a4, a5
    elseif a1.phase == "reach" then
        local hand_2, t_3
        local item_3 = a1.item
        v14 = a3:ToObjectSpace((space:cf(item_3:IsA("Model") and item_3:GetPivot() or item_3.CFrame)))
        local Magnitude_2 = 0
        v5 = a2.stance.arms[if a1.style ~= "Rifle" then a1.hand else "R"]
        v7 = a1.rel[a1.grips[hand_2]] or identity
        v6 = v14 * v7.Position

        if v5 then
            Magnitude_2 = (a2.stance.skel:fk(v5.foot).Pc - v6).Magnitude
        end

        if Magnitude_2 < (a1.offBest or (1 / 0)) - 0.01 then
            local t_2 = a1.t
            a1.offBest = Magnitude_2
            a1.offT = t_2
        end

        v5 = not a2.moving

        if v5 then
            v5 = true

            if not (Magnitude_2 < 0.3) then
                v5 = false

                if 0.15 < a1.t - (a1.offT or 0) then
                    v5 = Magnitude_2 < 0.9
                end
            end
        end

        if not v5 then
            t_3 = a1.t

            if 1.4 + (if not a2.moving then 0 else 2) < t_3 then
                a1.phase = "lift"
                a1.t = 0
                a1.from = v14

                if a2.isLocal then
                    model:SetAttribute("IKFace", nil)
                end
            end
        elseif 0.3 < a1.t then
            a1.phase = "lift"
            a1.t = 0
            a1.from = v14

            if a2.isLocal then
                model:SetAttribute("IKFace", nil)
            end
        else
            t_3 = a1.t

            if 1.4 + (if not a2.moving then 0 else 2) < t_3 then
                a1.phase = "lift"
                a1.t = 0
                a1.from = v14

                if a2.isLocal then
                    model:SetAttribute("IKFace", nil)
                end
            end
        end

        v15 = math.clamp((-0.8 - v6.Y) / 1.6, 0, 1.25)
        v16 = -math.clamp(((new(v6.X, 0, v6.Z)).Magnitude - 1.1) * 35, 0, 24)
        a1.only = hand_2
        v1, v2, v11, v12 = a1, a2, a4, a5
    elseif a1.phase == "lift" then
        v4 = math.clamp(a1.t / 0.6, 0, 1)
        v3 = v4 * v4 * v4 * (v4 * (v4 * 6 - 15) + 10)
        local from = a1.from
        v14 = (CFrame.new((from.Position:Lerp(v18.Position, v3)) + new(0, math.sin(3.141592653589793 * v3) * 0.2, 0)))
            * from.Rotation:Lerp(v18.Rotation, v3)
        v15 = math.clamp((-0.8 + 1 * (1 - v3) - (v14 * (a1.rel[a1.grips[a1.hand]] or identity).Position).Y) / 1.6, 0, 1.25)
        a1.only = if not (v3 < 0.55) then
            nil
        else
            if a1.style ~= "Rifle" then a1.hand or nil else "R"

        if 0.6 <= a1.t then
            a1.phase = "hold"
            a1.t = 0
            a1.pos = nil
            a1.vel = nil
        end

        v1, v2, v11, v12 = a1, a2, a4, a5
    elseif a1.phase ~= "lower" then
        local v19, v20
        a1.only = nil

        if a1.style ~= "Rifle" then
            local shoulder_2, upper, v21
            local Position_8 = a1.rel.Handle and a1.rel.Handle.Position
                or Vector3.new(0, 0.5, 0)
            v5 = math.max(Position_8.Magnitude, 0.2)

            if not a1.d then
                a1.d = Vector3.new(-0, -1, -0)
                a1.v = Vector3.new(0, 0, 0)
                a1.pv = nil
            end

            v6 = space:v(a2.root.AssemblyLinearVelocity)
            v7 = a1.pv and a4 > 0 and (v6 - a1.pv) / a4 or Vector3.new(0, 0, 0)
            a1.pv = v6
            v6 = v18 * Position_8

            if a1.hp and a4 > 0 then
                v3 = (v6 - a1.hp) / a4

                if a1.hv then
                    v7 = v7 + a3:VectorToWorldSpace((v3 - a1.hv) / a4)
                end

                a1.hv = v3
            end

            a1.hp = v6
            local acc = a1.acc
            v19 = 1 - (math.exp(a4 * -12))
            a1.acc = (acc or Vector3.new(0, 0, 0)):Lerp(v7, v19)

            if 52.5 < a1.acc.Magnitude then
                a1.acc = a1.acc.Unit * 35 * 1.5
            end

            v7 = Vector3.new(0, -35, 0) - a1.acc
            local d = a1.d
            v8 = v7 - d * d:Dot(v7)
            v7 = (Vector3.new(0, -1, 0) - d * d:Dot((Vector3.new(0, -1, 0)))) * 35 * 1
            v9 = math.sqrt(70 / v5)
            a1.v = a1.v + ((v8 + v7) / v5 - v9 * 0.6 * a1.v) * a4
            a1.v = a1.v - d * d:Dot(a1.v)
            local Unit_6 = (d + a1.v * a4).Unit

            if 0.6632251157578453 < (math.acos((math.clamp(-Unit_6.Y, -1, 1)))) then
                local Unit_7 = new(Unit_6.X, 0, Unit_6.Z).Unit
                Unit_6 = (Unit_7 * 0.6156614753256583 - Vector3.new(0, 0.7880107760429382, 0)).Unit
                a1.v = a1.v - Unit_7 * math.max(a1.v:Dot(Unit_7), 0)
            end

            v9 = a3:VectorToObjectSpace(Unit_6)

            if v9.X * (if a1.hand ~= "L" then 1 else -1) < -0.08 then
                Unit_6 = a3:VectorToWorldSpace((new(-0.08 * v7, v9.Y, v9.Z))).Unit
                v5 = a3:VectorToObjectSpace(a1.v)

                if v5.X * v7 < 0 then
                    a1.v = a3:VectorToWorldSpace((new(0, v5.Y, v5.Z)))
                end
            end

            a1.d = Unit_6
            v9 = -Unit_6
            local LookVector = a3.LookVector
            local Unit_8 = (LookVector - v9 * LookVector:Dot(v9)).Unit
            local fromMatrix = CFrame.fromMatrix
            v20 = Unit_8:Cross(v9)
            v14 = a3:ToObjectSpace((fromMatrix(a3 * v18 * Position_8, v20, v9, -Unit_8)) * (a1:handleInv()))
            v17 = -v7 * math.clamp(2 + 1.1 * a1.mass, 0, 9) * 0.017453292519943295
            local arms = a2.arms
            local v22 = nil
            v20 = nil
            v1, v2, v11, v12 = a1, a2, a4, a5

            for i, j in arms, v22, v20 do
                v10 = if i ~= "L" then -1 else 1

                if i ~= v1.hand then
                    if v23[j.upper] then
                        upper = j.upper
                        v21 = v23[j.upper]
                        v23[upper] = v21 * CFrame.Angles(0, 0, -v10 * 9 * 0.017453292519943295)
                    end
                elseif j.shoulder and v23[j.shoulder] then
                    shoulder_2 = j.shoulder
                    v21 = v23[j.shoulder]
                    v23[shoulder_2] = v21 * CFrame.Angles(0, 0, v10 * 5 * 0.017453292519943295)
                end
            end
        else
            local v24, v25
            v3 = a3 * v18
            local Position_6 = a1.rel.Stock and a1.rel.Stock.Position
                or Vector3.new(0, 0, 1.2000000476837158)
            local Position_7 = a1.rel.Muzzle and a1.rel.Muzzle.Position
                or Position_6 + Vector3.new(0, 0, -2)
            v6 = v3 * Position_6
            v7 = v3 * Position_7

            if not a1.pos then
                local Rotation_5 = v3.Rotation
                a1.pos = v7
                a1.vel = Vector3.new(0, 0, 0)
                a1.rotW = Rotation_5
            end

            a1.vel = (a1.vel + 3197.751825952952 * (v7 - a1.pos) * a4)
                / (1 + 84.82300164692441 * a4 + 3197.751825952952 * a4 * a4)
            a1.pos = a1.pos + a1.vel * a4

            if a1.pos ~= a1.pos or a1.vel ~= a1.vel then
                a1.pos = v7
                a1.vel = Vector3.new(0, 0, 0)
            end

            local Unit_2 = (v7 - v6).Unit
            local Unit_3 = (a1.pos - v6).Unit
            v10 = identity
            v19 = Unit_2:Cross(Unit_3)

            if 1e-06 < v19.Magnitude then
                v10 = CFrame.fromAxisAngle(v19.Unit, (math.acos((math.clamp(Unit_2:Dot(Unit_3), -1, 1)))))
            end

            v19 = a1.rotW:Lerp(v3.Rotation, 1 - (math.exp(a4 * -16)))
            _, v20 = ((v19:Inverse()) * v3.Rotation):ToAxisAngle()
            _, v24 = v10:ToAxisAngle()
            local v26 = math.abs(v20)

            if not (math.abs(v24) < v26) then
                a1.rotW = v10 * v3.Rotation
            else
                a1.rotW = v19
            end

            v24 = (10 + 170 * (a1.aimW or 0)) * 0.017453292519943295
            _, v25 = ((a1.rotW:Inverse()) * v3.Rotation):ToAxisAngle()
            v25 = math.abs(v25)

            if v24 < v25 then
                a1.rotW = v3.Rotation:Lerp(a1.rotW, v24 / v25)
                v26 = v6 + a1.rotW:VectorToWorldSpace(Position_7 - Position_6)
                local v27 = v26 - v7

                if 1e-06 < v27.Magnitude then
                    local Unit_5 = v27.Unit
                    a1.vel = a1.vel - Unit_5 * math.max(a1.vel:Dot(Unit_5), 0)
                end

                a1.pos = v26
            end

            if u14 and 0.5 < (a1.aimW or 0) and not u14.offAim[a1.item] then
                local v28
                _, v28 = ((a1.rotW:Inverse()) * v3.Rotation):ToAxisAngle()

                if 0.20943951023931956 < (math.abs(v28)) then
                    u14.offAim[a1.item] = true
                end
            end

            v14 = a3:ToObjectSpace((CFrame.new(v6 - a1.rotW:VectorToWorldSpace(Position_6))) * a1.rotW)
            v25 = a1.aimW or 0

            if v25 > 0.01 then
                local bones = a2.bones

                if bones.head and a6[bones.head] then
                    a6[bones.head] = a6[bones.head]
                        * CFrame.fromEulerAnglesYXZ(-5 * v25 * 0.017453292519943295, 0, -9 * v25 * 0.017453292519943295)
                end

                local R = a2.arms.R

                if R then
                    if R.shoulder then
                        if a6[R.shoulder] then
                            a6[R.shoulder] = a6[R.shoulder]
                                * CFrame.fromEulerAnglesYXZ(0, 0, 6 * v25 * 0.017453292519943295)
                        end
                    end
                end
            end

            v1, v2, v11, v12 = a1, a2, a4, a5
        end
    else
        v4 = math.clamp(a1.t / 0.95, 0, 1)
        v3 = v4 * v4 * v4 * (v4 * (v4 * 6 - 15) + 10)
        v4 = a3:ToObjectSpace(a1.rest)
        v5 = a1.from or v18
        v15 = math.clamp((0.19999999999999996 - ((CFrame.new((v5.Position:Lerp(v4.Position, v3)) + new(0, math.sin(3.141592653589793 * v3) * 0.1, 0))) * v5.Rotation:Lerp(v4.Rotation, v3) * (a1.rel[a1.grips[a1.hand]] or identity).Position).Y) / 1.6, 0, 1.25)
        a1.only = if not (v3 > 0.45) then
            nil
        else
            if a1.style ~= "Rifle" then a1.hand or nil else "R"

        if a2.isLocal and 0.95 <= a1.t and not a1.sent then
            a1.sent = true
            local IKGrab_2 = Net.get("IKGrab")

            if IKGrab_2 then
                IKGrab_2:FireServer("drop", (space:outCF(a1.rest)))
            end
        end

        if 0.95 < a1.t then
            v14 = v4
        end

        v1, v2, v11, v12 = a1, a2, a4, a5
    end

    v1.cur = v14

    if v2.isLocal then
        v18 = true

        if v1.phase == "hold" then
            v18 = nil
        end

        if model:GetAttribute("IKBusy") ~= v18 then
            model:SetAttribute("IKBusy", v18)
        end
    end

    local w = v1.w
    v1.w = w + (1 - w) * (1 - math.exp(-8 * v11))
    local v29 = v1:reloadHand(v14, v11)
    v4 = nil
    v5 = nil

    for k, n in v1.grips, v4, v5 do
        v13 = v1.rel[n]

        if v13 then
            if not v1.only or v1.only == k then
                v8 = if k ~= "L" then 1 else -1
                v9 = not (v1.style ~= "Rifle") and new(v8 * 0.8, -1, 0.3)
                    or new(v8 * 0.3, 0.2, 1)
                v8 = v14 * v13.Position

                if k == "L" and v29 then
                    v8 = v29
                end

                v10 = {onWall = true, weight = v1.w, target = v8, pole = v9}
                v12[k] = v10
            end
        end
    end

    if v1.style == "Rifle" and v1.phase == "hold" then
        v16 = v16
            + (math.clamp(((v1.aimUp or 0) / 0.017453292519943295 - 20) * 0.6, 0, 25))
                * (v1.aimW or 0)
    end

    return v15, v16, v17
end

function u15:reloadHand(a2, a3) -- Line: 630; upvalues: new (val); types: self: table, a2: userdata, a3: number
    local reloadU = self.reloadU
    local v1 = self.reloadHandW or 0
    self.reloadHandW = v1
        + ((if not reloadU then 0 else if self.phase ~= "hold" then 0 else 1) - v1)
            * (1 - math.exp(-15 * a3))
    local Support = self.rel.Support

    if not (self.reloadHandW < 0.001) and Support then
        v1 = a2 * Support.Position
        local v2 = a2 * (self.rel.MagBottom or Support).Position
        local v3 = v2 + Vector3.new(-0.2800000011920929, -0.550000011920929, 0.25)
        local v4 = self.reloadP or v1

        if reloadU then
            local v5

            if reloadU < 0.15 then
                v5 = math.clamp(reloadU / 0.15, 0, 1)
                v4 = v1:Lerp(v2, v5 * v5 * v5 * (v5 * (v5 * 6 - 15) + 10))
            elseif reloadU < 0.4 then
                v5 = math.clamp((reloadU - 0.15) / 0.25, 0, 1)
                v4 = v2:Lerp(v3, v5 * v5 * v5 * (v5 * (v5 * 6 - 15) + 10))
            elseif reloadU < 0.62 then
                v5 = math.clamp((reloadU - 0.4) / 0.22, 0, 1)
                v4 = v3:Lerp(v2, v5 * v5 * v5 * (v5 * (v5 * 6 - 15) + 10))
            elseif not (reloadU < 0.8) then
                v5 = math.clamp((reloadU - 0.8) / 0.2, 0, 1)
                v4 = v2:Lerp(v1, v5 * v5 * v5 * (v5 * (v5 * 6 - 15) + 10))
            else
                v4 = v2
                    + new(0, math.sin((reloadU - 0.62) / 0.18 * 3.141592653589793) * 0.05, 0)
            end

            self.reloadP = v4
        end

        v2 = false

        if reloadU ~= nil then
            v2 = false

            if reloadU > 0.17 then
                v2 = reloadU < 0.6
            end
        end

        if self.magPart and v2 ~= (self.magOut == true) then
            self.magOut = v2
            local v6 = if not v2 then 0 else 1
            self.magPart.LocalTransparencyModifier = v6
        end

        return v1:Lerp(v4, self.reloadHandW)
    end

    if self.magPart and self.magOut then
        self.magOut = false
        self.magPart.LocalTransparencyModifier = 0
    end

    return nil
end

function u15.place(a1, a2) -- Line: 669
    if a1.cur then
        local space = a2.space
        local item = a1.item
        local v1 = space:outCF((space:cf(a2.root.CFrame)) * a1.cur)

        if item:IsA("Model") then
            item:PivotTo(v1)
            return
        end

        item.CFrame = v1
    end
end

return u15