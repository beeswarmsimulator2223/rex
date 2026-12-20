-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.QhassisV5.Suspension
-- Decompile time: 272.97 ms

local _killCrossingJoint
local u0 = {
    ["4BODY"] = true,
    ["9MYBODY"] = true,
    ["9MYBODY2"] = true,
    BOT_ENEMY = true,
    BOT_ALLY = true,
    ["12HELICOPTER"] = true,
}

local function _filterHit(a1) -- Line: 12; upvalues: u0 (val); types: a1: CFrame?
    if a1 and u0[a1.Instance.CollisionGroup] then
        return nil
    end

    return a1
end

local u8 = {}
u8.__index = u8
u8.SPRING_STIFFNESS = 500
u8.SPRING_DAMPING = 50
u8.SPRING_MAX_FORCE_MUL = 0.5
u8.SPRING_FREE_LENGTH = 1.5
u8.SPRING_LENGTH_OFFSET = 0.5
u8.DROOP_EXTENSION = u8.SPRING_LENGTH_OFFSET * 2
u8.SUSPENSION_MAX = u8.SPRING_FREE_LENGTH + u8.DROOP_EXTENSION
u8.SUSPENSION_REST = u8.SPRING_FREE_LENGTH
u8.DROOP_SPEED = workspace.Gravity / 7
u8.MAX_BUMP_FRAC = 0.4
u8.WALL_NORMAL_MIN = 0.4
u8.MAX_CLIMB_FRAC = 0.8
u8.MAX_WHEEL_CAST_WIDTH = 10
u8.SPRING_DEPTH = 200
u8.SPRING_IMPULSE_MODE = false
u8.SUSPENSION_VECTORFORCE_MODE = false
u8.STEER_SPEED_FALLOFF = 80
u8.STEER_BASE_SPEED = 10
u8.STEER_GRIP_SCALE = 1
u8.NO_SPEED_STEER_LIMIT = false
u8.MIN_TURN_RADIUS = 20
u8.ROLL_SAFETY = 0.8
u8.MIN_STEER_RADIUS = 8
u8.STEER_FALLOFF_MIX = 0
u8.COM_HEIGHT_FUDGE = 1
u8.REF_GRAVITY = 35
u8.STEER_TIME = 1
u8.STEER_RETURN_TIME = 0.3
u8.COUNTERSTEER_TIME_MULT = 0.4
u8.COUNTERSTEER_ARM_ANGLE = 0.10471975511965978
u8.CS_DEBUG = false
u8.USE_CYLINDER_SHAPECAST = true
u8.BOT_RAYCAST_SUSPENSION = true
u8.DEBUG_CAST_VIS = false

local function _castDebugOn() -- Line: 74; upvalues: u8 (val)
    if u8.DEBUG_CAST_VIS then
        return true
    end

    local _qhassisV5Debug = shared._qhassisV5Debug
    local v1 = false

    if _qhassisV5Debug ~= nil then
        v1 = false

        if _qhassisV5Debug.isEnabled ~= nil then
            v1 = _qhassisV5Debug:isEnabled() == true
        end
    end

    return v1
end

u8.USE_TRACK_BLOCKCAST = true
u8.TRACK_BLOCKCAST_BOTS = false
u8.TRACK_TRACTION_SCALE = 1
u8.TRACK_CONTACT_BAND = 0.5
u8.TRACK_AIRBORNE_DWELL = 0.2
u8.TRACK_TRACTION_SPEED = 10
u8.TRACK_SUPPORT_EJECT_SPEED = 8
u8.TRACK_DEBUG_PRINT = false
local u57 = {}

local function _wheelBody(a1) -- Line: 97
    return a1.weld and a1.weld.Part0
end

local function _ensureHullWeld(a1, a2) -- Line: 101; types: a1: userdata, a2: userdata
    local HullWeld = a1:FindFirstChild("HullWeld")

    if HullWeld and HullWeld:IsA("Weld") then
        if HullWeld.Part0 ~= a2 then
            HullWeld.Part0 = a2
        end

        if HullWeld.Part1 ~= a1 then
            HullWeld.Part1 = a1
        end

        return HullWeld
    end

    local Weld = Instance.new("Weld")
    Weld.Name = "HullWeld"
    Weld.Part0 = a2
    Weld.Part1 = a1
    Weld.Parent = a1

    return Weld
end

local u67 = game:GetService("RunService"):IsServer()

local function _setCastPose(a1, a2, a3, a4) -- Line: 118
    if a2 and a4 then
        a2.C0 = a4:ToObjectSpace(a3)
    end

    a1.CFrame = a3
end

local function _getDebugRay(a1) -- Line: 125; upvalues: u57 (val), u67 (val), _ensureHullWeld (val)
    local v1 = u57[a1]

    if v1 then
        return v1
    end

    local Part = Instance.new("Part")
    Part.Name = a1.part.Name .. "_CastRay"
    Part.Size = Vector3.new(0.10000000149011612, 0.10000000149011612, 1)
    Part.Transparency = 0.4
    Part.Color = Color3.fromRGB(0, 255, 128)
    Part.Material = Enum.Material.Neon
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.Anchored = true
    Part.Massless = true
    Part.Parent = a1.part
    local weld = a1.weld and a1.weld.Part0

    if u67 and weld then
        a1._castRayWeld = _ensureHullWeld(Part, weld)
        Part.Anchored = false
    end

    u57[a1] = Part

    return Part
end

local function _applyDebugVis(a1, a2, a3, a4, a5, a6)
    -- Line: 151
    -- upvalues: _getDebugRay (val)
    -- types: a2: userdata?, a3: vector, a4: vector, a5: CFrame?, a6: userdata?
    local Position = if not a5 then a3 + a4 else a5.Position
    local Magnitude = (Position - a3).Magnitude
    local Unit = 0 < a4.Magnitude and a4.Unit or Vector3.new(0, -1, 0)
    local v1 = _getDebugRay(a1)
    v1.Size = Vector3.new(0.1, 0.1, (math.max(Magnitude, 0.01)))
    local v2 = CFrame.lookAt(a3 + Unit * (Magnitude * 0.5), a3 + Unit * Magnitude)
    local _castRayWeld = a1._castRayWeld

    if _castRayWeld and a6 then
        _castRayWeld.C0 = a6:ToObjectSpace(v2)
    end

    v1.CFrame = v2
    local v3 = if not a5 then Color3.fromRGB(255, 80, 80) else Color3.fromRGB(0, 255, 128)
    v1.Color = v3

    if a2 then
        a2.Transparency = 0.5
        a2.Color = Color3.fromRGB(80, 200, 255)
        a2.Material = Enum.Material.ForceField
    end
end

local function _clearDebugVis(a1, a2) -- Line: 167; upvalues: u57 (val); types: a2: userdata?
    local v1 = u57[a1]

    if v1 and v1.Parent then
        v1.Transparency = 1
    end

    if a2 then
        a2.Transparency = 1
    end
end

local function _getCastCylinder(a1) -- Line: 173; upvalues: u8 (val), u67 (val), _ensureHullWeld (val)
    if a1._castCylinder then
        return a1._castCylinder
    end

    local part = a1.part
    local Part = part:FindFirstChild(part.Name .. "_CastCylinder") or Instance.new("Part")
    Part.Name = part.Name .. "_CastCylinder"
    Part.Shape = Enum.PartType.Cylinder
    local v1 = a1.radius * 2
    local X = part.Size.X

    if X <= 0 then
        X = v1 * 0.4
    end

    Part.Size = Vector3.new(math.min(X, u8.MAX_WHEEL_CAST_WIDTH), v1, v1)
    Part.Transparency = 1
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.Anchored = true
    Part.Massless = true
    Part.Parent = part

    if not u67 then
        for i, v in ipairs(Part:GetChildren()) do
            if v.Name == "HullWeld" and v:IsA("Weld") then
                v.Enabled = false
            end
        end

        if a1._castCylinderConn then
            a1._castCylinderConn:Disconnect()
        end

        a1._castCylinderConn = Part.ChildAdded:Connect(function(a1) -- Line: 206
            if a1.Name == "HullWeld" and a1:IsA("Weld") then
                a1.Enabled = false
            end
        end)
        Part.Anchored = true
        a1._castCylinderWeld = nil
    else
        local weld = a1.weld and a1.weld.Part0

        if weld then
            Part.Anchored = false
            a1._castCylinderWeld = _ensureHullWeld(Part, weld)
        end
    end

    a1._castCylinder = Part

    return Part
end

local function _bottomOutOffset(a1, a2) -- Line: 227
    local WHEEL_BOTTOM_OUT_OFFSET = a1.WHEEL_BOTTOM_OUT_OFFSET

    if typeof(WHEEL_BOTTOM_OUT_OFFSET) ~= "number" then
        return a2.localOffset
    end

    local Position = a2.restC0.Position

    return (Vector3.new(Position.X, Position.Y + WHEEL_BOTTOM_OUT_OFFSET - a1.SPRING_LENGTH_OFFSET, Position.Z))
end

local function _ensureBottomOut(a1, a2) -- Line: 236; upvalues: u8 (val)
    local localOffset, localOffset_2

    if a2.fixedWheel then
        return nil
    end

    local part = a2.part
    local body = a1.body

    if not body then
        return nil
    end

    local v1 = part.Name .. "_BottomOut"
    local _bottomOut = a2._bottomOut or part:FindFirstChild(v1)
    local v2 = false

    if not _bottomOut then
        _bottomOut = Instance.new("Part")
        v2 = true
    end

    _bottomOut.Name = v1
    _bottomOut.Shape = Enum.PartType.Cylinder
    v1 = a2.radius * 2
    local X = part.Size.X

    if X <= 0 then
        X = v1 * 0.4
    end

    _bottomOut.Size = Vector3.new(math.min(X, u8.MAX_WHEEL_CAST_WIDTH), v1, v1)
    _bottomOut.Transparency = 1
    _bottomOut.CanCollide = true
    _bottomOut.CanQuery = true
    _bottomOut.CanTouch = false
    _bottomOut.Massless = true
    _bottomOut.CollisionGroup = "5WHEELS"
    local CFrame_2 = body.CFrame
    local new = CFrame.new
    local WHEEL_BOTTOM_OUT_OFFSET = a1.WHEEL_BOTTOM_OUT_OFFSET

    if typeof(WHEEL_BOTTOM_OUT_OFFSET) ~= "number" then
        localOffset = a2.localOffset
    else
        local Position = a2.restC0.Position
        localOffset = Vector3.new(Position.X, Position.Y + WHEEL_BOTTOM_OUT_OFFSET - a1.SPRING_LENGTH_OFFSET, Position.Z)
    end

    _bottomOut.CFrame = CFrame_2 * new(localOffset)

    if v2 then
        _bottomOut.Parent = part
    end

    v2 = _bottomOut:FindFirstChild("BottomOutWeld")

    if not v2 or not v2:IsA("Weld") then
        v2 = Instance.new("Weld")
        v2.Name = "BottomOutWeld"
        v2.Parent = _bottomOut
    end

    v2.Part0 = body
    v2.Part1 = _bottomOut
    local new_2 = CFrame.new
    local WHEEL_BOTTOM_OUT_OFFSET_2 = a1.WHEEL_BOTTOM_OUT_OFFSET

    if typeof(WHEEL_BOTTOM_OUT_OFFSET_2) ~= "number" then
        localOffset_2 = a2.localOffset
    else
        local Position_2 = a2.restC0.Position
        localOffset_2 = Vector3.new(Position_2.X, Position_2.Y + WHEEL_BOTTOM_OUT_OFFSET_2 - a1.SPRING_LENGTH_OFFSET, Position_2.Z)
    end

    v2.C0 = new_2(localOffset_2)
    a2._bottomOut = _bottomOut
    a2._bottomOutWeld = v2

    return _bottomOut
