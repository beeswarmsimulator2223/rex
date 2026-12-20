-- Script path: game:GetService("ReplicatedStorage").PlaneHi.Contrails
-- Decompile time: 38.72 ms

local Workspace = game:GetService("Workspace")
local atmos = require((game:GetService("ReplicatedStorage")):WaitForChild("atmos"))
local u16 = {}
u16.__index = u16

local function esat(a1) -- Line: 89
    local v1 = a1 - 273.15
    return math.exp(17.62 * v1 / (243.12 + v1)) * 611.2
end

local function thresholdDeficit(a1, a2) -- Line: 96
    local v1, v2, v3

    if a2 >= 1 then
        return 0
    end

    local v4 = a1 - 273.15
    local v5 = math.exp(17.62 * v4 / (243.12 + v4)) * 611.2
    v4 = 0
    local v6 = 0.6
    local v7, v8 = a2, a1

    for i = 1, 22 do
        v2 = (v4 + v6) * 0.5
        v3 = v7 * v5 * (1 - v2)
        v1 = v8 * (1 - v2) ^ 0.2857 - 273.15

        if not (math.exp(17.62 * v1 / (243.12 + v1)) * 611.2 <= v3) then
            v4 = v2
        else
            v6 = v2
        end
    end

    return v6
end

local function bodyCorners(a1, a2) -- Line: 113
    local Z, v1, v2, v3
    local CFrame_2 = a2.CFrame
    local v4 = a2.Size * 0.5
    local v5 = {}

    for i, v in ipairs({-1, 1}) do
        for i2, i3 in ipairs({-1, 1}) do
            for i4, j in ipairs({-1, 1}) do
                v2 = v * v4.X
                v3 = i3 * v4.Y
                Z = v4.Z
                v1 = Vector3.new(v2, v3, j * Z)

                table.insert(
                    v5,
                    {lp = v1, b = a1:PointToObjectSpace((CFrame_2:PointToWorldSpace(v1)))}
                )
            end
        end
    end

    return v5
end

local function tipCorner(a1, a2, a3) -- Line: 130; upvalues: bodyCorners (val)
    local x
    local v1 = {}
    local x_2 = (-1 / 0)
    local v2, v3 = a1, a3

    for i, v in ipairs(a2) do
        for i2, i3 in ipairs((bodyCorners(v2, v))) do
            i3.part = v
            i3.x = i3.b.X * v3

            if x_2 < i3.x then
                x_2 = i3.x
            end

            table.insert(v1, i3)
        end
    end

    local v4 = nil

    for i4, j in ipairs(v1) do
        x = j.x

        if x_2 - 0.1 <= x then
            if not v4 or v4.b.Z < j.b.Z then
                v4 = j
            end
        end
    end

    if not v4 then
        return nil
    end

    return v4.part, v4.lp, x_2
end

local function chordOf(a1, a2) -- Line: 149
    local CFrame_2 = a2.CFrame
    local v1 = {
        {
            math.abs((a1:VectorToObjectSpace(CFrame_2.RightVector)).Z),
            a2.Size.X,
        },
        {
            math.abs((a1:VectorToObjectSpace(CFrame_2.UpVector)).Z),
            a2.Size.Y,
        },
        {
            math.abs((a1:VectorToObjectSpace(CFrame_2.LookVector)).Z),
            a2.Size.Z,
        },
    }

    table.sort(
        v1,
        function(a1, a2) -- Line: 156
            local v1 = a1[1]
            return a2[1] < v1
        end
    )

    return v1[1][2]
end

local function groupList(a1) -- Line: 160
    local v1 = {}

    if a1 then
        for k, v in pairs(a1) do
            if typeof(v) == "Instance" and v:IsA("BasePart") then
                table.insert(v1, v)
            end
        end
    end

    return v1
end

