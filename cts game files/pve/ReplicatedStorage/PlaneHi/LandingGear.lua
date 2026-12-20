-- Script path: game:GetService("ReplicatedStorage").PlaneHi.LandingGear
-- Decompile time: 124.88 ms

local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TextChatService = game:GetService("TextChatService")

local function isTyping() -- Line: 6; upvalues: UserInputService (val), TextChatService (val)
    if UserInputService:GetFocusedTextBox() then
        return true
    end

    local ChatInputBarConfiguration = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")
    local v1 = false

    if ChatInputBarConfiguration ~= nil then
        v1 = ChatInputBarConfiguration.IsFocused == true
    end

    return v1
end

local u16 = {}
u16.__index = u16
local abs = math.abs
local clamp = math.clamp
local max = math.max
local min = math.min
local sign = math.sign
local sqrt = math.sqrt
local exp = math.exp
local atan2 = math.atan2
local sin = math.sin

local function impulseFactor(a1) -- Line: 78; upvalues: exp (val)
    return 1 - exp(-a1)
end

local function projectOnPlaneUnit(a1, a2) -- Line: 82
    local v1 = a1 - a2 * a1:Dot(a2)
    local Magnitude = v1.Magnitude

    if Magnitude > 0.01 then
        return v1 * (1 / Magnitude)
    end

    return (Vector3.new(0, 0, 0))
end

local function lerp(a1, a2, a3) -- Line: 91; upvalues: clamp (val)
    return a1 + (a2 - a1) * clamp(a3, 0, 1)
end

local function oleoForce(a1, a2, a3, a4, a5) -- Line: 95; upvalues: max (val), clamp (val), abs (val)
    local v1 = clamp(a1 / max(a3, 0.01), 0, 0.99)
    local v2 = a4 * a1 * (1 / max(1 - v1, 0.01)) ^ 1.35
    local v3 = if not (a2 > 0) then 0.15 else 0.4
    local v4 = a5 * a2 + v3 * a5 * a2 * abs(a2)

    return (max(0, v2 + v4)), v2, v4, v1
end

local function frictionCircle(a1, a2, a3, a4) -- Line: 103; upvalues: max (val), sqrt (val), min (val)
    if a1 * a1 + a2 * a2 < 1e-12 then
        return 0, 0
    end

    local v1 = a4 * max(1 - 0.0001 * a3, 0.5) * a3
    local v2 = 600 * a1
    local v3 = 800 * a2
    local v4 = sqrt(v2 * v2 + v3 * v3)
    local v5 = (min(v4, v1)) / max(v4, 1e-06)

    return v2 * v5, v3 * v5
end

local function cacheWheelAttributes(a1) -- Line: 122
    local part = a1.part
    a1.stiffness = part:GetAttribute("Stiffness") or 100
    a1.damping = part:GetAttribute("Damping") or 8
    a1.brakeForce = part:GetAttribute("BrakeForce") or 2
end