end

local function _getDebugSphere(a1) -- Line: 285; upvalues: u67 (val), _ensureHullWeld (val)
    if a1._debugSphere then
        return a1._debugSphere
    end

    local Part = Instance.new("Part")
    Part.Name = a1.part.Name .. "_CastSphere"
    Part.Shape = Enum.PartType.Ball
    Part.Size = Vector3.new(a1.radius * 2, a1.radius * 2, a1.radius * 2)
    Part.Transparency = 1
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.Anchored = true
    Part.Massless = true
    Part.Parent = a1.part
    local weld = a1.weld and a1.weld.Part0

    if u67 and weld then
        a1._debugSphereWeld = _ensureHullWeld(Part, weld)
        Part.Anchored = false
    end

    a1._debugSphere = Part

    return Part
end

local u76 = {}
u76.bridge = Color3.fromRGB(0, 255, 128)
u76.flat = Color3.fromRGB(80, 200, 255)
u76.miss = Color3.fromRGB(255, 80, 80)

local function _getGapDebugPart(a1, a2) -- Line: 317; types: a2: string
    local _gapDebugParts = a1._gapDebugParts

    if not _gapDebugParts then
        a1._gapDebugParts = {}
    end

    local v1 = _gapDebugParts[a2]

    if v1 and v1.Parent then
        return v1
    end

    v1 = Instance.new("Part")
    v1.Name = "TrackGapCast_" .. a2
    v1.Anchored = true
    v1.CanCollide = false
    v1.CanQuery = false
    v1.CanTouch = false
    v1.Massless = true
    v1.Transparency = 1
    v1.Material = Enum.Material.ForceField
    v1.Parent = a1.body
    _gapDebugParts[a2] = v1

    return v1
end

local u97 = Color3.fromRGB(80, 160, 255)

local function _getGapArrow(a1, a2) -- Line: 340; upvalues: u97 (val); types: a2: string
    local _gapArrows = a1._gapArrows

    if not _gapArrows then
        a1._gapArrows = {}
    end

    local v1 = _gapArrows[a2]

    if v1 and v1.shaft.Parent then
        return v1
    end

    local Terrain = workspace.Terrain
    local BoxHandleAdornment = Instance.new("BoxHandleAdornment")
    BoxHandleAdornment.Name = "TrackGapForceShaft_" .. a2
    BoxHandleAdornment.Adornee = Terrain
    BoxHandleAdornment.Color3 = u97
    BoxHandleAdornment.Transparency = 0.3
    BoxHandleAdornment.AlwaysOnTop = true
    BoxHandleAdornment.ZIndex = 5
    BoxHandleAdornment.Size = Vector3.new(0.15000000596046448, 0.15000000596046448, 1)
    BoxHandleAdornment.Visible = false
    BoxHandleAdornment.Parent = a1.body
    local ConeHandleAdornment = Instance.new("ConeHandleAdornment")
    ConeHandleAdornment.Name = "TrackGapForceHead_" .. a2
    ConeHandleAdornment.Adornee = Terrain
    ConeHandleAdornment.Color3 = u97
    ConeHandleAdornment.Transparency = 0.3
    ConeHandleAdornment.AlwaysOnTop = true
    ConeHandleAdornment.ZIndex = 5
    ConeHandleAdornment.Radius = 0.25
    ConeHandleAdornment.Height = 0.5
    ConeHandleAdornment.Visible = false
    ConeHandleAdornment.Parent = a1.body
    v1 = {shaft = BoxHandleAdornment, head = ConeHandleAdornment}
    _gapArrows[a2] = v1

    return v1
end

local function castWheel(a1, a2, a3, a4, a5)
    -- Line: 375
    -- upvalues: u8 (val), u0 (val), _applyDebugVis (val), u57 (val), _getCastCylinder (val), _getDebugSphere (val)
    -- types: a2: vector, a3: vector, a4: userdata, a5: userdata?
    local v1, v2, v3, v4, v5

    if not u8.DEBUG_CAST_VIS then
        local _qhassisV5Debug = shared._qhassisV5Debug
        v1 = false

        if _qhassisV5Debug ~= nil then
            v1 = false

            if _qhassisV5Debug.isEnabled ~= nil then
                v1 = _qhassisV5Debug:isEnabled() == true
            end
        end
    else
        v1 = true
    end

    if a1._raycastOnly then
        v3 = workspace:Raycast(a2, a3, a4)
        v2 = if not v3 then v3 else if not u0[v3.Instance.CollisionGroup] then v3 else nil

        if v1 then
            _applyDebugVis(a1, nil, a2, a3, v2, a5)

            a1._debugShown = true

            return v2
        end

        if a1._debugShown then
            v3 = u57[a1]

            if v3 and v3.Parent then
                v3.Transparency = 1
            end

            a1._debugShown = false
        end

        return v2
    end

    if not u8.USE_CYLINDER_SHAPECAST then
        v3 = workspace:Spherecast(a2, a1.radius, a3, a4)
        v2 = if not v3 then v3 else if not u0[v3.Instance.CollisionGroup] then v3 else nil

        if v1 then
            v3 = _getDebugSphere(a1)
            local _debugSphereWeld = a1._debugSphereWeld
            v5 = CFrame.new(a2)

            if _debugSphereWeld and a5 then
                _debugSphereWeld.C0 = a5:ToObjectSpace(v5)
            end

            v3.CFrame = v5
            _applyDebugVis(a1, v3, a2, a3, v2, a5)

            a1._debugShown = true

            return v2
        end

        if a1._debugShown then
            local _debugSphere = a1._debugSphere
            v4 = u57[a1]

            if v4 and v4.Parent then
                v4.Transparency = 1
            end

            if _debugSphere then
                _debugSphere.Transparency = 1
            end

            a1._debugShown = false
        end

        return v2
    end

    v2 = _getCastCylinder(a1)
    local Rotation = if not a5 then a1.part.CFrame.Rotation else a5.Rotation
    local _steerAngle = a1._steerAngle

    if _steerAngle and _steerAngle ~= 0 then
        Rotation = Rotation * CFrame.Angles(0, _steerAngle, 0)
    end

    v4 = CFrame.new(a2) * Rotation
    local _castCylinderWeld = a1._castCylinderWeld

    if _castCylinderWeld and a5 then
        _castCylinderWeld.C0 = a5:ToObjectSpace(v4)
    end

    v2.CFrame = v4
    v5 = workspace:Shapecast(v2, a3, a4)
    v4 = if not v5 then v5 else if not u0[v5.Instance.CollisionGroup] then v5 else nil

    if v1 then
        _applyDebugVis(a1, v2, a2, a3, v4, a5)

        a1._debugShown = true

        return v4
    end

    if a1._debugShown then
        v3 = u57[a1]

        if v3 and v3.Parent then
            v3.Transparency = 1
        end

        if v2 then
            v2.Transparency = 1
        end

        a1._debugShown = false
    end

    return v4
end

local function parseSteerMode(a1) -- Line: 446; types: a1: userdata
    local Attribute = a1:GetAttribute("SteerType")

    if Attribute ~= nil and Attribute ~= true and Attribute ~= "Tank" then
        if Attribute ~= false and Attribute ~= "Disabled" then
            local v1 = tonumber(Attribute)

            if v1 then
                return "Ackermann", -v1
            end

            return "Disabled", 0
        end

        return "Disabled", 0
    end

    return "Tank", 0
end

local function findWheelsFolder(a1) -- Line: 461; types: a1: userdata
    local WheelsFolder = a1:FindFirstChild("WheelsFolder") or a1:FindFirstChild("Wheels")

    if WheelsFolder then
        return WheelsFolder
    end

    local HullStr = a1:FindFirstChild("HullStr")

    if HullStr and HullStr:IsA("StringValue") and HullStr.Value ~= "" then
        local Hull = a1:FindFirstChild("Hull")

        if Hull then
            local v1 = Hull:FindFirstChild(HullStr.Value)

            if v1 then
                local v2 = v1:FindFirstChild("Wheels") or v1:FindFirstChild("WheelsFolder")

                if v2 then
                    return v2
                end
            end
        end
    end

    return a1:WaitForChild("WheelsFolder", 10)
end

local function gatherWheelParts(a1, a2) -- Line: 481; types: a1: userdata, a2: boolean?
    local u101 = {}
    local Left = a1:FindFirstChild("Left")
    local Right = a1:FindFirstChild("Right")
    local Middle = a1:FindFirstChild("Middle")
    local u16 = if not a2 then {FrontWheel = true, RearWheel = true, WheelRoller = true} else nil

    local function addChild(a1) -- Line: 489; upvalues: u16 (val), u101 (val); types: a1: userdata
        if a1:IsA("BasePart") then
            if u16 and u16[a1.Name] then
                a1:SetAttribute("FixedWheel", true)
            end

            table.insert(u101, a1)

            return
        end

        if a1:IsA("Model") then
            local v1 = nil

            for i, v in ipairs(a1:GetChildren()) do
                if v:IsA("BasePart") then
                    v1 = v
                    break
                end
            end

            if v1 then
                local Attribute
                v1.Name = a1.Name

                for i2, i3 in ipairs({"Powered", "SteerType"}) do
                    Attribute = a1:GetAttribute(i3)

                    if Attribute ~= nil then
                        v1:SetAttribute(i3, Attribute)
                    end
                end

                v1:SetAttribute("ModelWheel", true)

                for i4, j in ipairs(a1:GetDescendants()) do
                    if j:IsA("BasePart") and j ~= v1 then
                        j.Massless = true
                        j.CanCollide = false
                    end
                end

                table.insert(u101, v1)
            end
        end
    end

    if not Left and not Right and not Middle then
        for i, v in ipairs(a1:GetChildren()) do
            if v:IsA("BasePart") then
                table.insert(u101, v)
            end
        end

        return u101
    end

    for i2, i3 in ipairs({Left, Right}) do
        if i3 then
            for i4, j in ipairs(i3:GetChildren()) do
                addChild(j)
            end
        end
    end

    if not Middle then
        return u101
    end

    for i5, k in ipairs(Middle:GetChildren()) do
        addChild(k)
    end

    return u101
end

function u8.new() -- Line: 551; upvalues: u8 (val)
    local v1 = setmetatable(
        {},
        u8
    )
    v1.body = nil
    v1.wheels = {}
    v1.rayParams = nil
    v1.SUSPENSION_MAX = u8.SUSPENSION_MAX
    v1.SUSPENSION_REST = u8.SUSPENSION_REST
    v1.SPRING_STIFFNESS = u8.SPRING_STIFFNESS
    v1.SPRING_DAMPING = u8.SPRING_DAMPING
    v1.SPRING_MAX_FORCE_MUL = u8.SPRING_MAX_FORCE_MUL
    v1.SPRING_FREE_LENGTH = u8.SPRING_FREE_LENGTH
    v1.SPRING_LENGTH_OFFSET = u8.SPRING_LENGTH_OFFSET
    v1.DROOP_EXTENSION = u8.DROOP_EXTENSION
    v1.DROOP_SPEED = workspace.Gravity / 7
    v1.SPRING_DEPTH = u8.SPRING_DEPTH
    v1.SPRING_IMPULSE_MODE = u8.SPRING_IMPULSE_MODE
    v1.SUSPENSION_VECTORFORCE_MODE = u8.SUSPENSION_VECTORFORCE_MODE
    v1.STEER_SPEED_FALLOFF = u8.STEER_SPEED_FALLOFF
    v1.STEER_TIME = u8.STEER_TIME
    v1.STEER_RETURN_TIME = u8.STEER_RETURN_TIME
    v1.STEER_BASE_SPEED = u8.STEER_BASE_SPEED
    v1.MIN_TURN_RADIUS = u8.MIN_TURN_RADIUS
    v1.hullAimElevation = 0
    v1.vehicleMass = 0
    v1._lastDebugVisState = false
    v1._gravityCheckTimer = 0
    v1._trackThickness = 0
    v1._trackWidth = 0
    v1._isWheeled = false
    v1._gapDebugVisible = false

    return v1