function u16.new(a1, a2, a3, a4) -- Line: 170; upvalues: u16 (val), groupList (val), tipCorner (val), chordOf (val)
    local v1 = setmetatable(
        {},
        u16
    )
    v1.model = a1
    v1.config = a2
    v1.wings = a4
    v1.vortices = {}

    if a2.CONTRAILS_ENABLED ~= false and a1 then
        local v2, v3, v4, v5
        local v6 = a2.STUDS_PER_METER or 3.57
        local CFrame_2 = a1.CFrame
        local v7 = groupList(a3 and a3.Wings)
        local v8 = groupList(a3 and a3.Flap)
        local v9 = 0
        local _ipairs = ipairs
        local v10 = a2

        for i, v in _ipairs({-1, 1}) do
            v2 = {}

            for i2, i3 in ipairs(v7) do
                if CFrame_2:PointToObjectSpace(i3.Position).X < 0 == (v < 0) then
                    table.insert(v2, i3)
                end
            end

            if #v2 > 0 then
                v3, v4, v5 = tipCorner(CFrame_2, v2, v)

                if v3 then
                    v9 = v9 + v5
                    v1:_addVortex("tip", v, v3, v4)
                end
            end
        end

        local WING_SPAN_M = v10.WING_SPAN_M or v9 > 0 and v9 / v6 or 10
        v1.spanM = WING_SPAN_M

        if v10.CONTRAIL_FLAPS ~= false then
            v9 = 0

            for i4, j in ipairs({-1, 1}) do
                v7 = {}

                for i5, k in ipairs(v8) do
                    if CFrame_2:PointToObjectSpace(k.Position).X < 0 == (j < 0) then
                        table.insert(v7, k)
                    end
                end

                if #v7 > 0 then
                    v2, v3, v4 = tipCorner(CFrame_2, v7, j)

                    if v2 then
                        v9 = v9 + v4
                        v5 = v1:_addVortex("flap", j, v2, v3)
                        v5.chordM = chordOf(CFrame_2, v2) / v6
                    end
                end
            end

            v1.flapSpanM = v9 / v6
        end

        return v1
    end

    return v1
end

function u16:_addVortex(a2, a3, a4, a5) -- Line: 229; upvalues: Workspace (val)
    local Attachment, ParticleEmitter
    local v1 = {}

    for i = 1, 12 do
        Attachment = Instance.new("Attachment")
        Attachment.Name = "ContrailCore"
        Attachment.Parent = Workspace.Terrain
        ParticleEmitter = Instance.new("ParticleEmitter")
        ParticleEmitter.Name = "Contrail"
        ParticleEmitter.Texture = self.config.CONTRAIL_TEXTURE
            or "rbxasset://textures/particles/smoke_main.dds"
        ParticleEmitter.Rate = 0
        ParticleEmitter.Orientation = Enum.ParticleOrientation.VelocityParallel
        ParticleEmitter.EmissionDirection = Enum.NormalId.Front
        ParticleEmitter.Speed = NumberRange.new(1, 3)
        ParticleEmitter.SpreadAngle = Vector2.new(7, 7)
        ParticleEmitter.Drag = 0.6
        ParticleEmitter.LockedToPart = false
        ParticleEmitter.LightEmission = 0
        ParticleEmitter.LightInfluence = 1
        ParticleEmitter.Brightness = 1.5
        ParticleEmitter.Color = ColorSequence.new(Color3.fromRGB(246, 249, 253))
        ParticleEmitter.Parent = Attachment
        v1[i] = {att = Attachment, pe = ParticleEmitter}
    end

    local v2 = {
        opacity = 0,
        width = 0,
        along = 0,
        carry = 0,
        styleAt = (-1 / 0),
        kind = a2,
        side = a3,
        part = a4,
        lp = a5,
        pool = v1,
        seed = math.random() * 1000,
    }
    table.insert(self.vortices, v2)

    return v2
end