local function retuneSuspension(a1, a2, a3, a4, a5) -- Line: 129; upvalues: clamp (val), max (val), sqrt (val)
    local v1, v2, v3, v4, v5, v6, v7
    local v8 = clamp(a5.GEAR_STATIC_SAG or 0.35, 0.05, 0.8)
    local v9 = a5.GEAR_DAMPING_RATIO or 0.7
    local v10 = a5.GEAR_MAX_G or 4
    local v11 = {}
    local v12 = {}
    local v13, v14, v15, v16 = a4, a2, a3, a1

    for i, v in ipairs(a1) do
        table.insert(v.localZ < v13 and v11 or v12, v)
    end

    local v17 = 0.5

    if not (#v11 > 0) then
        if #v11 == 0 then
            v17 = 0
        elseif #v12 == 0 then
            v17 = 1
        end
    elseif #v12 > 0 then
        v1 = 0
        v2 = 0

        for i2, i3 in ipairs(v11) do
            v1 = v1 + i3.localZ
        end

        for i4, j in ipairs(v12) do
            v2 = v2 + j.localZ
        end

        v1 = v1 / #v11
        v2 = v2 / #v12
        v17 = clamp((v2 - v13) / max(v2 - v1, 0.1), 0.05, 0.95)
    elseif #v11 == 0 then
        v17 = 0
    elseif #v12 == 0 then
        v17 = 1
    end

    v1 = v14 * v15
    v2 = (1 / (1 - v8)) ^ 1.35
    local v18 = v2 * (v8 * 1.35 / (1 - v8) + 1)

    for i5, k in ipairs(v16) do
        v3 = k.localZ < v13 and v11 or v12
        v5 = v1 * (k.localZ < v13 and v17 or 1 - v17) / max(#v3, 1)
        v4 = v8 * k.rayLength
        k.staticLoad = v5
        k.stiffness = v5 / max(v4 * v2, 0.001)
        v6 = 2 * v9
        v7 = k.stiffness * v18
        k.damping = v6 * sqrt(v7 * (v5 / v15))
        k.maxForce = v5 * v10
    end
end

function u16.new(a1, a2, a3)
    -- Line: 172
    -- upvalues: u16 (val), UserInputService (val), max (val), min (val), abs (val), RunService (val)
    -- upvalues: TextChatService (val), exp (val), retuneSuspension (val), clamp (val), sign (val), sqrt (val)
    -- upvalues: atan2 (val), sin (val)
    local Size, X, X_2, Y, Z, localX, localX_2, localZ, localZ_2, part, raycastFiltered, u56, v1, v2, v3, v4, v5
    local u300 = setmetatable(
        {},
        u16
    )
    u300.model = a1
    u300.config = a2
    u300.heliModules = a3
    u300.debugMode = false
    u300.wowState = false
    u300.wowTimer = 0
    u300.wowNormalForce = 0
    u300.loadTransferPitch = 0
    u300.loadTransferRoll = 0
    u300.brakePressure = 0
    u300._dbgConn = UserInputService.InputBegan:Connect(function(a1, a2) -- Line: 188
        if a2 then
            return
        end

        if a1.KeyCode == Enum.KeyCode.F4 then
            local __G = _G
            local geardebug = _G.geardebug or workspace:GetAttribute("geardebug")
            __G.geardebug = not geardebug

            workspace:SetAttribute("geardebug", _G.geardebug)
            print(("[GearDebug] %s"):format(if not _G.geardebug then "OFF" else "ON"))
        end
    end)

    print("[GearDebug] ready -- F4, or workspace:SetAttribute(\"geardebug\", true)")

    local Wheels = a1:FindFirstChild("Wheels")

    if not Wheels then
        return u300
    end

    local u28 = RaycastParams.new()
    u28.ExcludeInstances = {a1.Parent}
    u28.RespectCanCollide = false

    function raycastFiltered(a1, a2) -- Line: 209; upvalues: u28 (val), raycastFiltered (val)
        local v1 = workspace:Raycast(a1, a2, u28)

        if v1 and v1.Instance.CollisionGroup ~= "2MAP" then
            local v2 = a2 - (v1.Position - a1)
            local ExcludeInstances = u28.ExcludeInstances

            table.insert(ExcludeInstances, v1.Instance)

            u28.ExcludeInstances = ExcludeInstances
            local v3 = raycastFiltered(a1, a2)

            table.remove(ExcludeInstances)

            u28.ExcludeInstances = ExcludeInstances

            return v3
        end

        return v1
    end

    local u61 = {}
    local u282 = {}
    local u290 = {}
    local v6 = {}
    local u306 = 0

    for i, v in ipairs(Wheels:GetChildren()) do
        if v:IsA("BasePart") then
            v1 = v:GetAttribute("Type") or "Main"
            v2 = a1.CFrame:ToObjectSpace(v.CFrame)
            Size = v.Size
            X = Size.X
            Y = Size.Y
            Z = Size.Z
            v4 = max(X, Y, Z) / 2
            v3 = v4 + 1.5
            v5 = {
                prevCompression = 0,
                compression = 0,
                grounded = false,
                slipAngleLat = 0,
                slipRatioLong = 0,
                normalForce = 0,
                loadBias = 1,
                stiffness = 100,
                damping = 8,
                brakeForce = 2,
                strutVel = 0,
                virtualComp = 0,
                part = v,
                restLocalOffset = v2,
                wheelType = v1,
                isNose = v1 == "Nose",
                wheelRadius = v4,
                rayLength = v3,
                localX = v2.Position.X,
                localZ = v2.Position.Z,
            }
            part = v5.part
            v5.stiffness = part:GetAttribute("Stiffness") or 100
            v5.damping = part:GetAttribute("Damping") or 8
            v5.brakeForce = part:GetAttribute("BrakeForce") or 2

            table.insert(u61, v5)

            if v5.isNose then
                table.insert(v6, v5)
            end

            X_2 = v2.Position.X

            if X_2 < -0.1 then
                table.insert(u282, v5)
            elseif X_2 > 0.1 then
                table.insert(u290, v5)
            end
        end
    end

    local u53 = #u61

    if not (u53 > 0) then
        u56 = 0
    else
        u56 = 1 / u53

        if not u56 then
            u56 = 0
        end
    end

    local v7 = (1 / 0)
    local v8 = (-1 / 0)

    for i2, i3 in ipairs(u61) do
        localZ = i3.localZ
        v7 = min(v7, localZ)
        localZ_2 = i3.localZ
        v8 = max(v8, localZ_2)
    end

    v1 = v8 - v7
    local v9 = abs(v1)
    local u82 = 1 / (max(v9, 0.1) * 0.5)
    local v10 = (1 / 0)
    v1 = (-1 / 0)

    for i4, j in ipairs(u61) do
        localX = j.localX
        v10 = min(v10, localX)
        localX_2 = j.localX
        v1 = max(v1, localX_2)
    end

    v4 = v1 - v10
    v3 = abs(v4)
    local u107 = 1 / (max(v3, 0.1) * 0.5)
    local u111 = (v7 + v8) * 0.5
    local u113 = (v10 + v1) * 0.5
    v5 = #u282
    local v11 = #u290
    local u120 = min(v5, v11)
    local u125 = #v6 > 0
    local u126 = nil
    local u127 = nil
    u300._connection = RunService.Heartbeat:Connect(function(a1_2)
        -- Line: 309
        -- upvalues: a1 (val), u300 (val), a2 (val), u61 (val), UserInputService (upval), TextChatService (upval)
        -- upvalues: exp (upval), u53 (val), abs (upval), retuneSuspension (upval), u306 (ref), clamp (upval)
        -- upvalues: sign (upval), u126 (ref), min (upval), max (upval), u125 (val), u127 (ref), u111 (val), u82 (val)
        -- upvalues: u113 (val), u107 (val), raycastFiltered (val), u56 (val), sqrt (upval), atan2 (upval), sin (upval)
        -- upvalues: u120 (val), u282 (val), u290 (val)
        local v1 = a1

        if v1 and v1.Parent then
            local AssemblyLinearVelocity_2, Magnitude, Magnitude_2, Magnitude_3, Position, compression, contact,
                damping, normal, normalForce, rayLength, slipAngleLat, slipAngleLat_2, slipRatioLong, slipRatioLong_2,
                stiffness, strutVel_3, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18,
                v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37

            if u300.debugMode and a2.GEAR_AUTO_TUNE == false then
                local part

                for i, v in ipairs(u61) do
                    part = v.part
                    v.stiffness = part:GetAttribute("Stiffness") or 100
                    v.damping = part:GetAttribute("Damping") or 8
                    v.brakeForce = part:GetAttribute("BrakeForce") or 2
                end
            end

            if not UserInputService:GetFocusedTextBox() then
                local ChatInputBarConfiguration = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")
                v11 = false

                if ChatInputBarConfiguration ~= nil then
                    v11 = ChatInputBarConfiguration.IsFocused == true
                end
            else
                v11 = true
            end

            local v38 = not v11
            v11 = v38 and UserInputService:IsKeyDown(Enum.KeyCode.B)
            local v39 = v38 and UserInputService:IsKeyDown(Enum.KeyCode.Q)
            local v40 = v38 and UserInputService:IsKeyDown(Enum.KeyCode.E)
            local AssemblyMass = v1.AssemblyMass
            local v41 = -a1_2
            local v42 = 1 - exp(v41)
            local Gravity = workspace.Gravity

            if a2.GEAR_AUTO_TUNE ~= false and u53 > 0 then
                local Z

                if not u300._tunedMass then
                    Z = (v1.CFrame:PointToObjectSpace(v1.AssemblyCenterOfMass)).Z
                    retuneSuspension(u61, AssemblyMass, Gravity, Z, a2)

                    u300._tunedMass = AssemblyMass
                    v41 = 0

                    for i2, i3 in ipairs(u61) do
                        v41 = v41 + i3.stiffness
                    end

                    u300._antiRollK = v41 / u53 * 0.8
                else
                    v37 = AssemblyMass - u300._tunedMass
                    v41 = abs(v37)

                    if u300._tunedMass * 0.02 < v41 then
                        Z = (v1.CFrame:PointToObjectSpace(v1.AssemblyCenterOfMass)).Z
                        retuneSuspension(u61, AssemblyMass, Gravity, Z, a2)

                        u300._tunedMass = AssemblyMass
                        v41 = 0

                        for i4, j in ipairs(u61) do
                            v41 = v41 + j.stiffness
                        end

                        u300._antiRollK = v41 / u53 * 0.8
                    end
                end
            end

            v41 = (if not v40 then 0 else 1) - (if not v39 then 0 else 1)

            if v41 == 0 then
                v40 = 2.0943951023931953 * a1_2
                u306 = if not (abs(u306) <= v40) then u306 - sign(u306) * v40 else 0
            else
                v2 = u306 + v41 * 1.5707963267948966 * a1_2
                u306 = clamp(v2, -0.9599310885968813, 0.9599310885968813)
            end

            local CFrame_3 = v1.CFrame
            v39 = CFrame_3:VectorToWorldSpace((Vector3.new(0, 1, 0)))
            v37 = CFrame_3:VectorToWorldSpace((Vector3.new(-0, -0, -1)))
            v2 = CFrame_3:VectorToWorldSpace((Vector3.new(1, 0, 0)))
            u126 = -v39
            local AssemblyLinearVelocity = v1.AssemblyLinearVelocity
            local AssemblyAngularVelocity = v1.AssemblyAngularVelocity
            local v43 = AssemblyLinearVelocity:Dot(v37)
            local v44 = abs(v43)
            local v45 = AssemblyLinearVelocity:Dot(v2)

            if not v11 then
                v6 = u300.brakePressure - 3 * a1_2
                u300.brakePressure = max(v6, 0)
            else
                v6 = u300.brakePressure + 0.8 * a1_2
                u300.brakePressure = min(v6, 1)
            end

            local v46 = u300.brakePressure * u300.brakePressure

            if not u125 or u306 == 0 then
                v4 = v37
                v5 = v2
            else
                v6 = 1 / (v44 / 30 + 1)
                u127 = CFrame.fromAxisAngle(v39, u306 * v6)
                v4 = u127:VectorToWorldSpace(v37)
                v5 = u127:VectorToWorldSpace(v2)
            end

            v6 = 0
            local v47 = 0

            if v11 and v44 > 1 then
                v7 = -sign(v43)
                v8 = v44 / 30
                v6 = v7 * clamp(v8, 0, 1) * 0.25
            end

            if 1 < (abs(v45)) then
                v7 = sign(v45)
                v8 = abs(v45) / 20
                v47 = v7 * clamp(v8, 0, 1) * 0.2
            end

            v7 = AssemblyAngularVelocity:Dot(v2) * 0.05
            v6 = v6 + clamp(v7, -0.15, 0.15)
            v7 = AssemblyAngularVelocity:Dot(v37) * 0.05
            v47 = v47 + clamp(v7, -0.15, 0.15)
            local v48 = a1_2 * 8
            local loadTransferPitch = u300.loadTransferPitch
            u300.loadTransferPitch = loadTransferPitch + (v6 - loadTransferPitch) * clamp(v48, 0, 1)
            local loadTransferRoll = u300.loadTransferRoll
            u300.loadTransferRoll = loadTransferRoll + (v47 - loadTransferRoll) * clamp(v48, 0, 1)
            local loadTransferPitch_2 = u300.loadTransferPitch
            local loadTransferRoll_2 = u300.loadTransferRoll

            for i5, k in ipairs(u61) do
                v10 = (1 + loadTransferPitch_2 * ((k.localZ - u111) * u82))
                    * (1 + loadTransferRoll_2 * ((k.localX - u113) * u107))
                k.loadBias = clamp(v10, 0.2, 2.5)
            end

            v7 = 0

            for i6, n in ipairs(u61) do
                Position = (CFrame_3 * n.restLocalOffset).Position
                n.strutTop = Position
                v10 = n.part.AssemblyRootPart ~= v1.AssemblyRootPart
                n.poseable = v10
                v10 = raycastFiltered(Position, u126 * n.rayLength)

                if not v10 then
                    n.grounded = false
                    n.compression = 0
                    n.contact = nil
                    n.normal = nil
                    n.dHit = nil
                    n.dHitDist = n.rayLength
                else
                    Magnitude_3 = (v10.Position - Position).Magnitude
                    v12 = n.rayLength - Magnitude_3
                    v13 = v12 > 0
                    n.grounded = v13
                    n.compression = clamp(v12, 0, n.rayLength)
                    n.contact = v10.Position
                    n.normal = v10.Normal
                    n.dHit = v10.Instance
                    n.dHitDist = Magnitude_3

                    if n.grounded then
                        v7 = v7 + 1
                    end
                end
            end

            local v49 = 0

            for i7, m in ipairs(u61) do
                v49 = v49 + m.normalForce
            end

            local v50 = AssemblyMass * Gravity
            v8 = v49 / max(v50, 1)

            if not u300.wowState then
                if not (v8 > 0.08) then
                    u300.wowTimer = 0
                else
                    u300.wowTimer = u300.wowTimer + a1_2

                    if 0.15 <= u300.wowTimer then
                        u300.wowState = true
                        u300.wowTimer = 0
                    end
                end
            elseif not (v8 < 0.03) then
                u300.wowTimer = 0
            else
                u300.wowTimer = u300.wowTimer + a1_2

                if 0.15 <= u300.wowTimer then
                    u300.wowState = false
                    u300.wowTimer = 0
                end
            end

            u300.wowNormalForce = v49

            if v7 > 0 and v7 < u53 then
                v9 = v7 * u56
                v1:ApplyAngularImpulse(-AssemblyAngularVelocity * 0.1 * AssemblyMass * v9 * v42)
            end

            v9 = v7 > 0 and 1 / v7 or 0
            v50 = AssemblyMass * v9
            local v51 = AssemblyMass * Gravity * 2.5
            local v52 = max(5000, v51) * v9
            v9 = 1 / max(a1_2, 0.0001)

            for i8, i52 in ipairs(u61) do
                if i52.grounded then
                    contact = i52.contact
                    normal = i52.normal
                    compression = i52.compression
                    v17 = compression - 1.5
                    i52.dPenetration = v17
                    v18 = v17 > 0
                    i52.dDepenetrated = v18

                    if v17 > 0 then
                        v1.CFrame = v1.CFrame + Vector3.new(0, 1, 0) * (v17 * 0.1)
                        AssemblyLinearVelocity_2 = v1.AssemblyLinearVelocity
                        v19 = AssemblyLinearVelocity_2:Dot(normal)

                        if v19 < 0 then
                            v1.AssemblyLinearVelocity = AssemblyLinearVelocity_2 - normal * (v19 * 0.1)
                        end
                    end

                    v17 = (compression - i52.prevCompression) * v9
                    i52.prevCompression = compression
                    i52.virtualComp = compression
                    i52.strutVel = v17
                    rayLength = i52.rayLength
                    stiffness = i52.stiffness
                    damping = i52.damping
                    v26 = compression / max(rayLength, 0.01)
                    v25 = clamp(v26, 0, 0.99)
                    v27 = stiffness * compression
                    v31 = 1 - v25
                    v26 = v27 * (1 / max(v31, 0.01)) ^ 1.35
                    v27 = if not (v17 > 0) then 0.15 else 0.4
                    v28 = damping * v17 + v27 * damping * v17 * abs(v17)
                    v31 = v26 + v28
                    v18 = max(0, v31)
                    v16 = v18 * i52.loadBias
                    v22 = i52.maxForce or v52
                    v23 = clamp(v16, 0, v22)
                    i52.dGas = v26
                    i52.dHyd = v28
                    i52.dStroke = v25
                    i52.dOleo = v18
                    i52.dCap = v22
                    v24 = v22 < v16
                    i52.dSaturated = v24
                    i52.dCompVel = v17

                    v1:ApplyImpulseAtPosition(v39 * v23 * v42, i52.strutTop)

                    i52.normalForce = v23

                    if i52.poseable then
                        i52.part.CFrame = CFrame.new(contact + normal * i52.wheelRadius)
                    end

                    v23 = i52.isNose and v4 or v37
                    v22 = i52.isNose and v5 or v2
                    v20 = v23 - normal * v23:Dot(normal)
                    Magnitude = v20.Magnitude
                    v18 = v22 - normal * v22:Dot(normal)
                    Magnitude_2 = v18.Magnitude
                    v22 = v1:GetVelocityAtPosition(contact)
                    v16 = v22:Dot(if not (Magnitude > 0.01) then Vector3.new(0, 0, 0) else v20 * (1 / Magnitude))
                    v15 = v22:Dot(if not (Magnitude_2 > 0.01) then Vector3.new(0, 0, 0) else v18 * (1 / Magnitude_2))
                    v26 = v16 * v16 + v15 * v15
                    v25 = sqrt(v26)
                    v24 = 0
                    v26 = abs(v16)

                    if v26 > 0.1 and v46 > 0.001 then
                        v26 = -sign(v16)
                        v28 = i52.brakeForce * v46 * 0.85
                        v24 = v26 * clamp(v28, 0, 0.85)
                    end

                    v22 = 0

                    if v25 > 0.5 then
                        v27 = -v15
                        v28 = abs(v16)
                        v22 = atan2(v27, v28)
                    end

                    v27 = v25 * a1_2 / 0.3
                    v26 = clamp(v27, 0, 1)
                    slipRatioLong = i52.slipRatioLong
                    i52.slipRatioLong = slipRatioLong + (v24 - slipRatioLong) * clamp(v26, 0, 1)
                    slipAngleLat = i52.slipAngleLat
                    i52.slipAngleLat = slipAngleLat + (v22 - slipAngleLat) * clamp(v26, 0, 1)
                    v26 = if not (v25 > 0.3) then 1.1 else 0.8
                    slipRatioLong_2 = i52.slipRatioLong
                    slipAngleLat_2 = i52.slipAngleLat
                    normalForce = i52.normalForce

                    if not (slipRatioLong_2 * slipRatioLong_2 + slipAngleLat_2 * slipAngleLat_2 < 1e-12) then
                        v32 = 1 - 0.0001 * normalForce
                        v24 = v26 * max(v32, 0.5) * normalForce
                        v32 = 600 * slipRatioLong_2
                        v22 = 800 * slipAngleLat_2
                        v33 = v32 * v32 + v22 * v22
                        v34 = sqrt(v33)
                        v33 = (min(v34, v24)) / max(v34, 1e-06)
                        v27 = v32 * v33
                        v28 = v22 * v33
                    else
                        v27 = 0
                        v28 = 0
                    end

                    v29 = abs(v16) * v50 * 0.8
                    v30 = abs(v15) * v50 * 0.8
                    v32 = -sign(v16)
                    v35 = v27 * a1_2
                    v34 = abs(v35)
                    v31 = v32 * min(v34, v29)
                    v33 = -sign(v15)
                    v36 = v28 * a1_2
                    v35 = abs(v36)
                    v32 = v33 * min(v35, v30)

                    if (abs(v16)) < 0.05 and not v11 then
                        v31 = 0
                    end

                    if (abs(v15)) < 0.05 then
                        v32 = 0
                    end

                    i52.dVelFwd = v16
                    i52.dVelLat = v15
                    i52.dMu = v26
                    i52.dFLong = v27
                    i52.dFLat = v28
                    i52.dImpFwd = v31
                    i52.dImpLat = v32
                    v33 = true
                    v35 = v27 * a1_2

                    if not (v29 < abs(v35)) then
                        v35 = v28 * a1_2
                        v33 = v30 < abs(v35)
                    end

                    i52.dStopClamped = v33
                    v1:ApplyImpulse(v21 * v31 + v23 * v32)

                    if i52.isNose and v25 > 5 then
                        v33 = (v25 - 5) / 35
                        v32 = clamp(v33, 0, 1)

                        v1:ApplyAngularImpulse(v39 * (-(AssemblyAngularVelocity:Dot(v39)) * 20 * AssemblyMass * v32) * v42)

                        if v32 > 0.3 then
                            v36 = (tick()) * 14 * 6.2831853
                            v1:ApplyImpulseAtPosition(v23 * (sin(v36) * 0.004 * v32 * i52.normalForce) * v42, contact)
                        end
                    end
                else
                    v14 = -i52.stiffness * i52.virtualComp * 0.3
                    v15 = -4 * i52.strutVel
                    v17 = i52.strutVel + (v14 + v15) * a1_2
                    i52.strutVel = clamp(v17, -3, 3)
                    v18 = i52.virtualComp + i52.strutVel * a1_2
                    i52.virtualComp = max(0, v18)
                    i52.prevCompression = i52.virtualComp
                    v16 = 1.5 - i52.virtualComp
                    v15 = max(v16, 0)

                    if i52.poseable then
                        i52.part.CFrame = CFrame.new(i52.strutTop + u126 * v15)
                    end

                    i52.slipAngleLat = 0
                    i52.slipRatioLong = 0
                    i52.normalForce = 0
                    i52.dGas = 0
                    i52.dHyd = 0
                    i52.dOleo = 0
                    strutVel_3 = i52.strutVel
                    i52.dStroke = 0
                    i52.dCompVel = strutVel_3
                    i52.dSaturated = false
                    i52.dDepenetrated = false
                    i52.dStopClamped = false
                    i52.dPenetration = 0
                    i52.dVelFwd = 0
                    i52.dVelLat = 0
                    i52.dFLong = 0
                    i52.dFLat = 0
                    i52.dImpFwd = 0
                    i52.dImpLat = 0
                    i52.dExtension = v15
                end
            end

            if v46 > 0.001 and v7 > 0 then
                v10 = v44 / 15
                v9 = clamp(v10, 0, 1) * v46 * 30 * AssemblyMass * (v7 * u56)

                v1:ApplyAngularImpulse(v2 * -(sign(v43)) * v9 * v42)
            end

            v5 = 0

            for i62 = 1, u120 do
                v4 = u282[i62]
                v44 = u290[i62]

                if v4.grounded and v44.grounded then
                    v3 = (v4.compression - v44.compression) * (u300._antiRollK or 80) * v42
                    v5 = v5 + v3

                    v1:ApplyImpulseAtPosition(u126 * v3, v4.strutTop)
                    v1:ApplyImpulseAtPosition(v39 * v3, v44.strutTop)
                end
            end

            u300:_debug(
                a1_2,
                v1,
                CFrame_3,
                u61,
                {
                    grounded = v7,
                    wheelCount = u53,
                    mass = AssemblyMass,
                    gravity = Gravity,
                    totalNormal = v49,
                    normalRatio = v8,
                    maxForceBase = v52,
                    antiRoll = v5,
                    brakeP = v46,
                    steerAngle = u306,
                    fwdSpeed = v43,
                    latSpeed = v45,
                    ltp = loadTransferPitch_2,
                    ltr = loadTransferRoll_2,
                    strutDir = v39,
                }
            )
        end
    end)

    return u300
end

function u16:_debug(a2, a3, a4, a5, a6) -- Line: 665; upvalues: max (val), min (val)
    local AssemblyAngularVelocity, AssemblyCenterOfMass, AssemblyLinearVelocity, Magnitude, _dbgAccum, _dbgPrevPos,
        line, staticLoad, u859, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15

    if not _G.geardebug and not workspace:GetAttribute("geardebug") then
        self._dbgPrevPos = a3.Position
        return
    end

    local v16 = true

    if _G.geardebugfull ~= true then
        v16 = workspace:GetAttribute("geardebugfull") == true
    end

    if not v16 then
        v15 = a6.mass * a6.gravity
        AssemblyLinearVelocity = a3.AssemblyLinearVelocity
        AssemblyAngularVelocity = a3.AssemblyAngularVelocity
        _dbgPrevPos = self._dbgPrevPos or a3.Position
        Magnitude = (a3.Position - _dbgPrevPos).Magnitude
        v3 = max(Magnitude - AssemblyLinearVelocity.Magnitude * a2, 0)
        self._dbgPrevPos = a3.Position
        AssemblyCenterOfMass = a3.AssemblyCenterOfMass
        v4 = a4:PointToObjectSpace(AssemblyCenterOfMass)
        v5 = 0
        v6 = 0
        v7 = 0
        v1, v14, v2 = self, a6, a2

        for i, v in ipairs(a5) do
            if v.dSaturated then
                v5 = v5 + 1
            end

            if v.dDepenetrated then
                v6 = v6 + 1
            end

            if v.poseable then
                v7 = v7 + 1
            end
        end

        if not v16 then
            v1._dbgRows = (v1._dbgRows or 0) % 30

            if v1._dbgRows == 0 then
                print("[LG] grnd wow  supp |    vY   unexpl |  angVel |  per wheel: stroke  N/Wi  compVel  slip |  flags")
            end

            v1._dbgRows = v1._dbgRows + 1
            v8 = {}

            for i4, j in ipairs(v13) do
                table.insert(v8, (("%s %.2f %5.2f %+6.2f %+5.1f"):format(if not j.grounded then "." else "G", j.dStroke or 0, j.staticLoad and 0 < j.staticLoad and j.normalForce / j.staticLoad or j.normalForce / max(v15, 1), j.dCompVel or 0, (math.deg(j.slipAngleLat or 0)))))
            end

            v11 = v6 > 0 and ("DEPEN%d "):format(v6) or ""
            v12 = v7 > 0 and ("POSE%d "):format(v7) or ""
            v9 = ("%s%s%s"):format(v5 > 0 and ("SAT%d "):format(v5) or "", v11, v12)

            print(("[LG] %d/%d %s %5.2f | %+6.2f %7.4f | %6.3f | %s | %s"):format(v14.grounded, v14.wheelCount, if not v1.wowState then "off" else "ON ", v14.totalNormal / max(v15, 1), AssemblyLinearVelocity.Y, v3, AssemblyAngularVelocity.Magnitude, table.concat(v8, " | "), v9))

            return
        end

        u859 = {}

        function line(a1) -- Line: 734; upvalues: u859 (val)
            table.insert(u859, a1)
        end

        table.insert(u859, "")
        table.insert(u859, (("=============== GEAR DEBUG  t+%.1fs ==============="):format((time()))))
        table.insert(u859, (("MASS %.2f u (%.0f kg)   weight %.0f   gravity %.1f   dt %.4f"):format(v14.mass, v14.mass * 21.952, v15, v14.gravity, v2)))
        table.insert(u859, (("SUPPORT  %.0f / %.0f = %.3f  %s"):format(v14.totalNormal, v15, v14.totalNormal / max(v15, 1), if not (v14.totalNormal < v15 * 0.98) then "ok" else "<-- GEAR CANNOT HOLD THE AIRCRAFT (resting on collision geometry)")))
        table.insert(u859, (("WoW %s (ratio %.3f, timer %.2f)   grounded %d/%d   force cap/wheel %.0f"):format(if not v1.wowState then "off" else "ON", v14.normalRatio, v1.wowTimer, v14.grounded, v14.wheelCount, v14.maxForceBase)))
        table.insert(u859, "-- BODY ------------------------------------------------------------")
        table.insert(u859, (("  pos (%.1f, %.1f, %.1f)   vel (%.2f, %.2f, %.2f)  |v| %.2f"):format(v10.Position.X, v10.Position.Y, v10.Position.Z, AssemblyLinearVelocity.X, AssemblyLinearVelocity.Y, AssemblyLinearVelocity.Z, AssemblyLinearVelocity.Magnitude)))
        table.insert(u859, (("  angVel (%.3f, %.3f, %.3f)  |w| %.3f rad/s"):format(AssemblyAngularVelocity.X, AssemblyAngularVelocity.Y, AssemblyAngularVelocity.Z, AssemblyAngularVelocity.Magnitude)))
        table.insert(u859, (("  moved %.4f studs;  velocity explains %.4f;  UNEXPLAINED %.4f %s"):format(Magnitude, min(Magnitude, AssemblyLinearVelocity.Magnitude * _dbgAccum), v3, if not (v3 > 0.001) then "" else "<-- something is WRITING CFrame")))
        table.insert(u859, (("  fwd %.2f   lateral %.2f   steer %.1f deg   brake %.2f"):format(v14.fwdSpeed, v14.latSpeed, math.deg(v14.steerAngle), v14.brakeP)))
        table.insert(u859, (("  load transfer  pitch %+.3f  roll %+.3f"):format(v14.ltp, v14.ltr)))
        table.insert(u859, "-- CENTRE OF MASS --------------------------------------------------")
        table.insert(u859, (("  world (%.2f, %.2f, %.2f)"):format(AssemblyCenterOfMass.X, AssemblyCenterOfMass.Y, AssemblyCenterOfMass.Z)))
        table.insert(u859, (("  body  (%+.2f, %+.2f, %+.2f)   [+X right, +Y up, +Z AFT]"):format(v4.X, v4.Y, v4.Z)))
        table.insert(u859, (("  root part '%s'  (RootPriority %d)"):format(v10.AssemblyRootPart and v10.AssemblyRootPart.Name or "?", v10.RootPriority)))
        table.insert(u859, "-- WHEELS ----------------------------------------------------------")

        for i2, i3 in ipairs(v13) do
            staticLoad = i3.staticLoad
            table.insert(u859, (("  %s  [%s]  type=%s  localZ %+.2f (CoM %+.2f)  pose=%s"):format(i3.part.Name, if not i3.grounded then "  AIR " else "GROUND", i3.wheelType, i3.localZ, v4.Z, if not i3.poseable then "welded" else "SCRIPT")))
            table.insert(u859, (("     ray %.2f  hitDist %.2f  compression %.3f  stroke %.3f  vel %+.3f"):format(i3.rayLength, i3.dHitDist or 0, i3.compression, i3.dStroke or 0, i3.dCompVel or 0)))
            table.insert(u859, (("     k %.0f  c %.0f  staticLoad %s  cap %.0f%s"):format(i3.stiffness, i3.damping, staticLoad and ("%.0f"):format(staticLoad) or "(manual)", i3.dCap or v14.maxForceBase, if not i3.dSaturated then "" else "  <-- SATURATED")))
            table.insert(u859, (("     oleo %.0f = gas %.0f + hyd %+.0f   bias %.2f   -> NORMAL %.0f%s"):format(i3.dOleo or 0, i3.dGas or 0, i3.dHyd or 0, i3.loadBias, i3.normalForce, staticLoad and (" (%.2f x static)"):format(i3.normalForce / (max(staticLoad, 1))) or "")))

            if not i3.grounded then
                table.insert(u859, (("     extension %.3f  virtualComp %.3f  strutVel %+.3f"):format(i3.dExtension or 0, i3.virtualComp, i3.strutVel)))
            else
                table.insert(u859, (("     contact (%.1f, %.1f, %.1f)  normal (%.2f, %.2f, %.2f)  on '%s'"):format(i3.contact.X, i3.contact.Y, i3.contact.Z, i3.normal.X, i3.normal.Y, i3.normal.Z, i3.dHit and i3.dHit.Name or "?")))
                table.insert(u859, (("     penetration %+.3f%s"):format(i3.dPenetration or 0, if not i3.dDepenetrated then "" else "  <-- DEPENETRATING (CFrame write + velocity clamp)")))
                table.insert(u859, (("     contactVel fwd %+.2f lat %+.2f   slipRatio %+.3f  slipAngle %+.1f deg  mu %.2f"):format(i3.dVelFwd or 0, i3.dVelLat or 0, i3.slipRatioLong, math.deg(i3.slipAngleLat), i3.dMu or 0)))
                table.insert(u859, (("     tire wants fwd %+.0f lat %+.0f  -> impulse fwd %+.2f lat %+.2f%s"):format(i3.dFLong or 0, i3.dFLat or 0, i3.dImpFwd or 0, i3.dImpLat or 0, if not i3.dStopClamped then "" else "  [stop-clamped]")))
            end
        end

        table.insert(u859, "-- OTHER TERMS -----------------------------------------------------")
        table.insert(u859, (("  anti-roll impulse %+.2f (k %.0f)   angular damping %s"):format(v14.antiRoll, v1._antiRollK or 80, if not (0 < v14.grounded) then "off" else if not (v14.grounded < v14.wheelCount) then "off" else "ACTIVE (partial contact)")))
        table.insert(u859, "====================================================================")
        print(table.concat(u859, "\n"))

        return
    end

    self._dbgAccum = (self._dbgAccum or 0) + a2
    local geardebugrate = _G.geardebugrate or workspace:GetAttribute("geardebugrate") or 1

    if self._dbgAccum < geardebugrate then
        return
    end

    _dbgAccum = self._dbgAccum
    self._dbgAccum = 0
    v15 = a6.mass * a6.gravity
    AssemblyLinearVelocity = a3.AssemblyLinearVelocity
    AssemblyAngularVelocity = a3.AssemblyAngularVelocity
    _dbgPrevPos = self._dbgPrevPos or a3.Position
    Magnitude = (a3.Position - _dbgPrevPos).Magnitude
    v3 = max(Magnitude - AssemblyLinearVelocity.Magnitude * _dbgAccum, 0)
    self._dbgPrevPos = a3.Position
    AssemblyCenterOfMass = a3.AssemblyCenterOfMass
    v4 = a4:PointToObjectSpace(AssemblyCenterOfMass)
    v5 = 0
    v6 = 0
    v7 = 0
    v1, v14, v2 = self, a6, a2

    for i5, k in ipairs(a5) do
        if k.dSaturated then
            v5 = v5 + 1
        end

        if k.dDepenetrated then
            v6 = v6 + 1
        end

        if k.poseable then
            v7 = v7 + 1
        end
    end

    if not v16 then
        v1._dbgRows = (v1._dbgRows or 0) % 30

        if v1._dbgRows == 0 then
            print("[LG] grnd wow  supp |    vY   unexpl |  angVel |  per wheel: stroke  N/Wi  compVel  slip |  flags")
        end

        v1._dbgRows = v1._dbgRows + 1
        v8 = {}

        for i7, m in ipairs(v13) do
            table.insert(v8, (("%s %.2f %5.2f %+6.2f %+5.1f"):format(if not m.grounded then "." else "G", m.dStroke or 0, m.staticLoad and 0 < m.staticLoad and m.normalForce / m.staticLoad or m.normalForce / max(v15, 1), m.dCompVel or 0, (math.deg(m.slipAngleLat or 0)))))
        end

        v11 = v6 > 0 and ("DEPEN%d "):format(v6) or ""
        v12 = v7 > 0 and ("POSE%d "):format(v7) or ""
        v9 = ("%s%s%s"):format(v5 > 0 and ("SAT%d "):format(v5) or "", v11, v12)

        print(("[LG] %d/%d %s %5.2f | %+6.2f %7.4f | %6.3f | %s | %s"):format(v14.grounded, v14.wheelCount, if not v1.wowState then "off" else "ON ", v14.totalNormal / max(v15, 1), AssemblyLinearVelocity.Y, v3, AssemblyAngularVelocity.Magnitude, table.concat(v8, " | "), v9))

        return
    end

    u859 = {}

    function line(a1) -- Line: 734; upvalues: u859 (val)
        table.insert(u859, a1)
    end

    table.insert(u859, "")
    table.insert(u859, (("=============== GEAR DEBUG  t+%.1fs ==============="):format((time()))))
    table.insert(u859, (("MASS %.2f u (%.0f kg)   weight %.0f   gravity %.1f   dt %.4f"):format(v14.mass, v14.mass * 21.952, v15, v14.gravity, v2)))
    table.insert(u859, (("SUPPORT  %.0f / %.0f = %.3f  %s"):format(v14.totalNormal, v15, v14.totalNormal / max(v15, 1), if not (v14.totalNormal < v15 * 0.98) then "ok" else "<-- GEAR CANNOT HOLD THE AIRCRAFT (resting on collision geometry)")))
    table.insert(u859, (("WoW %s (ratio %.3f, timer %.2f)   grounded %d/%d   force cap/wheel %.0f"):format(if not v1.wowState then "off" else "ON", v14.normalRatio, v1.wowTimer, v14.grounded, v14.wheelCount, v14.maxForceBase)))
    table.insert(u859, "-- BODY ------------------------------------------------------------")
    table.insert(u859, (("  pos (%.1f, %.1f, %.1f)   vel (%.2f, %.2f, %.2f)  |v| %.2f"):format(v10.Position.X, v10.Position.Y, v10.Position.Z, AssemblyLinearVelocity.X, AssemblyLinearVelocity.Y, AssemblyLinearVelocity.Z, AssemblyLinearVelocity.Magnitude)))
    table.insert(u859, (("  angVel (%.3f, %.3f, %.3f)  |w| %.3f rad/s"):format(AssemblyAngularVelocity.X, AssemblyAngularVelocity.Y, AssemblyAngularVelocity.Z, AssemblyAngularVelocity.Magnitude)))
    table.insert(u859, (("  moved %.4f studs;  velocity explains %.4f;  UNEXPLAINED %.4f %s"):format(Magnitude, min(Magnitude, AssemblyLinearVelocity.Magnitude * _dbgAccum), v3, if not (v3 > 0.001) then "" else "<-- something is WRITING CFrame")))
    table.insert(u859, (("  fwd %.2f   lateral %.2f   steer %.1f deg   brake %.2f"):format(v14.fwdSpeed, v14.latSpeed, math.deg(v14.steerAngle), v14.brakeP)))
    table.insert(u859, (("  load transfer  pitch %+.3f  roll %+.3f"):format(v14.ltp, v14.ltr)))
    table.insert(u859, "-- CENTRE OF MASS --------------------------------------------------")
    table.insert(u859, (("  world (%.2f, %.2f, %.2f)"):format(AssemblyCenterOfMass.X, AssemblyCenterOfMass.Y, AssemblyCenterOfMass.Z)))
    table.insert(u859, (("  body  (%+.2f, %+.2f, %+.2f)   [+X right, +Y up, +Z AFT]"):format(v4.X, v4.Y, v4.Z)))
    table.insert(u859, (("  root part '%s'  (RootPriority %d)"):format(v10.AssemblyRootPart and v10.AssemblyRootPart.Name or "?", v10.RootPriority)))
    table.insert(u859, "-- WHEELS ----------------------------------------------------------")

    for i6, n in ipairs(v13) do
        staticLoad = n.staticLoad
        table.insert(u859, (("  %s  [%s]  type=%s  localZ %+.2f (CoM %+.2f)  pose=%s"):format(n.part.Name, if not n.grounded then "  AIR " else "GROUND", n.wheelType, n.localZ, v4.Z, if not n.poseable then "welded" else "SCRIPT")))
        table.insert(u859, (("     ray %.2f  hitDist %.2f  compression %.3f  stroke %.3f  vel %+.3f"):format(n.rayLength, n.dHitDist or 0, n.compression, n.dStroke or 0, n.dCompVel or 0)))
        table.insert(u859, (("     k %.0f  c %.0f  staticLoad %s  cap %.0f%s"):format(n.stiffness, n.damping, staticLoad and ("%.0f"):format(staticLoad) or "(manual)", n.dCap or v14.maxForceBase, if not n.dSaturated then "" else "  <-- SATURATED")))
        table.insert(u859, (("     oleo %.0f = gas %.0f + hyd %+.0f   bias %.2f   -> NORMAL %.0f%s"):format(n.dOleo or 0, n.dGas or 0, n.dHyd or 0, n.loadBias, n.normalForce, staticLoad and (" (%.2f x static)"):format(n.normalForce / (max(staticLoad, 1))) or "")))

        if not n.grounded then
            table.insert(u859, (("     extension %.3f  virtualComp %.3f  strutVel %+.3f"):format(n.dExtension or 0, n.virtualComp, n.strutVel)))
        else
            table.insert(u859, (("     contact (%.1f, %.1f, %.1f)  normal (%.2f, %.2f, %.2f)  on '%s'"):format(n.contact.X, n.contact.Y, n.contact.Z, n.normal.X, n.normal.Y, n.normal.Z, n.dHit and n.dHit.Name or "?")))
            table.insert(u859, (("     penetration %+.3f%s"):format(n.dPenetration or 0, if not n.dDepenetrated then "" else "  <-- DEPENETRATING (CFrame write + velocity clamp)")))
            table.insert(u859, (("     contactVel fwd %+.2f lat %+.2f   slipRatio %+.3f  slipAngle %+.1f deg  mu %.2f"):format(n.dVelFwd or 0, n.dVelLat or 0, n.slipRatioLong, math.deg(n.slipAngleLat), n.dMu or 0)))
            table.insert(u859, (("     tire wants fwd %+.0f lat %+.0f  -> impulse fwd %+.2f lat %+.2f%s"):format(n.dFLong or 0, n.dFLat or 0, n.dImpFwd or 0, n.dImpLat or 0, if not n.dStopClamped then "" else "  [stop-clamped]")))
        end
    end

    table.insert(u859, "-- OTHER TERMS -----------------------------------------------------")
    table.insert(u859, (("  anti-roll impulse %+.2f (k %.0f)   angular damping %s"):format(v14.antiRoll, v1._antiRollK or 80, if not (0 < v14.grounded) then "off" else if not (v14.grounded < v14.wheelCount) then "off" else "ACTIVE (partial contact)")))
    table.insert(u859, "====================================================================")
    print(table.concat(u859, "\n"))
end

function u16.SetDebugMode(a1, a2) -- Line: 812
    a1.debugMode = a2
end

function u16.IsOnGround(a1) -- Line: 816
    return a1.wowState
end

function u16.GetNormalForce(a1) -- Line: 820
    return a1.wowNormalForce
end

function u16.Destroy(a1) -- Line: 824
    if a1._connection then
        a1._connection:Disconnect()

        a1._connection = nil
    end

    if a1._dbgConn then
        a1._dbgConn:Disconnect()

        a1._dbgConn = nil
    end
end

return u16