end

function u8:_recalcGeometry() -- Line: 588
    self.SUSPENSION_REST = self.SPRING_FREE_LENGTH
    self.DROOP_EXTENSION = math.max(self.SPRING_LENGTH_OFFSET, 0) * 2
    self.SUSPENSION_MAX = self.SUSPENSION_REST + self.DROOP_EXTENSION
end

function u8:_hullAimPivotZ() -- Line: 595
    local body = self.body

    if body then
        local Z = body.CFrame:PointToObjectSpace(body.AssemblyCenterOfMass).Z

        if Z == Z then
            return Z
        end
    end

    if self._wheelCentroidZ == nil then
        local v1 = 0
        local v2 = 0

        for i, v in ipairs(self.wheels) do
            if not v.fixedWheel then
                v1 = v1 + v.localOffset.Z
                v2 = v2 + 1
            end
        end

        self._wheelCentroidZ = if not (v2 > 0) then 0 else v1 / v2
    end

    return self._wheelCentroidZ
end

local u106 = {"_BottomOut", "_CastCylinder", "_CastSphere", "_Proxy"}

local function _isRuntimeRigPart(a1) -- Line: 618; upvalues: u106 (val)
    local v1

    for i, v in ipairs(u106) do
        v1 = #a1

        if #v < v1 and a1:sub(-#v) == v then
            return true
        end
    end

    return false
end

function _killCrossingJoint(a1, a2, a3) -- Line: 627; upvalues: _killCrossingJoint (val), _isRuntimeRigPart (val)
    if not a1:IsA("JointInstance") and not a1:IsA("WeldConstraint") then
        return
    end

    if a1.Name ~= "QhassisWeld" and a1.Name ~= "BottomOutWeld" then
        local Part0 = a1.Part0
        local Part1 = a1.Part1

        if Part0 ~= nil and Part1 ~= nil then
            local function inside(a1) -- Line: 644; upvalues: a2 (val), _isRuntimeRigPart (upval)
                local v1 = true

                if a1 ~= a2 then
                    v1 = a1:IsDescendantOf(a2) and not _isRuntimeRigPart(a1.Name)
                end

                return v1
            end

            local v1 = true

            if Part0 ~= a2 then
                v1 = Part0:IsDescendantOf(a2) and not _isRuntimeRigPart(Part0.Name)
            end

            local v2 = true

            if Part1 ~= a2 then
                v2 = Part1:IsDescendantOf(a2) and not _isRuntimeRigPart(Part1.Name)
            end

            if v1 ~= v2 then
                a1:Destroy()
            end

            return
        end

        local u49 = (a3 or 0) + 1

        if u49 <= 20 then
            task.delay(
                0.1,
                function() -- Line: 636; upvalues: a1 (val), _killCrossingJoint (upval), a2 (val), u49 (ref)
                    if a1.Parent then
                        _killCrossingJoint(a1, a2, u49)
                    end
                end
            )
        end
    end
end

local function _claimLocalWheel(a1) -- Line: 652; upvalues: _killCrossingJoint (val), _isRuntimeRigPart (val)
    local part = a1.part

    for i, v in ipairs(part:GetChildren()) do
        if v:IsA("JointInstance") and v.Name == "QhassisWeld" then
            v.Enabled = false
        end
    end

    local function sweep() -- Line: 659; upvalues: part (val), _killCrossingJoint (upval)
        for i, v in ipairs(part:GetJoints()) do
            _killCrossingJoint(v, part)
        end

        for i2, i3 in ipairs(part:GetChildren()) do
            _killCrossingJoint(i3, part)

            if i3:IsA("BasePart") then
                for i4, j in ipairs(i3:GetJoints()) do
                    _killCrossingJoint(j, part)
                end

                for i5, k in ipairs(i3:GetChildren()) do
                    _killCrossingJoint(k, part)
                end
            end
        end
    end

    sweep()

    part.Anchored = true

    if a1._claimConns then
        return
    end

    a1._claimConns = {
        part.ChildAdded:Connect(function(a1_2)
            -- Line: 680
            -- upvalues: a1 (val), _killCrossingJoint (upval), part (val), _isRuntimeRigPart (upval)
            if not a1_2:IsA("JointInstance") and not a1_2:IsA("WeldConstraint") then
                if a1_2:IsA("BasePart") and not _isRuntimeRigPart(a1_2.Name) then
                    table.insert(
                        a1._claimConns,
                        (a1_2.ChildAdded:Connect(function(a1)
                            -- Line: 690
                            -- upvalues: _killCrossingJoint (upval), part (upval)
                            _killCrossingJoint(a1, part)
                        end))
                    )
                end

                return
            end

            if a1_2.Name ~= "QhassisWeld" then
                _killCrossingJoint(a1_2, part)
                return
            end

            a1_2.Enabled = false
            a1.weld = a1_2
        end),
        ((part:GetPropertyChangedSignal("Anchored")):Connect(function() -- Line: 695; upvalues: part (val)
            if not part.Anchored then
                part.Anchored = true
            end
        end)),
    }

    for i2, i3 in ipairs(part:GetChildren()) do
        if i3:IsA("BasePart") and not _isRuntimeRigPart(i3.Name) then
            table.insert(
                a1._claimConns,
                (i3.ChildAdded:Connect(function(a1) -- Line: 703; upvalues: _killCrossingJoint (upval), part (val)
                    _killCrossingJoint(a1, part)
                end))
            )
        end
    end

    for i4, j in ipairs({1, 3, 8}) do
        task.delay(
            j,
            function() -- Line: 710; upvalues: a1 (val), part (val), sweep (val)
                if a1._claimConns and part:IsDescendantOf(game) then
                    sweep()
                end
            end
        )
    end
end

local function _releaseLocalWheel(a1) -- Line: 718
    if a1._claimConns then
        for i, v in ipairs(a1._claimConns) do
            v:Disconnect()
        end

        a1._claimConns = nil
    end

    if a1._castCylinderConn then
        a1._castCylinderConn:Disconnect()

        a1._castCylinderConn = nil
    end

    local part = a1.part
    part.Anchored = false

    for i2, i3 in ipairs(part:GetChildren()) do
        if i3:IsA("JointInstance") and i3.Name == "QhassisWeld" then
            i3.Enabled = true
        end
    end
end

u8.claimLocalWheel = _claimLocalWheel
u8.releaseLocalWheel = _releaseLocalWheel

function u8:restoreWheelRig() -- Line: 743; upvalues: u67 (val), _releaseLocalWheel (val)
    if u67 then
        return
    end

    for i, v in ipairs(self.wheels) do
        _releaseLocalWheel(v)
    end
end

local function _serverOnlyProxyFolder() -- Line: 758; upvalues: u8 (val)
    local CurrentCamera = workspace.CurrentCamera or workspace:FindFirstChildOfClass("Camera")

    if not CurrentCamera then
        if not u8._warnedNoCamera then
            u8._warnedNoCamera = true
            warn("[QhassisV5] no server Camera: bot and wreck wheel proxies will replicate to clients")
        end

        return nil
    end

    local QhassisBotProxies = CurrentCamera:FindFirstChild("QhassisBotProxies")

    if not QhassisBotProxies then
        QhassisBotProxies = Instance.new("Folder")
        QhassisBotProxies.Name = "QhassisBotProxies"
        QhassisBotProxies.Parent = CurrentCamera
    end

    return QhassisBotProxies
end

local function _botProxyParent(a1) -- Line: 776; upvalues: _serverOnlyProxyFolder (val); types: a1: userdata
    if a1:GetAttribute("BOT") ~= true then
        return a1
    end

    return _serverOnlyProxyFolder() or a1
end

function u8:destroyExternalProxies() -- Line: 781
    local _externalProxies = self._externalProxies

    if not _externalProxies then
        return
    end

    self._externalProxies = nil

    if self._proxyCleanupConn then
        self._proxyCleanupConn:Disconnect()

        self._proxyCleanupConn = nil
    end

    for i, v in ipairs(_externalProxies) do
        v:Destroy()
    end
end

function u8:_trackExternalProxies(a2) -- Line: 794; types: self: table, a2: userdata
    local v1 = {}

    for i, v in ipairs(self.wheels) do
        if v.proxy then
            table.insert(v1, v.proxy)
        end
    end

    self._externalProxies = v1

    if self._proxyCleanupConn then
        self._proxyCleanupConn:Disconnect()
    end

    self._proxyCleanupConn = a2.AncestryChanged:Connect(function() -- Line: 804; upvalues: a2 (val), self (val)
        if not a2:IsDescendantOf(game) then
            self:destroyExternalProxies()
        end
    end)

    if not a2:IsDescendantOf(game) then
        self:destroyExternalProxies()
    end
end

function u8:moveProxiesOffline() -- Line: 817; upvalues: u67 (val), _serverOnlyProxyFolder (val)
    if not u67 then
        return false
    end

    if self._externalProxies then
        return true
    end

    local body = self.body and self.body.Parent

    if body and body:IsA("Model") then
        local v1 = _serverOnlyProxyFolder()

        if not v1 then
            return false
        end

        for i, v in ipairs(self.wheels) do
            if v.proxy then
                v.proxy.Parent = v1
            end
        end

        self:_trackExternalProxies(body)

        return true
    end

    return false
end