function u16._lay(a1, a2, a3) -- Line: 285
    local last = a2.last
    a2.last = a3

    if not last then
        return
    end

    local v1 = a3 - last
    local Magnitude = v1.Magnitude

    if not (Magnitude < 0.001) and not (Magnitude > 400) then
        local v2, v3, v4
        local v5 = math.max(a2.width, 0.3)
        local v6 = math.max(v5, Magnitude / 12)
        local v7 = v1 / Magnitude
        local v8 = v7:Cross((Vector3.new(0, 1, 0)))

        if v8.Magnitude < 0.001 then
            v8 = v7:Cross((Vector3.new(1, 0, 0)))
        end

        local Unit = v8.Unit
        local u34 = Unit:Cross(v7)
        local u36 = v5 * 0.7
        local u38 = 1 / (v5 * 22)
        local u41 = os.clock() * 0.35

        local function wiggle(a1)
            -- Line: 307
            -- upvalues: u38 (val), a2 (val), u41 (val), Unit (ref), u34 (val), u36 (val)
            local v1 = (math.noise(a1 * u38, a2.seed, u41))
                + 0.35 * math.noise(a1 * u38 * 2.7, a2.seed + 7, u41)
            local v2 = (math.noise(a1 * u38, a2.seed + 31, u41))
                + 0.35 * (math.noise(a1 * u38 * 2.7, a2.seed + 53, u41))

            return (Unit * v1 + u34 * v2) * u36
        end

        local v9 = v6 - a2.carry
        local v10 = 0

        while v9 <= Magnitude do
            if not (v10 < 12) then
                break
            end

            v10 = v10 + 1
            v2 = a2.along + v9
            v3 = last + v1 * (v9 / Magnitude) + wiggle(v2)
            v4 = last + v1 * (v9 / Magnitude) + v7 * v5 + wiggle(v2 + v5)
            v2 = a2.pool[v10]
            v2.att.CFrame = CFrame.lookAt(v3, v4)

            v2.pe:Emit(1)

            v9 = v9 + v6
        end

        a2.carry = math.clamp(Magnitude - (v9 - v6), 0, v6)
        a2.along = a2.along + Magnitude

        return
    end

    a2.carry = 0
end