function u8.setup(a1, a2)
    -- Line: 831
    -- upvalues: u67 (val), findWheelsFolder (val), gatherWheelParts (val), u8 (val), _claimLocalWheel (val)
    -- upvalues: _serverOnlyProxyFolder (val), _ensureBottomOut (val)
    -- types: a1: table, a2: userdata
    local Attachment, Attachment_2, Attribute_2, ObjectValue, Parent, Position, SPRING_DAMPING, SPRING_STIFFNESS,
        SpringConstraint, Weld, Weld_2, isRear, part, radius, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, wheels
    a1.body = a2:WaitForChild("HullNode")
    a2.PrimaryPart = a1.body
    a1.body.Anchored = false

    if u67 then
        local body = a1.body
        ;(body:GetPropertyChangedSignal("Anchored")):Connect(function() -- Line: 838; upvalues: body (val)
            if body.Anchored and body.Parent and body.Parent:GetAttribute("SpawnReleased") then
                body.Anchored = false
            end
        end)
    end

    local HullStr = a2:FindFirstChild("HullStr")
    local v11 = false
    local Value_2 = 0

    if HullStr and HullStr:IsA("StringValue") and HullStr.Value ~= "" then
        local Hull = a2:FindFirstChild("Hull") and a2.Hull:FindFirstChild(HullStr.Value)

        if Hull then
            v11 = Hull:GetAttribute("Wheeled") == true
            local Attribute = Hull:GetAttribute("WheelBottomOutHeightOffset")
                or a2:GetAttribute("WheelBottomOutHeightOffset")
            a1.WHEEL_BOTTOM_OUT_OFFSET = Attribute
            local Config = Hull:FindFirstChild("Config")

            if Config then
                local TrackThickness = Config:FindFirstChild("TrackThickness")

                if TrackThickness then
                    Value_2 = TrackThickness.Value
                end

                local TrackWidth = Config:FindFirstChild("TrackWidth")
                a1._trackWidth = TrackWidth and TrackWidth.Value or 0
            end

            a1._trackThickness = Value_2
            a1._isWheeled = v11
        end
    end

    local v12 = gatherWheelParts(findWheelsFolder(a2), v11)
    local BOT_RAYCAST_SUSPENSION = u8.BOT_RAYCAST_SUSPENSION and a2:GetAttribute("BOT") == true
    local v13 = a1

    for i, v in ipairs(v12) do
        v9 = v:GetAttribute("RestOffset")

        if typeof(v9) ~= "CFrame" then
            v9 = v13.body.CFrame:ToObjectSpace(v.CFrame)
            v:SetAttribute("RestOffset", v9)
        end

        v.CanCollide = false
        v.Massless = true

        for i2, i3 in ipairs(v:GetJoints()) do
            if i3:IsA("JointInstance") or i3:IsA("Constraint") then
                i3:Destroy()
            end
        end

        for i4, j in ipairs(v:GetChildren()) do
            if j:IsA("BasePart") then
                for i5, k in ipairs(j:GetJoints()) do
                    if k:IsA("JointInstance") or k:IsA("Constraint") then
                        k:Destroy()
                    end
                end
            end
        end

        for i6, n in ipairs(v:GetChildren()) do
            if n:IsA("BasePart") then
                n.Massless = true
                n.CanCollide = false
                Weld_2 = Instance.new("Weld")
                Weld_2.Part0 = v
                Weld_2.Part1 = n
                Weld_2.C0 = v.CFrame:ToObjectSpace(n.CFrame)
                Weld_2.Parent = n
            end
        end

        Weld = Instance.new("Weld")
        Weld.Name = "QhassisWeld"
        Weld.Part0 = v13.body
        Weld.Part1 = v
        Weld.C0 = v9
        Weld.Parent = v
        v2 = {}

        if v:GetAttribute("Health") then
            table.insert(v2, v)
        end

        if v:GetAttribute("ModelWheel") == true then
            Parent = v.Parent

            if Parent and Parent:IsA("Model") then
                for i7, m in ipairs(Parent:GetDescendants()) do
                    if m:IsA("BasePart") and m:GetAttribute("Health") ~= nil then
                        table.insert(v2, m)
                    end
                end
            end
        end

        Position = if not (v:GetAttribute("FixedWheel") == true) then
            v9.Position + Vector3.new(0, v13.SPRING_FREE_LENGTH, 0)
        else
            v9.Position
        Attribute_2 = v:GetAttribute("SteerType")

        if Attribute_2 == nil or Attribute_2 == true or Attribute_2 == "Tank" then
            v5 = "Tank"
            v6 = 0
        elseif Attribute_2 == false then
            v5 = "Disabled"
            v6 = 0
        elseif Attribute_2 ~= "Disabled" then
            v8 = tonumber(Attribute_2)

            if not v8 then
                v5 = "Disabled"
                v6 = 0
            else
                v5 = "Ackermann"
                v6 = -v8
            end
        else
            v5 = "Disabled"
            v6 = 0
        end

        v7 = math.max(v.Size.Y, v.Size.Z) / 2

        if v5 == "Tank" and not v4 then
            v7 = v7 + Value_2
        end

        wheels = v13.wheels
        v10 = {
            spinAngle = 0,
            currentSteer = 0,
            currentThrottle = 0,
            currentRegenMul = 1,
            _accumLatVec = Vector3.new(0, 0, 0),
            _accumLongForce = 0,
            tankBrake = 0,
            part = v,
            localOffset = Position,
            restC0 = v9,
            restRotation = v9 - v9.Position,
            _raycastOnly = BOT_RAYCAST_SUSPENSION,
            weld = Weld,
            radius = v7,
            currentLen = if not v4 then v13.SUSPENSION_REST else 0,
            side = if not (0 <= v9.Position.X) then -1 else 1,
            isRear = 0 < v9.Position.Z,
            useSphereCast = v3,
            isModelWheel = v3,
            steerMode = v5,
            ackConvZ = v6,
            powered = v:GetAttribute("Powered") ~= false,
            fixedWheel = v4,
            healthParts = v2,
        }
        wheels[i] = v10
        isRear = v13.wheels[i].isRear

        v:SetAttribute("RearWheel", isRear)

        if not u67 then
            _claimLocalWheel(v13.wheels[i])
        end
    end

    for i8, i52 in ipairs(v13.body:GetChildren()) do
        if i52:IsA("VectorForce") then
            i52.Force = Vector3.new(0, 0, 0)
            i52.Enabled = false
        end
    end

    v13.rayParams = RaycastParams.new()
    v13.rayParams.ExcludeInstances = {v1, workspace.VehiclesSim, workspace.Crates}
    v13.rayParams.CollisionGroup = "5WHEELSSERVER"
    v13.rayParams.IgnoreWater = true
    v12 = v1:GetAttribute("BOT") == true and _serverOnlyProxyFolder() or v1

    for i9, i62 in ipairs(v13.wheels) do
        if not i62.fixedWheel then
            part = i62.part
            v11 = Instance.new("Part")
            v11.Name = part.Name .. "_Proxy"
            v11.Size = Vector3.new(0.5, 0.5, 0.5)
            v11.Transparency = 1
            v11.CanCollide = false
            v11.CanQuery = false
            v11.CanTouch = false
            v11.Anchored = true
            v11.CFrame = v13.body.CFrame * CFrame.new(i62.restC0.Position)
            v11.Parent = v12
            ObjectValue = Instance.new("ObjectValue")
            ObjectValue.Name = "ProxyRef"
            ObjectValue.Value = v11
            ObjectValue.Parent = part
            Attachment = Instance.new("Attachment")
            Attachment.Name = part.Name .. "_BodyAtt"
            Attachment.CFrame = CFrame.new(i62.localOffset)
            Attachment.Parent = v13.body
            Attachment_2 = Instance.new("Attachment")
            Attachment_2.Name = part.Name .. "_ProxyAtt"
            Attachment_2.Parent = v11
            SpringConstraint = Instance.new("SpringConstraint")
            SpringConstraint.Name = part.Name .. "_Spring"
            SpringConstraint.Attachment0 = Attachment
            SpringConstraint.Attachment1 = Attachment_2
            SPRING_STIFFNESS = if not i62.fixedWheel then
                v13.SPRING_STIFFNESS
            else
                v13.SPRING_STIFFNESS * 10
            SpringConstraint.Stiffness = SPRING_STIFFNESS
            SPRING_DAMPING = if not i62.fixedWheel then
                v13.SPRING_DAMPING
            else
                v13.SPRING_DAMPING * 10
            SpringConstraint.Damping = SPRING_DAMPING
            radius = if not i62.fixedWheel then
                v13.SUSPENSION_REST + i62.radius
            else
                i62.radius
            SpringConstraint.MaxForce = SPRING_STIFFNESS * radius * v13.SPRING_MAX_FORCE_MUL
            SpringConstraint.FreeLength = radius
            SpringConstraint.LimitsEnabled = false
            SpringConstraint.Parent = v11
            i62.proxy = v11
            i62.bodyAttach = Attachment
            i62.proxyAttach = Attachment_2
            i62.spring = SpringConstraint

            _ensureBottomOut(v13, i62)
        end
    end

    if v12 ~= v1 then
        v13:_trackExternalProxies(v1)
    end

    return v13.body, v13.wheels
end

function u8.init(a1, a2)
    -- Line: 1050
    -- upvalues: findWheelsFolder (val), gatherWheelParts (val), u8 (val), u67 (val), _claimLocalWheel (val)
    -- types: a1: table, a2: userdata
    local Attachment0, Attribute_2, Attribute_3, Parent, Position, ProxyRef, Value_4, isRear, v1, v2, v3, v4, v5, v6,
        v7, v8, v9, v10, v11, v12, v13, wheels
    a1.body = a2:WaitForChild("HullNode")

    for i, v in ipairs(a1.body:GetChildren()) do
        if v:IsA("VectorForce") then
            v.Force = Vector3.new(0, 0, 0)
            v.Enabled = false
        end
    end

    local HullStr = a2:FindFirstChild("HullStr")
    local v14 = false
    local Value_2 = 0

    if HullStr and HullStr:IsA("StringValue") and HullStr.Value ~= "" then
        local Hull = a2:FindFirstChild("Hull") and a2.Hull:FindFirstChild(HullStr.Value)

        if Hull then
            v14 = Hull:GetAttribute("Wheeled") == true
            local Attribute = Hull:GetAttribute("WheelBottomOutHeightOffset")
                or a2:GetAttribute("WheelBottomOutHeightOffset")
            a1.WHEEL_BOTTOM_OUT_OFFSET = Attribute
            local Config = Hull:FindFirstChild("Config")

            if Config then
                local TrackThickness = Config:FindFirstChild("TrackThickness")

                if TrackThickness then
                    Value_2 = TrackThickness.Value
                end

                local TrackWidth = Config:FindFirstChild("TrackWidth")
                a1._trackWidth = TrackWidth and TrackWidth.Value or 0
            end

            a1._trackThickness = Value_2
            a1._isWheeled = v14
        end
    end

    local v15 = gatherWheelParts(findWheelsFolder(a2), v14)
    local BOT_RAYCAST_SUSPENSION = u8.BOT_RAYCAST_SUSPENSION and a2:GetAttribute("BOT") == true
    a1.rayParams = RaycastParams.new()
    a1.rayParams.ExcludeInstances = {a2, workspace.VehiclesSim, workspace.Crates}
    a1.rayParams.CollisionGroup = "5WHEELS"
    a1.rayParams.IgnoreWater = true

    for i2, i3 in ipairs(v15) do
        v7 = i3:FindFirstChild("QhassisWeld")

        if v7 then
            Attribute_2 = i3:GetAttribute("RestOffset")

            if Attribute_2 then
                Position = Attribute_2.Position
                v1 = Attribute_2 - Position
                v3 = if not (i3:GetAttribute("FixedWheel") == true) then
                    Position + Vector3.new(0, a1.SPRING_FREE_LENGTH, 0)
                else
                    Position
                v4 = {}

                if i3:GetAttribute("Health") then
                    table.insert(v4, i3)
                end

                if i3:GetAttribute("ModelWheel") == true then
                    Parent = i3.Parent

                    if Parent and Parent:IsA("Model") then
                        for i4, j in ipairs(Parent:GetDescendants()) do
                            if j:IsA("BasePart") and j:GetAttribute("Health") ~= nil then
                                table.insert(v4, j)
                            end
                        end
                    end
                end

                ProxyRef = i3:FindFirstChild("ProxyRef")
                Value_4 = ProxyRef and ProxyRef.Value
                v6 = Value_4 and Value_4:FindFirstChild(i3.Name .. "_ProxyAtt")
                v8 = Value_4 and Value_4:FindFirstChild(i3.Name .. "_Spring")
                Attachment0 = v8 and v8.Attachment0
                Attribute_3 = i3:GetAttribute("SteerType")

                if Attribute_3 == nil or Attribute_3 == true or Attribute_3 == "Tank" then
                    v9 = "Tank"
                    v10 = 0
                elseif Attribute_3 == false then
                    v9 = "Disabled"
                    v10 = 0
                elseif Attribute_3 ~= "Disabled" then
                    v12 = tonumber(Attribute_3)

                    if not v12 then
                        v9 = "Disabled"
                        v10 = 0
                    else
                        v9 = "Ackermann"
                        v10 = -v12
                    end
                else
                    v9 = "Disabled"
                    v10 = 0
                end

                v11 = math.max(i3.Size.Y, i3.Size.Z) / 2

                if v9 == "Tank" and not v2 then
                    v11 = v11 + Value_2
                end

                wheels = a1.wheels
                v13 = {
                    spinAngle = 0,
                    currentSteer = 0,
                    currentThrottle = 0,
                    currentRegenMul = 1,
                    _accumLatVec = Vector3.new(0, 0, 0),
                    _accumLongForce = 0,
                    tankBrake = 0,
                    part = i3,
                    localOffset = v3,
                    restC0 = Attribute_2,
                    restRotation = v1,
                    _raycastOnly = BOT_RAYCAST_SUSPENSION,
                    weld = v7,
                    radius = v11,
                    currentLen = if not v2 then a1.SUSPENSION_REST else 0,
                    side = if not (0 <= Position.X) then -1 else 1,
                    isRear = 0 < Position.Z,
                    useSphereCast = v5,
                    isModelWheel = v5,
                    steerMode = v9,
                    ackConvZ = v10,
                    powered = i3:GetAttribute("Powered") ~= false,
                    fixedWheel = v2,
                    healthParts = v4,
                    proxy = Value_4,
                    bodyAttach = Attachment0,
                    proxyAttach = v6,
                    spring = v8,
                }
                wheels[i2] = v13
                isRear = a1.wheels[i2].isRear

                i3:SetAttribute("RearWheel", isRear)

                if not u67 then
                    _claimLocalWheel(a1.wheels[i2])
                end

                if not v2 then
                    v13 = i3.Name .. "_BottomOut"
                    v11 = i3:FindFirstChild(v13)

                    if v11 then
                        a1.wheels[i2]._bottomOut = v11
                        v12 = a1.wheels[i2]
                        v12._bottomOutWeld = v11:FindFirstChild("BottomOutWeld")
                    end
                end

                if not v2 then
                    v10 = Instance.new("Attachment")
                    v10.Name = i3.Name .. "_ForceAtt"
                    v10.CFrame = CFrame.new(Position)
                    v10.Parent = a1.body
                    v9 = Instance.new("VectorForce")
                    v9.Name = i3.Name .. "_TireForce"
                    v9.RelativeTo = Enum.ActuatorRelativeTo.World
                    v9.Attachment0 = v10
                    v9.Force = Vector3.new(0, 0, 0)
                    v9.Parent = a1.body
                    a1.wheels[i2].forceAtt = v10
                    a1.wheels[i2].vecForce = v9
                end
            end
        end
    end

    v15 = {}

    for i5, k in ipairs(a1.wheels) do
        if k then
            table.insert(v15, k)
        end
    end

    a1.wheels = v15

    if not u67 and not a1._rigRestoreConn then
        a1._rigRestoreConn = a1.body.AncestryChanged:Connect(function() -- Line: 1208; upvalues: a1 (val)
            if not a1.body:IsDescendantOf(game) then
                a1:restoreWheelRig()
            end
        end)
    end

    return a1.body, a1.wheels