function u16.Update(a1, a2, a3) -- Line: 343; upvalues: atmos (val), thresholdDeficit (val)
    debug.profilebegin("Plane.Contrails:Update")

    if #a1.vortices ~= 0 and not a1._stopped then
        local liftL, opacity, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, width,
            wings_2
        local config = a1.config
        local v18 = math.max(a3.altitudeM or 0, 0)
        local v19, v20, v21 = atmos.at(v18, config.AMBIENT_TEMP_C_DEFAULT)
        local v22 = atmos.rh(v18, config.AMBIENT_TEMP_C_DEFAULT)
        v18 = thresholdDeficit(v19, v22)
        a1._dbg = {tC = v19 - 273.15, rh = v22, xTh = v18}
        local v23 = math.max(a3.tasMS or 0, 0)
        local wings = a1.wings and a1.wings.GetPanels and a1.wings:GetPanels()

        if a3.liftL then
            liftL = a3.liftL
            v1 = a3.liftR or a3.liftL
        elseif not wings or not (#wings > 0) then
            v2 = math.abs(a3.loadFactor or 1)
            local massKg = a3.massKg or config.AIRCRAFT_MASS_KG or 1000
            v1 = v2 * 0.5 * massKg * 9.80665
        else
            local liftVec
            v2 = (config.KG_PER_MASS_UNIT or 21.952) / (config.STUDS_PER_METER or 3.57)
            v3 = Vector3.new(0, 0, 0)
            v4 = Vector3.new(0, 0, 0)

            for i, v in ipairs(wings) do
                liftVec = v.liftVec

                if typeof(liftVec) == "Vector3" then
                    if v.side ~= "left" then
                        v4 = v4 + liftVec
                    else
                        v3 = v3 + liftVec
                    end
                end
            end

            liftL = v3.Magnitude * v2
            v1 = v4.Magnitude * v2
        end

        a1._LL = liftL
        a1._LR = v1
        local v24 = liftL + v1
        local WING_AREA_M2 = config.WING_AREA_M2
            or a1.spanM * a1.spanM / (config.WING_ASPECT_RATIO or 7)
        v4 = math.min(0.5 * v21 * v23 * v23 * WING_AREA_M2 * (config.FLAPS_LIFT_BONUS or 0.45) * (math.clamp(a3.flaps or 0, 0, 1)), v24 * 0.6)
        v3 = 0.7853981633974483 * a1.spanM
        v2 = (config.CONTRAIL_TIP_CORE_FRAC or 0.04) * a1.spanM
        v24 = config.CONTRAIL_FLAP_CORE_FRAC or 0.3
        local v25 = config.STUDS_PER_METER or 3.57
        local v26 = 0.06 / math.max(1.02 - v22, 0.02) + 0.3

        if v19 < 253.14999999999998 then
            v26 = v26 * 2.5
        end

        local v27, v28 = a1, a2

        for i2, i3 in ipairs(a1.vortices) do
            v5 = false

            if i3.part.Parent ~= nil then
                wings_2 = v27.wings
                    and v27.wings.IsSideDestroyed
                        and v27.wings:IsSideDestroyed(if not (i3.side < 0) then "right" else "left")
                v5 = not wings_2
            end

            v6 = 0
            v7 = 1

            if v5 and v23 > 15 then
                if i3.kind == "tip" then
                    v6 = math.max((i3.side < 0 and liftL or v1) - 0.5 * v4, 0) * 2
                        / (v21 * v23 * v3)
                    v7 = v2
                elseif v27.flapSpanM and 0 < v27.flapSpanM then
                    v6 = v4 / (v21 * v23 * v27.flapSpanM)
                    v7 = math.max(v24 * (i3.chordM or 0.5), 0.04)
                end
            end

            v8 = v6 / (6.283185307179586 * v7)
            v6 = 0.6931 * v21 * v8 * v8 / v20
            v9 = 0
            v10 = 0

            if v18 < v6 and v18 < 0.6 then
                v11 = math.min(v7 * (math.sqrt((math.log(1 / (math.max(v18 / v6, 0.001)))) * 1.9)), v7 * 1.6)
                v8 = math.min(v6, 0.6)
                v15 = v19 - 273.15
                v12 = v22 * (math.exp(17.62 * v15 / (243.12 + v15)) * 611.2) * (1 - v8)
                v15 = v19 * (1 - v8) ^ 0.2857 - 273.15
                v14 = math.max(v12 - (math.exp(17.62 * v15 / (243.12 + v15))) * 611.2, 0)
                v17 = v19 - 273.15
                v9 = math.clamp(v14 / (math.max((math.exp(17.62 * v17 / (243.12 + v17))) * 611.2, 1)) / 0.08, 0, 1)
                    ^ 0.6
                    * 0.7
                v10 = math.max(v11, v7 * 0.15) * 2 * v25
            end

            v7 = if not (i3.opacity < v9) then 4 else 10
            opacity = i3.opacity
            v13 = v9 - i3.opacity
            v16 = -v7 * v28
            i3.opacity = opacity + v13 * (1 - math.exp(v16))
            width = i3.width
            v13 = v10 - i3.width
            v16 = -8 * v28
            i3.width = width + v13 * (1 - math.exp(v16))
            v10 = false

            if 0.02 < i3.opacity then
                v10 = v5
            end

            if not v10 then
                i3.last = nil
                i3.carry = 0
            else
                v9 = os.clock()
                v11 = v9 - i3.styleAt

                if v11 > 0.1 then
                    i3.styleAt = v9
                    v7 = math.max(i3.width, 0.3)
                    v6 = 1 - i3.opacity
                    v5 = v26 * (0.6 + 0.8 * i3.opacity)
                    v11 = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, (math.min(v6 + 0.25, 1))),
                        NumberSequenceKeypoint.new(0.08, v6),
                        NumberSequenceKeypoint.new(0.4, v6 + (1 - v6) * 0.5),
                        (NumberSequenceKeypoint.new(1, 1)),
                    })
                    v6 = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, v7 * 1.1),
                        (NumberSequenceKeypoint.new(1, v7 * 2.6)),
                    })
                    v7 = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, -1.5),
                        (NumberSequenceKeypoint.new(1, -0.5)),
                    })
                    v12 = NumberRange.new(v5 * 0.7, v5)

                    for i4, j in ipairs(i3.pool) do
                        j.pe.Lifetime = v12
                        j.pe.Transparency = v11
                        j.pe.Size = v6
                        j.pe.Squash = v7
                    end
                end

                v14 = i3.part.CFrame:PointToWorldSpace(i3.lp)
                v27:_lay(i3, v14)
            end
        end

        debug.profileend()

        return
    end

    debug.profileend()
end

function u16.SideLift(a1) -- Line: 488
    if a1._stopped then
        return 0, 0
    end

    return a1._LL or 0, a1._LR or 0
end

function u16.Stop(a1) -- Line: 494
    a1._stopped = true
end

function u16:Destroy() -- Line: 498
    for i, v in ipairs(self.vortices) do
        for i2, i3 in ipairs(v.pool) do
            pcall(function() -- Line: 501; upvalues: i3 (val)
                i3.att:Destroy()
            end)
        end
    end

    table.clear(self.vortices)
end

u16.Cleanup = u16.Destroy

return u16