end

function u8:_hideGapDebug() -- Line: 1218
    if self._gapDebugParts then
        for k, v in pairs(self._gapDebugParts) do
            v.Transparency = 1
        end
    end

    if self._gapArrows then
        for k2, i in pairs(self._gapArrows) do
            i.shaft.Visible = false
            i.head.Visible = false
        end
    end

    self._gapDebugVisible = false
end

function u8:_buildTrackChains() -- Line: 1233
    local v1, v2
    local v3 = {}
    local v4 = self

    for i, v in ipairs(self.wheels) do
        if v.steerMode == "Tank" and v.part.Name ~= "WheelRoller" then
            v2 = v3[if not (v.side < 0) then "R" else "L"]

            if not v2 then
                v3[v1] = {}
            end

            table.insert(v2, v)
        end
    end

    for k, i2 in pairs(v3) do
        table.sort(
            i2,
            function(a1, a2) -- Line: 1246
                return a1.localOffset.Z < a2.localOffset.Z
            end
        )
    end

    v4._trackChains = v3
    v4._trackChainCount = #v4.wheels
end

function u8._drawGapDebug(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 1252
    -- upvalues: _getGapDebugPart (val), u76 (val), _getGapArrow (val)
    -- types: a1: table, a2: string, a3: userdata, a4: vector, a5: vector?, a6: boolean, a7: vector, a8: number
    local v1 = _getGapDebugPart(a1, a2)
    v1.Size = a4
    v1.Transparency = 0.5

    if not a5 then
        v1.CFrame = a3
        v1.Color = u76.miss
    else
        v1.CFrame = (CFrame.new(a5)) * a3.Rotation
        local bridge = if not a6 then u76.flat else u76.bridge
        v1.Color = bridge
    end

    v1 = _getGapArrow(a1, a2)
    local Magnitude = a7.Magnitude

    if a5 and Magnitude > 1 then
        local v2 = a7 / Magnitude
        local v3 = math.max(Magnitude * a8 - 0.5, 0.1)
        local v4 = a5 + v2 * (v3 * 0.5)
        local v5 = a5 + v2 * v3
        local v6 = if not (0.99 < (math.abs(v2.Y))) then
            Vector3.new(0, 1, 0)
        else
            Vector3.new(1, 0, 0)
        v1.shaft.Size = Vector3.new(0.15, 0.15, v3)
        v1.shaft.CFrame = CFrame.lookAt(v4, v5, v6)
        v1.shaft.Visible = true
        v1.head.CFrame = CFrame.lookAt(v5, v5 + v2, v6)
        v1.head.Visible = true

        return
    end

    v1.shaft.Visible = false
    v1.head.Visible = false
end

local function _liftedForFill(a1) -- Line: 1284; upvalues: u8 (val)
    return not a1.fixedWheel
        and not a1._grounded and u8.TRACK_AIRBORNE_DWELL <= (a1._airborneTime or 0)
end

function u8:_castTrackGaps(a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13)
    -- Line: 1290
    -- upvalues: u8 (val), u0 (val)
    -- types: self: table, a2: userdata, a3: vector, a4: userdata, a5: number, a6: vector, a7: vector, a8: vector
    -- types: a9: number?, a10: number?, a11: number?, a12: number?, a13: number?
    local Magnitude, Normal, radius, radius_2, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16,
        v17, v18, v19, v20, v21, v22, v23, v24, v25
    local _trackChains = self._trackChains

    if not _trackChains then
        return
    end

    if not u8.DEBUG_CAST_VIS then
        local _qhassisV5Debug = shared._qhassisV5Debug
        v1 = false

        if _qhassisV5Debug ~= nil then
            v1 = false

            if _qhassisV5Debug.isEnabled ~= nil then
                v1 = _qhassisV5Debug:isEnabled() == true
            end
        end
    else
        v1 = true
    end

    local v26 = a11 or 0.0002
    local v27 = a13 or 0
    local TRACK_BLOCKCAST_BOTS = u8.TRACK_BLOCKCAST_BOTS
    local _trackThickness = if not self._trackThickness then
        0.5
    else
        if not (0 < self._trackThickness) then 0.5 else self._trackThickness
    local _trackWidth = self._trackWidth

    math.max(a3.Y, 0.5)

    local LookVector = a2.LookVector
    local v28 = a10 or 1
    local v29 = math.clamp(a9 or 0, -1, 1)
    local body = self.body
    local v30 = 1

    if v29 ~= 0 and a12 and a12 > 0 then
        v30 = math.clamp((a12 - (a6:Dot(LookVector)) * (if not (v29 > 0) then -1 else 1)) / (0.15 * a12), 0, 1)
    end

    local v31 = 1

    if 0 < u8.TRACK_TRACTION_SPEED then
        v31 = math.clamp(1 - (math.abs((a6:Dot(LookVector)))) / u8.TRACK_TRACTION_SPEED, 0, 1)
    end

    local TRACK_DEBUG_PRINT = u8.TRACK_DEBUG_PRINT
    local v32 = 0
    local v33 = 0
    local v34 = 0
    local v35 = -1
    local v36 = "-"
    local v37 = 0
    local v38 = 0
    local v39 = (1 / 0)
    local v40 = (-1 / 0)
    local v41 = 0

    if self._gapDebugVisible then
        self:_hideGapDebug()
    end

    if not self._gapRigSwept then
        self._gapRigSwept = true

        for i, v in ipairs(self.body:GetChildren()) do
            if string.find(v.Name, "TrackGap", 1, true) == 1 then
                v:Destroy()
            end
        end
    end

    local v42, v43, v44, v45, v46, v47, v48, v49, v50 = self, a6, a12, a2, a3, a4, a5, a7, a8

    for k, i2 in pairs(_trackChains) do
        v2 = #i2 - 1

        for j = 1, v2 do
            v3 = i2[j]
            v4 = i2[j + 1]

            if not v3._raycastOnly or TRACK_BLOCKCAST_BOTS then
                v5 = v42._trackThickness or 0
                radius = if not v3.fixedWheel then v3.radius else v3.radius + v5
                radius_2 = if not v4.fixedWheel then v4.radius else v4.radius + v5
                v5 = math.min(v3.currentLen, v42.SUSPENSION_MAX)
                v8 = math.min(v4.currentLen, v42.SUSPENSION_MAX)
                v9 = v45 * (v3.localOffset - Vector3.new(0, v5 + radius, 0))
                v8 = v45 * (v4.localOffset - Vector3.new(0, v8 + radius_2, 0)) - v9
                Magnitude = v8.Magnitude

                if not (Magnitude < 0.05) then
                    v10 = v8 / Magnitude
                    v11 = (radius + radius_2) * 0.5
                    v7 = if not _trackWidth or not (_trackWidth > 0) then
                        math.min(v3.part.Size.X, u8.MAX_WHEEL_CAST_WIDTH)
                    else
                        _trackWidth

                    if v7 <= 0 then
                        v7 = v11
                    end

                    v6 = v45 * ((v3.localOffset + v4.localOffset) * 0.5)
                    v12 = v6 + v46 * v11
                    v13 = -v46 * (v42.SUSPENSION_MAX + v11 * 2)
                    v14 = Vector3.new(v7, _trackThickness, Magnitude)
                    v7 = CFrame.lookAt(v12, v12 + v10, v46)
                    v16 = if not v3._raycastOnly then
                        workspace:Blockcast(v7, v14, v13, v47)
                    else
                        workspace:Raycast(v12, v13, v47)
                    v15 = if not v16 then
                        v16
                    else
                        if not u0[v16.Instance.CollisionGroup] then v16 else nil

                    if TRACK_DEBUG_PRINT then
                        v37 = v37 + 1
                    end

                    v13 = false
                    v16 = Vector3.new(0, 0, 0)
                    v17 = if not v15 then nil else v12 - v46 * v15.Distance
                    v12 = v42.SPRING_STIFFNESS
                        * (v42.SPRING_FREE_LENGTH + v42.SPRING_LENGTH_OFFSET + v11)
                        * v42.SPRING_MAX_FORCE_MUL

                    if v15 then
                        v18 = v9
                            + v8
                                * math.clamp((v15.Position - v9):Dot(v10) / Magnitude, 0, 1)
                        Normal = v15.Normal

                        if Normal.Y < 0.1 then
                            Normal = Vector3.new(0, 1, 0)
                        end

                        v19 = (v15.Position - v18):Dot(Normal)

                        if TRACK_DEBUG_PRINT then
                            v38 = v38 + 1

                            if v19 < v39 then
                                v39 = v19
                            end

                            if v40 < v19 then
                                v40 = v19
                            end
                        end

                        v18 = 0

                        if not v3.fixedWheel
                            and not v3._grounded
                            and u8.TRACK_AIRBORNE_DWELL <= (v3._airborneTime or 0) then
                            v18 = v18 + 1
                        end

                        if not v4.fixedWheel
                            and not v4._grounded
                            and u8.TRACK_AIRBORNE_DWELL <= (v4._airborneTime or 0) then
                            v18 = v18 + 1
                        end

                        v20 = v18 / 2
                        v21 = u8.WALL_NORMAL_MIN <= v15.Normal.Y and v19 > 0
                        v22 = v18 and -u8.TRACK_CONTACT_BAND <= v19
                        v18 = 0

                        if v21 then
                            v13 = true
                            v23 = math.min(v19, v12 / v42.SPRING_STIFFNESS)
                            v25 = (v43 + v49:Cross(v6 - v50)):Dot(Normal)
                            v23 = math.min((math.clamp(v42.SPRING_STIFFNESS * v23 - v42.SPRING_DAMPING * v25, 0, v12)) * v48, body.AssemblyMass * (math.max(u8.TRACK_SUPPORT_EJECT_SPEED - v25, 0)))

                            if v23 > 0 then
                                body:ApplyImpulseAtPosition(Normal * v23, v6)
                            end

                            v18 = if not (v48 > 0) then 0 else v23 / v48
                        end

                        v23 = Vector3.new(0, 0, 0)

                        if v22 and v20 > 0 and v29 ~= 0 and v30 > 0 and v31 > 0 then
                            v24 = LookVector - Normal * LookVector:Dot(Normal)

                            if 0.001 < v24.Magnitude then
                                v23 = v24.Unit
                                    * (v29 * (v27 * v20) * v28 * v30 * v31
                                        * u8.TRACK_TRACTION_SCALE)
                            end
                        end

                        if 0 < v23.Magnitude then
                            body:ApplyImpulseAtPosition(v23 * v48, v17)

                            v13 = true
                        end

                        v16 = Normal * v18 + v23

                        if TRACK_DEBUG_PRINT then
                            if v21 or 0 < v23.Magnitude then
                                v32 = v32 + 1
                                v22 = v18 * Normal:Dot(LookVector)
                                v24 = v23:Dot(LookVector)
                                v33 = v33 + v22
                                v34 = v34 + v24
                                v41 = v41 + v23.Magnitude

                                if v35 < v19 then
                                    v35 = v19
                                    v36 = string.format("%s%d d=%.2f nrm=(%.2f,%.2f,%.2f) sup=%.0f supFwd=%.0f drv=%.0f drvFwd=%.0f airb=%.2f", k, j, v19, Normal.X, Normal.Y, Normal.Z, v18, v22, v23.Magnitude, v24, v20)
                                end
                            end
                        end
                    end

                    if v1 then
                        v42:_drawGapDebug(k .. j, v7, v14, v17, v13, v16, v26)
                    end
                end
            end
        end
    end

    if v1 then
        v42._gapDebugVisible = true
    end

    if TRACK_DEBUG_PRINT then
        local v51 = os.clock() - (v42._trackDbgLast or 0)

        if v51 > 0.3 then
            v42._trackDbgLast = os.clock()
            v35 = v43:Dot(LookVector)
            v51 = 0
            local v52 = 0
            local v53 = 0
            local v54 = 0

            for k2, k3 in pairs(_trackChains) do
                for i3, n in ipairs(k3) do
                    if not n.fixedWheel then
                        v51 = v51 + 1

                        if n._grounded then
                            v52 = v52 + 1
                        end

                        if not n.fixedWheel
                            and not n._grounded
                            and u8.TRACK_AIRBORNE_DWELL <= (n._airborneTime or 0) then
                            v54 = v54 + 1
                        end
                    else
                        v53 = v53 + 1
                    end
                end
            end

            v28 = if not (v38 > 0) then 0 else v40
            local _print = print
            local format = string.format
            v3 = tostring(v44)
            v7 = v42.hullAimElevation or 0
            v11 = v51 - v52
            v22 = v42._dbgACreepRaw or 0
            v23 = v42._dbgACreepApp or 0

            _print(format("[TrackGap] spd=%.1f maxSpd=%s drvScale=%.2f crawl=%.2f thr=%.2f hullAim=%.2f wW=%.0f | wheels=%d grnd=%d air=%d hung=%d fixed=%d | gaps=%d hit=%d bridge=%d delta=[%.2f..%.2f] | supFwd=%.0f drvFwd=%.0f drvMag=%.0f | antiCreep raw=%.0f app=%.0f | %s", v35, v3, v30, v31, v29, v7, v27, v51, v52, v11, v54, v53, v37, v38, v32, if not (v38 > 0) then 0 else v39, v28, v33, v34, v41, v22, v23, v36))
        end
    end
end

function u8.step(a1, a2, a3, a4, a5, a6)
    -- Line: 1483
    -- upvalues: u67 (val), castWheel (val), u8 (val), u0 (val)
    -- types: a1: table, a2: number, a3: number?, a4: number?, a5: number?, a6: number?
    local Distance, Magnitude, Normal, Normal_2, Unit, _healthDestroyed, _probeSunk, _targetSteer, currentLen_3,
        currentSteer, radius, refreshHealth, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16,
        v17, v18, v19, v20, v21
    local v22 = a3 or 0
    local v23 = a4 or 1
    local Gravity = workspace.Gravity
    a1._gravityCheckTimer = (a1._gravityCheckTimer or 0) + a2

    if 1 <= a1._gravityCheckTimer then
        a1._gravityCheckTimer = 0
        a1.DROOP_SPEED = workspace.Gravity / 7
    end

    local body = a1.body
    local wheels = a1.wheels
    local rayParams = a1.rayParams

    if u67 and not a1._deadOffline then
        local Parent = body.Parent

        if Parent and Parent:GetAttribute("Dead") == true then
            a1._deadOffline = true
            a1:moveProxiesOffline()

            if body:GetAttribute("TrackSpeedLeft") ~= nil then
                body:SetAttribute("TrackSpeedLeft", 0)
                body:SetAttribute("TrackSpeedRight", 0)
            end

            for i, v in ipairs(wheels) do
                v._raycastOnly = true
            end
        end
    end

    local CFrame_2 = body.CFrame
    local AssemblyLinearVelocity = body.AssemblyLinearVelocity
    local AssemblyAngularVelocity = body.AssemblyAngularVelocity
    local AssemblyCenterOfMass = body.AssemblyCenterOfMass
    local vehicleMass = if not (0 < a1.vehicleMass) then body.AssemblyMass else a1.vehicleMass
    local UpVector = CFrame_2.UpVector
    local LookVector = CFrame_2.LookVector
    local v24 = math.max(UpVector.Y, 0.5)
    local v25 = AssemblyLinearVelocity * (a2 * 0.5)
    a1._predOffset = v25
    local SUSPENSION_MAX = a1.SUSPENSION_MAX
    local SUSPENSION_REST = a1.SUSPENSION_REST
    local v26 = 0

    for i2, i3 in ipairs(wheels) do
        if not i3.fixedWheel then
            v26 = v26 + 1
        end
    end

    if v26 == 0 then
        v26 = 1
    end

    local v27 = vehicleMass / v26
    local v28 = 0
    local v29 = 0
    local v30, v31, v32, v33 = a1, a2, a5, a6

    for i4, j in ipairs(wheels) do
        if not j.fixedWheel then
            v4 = CFrame_2 * j.localOffset
            v5 = v4 + v25
            v6 = AssemblyLinearVelocity + AssemblyAngularVelocity:Cross(v4 - AssemblyCenterOfMass)
            v7 = SUSPENSION_MAX

            if v30.hullAimElevation ~= 0 then
                v9 = -math.tan((math.clamp(v30.hullAimElevation, -1.4, 1.4)))
                    * (j.localOffset.Z - v30:_hullAimPivotZ())

                if v9 > 0 then
                    v7 = v7 + v9
                end
            end

            radius = j.radius
            v9 = v5 + UpVector * radius
            v5 = v7 + j.radius * 2
            v12 = -UpVector * v5
            v10 = castWheel(j, v9, v12, rayParams, CFrame_2)
            Distance = nil

            if not v10 then
                currentLen_3 = v7
            else
                Distance = v10.Distance

                if j._raycastOnly then
                    Distance = Distance - j.radius
                end

                currentLen_3 = math.clamp(Distance - radius, 0, v7)
            end

            if v10 then
                v12 = v10.Normal.Y < u8.WALL_NORMAL_MIN
                v13 = false

                if j.currentLen <= SUSPENSION_REST + 0.1 then
                    v14 = j.currentLen - currentLen_3
                    v13 = SUSPENSION_REST * u8.MAX_BUMP_FRAC < v14
                end

                v14 = j.currentLen + radius - Distance
                v16 = math.max(j.radius * u8.MAX_CLIMB_FRAC, v30.DROOP_EXTENSION + 0.25)
                    < v14

                if v12 or v13 or v16 then
                    v15 = os.clock()

                    if not j._raycastOnly or not j._probeAt then
                        v14 = j.radius + 4
                        v17 = v4 + UpVector * v14
                        v19 = workspace:Raycast(v17, -UpVector * (v5 + v14), rayParams)
                        v18 = if not v19 then
                            v19
                        else
                            if not u0[v19.Instance.CollisionGroup] then v19 else nil
                        _probeSunk = false

                        if v18 then
                            _probeSunk = 0.15
                                < ((v18.Position - (v4 - UpVector * (j.currentLen + j.radius))):Dot(UpVector))
                        end

                        j._probeAt = v15
                        j._probeSunk = _probeSunk
                    else
                        v17 = v15 - j._probeAt

                        if not (v17 < 0.5) then
                            v14 = j.radius + 4
                            v17 = v4 + UpVector * v14
                            v19 = workspace:Raycast(v17, -UpVector * (v5 + v14), rayParams)
                            v18 = if not v19 then
                                v19
                            else
                                if not u0[v19.Instance.CollisionGroup] then v19 else nil
                            _probeSunk = false

                            if v18 then
                                _probeSunk = 0.15
                                    < ((v18.Position - (v4 - UpVector * (j.currentLen + j.radius))):Dot(UpVector))
                            end

                            j._probeAt = v15
                            j._probeSunk = _probeSunk
                        else
                            _probeSunk = j._probeSunk
                        end
                    end

                    if not _probeSunk then
                        currentLen_3 = j.currentLen
                    end
                end
            end

            if not (j.currentLen < currentLen_3) then
                j.currentLen = currentLen_3
            else
                v14 = j.currentLen + v30.DROOP_SPEED * v31
                j.currentLen = math.min(currentLen_3, v14)
            end

            j._grounded = false
            j._normalMag = 0
            j._contactPos = v4
            j._hitNormal = UpVector
            j._hitMaterial = Enum.Material.Plastic
            j._hitPart = nil

            if j.suspVForce then
                j.suspVForce.Force = Vector3.new(0, 0, 0)
            end

            _healthDestroyed = false

            if j.steerMode ~= "Tank" and not j.fixedWheel then
                if not j._healthWatchInit then
                    j._healthWatchInit = true

                    function refreshHealth() -- Line: 1645; upvalues: j (val)
                        local Attribute
                        local v1 = false

                        for i, v in ipairs(j.healthParts) do
                            Attribute = v:GetAttribute("Health")

                            if Attribute and Attribute <= 0 then
                                v1 = true
                                break
                            end
                        end

                        j._healthDestroyed = v1
                    end

                    refreshHealth()

                    for i5, k in ipairs(j.healthParts) do
                        (k:GetAttributeChangedSignal("Health")):Connect(refreshHealth)
                    end
                end

                _healthDestroyed = j._healthDestroyed
            end

            j._destroyed = _healthDestroyed

            if not v10 then
                if j.spring then
                    j.spring.MaxForce = 0
                end

                if j.proxy then
                    j.proxy.CFrame = CFrame.new(v4 - UpVector * (j.currentLen + j.radius + v30.SPRING_DEPTH))
                end
            else
                Normal = v10.Normal

                if Normal.Y < 0.1 then
                    Normal = UpVector
                end

                v13 = v4 - Normal * (currentLen_3 + j.radius + v30.SPRING_DEPTH)
                j._contactPos = v9 - UpVector * (Distance + j.radius) - v25
                j._hitNormal = v10.Normal
                j._hitMaterial = v10.Material
                j._hitPart = v10.Instance
                v12 = 0

                if v30.hullAimElevation ~= 0 then
                    v12 = -math.tan(v30.hullAimElevation) * j.localOffset.Z
                end

                v14 = v30.SPRING_FREE_LENGTH + v30.SPRING_LENGTH_OFFSET + j.radius
                    + v30.SPRING_DEPTH
                    + v12

                if _healthDestroyed then
                    v14 = v14 - j.radius * 0.4
                end

                Magnitude = (v4 - v13).Magnitude

                if currentLen_3 < v7 then
                    v28 = v28 + 1
                    j._grounded = true
                    v14 = v27 * Gravity
                    v29 = v29 + v14
                    j._normalMag = v14

                    if v30.SPRING_IMPULSE_MODE or v30.SUSPENSION_VECTORFORCE_MODE then
                        v13 = v30.SUSPENSION_REST + v30.SPRING_LENGTH_OFFSET + v12
                            - currentLen_3

                        if v13 > 0 then
                            Normal_2 = v10.Normal

                            if Normal_2.Y < 0.1 then
                                Normal_2 = Vector3.new(0, 1, 0)
                            end

                            v15 = v6:Dot(Normal_2)
                            v16 = math.clamp((v30.SPRING_STIFFNESS * v13 - v30.SPRING_DAMPING * v15) / v24, 0, v30.SPRING_STIFFNESS * (v30.SPRING_FREE_LENGTH + v30.SPRING_LENGTH_OFFSET + j.radius) * v30.SPRING_MAX_FORCE_MUL)

                            if v30.SPRING_IMPULSE_MODE then
                                body:ApplyImpulseAtPosition(Normal_2 * (v16 * v31), v4)
                            elseif j.suspVForce then
                                j.suspVForce.Force = Normal_2 * v16
                            end
                        end
                    end
                end
            end

            if not j._grounded then
                j._airborneTime = (j._airborneTime or 0) + v31
            else
                j._airborneTime = 0
            end

            v11 = v6:Dot(LookVector)
            j._groundSpinRate = v11 / j.radius

            if not _healthDestroyed and 0.05 < (math.abs(v11)) then
                j.spinAngle = j.spinAngle - j._groundSpinRate * v31
            end
        else
            j._grounded = false
            j._normalMag = 0
            j._steerAngle = 0
            j._targetSteer = 0
        end
    end

    if not u8.USE_TRACK_BLOCKCAST then
        if v30._gapDebugVisible then
            v30:_hideGapDebug()
        end
    elseif not v30._isWheeled then
        if not v30._trackChains or v30._trackChainCount ~= #wheels then
            v30:_buildTrackChains()
        end

        v27 = vehicleMass * Gravity / v26
        v30:_castTrackGaps(CFrame_2, UpVector, rayParams, v31, AssemblyLinearVelocity, AssemblyAngularVelocity, AssemblyCenterOfMass, v32, v23, 3 / (math.max(v27, 1)), v33, v27)
    elseif v30._gapDebugVisible then
        v30:_hideGapDebug()
    end

    v26 = math.abs((AssemblyLinearVelocity:Dot(LookVector)))
    v25 = v23 * v30.STEER_GRIP_SCALE * v30.REF_GRAVITY
    local v34 = if not (v25 > 0) then (1 / 0) else v26 * v26 / v25
    local v35 = 0
    local v36 = Vector3.new(0, 0, 0)
    local v37 = 0

    for i6, n in ipairs(wheels) do
        if n._grounded and not n.fixedWheel then
            v35 = math.max(v35, (math.abs(n.localOffset.X)))

            if n._contactPos then
                v36 = v36 + n._contactPos
                v37 = v37 + 1
            end
        end
    end

    v25 = 0

    if v35 > 0.05 and v37 > 0 then
        v24 = v30.ROLL_SAFETY
            * (v35
                / (math.max(body:GetAttribute("CoMHeight") or ((AssemblyCenterOfMass - v36 / v37):Dot(UpVector)) * v30.COM_HEIGHT_FUDGE, 0.1)))
            * v30.REF_GRAVITY

        if v24 > 0 then
            v25 = v26 * v26 / v24
        end
    end

    v30._steerRadiusMin = math.max(v34, v25, v30.MIN_STEER_RADIUS)
    local v38 = v22
        + (v22
            / (1 + math.max(v26 - v30.STEER_BASE_SPEED, 0) / v30.STEER_SPEED_FALLOFF)
            - v22)
            * v30.STEER_FALLOFF_MIX
    v26 = false

    for i7, m in ipairs(wheels) do
        v21 = 0

        if m.steerMode == "Ackermann" and not m.fixedWheel then
            v20 = 0
            v4 = 0
            v5 = AssemblyLinearVelocity
                + AssemblyAngularVelocity:Cross((CFrame_2:PointToWorldSpace(m.localOffset)) - AssemblyCenterOfMass)
            v5 = v5 - UpVector * v5:Dot(UpVector)

            if 2 < (v5:Dot(LookVector)) then
                Unit = v5.Unit

                if u8.COUNTERSTEER_ARM_ANGLE
                    < (math.abs((math.atan2((LookVector:Cross(Unit)):Dot(UpVector), (LookVector:Dot(Unit)))) - m.currentSteer)) then
                    v26 = true
                end
            end

            if v38 ~= 0 then
                v5 = math.sign(v38)
                v6 = v30.MIN_TURN_RADIUS / math.abs(v38)
                v7 = if not v30.NO_SPEED_STEER_LIMIT then
                    math.max(v6, v30._steerRadiusMin)
                else
                    v6
                v6 = m.ackConvZ - m.localOffset.Z
                v21 = -v5 * math.atan2(v6, v7 - m.localOffset.X * v5)
            end

            m._targetSteerBase = v21

            if v20 ~= 0 and not m.isRear then
                v6 = v21 * math.sign(v20)

                if v6 >= 0 then
                    v6 = math.sign(v20)
                    v8 = math.clamp(((v20 - v21) * v6 - u8.COUNTERSTEER_ARM_ANGLE) / (0.25 * u8.COUNTERSTEER_ARM_ANGLE), 0, 1)

                    if v8 > 0 then
                        v9 = math.atan2(math.abs(m.ackConvZ - m.localOffset.Z), v30.MIN_TURN_RADIUS)
                        v7 = v6 * math.min((math.abs(v20)) + math.abs(v21), v9)

                        if 0 < (v7 - v21) * v6 then
                            v21 = v21 + (v7 - v21) * v8
                        end
                    end
                end
            end

            if u8.CS_DEBUG then
                v6 = os.clock()

                if 0.25 < v6 - (v30._csDbgT or 0) then
                    if 0.03 < (math.abs(v4)) or 0.03 < (math.abs(v20)) then
                        v30._csDbgT = v6
                        print(string.format("[CS] velAng %+.1f slip %+.1f tgt %+.1f cur %+.1f in %+.2f radMin %.0f", math.deg(v20), math.deg(v4), math.deg(v21), math.deg(m.currentSteer), v38, v30._steerRadiusMin or -1))
                    end
                end
            end
        end

        m._targetSteer = v21
    end

    v30._csExtActive = v26
    v26 = math.max(v30.STEER_TIME or 1, 0.001)
    local v39 = math.max(v30.STEER_RETURN_TIME or 0.3, 0.001)

    if v30._csExtActive then
        v26 = math.max(v26 * u8.COUNTERSTEER_TIME_MULT, 0.001)
        v39 = math.max(v39 * u8.COUNTERSTEER_TIME_MULT, 0.001)
    end

    for i8, i52 in ipairs(wheels) do
        _targetSteer = i52._targetSteer

        if i52.steerMode == "Ackermann" then
            v3 = _targetSteer - i52.currentSteer

            if v3 ~= 0 then
                v2 = math.atan2(math.abs(i52.ackConvZ - i52.localOffset.Z), v30.MIN_TURN_RADIUS)
                currentSteer = i52.currentSteer
                v1 = v31

                if currentSteer ~= 0 then
                    v4 = math.sign(v3)

                    if v4 ~= math.sign(currentSteer) then
                        v38 = true

                        if _targetSteer ~= 0 then
                            v38 = (math.sign(_targetSteer)) ~= math.sign(currentSteer)
                        end

                        v4 = if not v38 then math.abs(v3) else math.abs(currentSteer)
                        v5 = v2 / v39
                        v6 = v4 / v5

                        if not (v1 <= v6) then
                            currentSteer = if not v38 then _targetSteer else 0
                            v1 = v1 - v6
                        else
                            currentSteer = currentSteer + math.sign(v3) * v5 * v1
                            v1 = 0
                        end
                    end
                end

                if v1 > 0 and currentSteer ~= _targetSteer then
                    v4 = _targetSteer - currentSteer
                    v5 = v2 / v26 * v1
                    currentSteer = if not (math.abs(v4) <= v5) then
                        currentSteer + math.sign(v4) * v5
                    else
                        _targetSteer
                end

                i52.currentSteer = currentSteer
            end
        else
            i52.currentSteer = _targetSteer
        end

        i52._steerAngle = i52.currentSteer
    end

    v35 = 0
    v36 = 0
    v37 = 0
    local v40 = 0
    local v41 = 0
    v4 = 0

    for i9, i62 in ipairs(wheels) do
        if i62.steerMode == "Tank" and not i62.fixedWheel then
            if not (i62.side < 0) then
                v40 = v40 + i62.spinAngle
                v4 = v4 + i62.radius
                v41 = v41 + 1
            else
                v35 = v35 + i62.spinAngle
                v37 = v37 + i62.radius
                v36 = v36 + 1
            end
        end
    end

    if v36 > 0 then
        v26 = v35 / v36
        v39 = v37 / v36

        for i10, i72 in ipairs(wheels) do
            if i72.steerMode == "Tank" and i72.side < 0 then
                if not i72.fixedWheel then
                    i72.spinAngle = v26
                else
                    i72.spinAngle = v26 * (v39 / i72.radius)
                end
            end
        end
    end

    if v41 > 0 then
        v5 = v40 / v41
        v6 = v4 / v41

        for i11, i82 in ipairs(wheels) do
            if i82.steerMode == "Tank" and 0 <= i82.side then
                if not i82.fixedWheel then
                    i82.spinAngle = v5
                else
                    i82.spinAngle = v5 * (v6 / i82.radius)
                end
            end
        end
    end

    if v30._lastTankSpinLeft == nil then
        v30._lastTankSpinLeft = 0
        v30._lastTankSpinRight = 0
    end

    v5 = true

    if v30.body:GetAttribute("SkipVisualWheelUpdates") ~= true then
        v5 = v30._deadOffline == true
    end

    if v36 > 0 then
        v6 = v35 / v36
        v7 = v37 / v36
        v8 = (v6 - v30._lastTankSpinLeft) / v31
        v30._lastTankSpinLeft = v6

        if not v5 then
            v30.body:SetAttribute("TrackSpeedLeft", v8 * v7)
        end
    end

    if v41 > 0 then
        v37 = v40 / v41
        v36 = v4 / v41
        v35 = (v37 - v30._lastTankSpinRight) / v31
        v30._lastTankSpinRight = v37

        if not v5 then
            v30.body:SetAttribute("TrackSpeedRight", v35 * v36)
        end
    end

    if not v5 then
        local Position, spinAngle

        for i13, i102 in ipairs(wheels) do
            Position = if not i102.fixedWheel then
                i102.localOffset - Vector3.new(0, i102.currentLen, 0)
            else
                i102.restC0.Position
            spinAngle = i102.spinAngle
            v40 = (CFrame.new(Position)) * CFrame.Angles(0, i102._steerAngle, 0)
                * CFrame.Angles(spinAngle, 0, 0)
                * i102.restRotation

            if not u67 then
                i102._visualC0 = v40
            elseif i102._lastC0 ~= v40 then
                i102.weld.C0 = v40
                i102._lastC0 = v40
            end
        end
    elseif not v30._restPoseSnapped then
        for i12, i92 in ipairs(wheels) do
            if not u67 then
                i92._visualC0 = i92.restC0
            else
                i92.weld.C0 = i92.restC0
            end
        end

        v30._restPoseSnapped = true
    end

    v30:refreshProxies()

    return v28, v29
end

function u8.poseAnchoredWheels(a1) -- Line: 1991; upvalues: u67 (val)
    local _visualC0, v1

    if u67 then
        return
    end

    local body = a1.body

    if not body then
        return
    end

    local wheels = a1.wheels
    local _visualParts = a1._visualParts

    if not _visualParts then
        _visualParts = table.create(#wheels)
        v1 = table.create(#wheels)

        for i, v in ipairs(wheels) do
            table.insert(_visualParts, v.part)
        end

        a1._visualParts = _visualParts
        a1._visualCFs = v1
    elseif #_visualParts ~= #wheels then
        _visualParts = table.create(#wheels)
        v1 = table.create(#wheels)

        for i2, i3 in ipairs(wheels) do
            table.insert(_visualParts, i3.part)
        end

        a1._visualParts = _visualParts
        a1._visualCFs = v1
    end

    local _visualCFs = a1._visualCFs
    local CFrame_2 = body.CFrame

    for i4, j in ipairs(wheels) do
        _visualC0 = j._visualC0 or j.restC0
        _visualCFs[i4] = CFrame_2 * _visualC0
    end

    workspace:BulkMoveTo(_visualParts, _visualCFs, Enum.BulkMoveMode.FireCFrameChanged)
end

function u8.getBody(a1) -- Line: 2014
    return a1.body
end

function u8.getWheels(a1) -- Line: 2018
    return a1.wheels
end

function u8.getRayParams(a1) -- Line: 2022
    return a1.rayParams
end

function u8.enableVectorForceSuspension(a1) -- Line: 2026
    local Attachment, Attachment_2, VectorForce, VectorForce_2
    a1.SUSPENSION_VECTORFORCE_MODE = true
    local v1 = a1

    for i, v in ipairs(a1.wheels) do
        if not v.fixedWheel then
            if not v.vecForce then
                Attachment = Instance.new("Attachment")
                Attachment.Name = v.part.Name .. "_ForceAtt"
                Attachment.CFrame = CFrame.new(v.restC0.Position)
                Attachment.Parent = v1.body
                VectorForce = Instance.new("VectorForce")
                VectorForce.Name = v.part.Name .. "_TireForce"
                VectorForce.RelativeTo = Enum.ActuatorRelativeTo.World
                VectorForce.Attachment0 = Attachment
                VectorForce.Force = Vector3.new(0, 0, 0)
                VectorForce.Parent = v1.body
                v.forceAtt = Attachment
                v.vecForce = VectorForce
            end

            if not v.suspVForce then
                Attachment_2 = Instance.new("Attachment")
                Attachment_2.Name = v.part.Name .. "_SuspAtt"
                Attachment_2.CFrame = CFrame.new(v.localOffset)
                Attachment_2.Parent = v1.body
                VectorForce_2 = Instance.new("VectorForce")
                VectorForce_2.Name = v.part.Name .. "_SuspForce"
                VectorForce_2.RelativeTo = Enum.ActuatorRelativeTo.World
                VectorForce_2.Attachment0 = Attachment_2
                VectorForce_2.Force = Vector3.new(0, 0, 0)
                VectorForce_2.Parent = v1.body
                v.suspAtt = Attachment_2
                v.suspVForce = VectorForce_2
            end
        end
    end
end

function u8.updateSprings(a1) -- Line: 2067
    local Position_2, WHEEL_BOTTOM_OUT_OFFSET, _bottomOutWeld, localOffset, new, v1
    a1:_recalcGeometry()

    local v2 = a1

    for i, v in ipairs(a1.wheels) do
        if v.spring and not v.fixedWheel then
            v1 = v2.SPRING_FREE_LENGTH + v2.SPRING_LENGTH_OFFSET + v.radius
            v.spring.Stiffness = v2.SPRING_STIFFNESS
            v.spring.Damping = v2.SPRING_DAMPING
            v.spring.MaxForce = v2.SPRING_STIFFNESS * v1 * v2.SPRING_MAX_FORCE_MUL
            v.spring.FreeLength = v1 + v2.SPRING_DEPTH
            v.localOffset = v.restC0.Position + Vector3.new(0, v2.SPRING_FREE_LENGTH, 0)

            if v.bodyAttach then
                v.bodyAttach.CFrame = CFrame.new(v.localOffset)
            end

            _bottomOutWeld = v._bottomOutWeld

            if _bottomOutWeld then
                new = CFrame.new
                WHEEL_BOTTOM_OUT_OFFSET = v2.WHEEL_BOTTOM_OUT_OFFSET

                if typeof(WHEEL_BOTTOM_OUT_OFFSET) ~= "number" then
                    localOffset = v.localOffset
                else
                    Position_2 = v.restC0.Position
                    localOffset = Vector3.new(Position_2.X, Position_2.Y + WHEEL_BOTTOM_OUT_OFFSET - v2.SPRING_LENGTH_OFFSET, Position_2.Z)
                end

                _bottomOutWeld.C0 = new(localOffset)
            end

            if v._bottomOut then
                v._bottomOut.CanCollide = true
                v._bottomOut.CanQuery = true
            end
        end
    end

    local radius = if not (#v2.wheels > 0) then 0 else v2.wheels[1].radius
    v2.SPRING_MAX_FORCE = v2.SPRING_STIFFNESS
        * (v2.SPRING_FREE_LENGTH + v2.SPRING_LENGTH_OFFSET + radius)
        * v2.SPRING_MAX_FORCE_MUL
end

local function isFiniteVec(a1) -- Line: 2096; types: a1: vector
    local v1 = false

    if a1.X == a1.X then
        v1 = false

        if a1.Y == a1.Y then
            v1 = false

            if a1.Z == a1.Z then
                v1 = false

                if a1.X ~= (1 / 0) then
                    v1 = false

                    if a1.X ~= (-1 / 0) then
                        v1 = false

                        if a1.Y ~= (1 / 0) then
                            v1 = false

                            if a1.Y ~= (-1 / 0) then
                                v1 = false

                                if a1.Z ~= (1 / 0) then
                                    v1 = a1.Z ~= (-1 / 0)
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    return v1
end

function u8:refreshProxies() -- Line: 2103; upvalues: isFiniteVec (val)
    local SPRING_MAX_FORCE, _hitNormal, v1, v2, v3, v4, v5
    local body = self.body

    if not body or self.SPRING_IMPULSE_MODE then
        return
    end

    local CFrame_2 = body.CFrame
    local v6 = self._predOffset or Vector3.new(0, 0, 0)

    if not isFiniteVec(v6) then
        v6 = Vector3.new(0, 0, 0)
    end

    local v7 = self

    for i, v in ipairs(self.wheels) do
        if not v.fixedWheel and v.proxy and v.spring then
            v4 = CFrame_2 * v.localOffset + v6

            if isFiniteVec(v4) then
                if not v._grounded then
                    if v._lastMaxForce ~= 0 then
                        v.spring.MaxForce = 0
                        v._lastMaxForce = 0
                    end

                    v5 = v4 - Vector3.new(0, 1, 0) * v7.SPRING_DEPTH

                    if isFiniteVec(v5) and v._lastProxyCF ~= v5 then
                        v.proxy.CFrame = CFrame.new(v5)
                        v._lastProxyCF = v5
                    end
                else
                    _hitNormal = v._hitNormal

                    if not _hitNormal or _hitNormal.Y < 0.1 then
                        _hitNormal = Vector3.new(0, 1, 0)
                    end

                    v1 = v4 - _hitNormal * (v.currentLen + v.radius + v7.SPRING_DEPTH)
                    v2 = 0

                    if v7.hullAimElevation ~= 0 then
                        v2 = -math.tan((math.clamp(v7.hullAimElevation, -1.4, 1.4)))
                            * (v.localOffset.Z - v7:_hullAimPivotZ())
                    end

                    v3 = v7.SPRING_FREE_LENGTH + v7.SPRING_LENGTH_OFFSET + v.radius
                        + v7.SPRING_DEPTH
                        + v2

                    if v3 ~= v3 or v3 == (1 / 0) or v3 == (-1 / 0) then
                        v3 = v7.SPRING_FREE_LENGTH + v7.SPRING_LENGTH_OFFSET + v.radius
                            + v7.SPRING_DEPTH
                    end

                    if not (v3 < v.currentLen + v.radius + v7.SPRING_DEPTH)
                        or v7.hullAimElevation ~= 0 then
                        SPRING_MAX_FORCE = if v7.SPRING_IMPULSE_MODE then
                            0
                        else
                            if not v7.SUSPENSION_VECTORFORCE_MODE then v7.SPRING_MAX_FORCE else 0

                        if v._lastMaxForce ~= SPRING_MAX_FORCE then
                            v.spring.MaxForce = SPRING_MAX_FORCE
                            v._lastMaxForce = SPRING_MAX_FORCE
                        end
                    else
                        v1 = v4 - _hitNormal * v3

                        if v._lastMaxForce ~= 0 then
                            v.spring.MaxForce = 0
                            v._lastMaxForce = 0
                        end
                    end

                    if v._lastFreeLen ~= v3 then
                        v.spring.FreeLength = v3
                        v._lastFreeLen = v3
                    end

                    if isFiniteVec(v1) and v._lastProxyCF ~= v1 then
                        v.proxy.CFrame = CFrame.new(v1)
                        v._lastProxyCF = v1
                    end
                end
            end
        end
    end
end

function u8.refreshForces(a1) -- Line: 2174
    local body = a1.body

    if not body or a1.SPRING_IMPULSE_MODE then
        return
    end

    local CFrame_2 = body.CFrame
    local UpVector = CFrame_2.UpVector

    if UpVector.X == UpVector.X
        and UpVector.Y == UpVector.Y
        and UpVector.Z == UpVector.Z then
        local rayParams = a1.rayParams
        local SUSPENSION_MAX = a1.SUSPENSION_MAX

        for i, v in ipairs(a1.wheels) do
            if v.forceAtt and v._grounded then
                v.forceAtt.CFrame = CFrame_2:ToObjectSpace((CFrame.new(v._contactPos)))
            end
        end
    end
end

return u8