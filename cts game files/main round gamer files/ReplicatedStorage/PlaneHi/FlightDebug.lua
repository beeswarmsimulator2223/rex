-- Script path: game:GetService("ReplicatedStorage").PlaneHi.FlightDebug
-- Decompile time: 1670.26 ms

local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RigConversion = require(ReplicatedStorage:WaitForChild("RigConversion"))
local u24 = require(script.Parent:WaitForChild("JetDrive"))
local DebugOverlay = require(script.Parent:WaitForChild("DebugOverlay"))
local u34 = RigConversion.WorldStudsPerMeter()

local function S(a1) -- Line: 14; upvalues: u34 (ref)
    return a1 * u34
end

local function windVector(a1) -- Line: 16
    if typeof(a1) == "Vector3" then
        return a1
    end

    if type(a1) ~= "table" then
        return nil
    end

    local mean = a1.mean
    local gust = a1.gust
    local region = a1.region
    local v1 = (not (typeof(mean) ~= "Vector3") and mean or Vector3.new(0, 0, 0))
        + (not (typeof(gust) ~= "Vector3") and gust or Vector3.new(0, 0, 0))

    return v1 + (not (typeof(region) ~= "Vector3") and region or Vector3.new(0, 0, 0))
end

local u37 = {}
u37.__index = u37

local function textOn() -- Line: 34
    if _G.planedebugtext ~= nil then
        return _G.planedebugtext == true
    end

    return script.Parent:GetAttribute("DebugText") == true
end

local u39 = {[0] = "OFF", "SIMPLE", "COMPLEX"}

local function debugLevel() -- Line: 41
    local planedebuglevel = _G.planedebuglevel

    if type(planedebuglevel) ~= "number" then
        planedebuglevel = if not _G.planedebug then 0 else 1
    end

    if not _G.planedebug then
        planedebuglevel = 0
    end

    return planedebuglevel
end

local function labelsOn() -- Line: 48
    local planedebug = true
    local planedebuglevel = _G.planedebuglevel

    if type(planedebuglevel) ~= "number" then
        planedebuglevel = if not _G.planedebug then 0 else 1
    end

    if not _G.planedebug then
        planedebuglevel = 0
    end

    if not (planedebuglevel >= 2) then
        planedebug = _G.planedebug

        if planedebug then
            if _G.planedebugtext ~= nil then
                return _G.planedebugtext == true
            end

            planedebug = script.Parent:GetAttribute("DebugText") == true
        end
    end

    return planedebug
end

local u46 = {}
u46.back = Color3.fromRGB(13, 12, 10)
u46.ink = Color3.fromRGB(230, 224, 210)
u46.bone2 = Color3.fromRGB(176, 168, 152)
u46.dim = Color3.fromRGB(122, 116, 104)
u46.line = Color3.fromRGB(95, 90, 80)
u46.amber = Color3.fromRGB(255, 178, 30)
u46.soft = Color3.fromRGB(255, 210, 122)
local u85 = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Medium)

function u37.new_revprint() -- Line: 67
    print(("[FD] rev %d"):format(53))
end

local function fmtV(a1, a2) -- Line: 77
    local v1 = ("%%+.%df"):format(a2 or 1)
    return (v1 .. ", " .. v1 .. ", " .. v1):format(a1.X, a1.Y, a1.Z)
end

local function kgPerMass(a1) -- Line: 83; upvalues: RigConversion (val), u34 (ref)
    return a1 and a1.KG_PER_MASS_UNIT or RigConversion.KgPerRobloxMass(u34)
end

local function toKN(a1, a2) -- Line: 86; upvalues: RigConversion (val), u34 (ref)
    local KG_PER_MASS_UNIT = a1 and a1.KG_PER_MASS_UNIT or RigConversion.KgPerRobloxMass(u34)
    return a2 * KG_PER_MASS_UNIT / u34 / 1000
end

local function toKNm(a1, a2) -- Line: 87; upvalues: RigConversion (val), u34 (ref)
    local KG_PER_MASS_UNIT = a1 and a1.KG_PER_MASS_UNIT or RigConversion.KgPerRobloxMass(u34)
    return a2 * KG_PER_MASS_UNIT / (u34 * u34) / 1000
end

function u37.new(a1, a2)
    -- Line: 89
    -- upvalues: u37 (val), u34 (ref), RigConversion (val), UserInputService (val), u39 (val)
    u37.new_revprint()

    local u8 = setmetatable(
        {},
        u37
    )
    u8.aircraft = a1
    u8.config = a2
    u34 = a2 and a2.STUDS_PER_METER or RigConversion.WorldStudsPerMeter()
    u8._accum = 0
    u8._prevVel = a1.AssemblyLinearVelocity
    u8._prevAV = a1.AssemblyAngularVelocity
    u8._frames = 0
    u8._buf = table.create(1800)
    u8._bufN = 0
    u8._bufI = 0
    u8._bufT = 0
    u8._bufOn = false
    u8._conn = UserInputService.InputBegan:Connect(function(a1, a2)
        -- Line: 106
        -- upvalues: UserInputService (upval), u8 (val), u39 (upval)
        if a2 then
            return
        end

        local v1 = UserInputService:IsKeyDown(Enum.KeyCode.LeftShift)
            or UserInputService:IsKeyDown(Enum.KeyCode.RightShift)

        if a1.KeyCode == Enum.KeyCode.F3 and v1 then
            u8:CycleAeroMode()
            return
        end

        if a1.KeyCode == Enum.KeyCode.F3 then
            local planedebuglevel = _G.planedebuglevel

            if type(planedebuglevel) ~= "number" then
                planedebuglevel = if not _G.planedebug then 0 else 1
            end

            if not _G.planedebug then
                planedebuglevel = 0
            end

            local v2 = (planedebuglevel + 1) % 3
            _G.planedebuglevel = v2
            local __G = _G
            __G.planedebug = v2 > 0

            print(("[FlightDebug] %s"):format(u39[v2]))

            return
        end

        if a1.KeyCode == Enum.KeyCode.F6 then
            _G.planetrail = not _G.planetrail
            print(("[FlightDebug] flight-path trail %s"):format(if not _G.planetrail then "OFF (existing trail kept -- F7 clears)" else "ON"))

            return
        end

        if a1.KeyCode == Enum.KeyCode.F7 then
            u8:ClearTrail()
            return
        end

        if a1.KeyCode == Enum.KeyCode.F4 then
            u8:ToggleCapture()
            return
        end

        if a1.KeyCode == Enum.KeyCode.F5 then
            u8:CycleAeroMode()
        end
    end)

    u8:_watchTail()

    return u8
end

function u37:ToggleCapture(a2) -- Line: 135
    if self._bufOn then
        self._bufOn = false

        if a2 then
            print(("[FlightDebug] CAPTURE dumped -- %s"):format(a2))
        end

        self:_dumpCapture()

        return
    end

    self._bufN = 0
    self._bufI = 0
    self._bufT = 0
    self._bufOn = true

    if a2 then
        print(("[FlightDebug] CAPTURE recording -- %s (arm F4 before the test to keep the run-up)"):format(a2))
        return
    end

    print(("[FlightDebug] CAPTURE recording (last %.0fs kept) -- F4 again to dump"):format(30))
end

function u37:_watchTail() -- Line: 154
    local Attribute
    self._tailConns = {}
    self._tailGone = false
    local aircraft = self.aircraft and self.aircraft.Parent

    if not aircraft then
        return
    end

    local u7 = {}
    local u8 = {}

    local function consider(a1) -- Line: 162; upvalues: u8 (val), u7 (val)
        if a1:IsA("BasePart") and not u8[a1] and type((a1:GetAttribute("Health"))) == "number" then
            u8[a1] = true
            table.insert(u7, a1)
        end
    end

    for i, v in ipairs(aircraft:GetDescendants()) do
        if v.Name == "Tail"
            and v:IsA("BasePart")
            and not u8[v]
            and type((v:GetAttribute("Health"))) == "number" then
            u8[v] = true
            table.insert(u7, v)
        end
    end

    local v1 = nil

    for i2, i3 in ipairs({"Rudder", "Elevator"}) do
        for i4, j in ipairs(aircraft:GetDescendants()) do
            if j:IsA("BasePart") and j.Name == i3 then
                Attribute = j:GetAttribute("connectedto")

                if type(Attribute) == "string" and Attribute ~= "" then
                    v1 = Attribute
                    break
                end
            end
        end

        if v1 then
            break
        end
    end

    if v1 then
        for i5, k in ipairs(aircraft:GetDescendants()) do
            if k:IsA("BasePart")
                and k:GetAttribute("id") == v1
                and k:IsA("BasePart")
                and not u8[k]
                and type((k:GetAttribute("Health"))) == "number" then
                u8[k] = true
                table.insert(u7, k)
            end
        end
    end

    if #u7 == 0 then
        return
    end

    print(("[FlightDebug] tail capture armed -- %d part%s%s"):format(#u7, if #u7 ~= 1 then "s" else "", v1 and " (section \"" .. v1 .. "\")" or ""))

    local function evaluate(a1) -- Line: 198; upvalues: u7 (val), self (val)
        local v1 = true

        for i, v in ipairs(u7) do
            if 0 < (v:GetAttribute("Health") or 0) then
                v1 = false
                break
            end
        end

        if v1 and not self._tailGone then
            self._tailGone = true

            if not a1 then
                return
            end

            if self._bufOn then
                self:ToggleCapture("TAIL DESTROYED")
                return
            end

            print("[FlightDebug] TAIL DESTROYED (F4 before the test to capture it)")

            return
        end

        if not v1 then
            self._tailGone = false
        end
    end

    for i6, n in ipairs(u7) do
        table.insert(
            self._tailConns,
            ((n:GetAttributeChangedSignal("Health")):Connect(function() -- Line: 224; upvalues: evaluate (val)
                evaluate(true)
            end))
        )
    end

    evaluate(false)
end

function u37:_record(a2, a3, a4, a5, a6, a7, a8) -- Line: 230
    self._bufT = self._bufT + a2
    local v1 = self._bufI % 1800 + 1
    self._bufI = v1

    if self._bufN < 1800 then
        self._bufN = self._bufN + 1
    end

    local v2 = self._buf[v1]

    if not v2 then
        v2 = table.create(16)
        self._buf[v1] = v2
    end

    local inputs = a3.inputs or {}
    local coeffs = a3.coeffs or {}
    local aim = a3.aim or {}
    local flags = a3.flags or {}
    local v3 = 0

    if flags.stalled then
        v3 = v3 + 1
    end

    if aim.rollSat then
        v3 = v3 + 2
    end

    if aim.qAuthClip then
        v3 = v3 + 4
    end

    if aim.rAuthClip then
        v3 = v3 + 8
    end

    if coeffs.clamped then
        v3 = v3 + 16
    end

    if not aim.indiP then
        if aim.indiR and aim.indiR.aw then
            v3 = v3 + 32
        end
    elseif aim.indiP.aw or aim.indiR and aim.indiR.aw then
        v3 = v3 + 32
    end

    v2[1] = self._bufT
    v2[2] = a4
    v2[3] = a5
    v2[4] = a6
    v2[5] = (math.deg(a7.X))
    v2[6] = (math.deg(a7.Z))
    v2[7] = (math.deg(a7.Y))
    v2[8] = inputs.pitch or 0
    v2[9] = inputs.roll or 0
    v2[10] = inputs.yaw or 0
    v2[11] = a8
    v2[12] = coeffs.gNow or 0
    v2[13] = v3
    v2[14] = (math.deg(aim.cmdPitchRate or 0))
    v2[15] = (math.deg(aim.cmdRollRate or 0))
    v2[16] = (math.deg(aim.psiDamp or 0))
end

function u37:_eachRow(a2) -- Line: 273
    local _bufN = self._bufN
    local _bufI = 0

    if _bufN >= 1800 then
        _bufI = self._bufI
    end

    for i = 1, _bufN do
        a2(self._buf[(_bufI + i - 1) % 1800 + 1], i)
    end
end

local function stats(a1, a2) -- Line: 281
    local v1, v2
    local v3 = 0
    local v4 = (1 / 0)
    local v5 = (-1 / 0)

    for i = 1, a2 do
        v2 = a1[i]
        v3 = v3 + v2

        if v2 < v4 then
            v4 = v2
        end

        if v5 < v2 then
            v5 = v2
        end
    end

    local v6 = v3 / math.max(a2, 1)
    local v7 = 0
    local v8 = 0
    v2 = nil

    for j = 1, a2 do
        v3 = a1[j] - v6
        v7 = v7 + v3 * v3
        v1 = math.abs(v3)

        if v1 > 0.001 then
            v1 = v3 > 0

            if v2 ~= nil and v1 ~= v2 then
                v8 = v8 + 1
            end

            v2 = v1
        end
    end

    return v6, v4, v5, (math.sqrt(v7 / (math.max(a2, 1)))), v8
end

local function dampingRatio(a1, a2, a3, a4) -- Line: 306
    if not (a2 < 30) and not (a3 <= 0) and not (a4 <= 0) then
        local v1 = math.floor(a2 / 3)

        local function rmsOf(a1_2, a2) -- Line: 309; upvalues: a1 (val)
            local v1 = 0
            local v2 = 0

            for i = a1_2, a2 do
                v1 = v1 + a1[i] * a1[i]
                v2 = v2 + 1
            end

            return (math.sqrt(v1 / (math.max(v2, 1))))
        end

        local v2 = 0
        local v3 = 0

        for i = 1, v1 do
            v2 = v2 + a1[i] * a1[i]
            v3 = v3 + 1
        end

        local v4 = math.sqrt(v2 / (math.max(v3, 1)))
        v2 = a2 - v1 + 1
        v3 = 0
        local v5 = 0

        for j = v2, a2 do
            v3 = v3 + a1[j] * a1[j]
            v5 = v5 + 1
        end

        local v6 = math.sqrt(v3 / (math.max(v5, 1)))

        if not (v4 <= 1e-06) and not (v6 <= 1e-06) and not (v4 <= v6) then
            local v7 = a4 * 2 / 3 / a3

            if v7 < 0.5 then
                return nil
            end

            return math.log(v4 / v6) / v7 / 6.283185307179586
        end

        return nil
    end

    return nil
end

local function correlate(a1, a2, a3) -- Line: 323
    local v1, v2
    local v3 = 0
    local v4 = 0

    for i = 1, a3 do
        v3 = v3 + a1[i]
        v4 = v4 + a2[i]
    end

    v3 = v3 / math.max(a3, 1)
    v4 = v4 / math.max(a3, 1)
    local v5 = 0
    local v6 = 0
    local v7 = 0

    for j = 1, a3 do
        v1 = a1[j] - v3
        v2 = a2[j] - v4
        v5 = v5 + v1 * v2
        v6 = v6 + v1 * v1
        v7 = v7 + v2 * v2
    end

    v4 = math.sqrt(v6 * v7)

    return v4 > 1e-09 and v5 / v4 or 0
end

function u37:_dumpCapture() -- Line: 336; upvalues: stats (val), dampingRatio (val), correlate (val)
    local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23,
        v24
    local _bufN = self._bufN

    if _bufN < 10 then
        print("[FlightDebug] CAPTURE: nothing recorded")
        return
    end

    local u1068 = {}
    local u1088 = {}
    local u1108 = {}
    local u1116 = {}
    local u1136 = {}
    local u1144 = {}
    local u1164 = {}
    local u1184 = {}
    local u1192 = {}
    local u1193 = {}
    local u1213 = {}
    local u1233 = {}
    local u1259 = {}
    local u1279 = {}
    local u1299 = {}
    local u21 = {}
    local u22 = 0
    local u23 = 0
    local u24 = 0
    local u25 = 0
    local u26 = 0
    local u27 = 0
    local u28 = 0

    self:_eachRow(function(a1, a2)
        -- Line: 348
        -- upvalues: u1068 (val), u1088 (val), u1108 (val), u1116 (val), u1136 (val), u1144 (val), u1164 (val)
        -- upvalues: u1184 (val), u1192 (val), u1193 (val), u1213 (val), u1233 (val), u1259 (val), u1279 (val)
        -- upvalues: u1299 (val), u21 (val), u22 (ref), u23 (ref), u24 (ref), u25 (ref), u26 (ref), u27 (ref), u28 (ref)
        local v1 = a1[1]
        local v2 = a1[2]
        local v3 = a1[3]
        local v4 = a1[4]
        u1068[a2] = v1
        u1088[a2] = v2
        u1108[a2] = v3
        u1116[a2] = v4
        local v5 = a1[5]
        v1 = a1[6]
        v2 = a1[7]
        u1136[a2] = v5
        u1144[a2] = v1
        u1164[a2] = v2
        v5 = a1[8]
        v1 = a1[9]
        v2 = a1[10]
        u1184[a2] = v5
        u1192[a2] = v1
        u1193[a2] = v2
        v5 = a1[11]
        v1 = a1[12]
        v2 = a1[13]
        u1213[a2] = v5
        u1233[a2] = v1
        u1259[a2] = v2
        local v6 = a1[14] or 0
        v1 = a1[15]
        u1279[a2] = v6
        u1299[a2] = v1 or 0
        u21[a2] = a1[16] or 0
        local v7 = a1[13]

        if 1 <= v7 % 2 then
            u22 = u22 + 1
        end

        if 2 <= v7 % 4 then
            u23 = u23 + 1
        end

        if 4 <= v7 % 8 then
            u24 = u24 + 1
        end

        if 8 <= v7 % 16 then
            u25 = u25 + 1
        end

        if 16 <= v7 % 32 then
            u26 = u26 + 1
        end

        if v7 >= 32 then
            u27 = u27 + 1
        end

        if 0.8 <= (math.abs(a1[9])) then
            u28 = u28 + 1
        end
    end)

    local u1376 = math.max(u1068[_bufN] - u1068[1], 0.001)

    local function period(a1) -- Line: 366; upvalues: u1376 (val)
        if a1 < 2 then
            return 0
        end

        return u1376 * 2 / a1
    end

    local u40 = {}

    local function line(a1) -- Line: 372; upvalues: u40 (val)
        u40[#u40 + 1] = a1
    end

    _, v1, v2 = stats(u1088, _bufN)
    local v25, v26, v27 = stats(u1108, _bufN)
    _, v3, v4, v5, v6 = stats(u1144, _bufN)
    _, v7, v8, v9, v10 = stats(u1164, _bufN)
    local v28, v29, v30, v31, v32 = stats(u1116, _bufN)
    _, v11, v12 = stats(u1233, _bufN)
    _, v13, v14, v15 = stats(u1192, _bufN)
    _, v17, v18, v19 = stats(u1184, _bufN)
    u40[#u40 + 1] = "================ FLIGHTDEBUG CAPTURE ================"
    local v33 = ("window %.1fs, %d frames (%.0f Hz)   TAS %.0f..%.0f m/s (%.0f..%.0f kt)"):format(u1376, _bufN, _bufN / u1376, v1, v2, v1 * 1.943844, v2 * 1.943844)
    u40[#u40 + 1] = v33
    v33 = ("aoa  %+6.1f .. %+6.1f  (mean %+.1f)      G  %+.2f .. %+.2f"):format(v26, v27, v25, v11, v12)
    u40[#u40 + 1] = v33
    u40[#u40 + 1] = "-- oscillation ------------------------------------"
    v33 = ("  p (roll)  %+6.1f .. %+6.1f  rms %5.2f  period %4.2fs"):format(v3, v4, v5, if not (v6 < 2) then u1376 * 2 / v6 else 0)
    u40[#u40 + 1] = v33
    v33 = ("  r (yaw)   %+6.1f .. %+6.1f  rms %5.2f  period %4.2fs"):format(v7, v8, v9, if not (v10 < 2) then u1376 * 2 / v10 else 0)
    u40[#u40 + 1] = v33
    v33 = ("  beta      %+6.1f .. %+6.1f  rms %5.2f  period %4.2fs  (mean %+.1f)"):format(v29, v30, v31, if not (v32 < 2) then u1376 * 2 / v32 else 0, v28)
    u40[#u40 + 1] = v33
    local v34 = dampingRatio(u1144, _bufN, v16, u1376)
    v12 = v16 > 0 and 6.283185307179586 / v16 or 0
    v11 = v31 > 0.0001 and v12 > 0 and v5 / v31 / v12 or nil
    local v35 = v11 and ("%.1f"):format(v11) or "n/a"
    v33 = ("  damping zeta %s   roll:sideslip |phi/beta| %s"):format(v34 and ("%.3f"):format(v34) or "n/a (no decay in window)", v35)
    u40[#u40 + 1] = v33

    if v34 and v34 > 0 then
        v33 = ("  -> a disturbance decays to half in %.1f cycles (%.1fs)"):format(0.6931471805599453 / (6.283185307179586 * v34), 0.6931471805599453 / (6.283185307179586 * v34) * v16)
        u40[#u40 + 1] = v33
    end

    v33 = correlate(u1144, u1116, _bufN)
    local v36 = correlate(u1144, u1192, _bufN)
    local v37 = ("  corr p:beta %+.2f   corr p:aileron %+.2f"):format(v33, v36)
    u40[#u40 + 1] = v37
    _, _, _, v20 = stats(u21, _bufN)

    if v20 > 0.001 then
        local v38 = correlate(u21, u1116, _bufN)
        v21 = ("  psiDamp   rms %5.2f deg  corr psiDamp:beta %+.2f%s"):format(v20, v38, if not (0.6 < (math.abs(v38))) then "" else if v31 > 0.1 then "   <-- DAMPER IS RIDING THE LATERAL MODE (AIM_BANK_D / AIM_BANK_D_WASHOUT)" else if not (v5 > 0.15) then "" else "   <-- DAMPER IS RIDING THE LATERAL MODE (AIM_BANK_D / AIM_BANK_D_WASHOUT)")
        u40[#u40 + 1] = v21
    end

    v20 = "quiet"

    if v5 > 0.15 or v31 > 0.1 then
        v20 = if not (v33 < -0.7) then
            if not ((math.abs(v33)) < 0.4) then
                if not (v33 > 0.7) then
                    "mixed roll/sideslip"
                else
                    "p/beta in phase -> spiral / steady turn, not an oscillation"
            else
                "p/beta in quadrature -> DUTCH ROLL (the airframe's own lateral mode)"
        else
            "beta ANTI-PHASE with p -> ADVERSE YAW: the roll makes its own sideslip"

        if 0.6 < (math.abs(v36)) then
            v20 = v20 .. "\n     + aileron IN PHASE with p -> the roll loop is sustaining it, not damping it"
        end
    end

    v21 = "  => " .. v20
    u40[#u40 + 1] = v21
    _, v22, v23, v24 = stats(u1193, _bufN)
    u40[#u40 + 1] = "-- controls ---------------------------------------"
    local v39 = ("  elevator %+.2f .. %+.2f  rms %.2f     aileron %+.2f .. %+.2f  rms %.2f"):format(v17, v18, v19, v13, v14, v15)
    u40[#u40 + 1] = v39
    v39 = ("  rudder   %+.2f .. %+.2f  rms %.2f     vs sideslip rms %.2f deg"):format(v22, v23, v24, v31)
    u40[#u40 + 1] = v39
    v39 = ("  aileron on the stop (>=0.80) in %d%% of frames"):format((math.floor(u28 / _bufN * 100 + 0.5)))
    u40[#u40 + 1] = v39
    v39 = ("  flags: STALL %d  RSAT %d  QSAT %d  PSAT %d  CLAMPED %d  AW %d  (frames)"):format(u22, u23, u24, u25, u26, u27)
    u40[#u40 + 1] = v39

    print(table.concat(u40, "\n"))

    v24 = math.max(1, (math.ceil(_bufN / 150)))
    v23 = {
        "---- capture rows (every " .. v24 .. " frames) ----",
        "    t   tas   aoa  beta |     q  qCmd |     p  rCmd |     r |    P     R     Y | bank    G | flg",
    }
    v22 = {}

    for i = 1, _bufN, v24 do
        v21 = u1259[i]
        v20 = ""

        if 1 <= v21 % 2 then
            v20 = v20 .. "S"
        end

        if 2 <= v21 % 4 then
            v20 = v20 .. "R"
        end

        if 4 <= v21 % 8 then
            v20 = v20 .. "Q"
        end

        if 8 <= v21 % 16 then
            v20 = v20 .. "P"
        end

        if 16 <= v21 % 32 then
            v20 = v20 .. "C"
        end

        if v21 >= 32 then
            v20 = v20 .. "W"
        end

        v23[#v23 + 1] = (("%5.2f %5.1f %+5.1f %+5.1f | %+5.1f %+5.1f | %+5.1f %+5.1f | %+5.1f | %+5.2f %+5.2f %+5.2f | %+4.0f %+4.2f | %s"):format(u1068[i], u1088[i], u1108[i], u1116[i], u1136[i], u1279[i], u1144[i], u1299[i], u1164[i], u1184[i], u1192[i], u1193[i], u1213[i], u1233[i], v20))

        if #v23 >= 50 then
            v22[#v22 + 1] = (table.concat(v23, "\n"))
            v23 = {}
        end
    end

    if #v23 > 0 then
        v22[#v22 + 1] = (table.concat(v23, "\n"))
    end

    for i2, v in ipairs(v22) do
        print(v)
    end

    print(("[FlightDebug] CAPTURE dumped: %.1fs, %d rows"):format(u1376, (math.ceil(_bufN / v24))))
end

function u37:Destroy() -- Line: 481
    if self._conn then
        self._conn:Disconnect()

        self._conn = nil
    end

    local _ipairs = ipairs
    local _tailConns = self._tailConns or {}

    for i, v in _ipairs(_tailConns) do
        v:Disconnect()
    end

    self._tailConns = nil
    local _pairs = pairs
    local _labels = self._labels or {}

    for k, i2 in _pairs(_labels) do
        i2.att:Destroy()
    end

    self._labels = nil
    local _pairs_2 = pairs
    local _markers = self._markers or {}

    for k2, j in _pairs_2(_markers) do
        j:Destroy()
    end

    local _pairs_3 = pairs
    local _markerAtt = self._markerAtt or {}

    for k3, k4 in _pairs_3(_markerAtt) do
        k4:Destroy()
    end

    local _pairs_4 = pairs
    local _lines = self._lines or {}

    for k5, n in _pairs_4(_lines) do
        n:Destroy()
    end

    local _pairs_5 = pairs
    local _spanLines = self._spanLines or {}

    for k6, m in _pairs_5(_spanLines) do
        m:Destroy()
    end

    local _pairs_6 = pairs
    local _surfLines = self._surfLines or {}

    for k7, i5 in _pairs_6(_surfLines) do
        i5:Destroy()
    end

    local _pairs_7 = pairs
    local _momLines = self._momLines or {}

    for k8, i6 in _pairs_7(_momLines) do
        i6:Destroy()
    end

    local _pairs_8 = pairs
    local _aeroLines = self._aeroLines or {}

    for k9, i7 in _pairs_8(_aeroLines) do
        i7:Destroy()
    end

    local _pairs_9 = pairs
    local _tags = self._tags or {}

    for k10, i8 in _pairs_9(_tags) do
        i8:Destroy()
    end

    self._aeroLines = nil
    self._aeroUsed = nil

    if self._legend then
        self._legend.gui:Destroy()

        self._legend = nil
    end

    self._markers = nil
    self._markerAtt = nil
    self._lines = nil
    self._spanLines = nil
    self._surfLines = nil
    self._momLines = nil
    self._trailLast = nil
end

local u101 = {}
u101.com = {label = "com", size = 0.25, glyph = "ringdot", color = u46.ink}
u101.np = {label = "np", size = 0.25, glyph = "ring", color = u46.soft}
u101.col = {label = "cop", size = 0.16, glyph = "square", color = u46.amber}

function u37:_getMarker(a2) -- Line: 510; upvalues: u101 (val), u34 (ref), u85 (val)
    local _markers = self._markers or {}
    self._markers = _markers
    local v1 = self._markers[a2]

    if v1 and v1.Parent then
        return v1
    end

    local v2 = u101[a2]
    v1 = Instance.new("SphereHandleAdornment")
    v1.Name = "FD_" .. v2.label
    v1.Adornee = self.aircraft
    v1.Radius = v2.size * u34 * 0.5
    v1.Color3 = v2.color
    v1.Transparency = 1
    v1.AlwaysOnTop = true
    v1.ZIndex = 2
    local Attachment = Instance.new("Attachment")
    Attachment.Name = "FD_" .. v2.label .. "_att"
    Attachment.Parent = self.aircraft
    local BillboardGui = Instance.new("BillboardGui")
    BillboardGui.Name = "Label"
    BillboardGui.Adornee = Attachment
    BillboardGui.Size = UDim2.fromOffset(18, 18)
    BillboardGui.AlwaysOnTop = true
    BillboardGui.LightInfluence = 0
    BillboardGui.ClipsDescendants = false
    local Frame = Instance.new("Frame")
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Position = UDim2.fromScale(0.5, 0.5)
    local v3 = not (v2.glyph ~= "square") and UDim2.fromOffset(10, 10)
        or UDim2.fromOffset(14, 14)
    Frame.Size = v3
    Frame.BackgroundTransparency = 1
    local UIStroke = Instance.new("UIStroke")
    UIStroke.Color = v2.color
    UIStroke.Thickness = 1.5
    UIStroke.Parent = Frame

    if v2.glyph ~= "square" then
        local UICorner = Instance.new("UICorner")
        UICorner.CornerRadius = UDim.new(0.5, 0)
        UICorner.Parent = Frame
    end

    Frame.Parent = BillboardGui

    if v2.glyph == "ringdot" then
        local Frame_2 = Instance.new("Frame")
        Frame_2.AnchorPoint = Vector2.new(0.5, 0.5)
        Frame_2.Position = UDim2.fromScale(0.5, 0.5)
        Frame_2.Size = UDim2.fromOffset(4, 4)
        Frame_2.BackgroundColor3 = v2.color
        Frame_2.BorderSizePixel = 0
        local UICorner_2 = Instance.new("UICorner")
        UICorner_2.CornerRadius = UDim.new(0.5, 0)
        UICorner_2.Parent = Frame_2
        Frame_2.Parent = Frame
    end

    local v4 = Instance.new("TextLabel")
    v4.Position = UDim2.new(1, 3, 0, -12)
    v4.Size = UDim2.fromOffset(40, 14)
    v4.BackgroundTransparency = 1
    v4.Text = v2.label
    v4.TextColor3 = v2.color
    v4.TextStrokeTransparency = 0.45
    v4.TextSize = 12
    v4.TextXAlignment = Enum.TextXAlignment.Left
    v4.FontFace = u85
    v4.Parent = BillboardGui
    BillboardGui.Parent = Attachment
    v1.Parent = self.aircraft
    self._markers[a2] = v1
    local _markerAtt = self._markerAtt or {}
    self._markerAtt = _markerAtt
    self._markerAtt[a2] = Attachment

    return v1
end

local function forceScale(a1) -- Line: 590; upvalues: u34 (ref)
    return (_G.planedebugforcescale or 3.4) * u34 / math.max(a1 or 1, 1)
end

local soft = u46.soft
local bone2 = u46.bone2
local ink = u46.ink
local ink_2 = u46.ink
local u114 = {}
local v1 = {key = "weight", station = "com", color = u46.ink}
u114[1] = {key = "lift", station = "col", color = soft}
u114[2] = {key = "fin", station = "fin", color = soft}
u114[3] = {key = "tail", station = "tail", color = soft}
u114[4] = v1
u114[5] = {key = "drag", station = "com", gain = 5, color = bone2}
u114[6] = {key = "parasite", station = "col", gain = 5, color = bone2}
u114[7] = {key = "finDrag", station = "fin", gain = 5, color = bone2}
u114[8] = {key = "tailDrag", station = "tail", gain = 5, color = bone2}

local function headFor(a1, a2) -- Line: 624; upvalues: DebugOverlay (val), u34 (ref)
    local head = a1:FindFirstChild("head")

    if head then
        return head
    end

    local v1 = DebugOverlay.cone()
    v1.Name = "head"
    v1.Adornee = a1.Adornee
    v1.Color3 = a2
    v1.Height = 0.15 * u34
    v1.Radius = 0.048 * u34
    v1.AlwaysOnTop = true
    v1.ZIndex = a1.ZIndex
    v1.Parent = a1

    return v1
end

local function drawArrow(a1, a2, a3, a4, a5) -- Line: 639; upvalues: u34 (ref), headFor (val)
    local v1 = 0.15 * u34
    local v2 = math.min(v1, a5 * 0.45)
    a1.Color3 = a2
    a1.Visible = true
    a1.Length = math.max(a5 - v2, 0.015 * u34)
    a1.CFrame = CFrame.lookAt(a3, a3 + a4)
    local v3 = headFor(a1, a2)
    v3.Height = v2
    v3.Radius = 0.048 * u34 * v2 / v1
    v3.Color3 = a2
    v3.Visible = true
    v1 = a3 + a4 * a5
    v3.CFrame = CFrame.lookAt(v1 - a4 * v2, v1)
end

local function hideArrow(a1) -- Line: 657
    a1.Visible = false
    local head = a1:FindFirstChild("head")

    if head then
        head.Visible = false
    end
end

function u37:_getLine(a2, a3) -- Line: 663; upvalues: DebugOverlay (val)
    local _lines = self._lines or {}
    self._lines = _lines
    local v1 = self._lines[a2]

    if v1 and v1.Parent then
        return v1
    end

    v1 = DebugOverlay.line()
    v1.Name = "FD_force_" .. a2
    v1.Adornee = self.aircraft
    v1.Color3 = a3
    v1.Thickness = 4
    v1.AlwaysOnTop = true
    v1.ZIndex = 1
    v1.Parent = self.aircraft
    self._lines[a2] = v1

    return v1
end

local function panelAlive(a1) -- Line: 684
    local v1 = false

    if a1.part ~= nil then
        v1 = false

        if a1.part.Parent ~= nil then
            v1 = not a1.destroyed
        end
    end

    return v1
end

local function partAlive(a1) -- Line: 688
    if a1 and a1.Parent then
        local Attribute = a1:GetAttribute("Health")
        local v1 = true

        if Attribute ~= nil then
            v1 = Attribute > 0
        end

        return v1
    end

    return false
end

local function trailingParts(a1) -- Line: 694
    local part
    local v1 = {}
    local v2 = {}
    local _ipairs = ipairs
    local ailParts = a1.ailParts or {}

    for i, v in _ipairs(ailParts) do
        if not v1[v] then
            v1[v] = true
            v2[#v2 + 1] = v
        end
    end

    local _ipairs_2 = ipairs
    local flapParts = a1.flapParts or {}

    for i2, i3 in _ipairs_2(flapParts) do
        part = i3.part

        if part and not v1[part] then
            v1[part] = true
            v2[#v2 + 1] = part
        end
    end

    return v2
end

function u37:_wingGeometry(a2) -- Line: 706; upvalues: trailingParts (val)
    local Attribute, Attribute_2, CFrame_12, RightVector, Size_2, X, X_2, X_3, X_4, _ipairs, flapParts, surf, v1, v2,
        v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25,
        v26, v27, v28, v29
    local v30 = {}
    local v31, v32 = self, a2

    for i, v in ipairs(a2) do
        v29 = #v30 + 1
        v1 = false

        if v.part ~= nil then
            v1 = false

            if v.part.Parent ~= nil then
                v1 = not v.destroyed
            end
        end

        v30[v29] = if not v1 then "0" else "1"

        for i2, i3 in ipairs((trailingParts(v))) do
            v3 = #v30 + 1

            if not i3 then
                v4 = false
            elseif i3.Parent then
                Attribute_2 = i3:GetAttribute("Health")
                v4 = true

                if Attribute_2 ~= nil then
                    v4 = Attribute_2 > 0
                end
            else
                v4 = false
            end

            v30[v3] = if not v4 then "0" else "1"
        end
    end

    local v33 = table.concat(v30)

    if v31._wingGeo and v31._wingGeoFor == v32 and v31._wingGeoSig == v33 then
        return v31._wingGeo
    end

    local CFrame_2 = v31.aircraft.CFrame
    local WING_CP_CHORD_FRAC = v31.config and v31.config.WING_CP_CHORD_FRAC or 0.25
    local v34 = {left = 0, right = 0}

    for i4, j in ipairs(v32) do
        v2 = false

        if j.part ~= nil then
            v2 = false

            if j.part.Parent ~= nil then
                v2 = not j.destroyed
            end
        end

        if v2 then
            v34[j.side] = (math.max(v34[j.side], (math.abs(j.x)) + (j.halfWidth or 0)))
        end
    end

    local v35 = {}

    for i5, k in ipairs(v32) do
        local part = k.part
        v3 = false

        if k.part ~= nil then
            v3 = false

            if k.part.Parent ~= nil then
                v3 = not k.destroyed
            end
        end

        if v3 and k.spanU and k.chordU and 0 < v34[k.side] then
            local spanU = k.spanU
            local chordU = k.chordU
            local u145 = Vector3.new(1, 1, 1) - spanU - chordU
            v5 = part.Size:Dot(spanU) * 0.5
            v6 = u145
            local u1089 = part.Size:Dot(v6) * 0.5
            local u1095 = part.Size:Dot(chordU)
            X = CFrame_2:PointToObjectSpace(part.CFrame * (spanU * v5)).X
            X_2 = (CFrame_2:PointToObjectSpace(part.CFrame * (spanU * -v5))).X
            v7 = if not ((math.abs(X)) < math.abs(X_2)) then -1 else 1
            v6 = CFrame_2:VectorToObjectSpace((part.CFrame:VectorToWorldSpace(u145)))

            if v6.Y < 0 then
                u145 = -u145
                v6 = -v6
            end

            if not (CFrame_2:VectorToObjectSpace((part.CFrame:VectorToWorldSpace(chordU))).Z < 0) then
                u1101 = -1
            else
                local u1101 = 1
            end

            v8 = math.clamp(math.round(16 * (k.halfWidth or v5) / v34[k.side]), 2, 8)
            v9 = {}
            v10 = (part.CFrame:VectorToWorldSpace(chordU)) * -u1101
            v10 = 1e-06 < v10.Magnitude and v10.Unit or Vector3.new(0, 0, 1)
            local u1131 = CFrame_2:VectorToObjectSpace(v10)
            RightVector = CFrame_2.RightVector
            v12 = (part.CFrame * (chordU * (u1101 * u1095 * 0.5))):Dot(v10)
            v13 = {}
            v14 = {}
            _ipairs = ipairs
            flapParts = k.flapParts or {}

            for i6, n in _ipairs(flapParts) do
                if n.part then
                    v14[n.part] = true
                end
            end

            for i7, m in ipairs((trailingParts(k))) do
                if not m then
                    v18 = false
                elseif m.Parent then
                    Attribute = m:GetAttribute("Health")
                    v18 = true

                    if Attribute ~= nil then
                        v18 = Attribute > 0
                    end
                else
                    v18 = false
                end

                if v18 then
                    CFrame_12 = m.CFrame
                    Size_2 = m.Size
                    X_4 = CFrame_2:PointToObjectSpace(m.Position).X
                    v20 = 0.5
                        * ((math.abs((CFrame_12.RightVector:Dot(RightVector)))) * Size_2.X
                            + (math.abs((CFrame_12.UpVector:Dot(RightVector)))) * Size_2.Y
                            + (math.abs((CFrame_12.LookVector:Dot(RightVector)))) * Size_2.Z)
                    v21 = {
                        {Vector3.new(1, 0, 0), CFrame_12.RightVector, Size_2.X},
                        {Vector3.new(0, 1, 0), CFrame_12.UpVector, Size_2.Y},
                        {Vector3.new(0, 0, 1), CFrame_12.ZVector, Size_2.Z},
                    }
                    v22 = nil
                    v23 = 0

                    for i8, i52 in ipairs(v21) do
                        v27 = i52[2]:Dot(v10)
                        v28 = math.abs(v27)

                        if math.abs(v23) < v28 then
                            v22 = i52
                            v23 = v27
                        end
                    end

                    if v22 then
                        v21 = 0.5
                            * ((math.abs((CFrame_12.RightVector:Dot(v10)))) * Size_2.X
                                + (math.abs((CFrame_12.UpVector:Dot(v10)))) * Size_2.Y
                                + (math.abs((CFrame_12.ZVector:Dot(v10)))) * Size_2.Z)
                        v24 = #v13 + 1
                        v25 = {
                            part = m,
                            flap = v14[m] == true,
                            xLo = X_4 - v20,
                            xHi = X_4 + v20,
                        }
                        v26 = v22[1]
                        v25.axis = v26 * (if not (v23 < 0) then 1 else -1)
                        v25.chord = v22[3]
                        v25.start = m.Position:Dot(v10) - v21 - v12
                        v13[v24] = v25
                    end
                end
            end

            v14 = u1095

            for i9, i62 in ipairs(v13) do
                v14 = math.max(v14, u1095 + i62.chord)
            end

            function surf(a1, a2)
                -- Line: 801
                -- upvalues: CFrame_2 (val), part (val), spanU (val), u145 (ref), u1089 (val), chordU (val), u1101 (val)
                -- upvalues: u1095 (val), u1131 (val)
                return (CFrame_2:PointToObjectSpace(part.CFrame * (spanU * a1 + u145 * u1089 + chordU * (u1101 * u1095 * 0.5))))
                    + u1131 * (a2 * u1095)
            end

            for i72 = 1, v8 do
                v11 = (i72 - 0.5) / v8
                v10 = v7 * v5 * (1 - v11 * 2)
                X_3 = CFrame_2:PointToObjectSpace(part.CFrame * (spanU * v10)).X
                v16 = nil

                for i10, i82 in ipairs(v13) do
                    if i82.xLo <= X_3 and X_3 <= i82.xHi then
                        v16 = i82
                        break
                    end
                end

                v17 = v16 and math.max(v16.start, u1095) or u1095
                v18 = v17 + (v16 and v16.chord or 0)
                v19 = {
                    pos = (CFrame_2:PointToObjectSpace(part.CFrame * (spanU * v10 + u145 * u1089 + chordU * (u1101 * u1095 * 0.5))))
                        + u1131 * (WING_CP_CHORD_FRAC * u1095),
                }
                v19.le = (CFrame_2:PointToObjectSpace(part.CFrame * (spanU * v10 + u145 * u1089 + chordU * (u1101 * u1095 * 0.5))))
                    + u1131 * (0 * u1095)
                v20 = v17 / u1095
                v19.hinge = (CFrame_2:PointToObjectSpace(part.CFrame * (spanU * v10 + u145 * u1089 + chordU * (u1101 * u1095 * 0.5))))
                    + u1131 * (v20 * u1095)
                v21 = v17 / u1095
                v20 = (CFrame_2:PointToObjectSpace(part.CFrame * (spanU * v10 + u145 * u1089 + chordU * (u1101 * u1095 * 0.5))))
                    + u1131 * (v21 * u1095)
                v19.te = v20 + u1131 * (v16 and v16.chord or 0)
                v19.chord = v18
                v19.hingeFrac = v17 / v18
                v19.piece = v16
                v19.eta = math.abs(X_3)
                v9[i72] = v19
            end

            v15 = {
                stations = v9,
                tip = v34[k.side],
                tipPos = (CFrame_2:PointToObjectSpace(part.CFrame * (spanU * (-v7 * v5) + u145 * u1089 + chordU * (u1101 * u1095 * 0.5))))
                    + u1131 * (WING_CP_CHORD_FRAC * u1095),
                chord = v14,
                chordDir = u1131,
                normal = v6,
            }
            v35[i5] = v15
        end
    end

    v31._wingGeo = v35
    v31._wingGeoFor = v32
    v31._wingGeoSig = v33

    return v35
end

function u37:_getSpanLine(a2, a3) -- Line: 848; upvalues: DebugOverlay (val)
    local _spanLines = self._spanLines or {}
    self._spanLines = _spanLines
    local v1 = self._spanLines[a2]

    if v1 and v1.Parent then
        return v1
    end

    v1 = DebugOverlay.line()
    v1.Name = "FD_span_" .. a2
    v1.Adornee = self.aircraft
    v1.Color3 = a3
    local v2 = string.sub(tostring(a2), 1, 1)

    if v2 == "e" then
        v1.Thickness = 3
    elseif v2 == "f" or v2 == "t" or v2 == "v" or tonumber(v2) then
        v1.Thickness = 2
    elseif v2 ~= "d" then
        v1.Thickness = 4
    else
        v1.Thickness = 2
    end

    v1.AlwaysOnTop = true
    v1.ZIndex = 1
    v1.Parent = self.aircraft
    self._spanLines[a2] = v1

    return v1
end

local function outermostLive(a1) -- Line: 883
    local v1, v2, v3
    local v4 = {}

    for i, v in ipairs(a1) do
        v1 = false

        if v.part ~= nil then
            v1 = false

            if v.part.Parent ~= nil then
                v1 = not v.destroyed
            end
        end

        if v1 then
            v1 = if not ((v.x or 0) < 0) then "R" else "L"
            v2 = (math.abs(v.x or 0)) + (v.halfWidth or 0)
            v3 = v4[v1]

            if not v3 or v3.reach < v2 then
                v4[v1] = {idx = i, reach = v2}
            end
        end
    end

    local v5 = {}

    for k, i2 in pairs(v4) do
        v5[i2.idx] = true
    end

    return v5
end

function u37:_updateTipVortices(a2, a3, a4, a5, a6, a7)
    -- Line: 899
    -- upvalues: outermostLive (val), u34 (ref), bone2 (val)
    local Magnitude, Unit, Unit_2, Unit_3, tipPos, v1, v2, v3, v4, v5, v6, v7, v8, v9

    if _G.planedebugvortex == false then
        return
    end

    local v10 = outermostLive(a2)
    local v11 = math.min((a6 or 0) * 0.5, 50 * u34)
    local v12, v13, v14, v15, v16 = a3, a4, a7, self, a5

    for i, v in ipairs(a2) do
        v1 = v12[i]
        Magnitude = (v.dragVec or Vector3.new(0, 0, 0)).Magnitude

        if v1 and v10[i] then
            v2 = math.clamp(Magnitude * v13 * 0.11764705882352942, 0.06 * u34, 0.45 * u34)
            tipPos = v1.tipPos or v1.stations[#v1.stations].pos
            Unit = v.dragVec and 0.0001 < v.dragVec.Magnitude and v.dragVec.Unit
                or v14 or Vector3.new(0, 0, 1)
            v3 = Unit:Cross(v1.normal)
            Unit_3 = (if not (v3.Magnitude < 0.001) then v3.Unit else Vector3.new(1, 0, 0)):Cross(Unit).Unit
            v4 = if not (v.x < 0) then -1 else 1
            v5 = nil

            for i2 = 0, 30 do
                v6 = i2 / 30
                v7 = v4 * v6 * 3 * 2 * 3.141592653589793
                v8 = v2 * (v6 * 0.3500000000000001 + 1)
                v9 = tipPos + Unit * (v6 * v11)
                    + (Unit_2 * math.cos(v7) + Unit_3 * math.sin(v7)) * v8

                if v5 then
                    v8 = "v" .. i .. "_" .. i2
                    v7 = v15:_getSpanLine(v8, bone2)
                    v6 = v9 - v5

                    if 0.001 < v6.Magnitude then
                        v7.Visible = true
                        v7.Length = v6.Magnitude
                        v7.CFrame = CFrame.lookAt(v5, v9)
                        v16[v8] = true
                    end
                end

                v5 = v9
            end
        end
    end
end

local bone2_2 = u46.bone2
local amber = u46.amber

local function separationAt(a1, a2) -- Line: 967
    local v1 = math.clamp(((math.deg((math.abs(a1)))) - (a2 - 3)) / 12, 0, 1)
    return v1 * v1 * (3 - 2 * v1)
end

function u37:_updateFlowLines(a2, a3, a4, a5, a6, a7, a8, a9, a10, a11)
    -- Line: 973
    -- upvalues: amber (val), bone2_2 (val)
    local X_4, attachedAt, piece, pointAt, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17,
        v18, v19, v20, v21
    local v22 = a9 or 8
    local v23 = a10 or 6

    if _G.planedebugflow == false then
        return
    end

    local v24 = os.clock()
    local v25 = (a5 or 0) * 0.1
    local CFrame_2 = self.aircraft.CFrame
    local v26 = a7 or "f"
    local v27 = self._spoilNow or 0
    local v28 = {}

    if v27 > 0.01 and not a8 then
        local CFrame_3, Size, v29, v30, v31, v32

        for i, v in ipairs(self:_collectSurfaces()) do
            if v.kind == "Spoiler" and v.part.Parent and v.alive ~= false then
                CFrame_3 = v.part.CFrame
                Size = v.part.Size
                v30 = CFrame_2:VectorToObjectSpace(CFrame_3.RightVector)
                v31 = CFrame_2:VectorToObjectSpace(CFrame_3.UpVector)
                v32 = CFrame_2:VectorToObjectSpace(CFrame_3.LookVector)
                v29 = ((math.abs(v30.X)) * Size.X
                    + (math.abs(v31.X)) * Size.Y
                    + (math.abs(v32.X)) * Size.Z)
                    * 0.5
                v32 = CFrame_2:PointToObjectSpace(v.part.Position)
                v28[#v28 + 1] = {x0 = v32.X - v29, x1 = v32.X + v29, pos = v32}
            end
        end
    end

    local v33 = math.clamp(v27 * 1.5, 0, 1)

    for i2, i3 in ipairs(a2) do
        v27 = a3[i2]

        if v27 and i3.lift ~= nil then
            v1 = math.clamp(i3.sep or 0, 0, 1)

            for i4, j in ipairs(v27.stations) do
                local u141 = j.chord or 0

                if u141 > 0.001 and j.le and j.hinge then
                    local chordDir = v27.chordDir
                    local normal = v27.normal
                    v2 = math.max(u141 * math.max(v1, 0.05), 0.05)
                    v3 = math.clamp(math.max(a5 or 0, 0) * 0.2 / v2, 0.4, 5)
                    local u176 = v24 * 2 * 3.141592653589793 * v3 + i2 * 1.7 + i4 * 0.9
                    local Unit = chordDir
                    v4 = 0
                    piece = j.piece

                    if piece and piece.part.Parent then
                        v5 = CFrame_2:VectorToObjectSpace((piece.part.CFrame:VectorToWorldSpace(piece.axis)))

                        if 0.0001 < v5.Magnitude then
                            Unit = v5.Unit
                            v4 = math.atan2(-Unit:Dot(normal), (Unit:Dot(chordDir)))
                        end
                    end

                    v5 = chordDir:Cross(normal)
                    v6 = Unit:Cross(v5)

                    if (v6:Dot(normal)) < 0 then
                        v6 = -v6
                    end

                    local u232 = 0.0001 < v6.Magnitude and v6.Unit or normal

                    if not piece then
                        v5 = 0
                    else
                        v7 = math.clamp(((math.deg((math.abs((i3.alphaEff or 0) * 0.5 + v4)))) - 27) / 12, 0, 1)
                        v5 = v7 * v7 * (3 - 2 * v7) or 0
                    end

                    v4 = v1

                    if piece and piece.flap then
                        v4 = math.max(v1, (math.clamp(i3.sepF or 0, 0, 1)))
                    end

                    local u299 = j.hingeFrac or 1
                    local u1042 = 1 - v4

                    if v5 > 0 then
                        u1042 = math.min(u1042, u299 + (1 - v5) * (1 - u299))
                    end

                    local u1052 = math.max(v4, v5)

                    for i5, k in ipairs(v28) do
                        X_4 = j.le.X

                        if k.x0 <= X_4 and X_4 <= k.x1 then
                            u1042 = math.min(u1042, (math.clamp((k.pos - j.le):Dot(chordDir) / u141, 0.15, 0.95)))
                            u1052 = math.max(u1052, v33)
                            break
                        end
                    end

                    function attachedAt(a1)
                        -- Line: 1050
                        -- upvalues: u141 (val), u299 (val), j (val), chordDir (val), normal (val), Unit (ref)
                        -- upvalues: u232 (ref)
                        local v1 = math.clamp(a1, 0, 1)
                        local v2 = math.sin(3.141592653589793 * v1 ^ 0.65) * 0.12 * u141

                        if v1 <= u299 then
                            return j.le + chordDir * (v1 * u141) + normal * v2
                        end

                        return j.hinge + Unit * ((v1 - u299) * u141) + u232 * v2
                    end

                    v8 = math.clamp(u1042, 0, 1)
                    v9 = math.sin(3.141592653589793 * v8 ^ 0.65) * 0.12 * u141

                    if not (v8 <= u299) then
                        u455 = j.hinge + Unit * ((v8 - u299) * u141) + u232 * v9
                    else
                        local u455 = j.le + chordDir * (v8 * u141) + normal * v9
                    end

                    v8 = a6 or chordDir
                    v11 = math.clamp(math.min(u1042 + 0.02, 1), 0, 1)
                    v12 = math.sin(3.141592653589793 * v11 ^ 0.65) * 0.12 * u141
                    v10 = if not (v11 <= u299) then
                        j.hinge + Unit * ((v11 - u299) * u141) + u232 * v12
                    else
                        j.le + chordDir * (v11 * u141) + normal * v12
                    v12 = math.clamp(math.max(u1042 - 0.02, 0), 0, 1)
                    v13 = math.sin(3.141592653589793 * v12 ^ 0.65) * 0.12 * u141
                    v11 = if not (v12 <= u299) then
                        j.hinge + Unit * ((v12 - u299) * u141) + u232 * v13
                    else
                        j.le + chordDir * (v12 * u141) + normal * v13
                    v9 = v10 - v11
                    v9 = 0.0001 < v9.Magnitude and v9.Unit or chordDir
                    v10 = v8 * 0.75 + v9 * 0.25
                    local u570 = 0.0001 < v10.Magnitude and v10.Unit or v8

                    function pointAt(a1)
                        -- Line: 1068
                        -- upvalues: u1042 (ref), u141 (val), u299 (val), j (val), chordDir (val), normal (val)
                        -- upvalues: Unit (ref), u232 (ref), u1052 (ref), u176 (val), u455 (val), u570 (ref)
                        local v1, v2

                        if a1 <= u1042 then
                            v1 = math.clamp(a1, 0, 1)
                            v2 = math.sin(3.141592653589793 * v1 ^ 0.65) * 0.12 * u141

                            if v1 <= u299 then
                                return j.le + chordDir * (v1 * u141) + normal * v2
                            end

                            return j.hinge + Unit * ((v1 - u299) * u141) + u232 * v2
                        end

                        local v3 = a1 - u1042
                        v1 = u1052 * 0.35 * math.min(v3, 1.2)
                        v2 = math.sin(v3 * 2.2 + u176) * 0.1 * u1052 * u1052
                            * math.min(v3 * 2.5, 1)
                        local v4 = u299 < u1042 and u232 or normal

                        return u455 + u570 * (v3 * u141) + v4 * ((v1 + v2) * u141)
                    end

                    v8 = math.min(v25 / u141, a11 or 6)
                    v11 = {}

                    for n = 0, v22 do
                        v11[#v11 + 1] = n / v22
                    end

                    for m = 1, v23 do
                        v11[#v11 + 1] = 1 + m / v23 * v8
                    end

                    v12 = pointAt(v11[1])
                    v13 = #v11

                    for i52 = 2, v13 do
                        v14 = v11[i52 - 1]
                        v15 = v11[i52]
                        v16 = pointAt(v15)
                        v17 = v16 - v12

                        if 0.001 < v17.Magnitude then
                            v18 = false

                            if u1052 > 0.01 then
                                v18 = u1042 < 0.5 * (v14 + v15)
                            end

                            v19 = v18 and amber or bone2_2
                            v20 = v26 .. i2 .. "_" .. i4 .. "_" .. i52
                            v21 = self:_getSpanLine(v20, v19)
                            v21.Color3 = v19
                            v21.Visible = v18 or i52 % 2 == 0
                            v21.Transparency = if not (v15 <= 1) then
                                math.clamp((v15 - 1) / math.max(v8, 0.001), 0, 1)
                                    * 0.7224999999999999
                                    + 0.15
                            else
                                0.15
                            v21.Length = v17.Magnitude
                            v21.CFrame = CFrame.lookAt(v12, v16)
                            a4[v20] = true
                        end

                        v12 = v16
                    end
                end
            end
        end
    end
end

local u139 = {Elevator = true, Rudder = true, Ruddervator = true}

local function tailStateWord(a1) -- Line: 1124
    if a1 >= 0.5 then
        return "STALLED"
    end

    if a1 > 0.01 then
        return "SEPARATING"
    end

    return "attached"
end

local function tailStallTags(a1) -- Line: 1128
    if not a1 then
        return ""
    end

    return (if not a1.tail or not a1.tail.on then
        ""
    else
        if not (0.5 <= (a1.tail.sep or 0)) then "" else "TSTALL ")
        .. (if not a1.fin or not a1.fin.on then
            ""
        else
            if not (0.5 <= (a1.fin.sep or 0)) then "" else "FSTALL ")
end

function u37:_tailFlowGeometry(a2, a3) -- Line: 1134; upvalues: u139 (val)
    local Magnitude, Parent, Position, Size, _tailDeflSep, axisDist, lift_2, part, restBody, v1, v2, v3, v4, v5, v6,
        v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18
    local v19 = {}
    local v20 = {}
    self._tailDeflSep = {tail = 0, fin = 0}

    if not a2 then
        return v19, v20
    end

    local CFrame_2 = self.aircraft.CFrame
    local _ipairs = ipairs
    local v21, v22, v23 = a2, self, a3

    for i, v in _ipairs({"tail", "fin"}) do
        v1 = v21[v]

        if v1 and v1.on and v1.parts then
            v2 = #v1.parts

            if v2 > 0 then
                v2 = false

                for i2, i3 in ipairs(v1.parts) do
                    if not u139[i3.part.Name] then
                        v2 = true
                        break
                    end
                end

                lift_2 = not (typeof(v1.lift) ~= "Vector3") and v1.lift
                    or Vector3.new(0, 0, 0)
                v3 = math.abs(v1.alpha or 0)

                for i4, j in ipairs(v1.parts) do
                    part = j.part
                    Parent = part.Parent and part:GetAttribute("Health")

                    if part.Parent then
                        if Parent == nil then
                            v4 = CFrame_2:ToObjectSpace(part.CFrame)
                            Size = part.Size
                            v6 = {
                                {v4.RightVector, Size.X},
                                {v4.UpVector, Size.Y},
                                {v4.ZVector, Size.Z},
                            }
                            v5 = 1
                            v7 = math.abs(v6[2][1].Z)

                            if math.abs(v6[v5][1].Z) < v7 then
                                v5 = 2
                            end

                            v7 = math.abs(v6[3][1].Z)

                            if math.abs(v6[v5][1].Z) < v7 then
                                v5 = 3
                            end

                            v8 = v6[v5][1]
                            v7 = v8 * (if not (v6[v5][1].Z < 0) then 1 else -1)
                            v8 = v6[v5][2]
                            v9 = {}

                            if v5 ~= 1 then
                                v9[#v9 + 1] = v6[1]
                            end

                            if v5 ~= 2 then
                                v9[#v9 + 1] = v6[2]
                            end

                            if v5 ~= 3 then
                                v9[#v9 + 1] = v6[3]
                            end

                            v10 = v9[1]
                            v11 = v9[2]
                            v12 = v11[2]

                            if v10[2] < v12 then
                                v12 = v11
                                v11 = v10
                                v10 = v12
                            end

                            Position = v4.Position

                            function axisDist(a1) -- Line: 1165
                                return Vector2.new(a1.X, a1.Y).Magnitude
                            end

                            v16 = v11[2] / math.max(v10[2], 0.001)

                            if not (v16 < 0.35) then
                                v16 = nil
                                Magnitude = (1 / 0)

                                for i5, k in ipairs({1, -1}) do
                                    for i6, n in ipairs({1, -1}) do
                                        v4 = Position + v10[1] * (k * v10[2] * 0.5)
                                            + v11[1] * (n * v11[2] * 0.5)

                                        if Vector2.new(v4.X, v4.Y).Magnitude < Magnitude then
                                            v16 = v4
                                            Magnitude = Vector2.new(v4.X, v4.Y).Magnitude
                                        end
                                    end
                                end

                                v12 = v16
                                v14 = v7:Cross((Position - v16) * 2)
                                v15 = 0
                            else
                                v13 = v10[1] * v10[2]
                                v12 = Position - v13 * 0.5
                                v17 = Position + v13 * 0.5

                                if Vector2.new(v17.X, v17.Y).Magnitude
                                    < Vector2.new(v12.X, v12.Y).Magnitude then
                                    v12 = Position + v13 * 0.5
                                    v13 = -v13
                                end

                                v14 = v11[1]
                                v15 = v11[2] * 0.5
                            end

                            v14 = v14 - v7 * v14:Dot(v7)
                            v14 = 0.0001 < v14.Magnitude and v14.Unit
                                or Vector3.new(0, 1, 0)

                            if not (0.001 < lift_2.Magnitude) then
                                if v ~= "tail" then
                                    if v == "fin" and v14.X < 0 then
                                        v14 = -v14
                                    end
                                elseif v14.Y < 0 or v == "fin" and v14.X < 0 then
                                    v14 = -v14
                                end
                            elseif (v14:Dot(lift_2)) < 0 then
                                v14 = -v14
                            end

                            v11 = math.clamp(v1.sep or 0, 0, 1)

                            if u139[part.Name] and j.restBody then
                                restBody = j.restBody
                                v16 = {
                                    restBody.RightVector,
                                    restBody.UpVector,
                                    restBody.ZVector,
                                }
                                v9 = v16[v5]
                                v10 = v9 * (if not (v9.Z < 0) then 1 else -1)
                                v9 = math.atan2(-v7:Dot(v14), (v7:Dot(v10)))

                                if not v2 then
                                    v17 = math.clamp(((math.deg((math.abs(v3 + v9)))) - (v23 - 3)) / 12, 0, 1)
                                    v10 = v17 * v17 * (3 - 2 * v17)
                                else
                                    v6 = math.clamp(((math.deg((math.abs(v3 * 0.5 + v9)))) - 27) / 12, 0, 1)
                                    v10 = v6 * v6 * (3 - 2 * v6)

                                    if not v10 then
                                        v17 = math.clamp(((math.deg((math.abs(v3 + v9)))) - (v23 - 3)) / 12, 0, 1)
                                        v10 = v17 * v17 * (3 - 2 * v17)
                                    end
                                end

                                _tailDeflSep = v22._tailDeflSep
                                v18 = v22._tailDeflSep[v]
                                _tailDeflSep[v] = (math.max(v18, v10))
                                v11 = math.max(v11, v10)
                            end

                            v5 = {}
                            v17 = v12 + v13 * 0.5 - v7 * (v8 * 0.5) + v14 * v15
                            v5[1] = {
                                hingeFrac = 1,
                                le = v17,
                                hinge = v17 + v7 * v8,
                                chord = v8,
                                pos = v17,
                            }
                            v19[#v19 + 1] = {lift = Vector3.new(0, 0, 0), sep = v11, alphaEff = v3}
                            v20[#v19] = {stations = v5, chordDir = v7, normal = v14}
                        elseif Parent > 0 then
                            v4 = CFrame_2:ToObjectSpace(part.CFrame)
                            Size = part.Size
                            v6 = {
                                {v4.RightVector, Size.X},
                                {v4.UpVector, Size.Y},
                                {v4.ZVector, Size.Z},
                            }
                            v5 = 1
                            v7 = math.abs(v6[2][1].Z)

                            if math.abs(v6[v5][1].Z) < v7 then
                                v5 = 2
                            end

                            v7 = math.abs(v6[3][1].Z)

                            if math.abs(v6[v5][1].Z) < v7 then
                                v5 = 3
                            end

                            v8 = v6[v5][1]
                            v7 = v8 * (if not (v6[v5][1].Z < 0) then 1 else -1)
                            v8 = v6[v5][2]
                            v9 = {}

                            if v5 ~= 1 then
                                v9[#v9 + 1] = v6[1]
                            end

                            if v5 ~= 2 then
                                v9[#v9 + 1] = v6[2]
                            end

                            if v5 ~= 3 then
                                v9[#v9 + 1] = v6[3]
                            end

                            v10 = v9[1]
                            v11 = v9[2]
                            v12 = v11[2]

                            if v10[2] < v12 then
                                v12 = v11
                                v11 = v10
                                v10 = v12
                            end

                            Position = v4.Position

                            function axisDist(a1) -- Line: 1165
                                return Vector2.new(a1.X, a1.Y).Magnitude
                            end

                            v16 = v11[2] / math.max(v10[2], 0.001)

                            if not (v16 < 0.35) then
                                v16 = nil
                                Magnitude = (1 / 0)

                                for i7, m in ipairs({1, -1}) do
                                    for i8, i52 in ipairs({1, -1}) do
                                        v4 = Position + v10[1] * (m * v10[2] * 0.5)
                                            + v11[1] * (i52 * v11[2] * 0.5)

                                        if Vector2.new(v4.X, v4.Y).Magnitude < Magnitude then
                                            v16 = v4
                                            Magnitude = Vector2.new(v4.X, v4.Y).Magnitude
                                        end
                                    end
                                end

                                v12 = v16
                                v14 = v7:Cross((Position - v16) * 2)
                                v15 = 0
                            else
                                v13 = v10[1] * v10[2]
                                v12 = Position - v13 * 0.5
                                v17 = Position + v13 * 0.5

                                if Vector2.new(v17.X, v17.Y).Magnitude
                                    < Vector2.new(v12.X, v12.Y).Magnitude then
                                    v12 = Position + v13 * 0.5
                                    v13 = -v13
                                end

                                v14 = v11[1]
                                v15 = v11[2] * 0.5
                            end

                            v14 = v14 - v7 * v14:Dot(v7)
                            v14 = 0.0001 < v14.Magnitude and v14.Unit
                                or Vector3.new(0, 1, 0)

                            if not (0.001 < lift_2.Magnitude) then
                                if v ~= "tail" then
                                    if v == "fin" and v14.X < 0 then
                                        v14 = -v14
                                    end
                                elseif v14.Y < 0 or v == "fin" and v14.X < 0 then
                                    v14 = -v14
                                end
                            elseif (v14:Dot(lift_2)) < 0 then
                                v14 = -v14
                            end

                            v11 = math.clamp(v1.sep or 0, 0, 1)

                            if u139[part.Name] and j.restBody then
                                restBody = j.restBody
                                v16 = {
                                    restBody.RightVector,
                                    restBody.UpVector,
                                    restBody.ZVector,
                                }
                                v9 = v16[v5]
                                v10 = v9 * (if not (v9.Z < 0) then 1 else -1)
                                v9 = math.atan2(-v7:Dot(v14), (v7:Dot(v10)))

                                if not v2 then
                                    v17 = math.clamp(((math.deg((math.abs(v3 + v9)))) - (v23 - 3)) / 12, 0, 1)
                                    v10 = v17 * v17 * (3 - 2 * v17)
                                else
                                    v6 = math.clamp(((math.deg((math.abs(v3 * 0.5 + v9)))) - 27) / 12, 0, 1)
                                    v10 = v6 * v6 * (3 - 2 * v6)

                                    if not v10 then
                                        v17 = math.clamp(((math.deg((math.abs(v3 + v9)))) - (v23 - 3)) / 12, 0, 1)
                                        v10 = v17 * v17 * (3 - 2 * v17)
                                    end
                                end

                                _tailDeflSep = v22._tailDeflSep
                                v18 = v22._tailDeflSep[v]
                                _tailDeflSep[v] = (math.max(v18, v10))
                                v11 = math.max(v11, v10)
                            end

                            v5 = {}
                            v17 = v12 + v13 * 0.5 - v7 * (v8 * 0.5) + v14 * v15
                            v5[1] = {
                                hingeFrac = 1,
                                le = v17,
                                hinge = v17 + v7 * v8,
                                chord = v8,
                                pos = v17,
                            }
                            v19[#v19 + 1] = {lift = Vector3.new(0, 0, 0), sep = v11, alphaEff = v3}
                            v20[#v19] = {stations = v5, chordDir = v7, normal = v14}
                        end
                    end
                end
            end
        end
    end

    return v19, v20
end

function u37:_updateSpanLift(a2, a3)
    -- Line: 1226
    -- upvalues: u34 (ref), soft (val), u46 (val), bone2 (val), windVector (val)
    local v1
    local wingPanels = a2 and a2.wingPanels
    local v2 = {}

    if not _G.planedebug or _G.planedebugspan == false or not wingPanels then
        v1 = self
    else
        local Unit_2, lift, normal, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14
        local v15 = self:_wingGeometry(wingPanels)
        local v16 = (_G.planedebugforcescale or 3.4) * u34 / math.max(a3 or 1, 1)
        v3, v1 = a2, self

        for i, v in ipairs(wingPanels) do
            v4 = v15[i]
            lift = v.lift

            if v4 and lift then
                v5 = {}
                v6 = 0

                for i2, i3 in ipairs(v4.stations) do
                    v9 = math.clamp(i3.eta / math.max(v4.tip, 0.001), 0, 1)
                    v10 = math.max(1 - v9 * v9, 0)
                    v5[i2] = (math.sqrt(v10))
                    v6 = v6 + v5[i2]
                end

                if v6 <= 0 then
                    v6 = 1
                end

                v7 = v.liftVec or lift
                normal = v7.Y < 0 and -v4.normal or v4.normal
                v8 = nil

                for i4, j in ipairs(v4.stations) do
                    v11 = v7.Magnitude * (v5[i4] / v6)
                    v12 = j.pos + normal * (v11 * v16)
                    v13 = v11 * v16

                    if 0.015 * u34 < v13 and i4 % 2 == 1 then
                        v13 = i .. "_" .. i4
                        v14 = v1:_getSpanLine(v13, soft)
                        v14.Visible = true
                        v14.Length = v11 * v16
                        v14.CFrame = CFrame.lookAt(j.pos, j.pos + normal)
                        v2[v13] = true
                    end

                    if v8 then
                        v11 = v12 - v8

                        if 0.001 < v11.Magnitude then
                            v13 = "e" .. i .. "_" .. i4
                            v14 = v1:_getSpanLine(v13, u46.amber)
                            v14.Visible = true
                            v14.Length = v11.Magnitude
                            v14.CFrame = CFrame.lookAt(v8, v12)
                            v2[v13] = true
                        end
                    end

                    v8 = v12
                end

                v8 = v.dragVec or Vector3.new(0, 0, 0)

                if 0.0001 < v8.Magnitude then
                    Unit_2 = v8.Unit

                    for i5, k in ipairs(v4.stations) do
                        v7 = v8.Magnitude * (v5[i5] / v6) * v16 * 15

                        if 0.015 * u34 * 0.4 < v7 then
                            v11 = "d" .. i .. "_" .. i5
                            v12 = v1:_getSpanLine(v11, bone2)
                            v12.Visible = true
                            v12.Length = math.max(v7, 0.085 * u34)
                            v12.CFrame = CFrame.lookAt(k.pos, k.pos + Unit_2)
                            v2[v11] = true
                        end
                    end
                end
            end
        end

        local v17 = v1.aircraft.AssemblyLinearVelocity
            - ((windVector(v3.wind)) or Vector3.new(0, 0, 0))
        local Magnitude = v17.Magnitude

        if (v1.config and v1.config.MIN_AERO_SPEED or 2.2) * u34 <= Magnitude then
            local v18
            local v19 = v1.aircraft.CFrame:VectorToObjectSpace(-v17.Unit)

            v1:_updateFlowLines(wingPanels, v15, v2, Magnitude, v19)
            v1:_updateTipVortices(wingPanels, v15, v16, v2, Magnitude, v19)

            v18, v4 = v1:_tailFlowGeometry(v3.tailFlow, wingPanels[1] and wingPanels[1].stallDeg or 15)

            if #v18 > 0 then
                v1:_updateFlowLines(v18, v4, v2, Magnitude, v19, "t", true, 5, 3, 2.5)
            end
        end
    end

    if v1._spanLines then
        for k2, n in pairs(v1._spanLines) do
            if not v2[k2] then
                n.Visible = false
            end
        end
    end
end

local amber_2 = u46.amber
local soft_2 = u46.soft
local dim = u46.dim
local ink_3 = u46.ink
local ink_4 = u46.ink
local soft_3 = u46.soft
local amber_3 = u46.amber
local amber_4 = u46.amber
local soft_4 = u46.soft
local ink_5 = u46.ink
local dim_2 = u46.dim
local u155 = {"thrust", "all", "drag", "chord", "off"}

function u37.CycleAeroMode(a1) -- Line: 1351; upvalues: u155 (val)
    local v1 = _G.planedebugaero or "thrust"
    local v2 = u155[1]

    for i, v in ipairs(u155) do
        if v == v1 then
            v2 = u155[i % #u155 + 1]
            break
        end
    end

    _G.planedebugaero = v2
    print(("[FlightDebug] aero detail: %s%s"):format(v2, if not _G.planedebug then "  (F3 is off -- nothing is drawn until it is on)" else ""))
end

function u37:_aeroLine(a2, a3, a4, a5, a6, a7) -- Line: 1362; upvalues: DebugOverlay (val), drawArrow (val)
    local _aeroLines = self._aeroLines or {}
    self._aeroLines = _aeroLines
    local v1 = self._aeroLines[a2]

    if not v1 or not v1.Parent then
        v1 = DebugOverlay.line()
        v1.Name = "FD_aero_" .. a2
        v1.Adornee = self.aircraft
        v1.Thickness = 4
        v1.AlwaysOnTop = true
        v1.ZIndex = 1
        v1.Parent = self.aircraft
        self._aeroLines[a2] = v1
    end

    if not a7 then
        v1.Color3 = a3
        v1.Visible = true
        v1.Length = a6
        v1.CFrame = CFrame.lookAt(a4, a4 + a5)
    else
        drawArrow(v1, a3, a4, a5, a6)
    end

    self._aeroUsed[a2] = true
end

function u37:_updateAeroDetail(a2, a3)
    -- Line: 1386
    -- upvalues: u34 (ref), bone2 (val), amber_2 (val), soft_2 (val), dim (val), ink_3 (val), ink_4 (val), ink_5 (val)
    -- upvalues: dim_2 (val), amber_3 (val), soft_3 (val), amber_4 (val), soft_4 (val), ink (val)
    local v1
    local _aeroUsed = self._aeroUsed or {}
    self._aeroUsed = _aeroUsed
    local _aeroUsed_2 = self._aeroUsed

    table.clear(_aeroUsed_2)

    local v2 = _G.planedebugaero or "thrust"

    if not _G.planedebug or not a2 or v2 == "off" then
        v1 = self
    else
        local v3, v4, v5, v6, v7, v8, v9, v10, v11, v12
        local v13 = (_G.planedebugforcescale or 3.4) * u34 / math.max(a3 or 1, 1)
        local v14 = v13 * (_G.planedebugdraggain or 15)
        local v15 = 0.015 * u34 * 0.4
        local v16 = 0.085 * u34
        local v17 = true

        if v2 ~= "all" then
            v17 = v2 == "drag"
        end

        local v18 = true

        if v2 ~= "all" then
            v18 = v2 == "chord"
        end

        local v19 = true

        if v2 ~= "all" then
            v19 = v2 == "thrust"
        end

        local wingPanels = a2.wingPanels

        if not wingPanels then
            v3, v1 = a2, self
        else
            local Magnitude, Unit, forceSplit, normal_2, stations, v20, v21, v22, v23, v24, v25

            if v17 then
                v4 = self:_wingGeometry(wingPanels)
                v5 = 0

                for i, v in ipairs(wingPanels) do
                    if v4[i] then
                        v5 = v5 + (v.w or 0)
                    end
                end

                forceSplit = a2.forceSplit and a2.forceSplit.profile

                if typeof(forceSplit) ~= "Vector3" then
                    forceSplit = Vector3.new(0, 0, 0)
                end

                stations = a2.stations and a2.stations.cpShift

                if type(stations) ~= "number" then
                    stations = nil
                end

                v1, v3 = self, a2

                for i2, i3 in ipairs(wingPanels) do
                    v6 = v4[i2]

                    if v6 and i3.lift then
                        v7 = #v6.stations

                        if v7 > 0 then
                            v7 = #v6.stations
                            v8 = v6.stations[math.floor((v7 + 1) / 2)]
                            v9 = v6.stations[math.ceil((v7 + 1) / 2)]
                            v7 = (v8.pos + v9.pos) * 0.5

                            if v17 then
                                v10 = i3.dragVec or Vector3.new(0, 0, 0)
                                v20 = forceSplit * ((i3.w or 0) / math.max(v5, 1e-06))
                                    + (i3.plateVec or Vector3.new(0, 0, 0))
                                    + (i3.damageDrag or Vector3.new(0, 0, 0))
                                v21 = v7
                                v22 = v10.Magnitude * v14

                                if v15 < v22 then
                                    v22 = math.max(v22, v16)
                                    Unit = v10.Unit

                                    v1:_aeroLine(i2 * 8 + 1, bone2, v7, Unit, v22)

                                    v21 = v7 + Unit * v22
                                end

                                v22 = v20.Magnitude * v14

                                if v15 < v22 then
                                    v1:_aeroLine(i2 * 8 + 2, amber_2, v21, v20.Unit, (math.max(v22, v16)))
                                end
                            end

                            if v18 and v8.le and v8.te and v9.le and v9.te then
                                v7 = (v8.le + v9.le) * 0.5
                                v10 = (v8.te + v9.te) * 0.5
                                v20 = v10 - v7
                                Magnitude = v20.Magnitude
                                v22 = i3.lift:Dot(v6.normal)

                                if Magnitude > 0.001 then
                                    v11 = math.abs(v22) * v13

                                    if 0.015 * u34 < v11 then
                                        v11 = math.clamp(stations and 0.25 + stations / Magnitude or math.clamp(i3.sep or 0, 0, 1) * 0.25 + 0.25, 0.02, 0.98)
                                        normal_2 = v22 >= 0 and v6.normal or -v6.normal
                                        v23 = (math.abs(v22)) * (1 - v11) * v13
                                        v24 = math.abs(v22) * v11 * v13

                                        if v15 < v23 then
                                            v1:_aeroLine(i2 * 8 + 3, soft_2, v7, normal_2, v23)
                                        end

                                        if v15 < v24 then
                                            v1:_aeroLine(i2 * 8 + 4, dim, v10, normal_2, v24)
                                        end

                                        v12 = v7 + normal_2 * v23
                                        v24 = v10 + normal_2 * v24 - v12

                                        if 0.001 < v24.Magnitude then
                                            v1:_aeroLine(i2 * 8 + 5, ink_3, v12, v24.Unit, v24.Magnitude)
                                        end

                                        v25 = v7 + v20 * v11
                                        v1:_aeroLine(i2 * 8 + 6, ink_4, v25, -normal_2, 0.25 * u34)
                                    end
                                end
                            end
                        end
                    end
                end
            elseif not v18 then
                v3, v1 = a2, self
            else
                v4 = self:_wingGeometry(wingPanels)
                v5 = 0

                for i4, j in ipairs(wingPanels) do
                    if v4[i4] then
                        v5 = v5 + (j.w or 0)
                    end
                end

                forceSplit = a2.forceSplit and a2.forceSplit.profile

                if typeof(forceSplit) ~= "Vector3" then
                    forceSplit = Vector3.new(0, 0, 0)
                end

                stations = a2.stations and a2.stations.cpShift

                if type(stations) ~= "number" then
                    stations = nil
                end

                v1, v3 = self, a2

                for i5, k in ipairs(wingPanels) do
                    v6 = v4[i5]

                    if v6 and k.lift then
                        v7 = #v6.stations

                        if v7 > 0 then
                            v7 = #v6.stations
                            v8 = v6.stations[math.floor((v7 + 1) / 2)]
                            v9 = v6.stations[math.ceil((v7 + 1) / 2)]
                            v7 = (v8.pos + v9.pos) * 0.5

                            if v17 then
                                v10 = k.dragVec or Vector3.new(0, 0, 0)
                                v20 = forceSplit * ((k.w or 0) / math.max(v5, 1e-06))
                                    + (k.plateVec or Vector3.new(0, 0, 0))
                                    + (k.damageDrag or Vector3.new(0, 0, 0))
                                v21 = v7
                                v22 = v10.Magnitude * v14

                                if v15 < v22 then
                                    v22 = math.max(v22, v16)
                                    Unit = v10.Unit

                                    v1:_aeroLine(i5 * 8 + 1, bone2, v7, Unit, v22)

                                    v21 = v7 + Unit * v22
                                end

                                v22 = v20.Magnitude * v14

                                if v15 < v22 then
                                    v1:_aeroLine(i5 * 8 + 2, amber_2, v21, v20.Unit, (math.max(v22, v16)))
                                end
                            end

                            if v18 and v8.le and v8.te and v9.le and v9.te then
                                v7 = (v8.le + v9.le) * 0.5
                                v10 = (v8.te + v9.te) * 0.5
                                v20 = v10 - v7
                                Magnitude = v20.Magnitude
                                v22 = k.lift:Dot(v6.normal)

                                if Magnitude > 0.001 then
                                    v11 = math.abs(v22) * v13

                                    if 0.015 * u34 < v11 then
                                        v11 = math.clamp(stations and 0.25 + stations / Magnitude or math.clamp(k.sep or 0, 0, 1) * 0.25 + 0.25, 0.02, 0.98)
                                        normal_2 = v22 >= 0 and v6.normal or -v6.normal
                                        v23 = (math.abs(v22)) * (1 - v11) * v13
                                        v24 = math.abs(v22) * v11 * v13

                                        if v15 < v23 then
                                            v1:_aeroLine(i5 * 8 + 3, soft_2, v7, normal_2, v23)
                                        end

                                        if v15 < v24 then
                                            v1:_aeroLine(i5 * 8 + 4, dim, v10, normal_2, v24)
                                        end

                                        v12 = v7 + normal_2 * v23
                                        v24 = v10 + normal_2 * v24 - v12

                                        if 0.001 < v24.Magnitude then
                                            v1:_aeroLine(i5 * 8 + 5, ink_3, v12, v24.Unit, v24.Magnitude)
                                        end

                                        v25 = v7 + v20 * v11
                                        v1:_aeroLine(i5 * 8 + 6, ink_4, v25, -normal_2, 0.25 * u34)
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end

        local wind = v3.wind

        if type(wind) == "table" and v3.stations and v3.stations.com then
            local CFrame_2 = v1.aircraft.CFrame
            v17 = v3.stations.com + Vector3.new(0, 1.6 * u34, 0)
            v16 = (not (typeof(wind.mean) ~= "Vector3") and wind.mean
                or Vector3.new(0, 0, 0))
                + (not (typeof(wind.region) ~= "Vector3") and wind.region
                    or Vector3.new(0, 0, 0))
            local gust_2 = not (typeof(wind.gust) ~= "Vector3") and wind.gust
                or Vector3.new(0, 0, 0)
            v14 = v17
            v4 = v16.Magnitude * 0.12

            if 0.015 * u34 * 4 < v4 then
                local Unit_4 = CFrame_2:VectorToObjectSpace(v16).Unit
                v1:_aeroLine(90001, ink_5, v17, Unit_4, v4, true)

                v14 = v17 + Unit_4 * v4
            end

            v4 = gust_2.Magnitude * 0.12

            if 0.015 * u34 * 4 < v4 then
                v1:_aeroLine(90002, dim_2, v14, (CFrame_2:VectorToObjectSpace(gust_2)).Unit, v4, true)
            end
        end

        local engineThrusts = v3.engineThrusts

        if v19 and type(engineThrusts) == "table" and #engineThrusts > 0 then
            local Unit_6
            v4 = 0

            for i6, n in ipairs(engineThrusts) do
                v4 = v4 + (n.thrust or 0)
            end

            v5 = 1

            if type(v3.thrust) == "number" and 0.001 < (math.abs(v4)) then
                v5 = math.clamp(v3.thrust / v4, -1, 1)
            end

            local CFrame_3 = v1.aircraft.CFrame
            local flags = v3.flags and v3.flags.ab
            local aero = v3.aero and v3.aero.abLighting

            for i7, m in ipairs(engineThrusts) do
                v6 = (m.thrust or 0) * v5
                v7 = math.abs(v6) * v13 * (_G.planedebugthrustgain or 4)

                if 0.015 * u34 < v7
                    and typeof(m.pos) == "Vector3"
                    and typeof(m.dir) == "Vector3" then
                    v8 = CFrame_3:PointToObjectSpace(m.pos)
                    v9 = CFrame_3:VectorToObjectSpace(m.dir)

                    if 0.0001 < v9.Magnitude then
                        Unit_6 = v9.Unit
                        v10 = m.failed and amber_3
                            or v6 < 0 and soft_3
                                or not m.isProp and flags and amber_4
                                    or not m.isProp and aero and soft_4 or ink
                        v11 = 100000 + i7
                        v12 = math.max(v7, 0.55 * u34)

                        v1:_aeroLine(v11, v10, v8, Unit_6 * (if not (v6 >= 0) then -1 else 1), v12, true)
                    end
                end
            end
        end
    end

    if v1._aeroLines then
        for k2, i52 in pairs(v1._aeroLines) do
            if not _aeroUsed_2[k2] then
                i52.Visible = false
                v2 = i52:FindFirstChild("head")

                if v2 then
                    v2.Visible = false
                end
            end
        end
    end
end

local u164 = {
    Elevator = true,
    Aileron = true,
    Rudder = true,
    Flap = true,
    Spoiler = true,
    Airbrake = true,
}

function u37:_collectSurfaces() -- Line: 1547; upvalues: u164 (val)
    local Track

    if self._surfaces then
        return self._surfaces
    end

    self._surfaces = {}
    local Parent = self.aircraft:FindFirstAncestorWhichIsA("Model") or self.aircraft.Parent

    if not Parent then
        return self._surfaces
    end

    for i, v in ipairs(Parent:GetDescendants()) do
        if v:IsA("BasePart") and u164[v.Name] then
            Track = v:FindFirstChild("Track")

            if Track and Track:IsA("Attachment") then
                table.insert(
                    self._surfaces,
                    {
                        part = v,
                        kind = v.Name,
                        side = math.sign((self.aircraft.CFrame:PointToObjectSpace(v.Position)).X),
                    }
                )
            end
        end
    end

    return self._surfaces
end

function u37:_updateSurfaceLines(a2, a3) -- Line: 1566; upvalues: DebugOverlay (val), u46 (val), u34 (ref)
    local Parent, v1, v2, v3, v4, v5
    local planedebug = _G.planedebug

    if planedebug then
        planedebug = false

        if _G.planedebugsurfaces ~= false then
            planedebug = a2 and (a2.command or a2.inputs)
        end
    end

    if not planedebug then
        if self._surfLines then
            for k, j in pairs(self._surfLines) do
                j.Visible = false
            end
        end

        if self._momLines then
            for k2, k3 in pairs(self._momLines) do
                k3.Visible = false
            end
        end

        if self._spoilFx then
            local drag, dump

            for k4, n in pairs(self._spoilFx) do
                drag = n.drag
                dump = n.dump
                drag.Visible = false
                dump.Visible = false
            end
        end

        return
    end

    local _surfLines = self._surfLines or {}
    self._surfLines = _surfLines
    local command = a2.command or a2.inputs
    local v6 = a2.flaps or 0
    local v7 = self:_collectSurfaces()
    local v8 = {}
    local v9, v10, v11 = self, a2, a3

    for i, v in ipairs(v7) do
        Parent = v.part.Parent and v.part:GetAttribute("Health")
        v2 = false

        if v.part.Parent ~= nil then
            v2 = true

            if Parent ~= nil then
                v2 = Parent > 0
            end
        end

        v.alive = v2

        if v.alive then
            v8[v.kind] = (v8[v.kind] or 0) + 1
        end
    end

    v9._liveSurf = v8

    for i2, i3 in ipairs(v7) do
        v8 = v9._surfLines[i2]

        if not v8 or not v8.Parent then
            v8 = DebugOverlay.line()
            v8.Name = "FD_surface_" .. i2
            v8.Adornee = v9.aircraft
            v8.Color3 = u46.amber
            v8.Thickness = 4
            v8.AlwaysOnTop = true
            v8.Parent = v9.aircraft
            v9._surfLines[i2] = v8
        end

        v1 = 0

        if i3.kind == "Elevator" then
            v1 = -(command.pitch or 0)
        elseif i3.kind == "Aileron" then
            v1 = (not (i3.side == 0) and i3.side or 1) * (command.roll or 0)
        elseif i3.kind == "Rudder" then
            v1 = command.yaw or 0
        elseif i3.kind == "Flap" then
            v1 = v6
        elseif i3.kind == "Spoiler" then
            v4 = v10.spoilers or 0
            v5 = -(not (i3.side == 0) and i3.side or 1) * (command.roll or 0)
            v1 = -math.clamp(v4 + math.max(v5 * (v9.config and v9.config.SPOILERON_GAIN or 0), 0), 0, 1)
        elseif i3.kind == "Airbrake" then
            v1 = v10.airbrake or 0
        end

        if not i3.alive then
            v8.Visible = false
        else
            v2 = math.abs(v1)

            if not (v2 > 0.01) then
                v8.Visible = false
            else
                v2 = v9.aircraft.CFrame:PointToObjectSpace(i3.part.Position)
                v3 = if i3.kind ~= "Rudder" then
                    Vector3.new(0, -1, 0)
                else
                    Vector3.new(-1, 0, 0)
                v8.Visible = true
                v8.Length = math.max((math.abs(v1)) * (3.4 * u34), 0.42 * u34)
                v8.CFrame = CFrame.lookAt(v2, v2 + v3 * math.sign(v1))
            end
        end

        v9:_updateMomentLine(i2, i3, v10)
    end

    v9:_updateSpoilerEffect(v10, v11, v7)
end

local dim_3 = u46.dim

function u37:_updateSpoilerEffect(a2, a3, a4)
    -- Line: 1635
    -- upvalues: u34 (ref), DebugOverlay (val), bone2 (val), dim_3 (val)
    local drag, dump, v1, v2, v3, v4
    local _spoilFx = self._spoilFx or {}
    self._spoilFx = _spoilFx
    local forceSplit = a2 and a2.forceSplit
    local spoilers = a2 and a2.spoilers or 0
    local Spoiler = self._liveSurf and self._liveSurf.Spoiler or 0
    local v5 = false

    if _G.planedebugforces ~= false then
        v5 = false

        if forceSplit ~= nil then
            v5 = false

            if spoilers > 0.01 then
                v5 = Spoiler > 0
            end
        end
    end

    local u55 = (_G.planedebugforcescale or 3.4) * u34 / math.max(a3 or 1, 1)
    local v6 = Vector3.new(0, 0, 0)
    local v7 = Vector3.new(0, 0, 0)

    if v5 then
        v6 = (forceSplit.spoilerDrag or Vector3.new(0, 0, 0)) / Spoiler
        local v8 = forceSplit.spoilerLiftMult or 1
        local wingForce = a2.wingForce

        if wingForce and 0.001 < wingForce.Magnitude and v8 > 0.05 and v8 < 0.999 then
            v7 = -wingForce * ((1 - v8) / v8) / Spoiler
        end
    end

    local function mk(a1, a2) -- Line: 1653; upvalues: DebugOverlay (upval), self (val)
        local v1 = DebugOverlay.line()
        v1.Name = a1
        v1.Adornee = self.aircraft
        v1.Color3 = a2
        v1.Thickness = 4
        v1.AlwaysOnTop = true
        v1.Parent = self.aircraft

        return v1
    end

    local function draw(a1, a2, a3) -- Line: 1663; upvalues: u55 (val), u34 (upval)
        local v1 = a3.Magnitude * u55

        if not (0.015 * u34 < v1) then
            a1.Visible = false
            return
        end

        a1.Visible = true
        a1.Length = math.max(a3.Magnitude * u55, 0.42 * u34)
        a1.CFrame = CFrame.lookAt(a2, a2 + a3.Unit)
    end

    for i, v in ipairs(a4) do
        if v.kind == "Spoiler" then
            v1 = self._spoilFx[i]

            if not v1 or not v1.drag.Parent or not v1.dump.Parent then
                v2 = {}
                v4 = "FD_spoilDrag_" .. i
                v3 = DebugOverlay.line()
                v3.Name = v4
                v3.Adornee = self.aircraft
                v3.Color3 = bone2
                v3.Thickness = 4
                v3.AlwaysOnTop = true
                v3.Parent = self.aircraft
                v2.drag = v3
                v4 = "FD_spoilDump_" .. i
                v3 = DebugOverlay.line()
                v3.Name = v4
                v3.Adornee = self.aircraft
                v3.Color3 = dim_3
                v3.Thickness = 4
                v3.AlwaysOnTop = true
                v3.Parent = self.aircraft
                v2.dump = v3
                self._spoilFx[i] = v2
            end

            if not v5 or not v.alive then
                drag = v1.drag
                dump = v1.dump
                drag.Visible = false
                dump.Visible = false
            else
                v2 = self.aircraft.CFrame:PointToObjectSpace(v.part.Position)
                draw(v1.drag, v2, v6)
                draw(v1.dump, v2, v7)
            end
        end
    end
end

local function panelNormal(a1, a2) -- Line: 1694
    local Size = a1.Size
    local UpVector = if not (Size.Y <= Size.X) then
        if not (Size.X <= Size.Y) then
            a1.CFrame.LookVector
        else
            if not (Size.X <= Size.Z) then
                a1.CFrame.LookVector
            else
                a1.CFrame.RightVector
    else
        if not (Size.Y <= Size.Z) then
            if not (Size.X <= Size.Y) then
                a1.CFrame.LookVector
            else
                if not (Size.X <= Size.Z) then
                    a1.CFrame.LookVector
                else
                    a1.CFrame.RightVector
        else
            a1.CFrame.UpVector
    local v1 = math.min(Size.X, Size.Y, Size.Z)

    if math.max(Size.X, Size.Y, Size.Z) * 0.75 < v1 then
        return nil
    end

    return a2:VectorToObjectSpace(UpVector)
end

function u37:_updateMomentLine(a2, a3, a4)
    -- Line: 1711
    -- upvalues: DebugOverlay (val), u46 (val), panelNormal (val), u34 (ref)
    local v1, v2, v3, v4
    local _momLines = self._momLines or {}
    self._momLines = _momLines
    local v5 = self._momLines[a2]

    if not v5 or not v5.Parent then
        v5 = DebugOverlay.line()
        v5.Name = "FD_moment_" .. a2
        v5.Adornee = self.aircraft
        v5.Color3 = u46.amber
        v5.Thickness = 4
        v5.AlwaysOnTop = true
        v5.Parent = self.aircraft
        self._momLines[a2] = v5
    end

    if not _G.planedebugmoments or not a3.alive then
        v5.Visible = false
        return
    end

    local coeffs = a4.coeffs and a4.coeffs.ctlMoment

    if not coeffs then
        v5.Visible = false
        return
    end

    local v6, v7, v8 = self:_axisInertia(a4)
    local _liveSurf = self._liveSurf or {}
    local side = not (a3.side == 0) and a3.side or 1

    if a3.kind == "Elevator" then
        v1 = coeffs.X / v6 / math.max(_liveSurf.Elevator or 1, 1)
        v2 = Vector3.new(0, -math.sign(v1), 0)

        if (math.abs(v1)) < 0.0001 then
            v5.Visible = false
            return
        end

        v3 = panelNormal(a3.part, self.aircraft.CFrame)

        if v3 then
            v4 = v3:Dot(v2)

            if 0.001 < (math.abs(v4)) then
                v2 = v3 * math.sign(v4)
            end
        end

        v3 = self.aircraft.CFrame:PointToObjectSpace(a3.part.Position)
        v5.Visible = true
        v5.Length = math.max((math.abs(v1)) * (1.7 * u34), 0.42 * u34)
        v5.CFrame = CFrame.lookAt(v3, v3 + v2)

        return
    end

    if a3.kind == "Aileron" then
        v1 = (coeffs.Z - (a4.coeffs.ctlSpoilRoll or 0)) / v8
            / math.max(_liveSurf.Aileron or 1, 1)
        v2 = Vector3.new(0, side * math.sign(v1), 0)

        if (math.abs(v1)) < 0.0001 then
            v5.Visible = false
            return
        end

        v3 = panelNormal(a3.part, self.aircraft.CFrame)

        if v3 then
            v4 = v3:Dot(v2)

            if 0.001 < (math.abs(v4)) then
                v2 = v3 * math.sign(v4)
            end
        end

        v3 = self.aircraft.CFrame:PointToObjectSpace(a3.part.Position)
        v5.Visible = true
        v5.Length = math.max((math.abs(v1)) * (1.7 * u34), 0.42 * u34)
        v5.CFrame = CFrame.lookAt(v3, v3 + v2)

        return
    end

    if a3.kind == "Rudder" then
        v1 = coeffs.Y / v7 / math.max(_liveSurf.Rudder or 1, 1)
        v2 = Vector3.new(math.sign(v1), 0, 0)

        if (math.abs(v1)) < 0.0001 then
            v5.Visible = false
            return
        end

        v3 = panelNormal(a3.part, self.aircraft.CFrame)

        if v3 then
            v4 = v3:Dot(v2)

            if 0.001 < (math.abs(v4)) then
                v2 = v3 * math.sign(v4)
            end
        end

        v3 = self.aircraft.CFrame:PointToObjectSpace(a3.part.Position)
        v5.Visible = true
        v5.Length = math.max((math.abs(v1)) * (1.7 * u34), 0.42 * u34)
        v5.CFrame = CFrame.lookAt(v3, v3 + v2)

        return
    end

    if a3.kind ~= "Spoiler" then
        v5.Visible = false
        return
    end

    v1 = (a4.coeffs.ctlSpoilRoll or 0) / v8
    v2 = Vector3.new(0, side * math.sign(v1), 0)

    if (math.abs(v1)) < 0.0001 then
        v5.Visible = false
        return
    end

    v3 = panelNormal(a3.part, self.aircraft.CFrame)

    if v3 then
        v4 = v3:Dot(v2)

        if 0.001 < (math.abs(v4)) then
            v2 = v3 * math.sign(v4)
        end
    end

    v3 = self.aircraft.CFrame:PointToObjectSpace(a3.part.Position)
    v5.Visible = true
    v5.Length = math.max((math.abs(v1)) * (1.7 * u34), 0.42 * u34)
    v5.CFrame = CFrame.lookAt(v3, v3 + v2)
end

function u37:_updateForceLines(a2, a3) -- Line: 1766; upvalues: u34 (ref), u114 (val), drawArrow (val)
    local head_2, v1, v2, v3
    local planedebug = _G.planedebug

    if planedebug then
        planedebug = false

        if _G.planedebugforces ~= false then
            planedebug = a2 and a2.stations
        end
    end

    if not planedebug then
        if self._lines then
            local head

            for k, i2 in pairs(self._lines) do
                i2.Visible = false
                head = i2:FindFirstChild("head")

                if head then
                    head.Visible = false
                end
            end
        end

        return
    end

    local stations = a2.stations
    local v4 = (_G.planedebugforcescale or 3.4) * u34 / math.max(a3 or 1, 1)
    local forceSplit = a2.forceSplit
    local v5 = {lift = a2.wingForce}
    local finLift = forceSplit and forceSplit.finLift or a2.finForce
    v5.fin = finLift
    local tailLift = forceSplit and forceSplit.tailLift or a2.tailForce
    v5.tail = tailLift
    v5.drag = a2.fuseDrag
    v5.weight = self.aircraft.CFrame:VectorToObjectSpace((Vector3.new(0, -(a3 or 0), 0)))
    v5.parasite = forceSplit and forceSplit.parasite or nil
    v5.finDrag = forceSplit and forceSplit.finDrag or nil
    v5.tailDrag = forceSplit and forceSplit.tailDrag or nil
    local gearDrag = forceSplit and forceSplit.gearDrag

    if v5.parasite and gearDrag then
        v5.parasite = v5.parasite - gearDrag
    end

    local v6, v7 = a2, self

    for i, v in ipairs(u114) do
        v3 = v5[v.key]
        v1 = stations[v.station]
        v2 = v7:_getLine(v.key, v.color)

        if not v3 or not v1 or not (0.001 < v3.Magnitude) then
            v2.Visible = false
            head_2 = v2:FindFirstChild("head")

            if head_2 then
                head_2.Visible = false
            end
        else
            drawArrow(v2, v.color, v1, v3.Unit, (math.max(v3.Magnitude * v4 * (v.gain or 1), 0.42 * u34)))
        end
    end

    v7:_updateWheelLines(v6, v4, gearDrag)
end

function u37:_updateWheelLines(a2, a3, a4)
    -- Line: 1809
    -- upvalues: u34 (ref), bone2 (val), drawArrow (val), ink_2 (val)
    local v1
    local wheelForces = a2.wheelForces
    local v2 = {}

    if type(wheelForces) == "table" then
        local Unit_2, force, part, v3, v4
        local CFrame_2 = self.aircraft.CFrame
        local v5 = 0

        for i, v in ipairs(wheelForces) do
            if not v.stowed then
                v5 = v5 + 1
            end
        end

        local v6 = a4 and v5 > 0 and a4 / v5 or nil
        local v7 = a3

        for i2, i3 in ipairs(wheelForces) do
            part = i3.part

            if part and part.Parent and not i3.stowed then
                if v6 then
                    v3 = v6.Magnitude * v7 * 5

                    if 0.015 * u34 * 0.2 < v3 then
                        v3 = CFrame_2:PointToObjectSpace(part.Position)
                        drawArrow(self:_getLine("gear" .. i2, bone2), bone2, v3, v6.Unit, (math.max(v6.Magnitude * v7 * 5, 0.22 * u34)))

                        v2["gear" .. i2] = true
                    end
                end

                force = i3.force

                if i3.pos and force then
                    v4 = force.Magnitude * v7 * 5

                    if 0.07 * u34 < v4 then
                        v4 = CFrame_2:PointToObjectSpace(i3.pos)
                        Unit_2 = (CFrame_2:VectorToObjectSpace(force)).Unit

                        drawArrow(self:_getLine("tyre" .. i2, ink_2), ink_2, v4, Unit_2, (math.max(force.Magnitude * v7 * 5, 0.17 * u34)))

                        v2["tyre" .. i2] = true
                    end
                end
            end
        end
    end

    local _pairs = pairs
    local _lines = self._lines or {}

    for k, j in _pairs(_lines) do
        if k:sub(1, 4) == "gear" then
            if not v2[k] then
                j.Visible = false
                v1 = j:FindFirstChild("head")

                if v1 then
                    v1.Visible = false
                end
            end
        elseif k:sub(1, 4) == "tyre" and not v2[k] then
            j.Visible = false
            v1 = j:FindFirstChild("head")

            if v1 then
                v1.Visible = false
            end
        end
    end
end

local u173 = {}
local v2 = {kind = "arrow", color = bone2, text = ("Drag  x%d"):format(5)}
local v3 = {kind = "arrow", color = ink, text = ("Thrust  x%d  (engine exhaust)"):format(4)}
local v4 = {kind = "arrow", color = ink_2, text = ("Tyre drag  x%d  (rolling, brakes)"):format(5)}
local v5 = {kind = "line", text = "Airflow attached", color = u46.ink}
local v6 = {kind = "line", text = "Airflow separated (stall)", color = u46.amber}
local v7 = {kind = "arrow", text = "Control deflection", color = u46.amber}
local v8 = {kind = "arrow", text = "Wind (mean, then gust)", color = u46.ink}
local v9 = {kind = "dot", text = "CoM  centre of mass", color = u101.com.color}
local v10 = {kind = "dot", text = "NP  neutral point", color = u101.np.color}
local v11 = {kind = "dot", text = "CoP  wing centre of pressure", color = u101.col.color}
u173[1] = {kind = "arrow", text = "Lift", color = soft}
u173[2] = v2
u173[3] = v3
u173[4] = {kind = "arrow", text = "Thrust, afterburner lit", color = amber_4}
u173[5] = v4
u173[6] = v5
u173[7] = v6
u173[8] = v7
u173[9] = v8
u173[10] = v9
u173[11] = v10
u173[12] = v11

function u37._buildLegend(a1) -- Line: 1863; upvalues: u173 (val), u46 (val), u85 (val)
    local Frame_2, ImageLabel, v1, v2, v3, v4
    local LocalPlayer = game:GetService("Players").LocalPlayer
    local PlayerGui = LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui")

    if not PlayerGui then
        return nil
    end

    local v5 = PlayerGui:FindFirstChild("FD_Legend")

    if v5 then
        v5:Destroy()
    end

    v5 = Instance.new("ScreenGui")
    v5.Name = "FD_Legend"
    v5.ResetOnSpawn = false
    v5.DisplayOrder = 5
    local Frame = Instance.new("Frame")
    Frame.AnchorPoint = Vector2.new(1, 0.5)
    Frame.Position = UDim2.new(1, -24, 0.5, 0)
    Frame.Size = UDim2.fromOffset(236, #u173 * 18 + 30 + 20)
    Frame.BackgroundColor3 = u46.back
    Frame.BackgroundTransparency = 0.15
    Frame.BorderSizePixel = 0
    Frame.Parent = v5
    local v6 = Instance.new("UICorner", Frame)
    v6.CornerRadius = UDim.new(0, 8)
    v6 = Instance.new("UIStroke", Frame)
    v6.Color = u46.line
    v6.Transparency = 0

    local function text(a1, a2, a3, a4, a5, a6, a7) -- Line: 1885; upvalues: u85 (upval), u46 (upval)
        local TextLabel = Instance.new("TextLabel")
        TextLabel.BackgroundTransparency = 1
        local v1 = UDim2.fromOffset(a3, a4)
        local v2 = UDim2.fromOffset(a5, 16)
        TextLabel.Position = v1
        TextLabel.Size = v2
        TextLabel.FontFace = u85
        TextLabel.TextSize = a6
        TextLabel.TextColor3 = a7 or u46.ink
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left
        TextLabel.Text = a2
        TextLabel.Parent = a1

        return TextLabel
    end

    local v7 = text(Frame, "AERO VIEW", 12, 8, 120, 13, u46.ink)
    v7.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Bold)
    v7 = text(Frame, "", 120, 8, 104, 11, u46.dim)
    v7.TextXAlignment = Enum.TextXAlignment.Right

    for i, v in ipairs(u173) do
        v1 = 30 + (i - 1) * 18
        Frame_2 = Instance.new("Frame")
        Frame_2.BorderSizePixel = 0
        Frame_2.BackgroundColor3 = v.color

        if v.kind == "dot" then
            v2 = UDim2.fromOffset(18, v1 + 3)
            v3 = UDim2.fromOffset(10, 10)
            Frame_2.Position = v2
            Frame_2.Size = v3
            v2 = Instance.new("UICorner", Frame_2)
            v2.CornerRadius = UDim.new(1, 0)
        elseif v.kind ~= "line" then
            v2 = UDim2.fromOffset(12, v1 + 6)
            v3 = UDim2.fromOffset(17, 4)
            Frame_2.Position = v2
            Frame_2.Size = v3
            ImageLabel = Instance.new("ImageLabel")
            ImageLabel.BackgroundTransparency = 1
            ImageLabel.Image = "rbxasset://textures/triangle.png"
            ImageLabel.ImageColor3 = v.color
            ImageLabel.Rotation = 90
            ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
            v3 = UDim2.new(1, 3, 0.5, 0)
            v4 = UDim2.fromOffset(9, 9)
            ImageLabel.Position = v3
            ImageLabel.Size = v4
            ImageLabel.Parent = Frame_2
        else
            v2 = UDim2.fromOffset(12, v1 + 7)
            v3 = UDim2.fromOffset(22, 2)
            Frame_2.Position = v2
            Frame_2.Size = v3
        end

        Frame_2.Parent = Frame
        text(Frame, v.text, 42, v1, 190, 12)
    end

    text(Frame, "F5 layers  -  F3 off", 12, #u173 * 18 + 30 + 2, 212, 11, u46.dim)

    v5.Parent = PlayerGui

    return {gui = v5, layer = v7}
end

function u37:_updateLegend(a2) -- Line: 1931
    local v1

    if not a2 then
        if self._legend and self._legend.gui.Parent then
            self._legend.gui.Enabled = false
        end

        return
    end

    if self._legend and self._legend.gui.Parent then
        self._legend.gui.Enabled = true
        v1 = "layers: " .. tostring(_G.planedebugaero or "thrust")

        if self._legend.layer.Text ~= v1 then
            self._legend.layer.Text = v1
        end

        return
    end

    self._legend = self:_buildLegend()

    if not self._legend then
        return
    end

    self._legend.gui.Enabled = true
    v1 = "layers: " .. tostring(_G.planedebugaero or "thrust")

    if self._legend.layer.Text ~= v1 then
        self._legend.layer.Text = v1
    end
end

function u37:_updateMarkers(a2) -- Line: 1945; upvalues: u101 (val)
    local v1
    local stations = a2 and a2.stations

    if _G.planedebug and stations then
        local _markerAtt, v2, v3
        v1 = self

        for k in pairs(u101) do
            v2 = stations[k]

            if v2 then
                v3 = v1:_getMarker(k)
                v3.Visible = true
                v3.CFrame = CFrame.new(v2)
                _markerAtt = v1._markerAtt and v1._markerAtt[k]

                if _markerAtt then
                    _markerAtt.Position = v2

                    if _markerAtt:FindFirstChild("Label") then
                        _markerAtt.Label.Enabled = true
                    end
                end
            end
        end

        return
    end

    if self._markers then
        local _markerAtt_2
        v1 = self

        for k2, v in pairs(self._markers) do
            v.Visible = false
            _markerAtt_2 = v1._markerAtt and v1._markerAtt[k2]

            if _markerAtt_2 and _markerAtt_2:FindFirstChild("Label") then
                _markerAtt_2.Label.Enabled = false
            end
        end
    end
end

function u37.Render(a1) -- Line: 1973
end

local function trailColor(a1) -- Line: 1981; upvalues: u46 (val)
    if a1 < 0 then
        return u46.dim
    end

    if a1 < 1 then
        return u46.bone2:Lerp(u46.ink, a1)
    end

    if a1 < 2.5 then
        return u46.ink:Lerp(u46.soft, (a1 - 1) / 1.5)
    end

    return u46.soft:Lerp(u46.amber, (math.clamp((a1 - 2.5) / 1.5, 0, 1)))
end

function u37._trailFolder(a1) -- Line: 1988
    local PlaneHi_FlightPath = workspace:FindFirstChild("PlaneHi_FlightPath")

    if not PlaneHi_FlightPath then
        PlaneHi_FlightPath = Instance.new("Folder")
        PlaneHi_FlightPath.Name = "PlaneHi_FlightPath"
        PlaneHi_FlightPath.Parent = workspace
    end

    return PlaneHi_FlightPath
end

function u37._trailSegment(a1, a2) -- Line: 1998
    local v1 = (a2:GetAttribute("seq") or 0) % 3400
    a2:SetAttribute("seq", v1 + 1)

    local v2 = ("s%04d"):format(v1)
    v1 = a2:FindFirstChild(v2)

    if not v1 then
        v1 = Instance.new("Part")
        v1.Name = v2
        v1.Anchored = true
        v1.CanCollide = false
        v1.CanQuery = false
        v1.CanTouch = false
        v1.CastShadow = false
        v1.Massless = true
        v1.TopSurface = Enum.SurfaceType.Smooth
        v1.BottomSurface = Enum.SurfaceType.Smooth
        v1.Material = Enum.Material.Neon
        v1.Parent = a2
    end

    return v1
end

function u37:_updateTrail(a2) -- Line: 2021; upvalues: u34 (ref), trailColor (val)
    if _G.planetrail ~= true then
        return
    end

    local Position = self.aircraft.Position
    local _trailLast = self._trailLast

    if _trailLast then
        local v1 = Position - _trailLast
        local Magnitude = v1.Magnitude
        local v2 = 2.5 * u34

        if Magnitude < v2 then
            return
        end

        if Magnitude < v2 * 40 then
            local v3 = self:_trailSegment((self:_trailFolder()))
            local v4 = 0.15 * u34
            v3.Size = Vector3.new(v4, v4, Magnitude)
            v3.CFrame = CFrame.lookAt(_trailLast + v1 * 0.5, Position)
            v3.Color = trailColor(a2.coeffs and a2.coeffs.gNow or 1)
        end
    end

    self._trailLast = Position
end

function u37:ClearTrail() -- Line: 2042
    local PlaneHi_FlightPath = workspace:FindFirstChild("PlaneHi_FlightPath")

    if PlaneHi_FlightPath then
        PlaneHi_FlightPath:Destroy()
    end

    self._trailLast = nil
    print("[FlightDebug] trail cleared")
end

function u37:_inertia(a2) -- Line: 2049
    if self._inertiaCache then
        return self._inertiaCache
    end

    local AssemblyCenterOfMass = a2.AssemblyCenterOfMass
    local v1 = 0
    local Parent = a2:FindFirstAncestorWhichIsA("Model") or a2.Parent

    if Parent then
        local err, success

        for i, v in ipairs(Parent:GetDescendants()) do
            if v:IsA("BasePart") then
                success, err = pcall(function() -- Line: 2056; upvalues: v (val)
                    return v:GetMass()
                end)

                if success and err and err > 0 then
                    v1 = v1 + err * (v.Position - AssemblyCenterOfMass).Magnitude ^ 2
                end
            end
        end
    end

    self._inertiaCache = v1 > 0 and v1 or 1

    return self._inertiaCache
end

function u37:_axisInertia(a2) -- Line: 2065
    local coeffs = a2 and a2.coeffs and a2.coeffs.inertiaAxes

    if type(coeffs) == "table" and 0 < (coeffs.pitch or 0) then
        local pitch = coeffs.pitch
        return pitch, (math.max(coeffs.yaw or coeffs.pitch, 1e-06)),
            (math.max(coeffs.roll or coeffs.pitch, 1e-06)), true
    end

    local v1 = self:_inertia(self.aircraft)

    return v1, v1, v1, false
end

function u37:_aeroNumbers(a2) -- Line: 2074; upvalues: windVector (val), u34 (ref), RigConversion (val), u24 (val)
    local v1, v2
    local aircraft = self.aircraft
    local CFrame_2 = aircraft.CFrame
    local config = self.config or {}
    local wind = a2.wind
    local v3 = windVector(wind) or Vector3.new(0, 0, 0)
    local v4 = CFrame_2:VectorToObjectSpace(aircraft.AssemblyLinearVelocity - v3)
    local v5 = v4.Magnitude / u34
    local v6 = a2.airDensity or 1
    local envelope = a2.envelope or {}
    local aero = a2.aero or {}
    local v7 = {tas = v5, sigma = v6, rho = 1.225 * v6, q = 0.6125 * v6 * v5 * v5}
    local iasMS = envelope.iasMS
        or aero.iasMS or v5 * math.sqrt((math.max(v6, 0)))
    v7.ias = iasMS
    v7.mach = envelope.mach or 0
    local alpha = a2.coeffs and a2.coeffs.alpha
        or math.atan2(-v4.Y, -v4.Z)
    v7.alpha = alpha
    local beta = a2.coeffs and a2.coeffs.beta or math.atan2(v4.X, -v4.Z)
    v7.beta = beta
    v7.n = a2.coeffs and a2.coeffs.gNow or 1
    local forceSplit = a2.forceSplit or {}
    local parasite_2 = not (typeof(forceSplit.parasite) ~= "Vector3") and forceSplit.parasite
        or Vector3.new(0, 0, 0)
    local v8 = (a2.wingForce or Vector3.new(0, 0, 0))
        + (a2.finForce or Vector3.new(0, 0, 0))
        + (a2.tailForce or Vector3.new(0, 0, 0))
        + (a2.fuseDrag or Vector3.new(0, 0, 0))
        + parasite_2

    if not (0.001 < v4.Magnitude) then
        v7.drag = 0
        v7.lift = 0
    else
        local Unit = v4.Unit
        v6 = Vector3.new(0, 1, 0) - Unit * Unit.Y
        v6 = 0.001 < v6.Magnitude and v6.Unit or Vector3.new(0, 1, 0)
        v1 = -v8:Dot(Unit)
        v2 = v8:Dot(v6)
        v7.drag = v1
        v7.lift = v2
    end

    local lift = v7.lift
    local KG_PER_MASS_UNIT = config and config.KG_PER_MASS_UNIT
        or RigConversion.KgPerRobloxMass(u34)
    v1 = lift * KG_PER_MASS_UNIT / u34 / 1000
    local drag = v7.drag
    local KG_PER_MASS_UNIT_2 = config and config.KG_PER_MASS_UNIT
        or RigConversion.KgPerRobloxMass(u34)
    v2 = drag * KG_PER_MASS_UNIT_2 / u34 / 1000
    v7.liftKN = v1
    v7.dragKN = v2
    v2 = a2.thrust or 0
    local KG_PER_MASS_UNIT_3 = config and config.KG_PER_MASS_UNIT
        or RigConversion.KgPerRobloxMass(u34)
    v7.thrustKN = v2 * KG_PER_MASS_UNIT_3 / u34 / 1000
    v7.ld = 1e-06 < (math.abs(v7.drag)) and v7.lift / v7.drag or 0
    local powerplant = a2.powerplant

    if powerplant and powerplant.n1 and aero.theta and aero.delta then
        local v9
        v4 = config.JET_KIND or "low_bypass"
        v2, v9 = u24.thrustLapse(v4, v7.mach, aero.theta, aero.delta, config.JET_THROTTLE_RATIO or u24.defaultThrottleRatio(v4))
        v7.lapseDry = v2
        v7.lapseWet = v9
        v7.wetDry = v2 > 0.0001 and v9 / v2 or 1
        v7.abMult = (config.AB_THRUST_MULT or 1.5) * v7.wetDry
    end

    v7.wind = v3 / u34

    if type(wind) == "table" then
        v7.windMean = not (typeof(wind.mean) ~= "Vector3") and wind.mean / u34
            or Vector3.new(0, 0, 0)
        v7.windGust = not (typeof(wind.gust) ~= "Vector3") and wind.gust / u34
            or Vector3.new(0, 0, 0)
        v7.windRegion = not (typeof(wind.region) ~= "Vector3") and wind.region / u34
            or Vector3.new(0, 0, 0)
        v7.sigmaTurb = wind.sigma or 0
        v7.shear = wind.shear or 0
    end

    local windMean = v7.windMean or v7.wind
    local v10 = windMean + (v7.windRegion or Vector3.new(0, 0, 0))
    v7.windFrom = (math.deg((math.atan2(-v10.X, v10.Z))) + 360) % 360

    return v7
end

local RobotoMono = Enum.Font.RobotoMono
local ink_6 = u46.ink
local soft_5 = u46.soft
local amber_5 = u46.amber
local u227 = {[0] = "trace", "LIGHT", "SEVERE"}

local function sepColor(a1) -- Line: 2143; upvalues: amber_5 (val), soft_5 (val), ink_6 (val)
    if a1 >= 0.5 then
        return amber_5
    end

    if a1 > 0.02 then
        return soft_5
    end

    return ink_6
end

function u37:_label(a2, a3, a4, a5, a6) -- Line: 2149; upvalues: u46 (val), RobotoMono (val)
    local v1, v2, v3, v4
    local _labels = self._labels or {}
    self._labels = _labels
    local v5 = self._labels[a2]

    if not v5 or not v5.att.Parent then
        local Attachment = Instance.new("Attachment")
        Attachment.Name = "FD_label_" .. a2
        local BillboardGui = Instance.new("BillboardGui")
        BillboardGui.Name = "Label"
        BillboardGui.Adornee = Attachment
        BillboardGui.AlwaysOnTop = true
        BillboardGui.LightInfluence = 0
        local TextLabel = Instance.new("TextLabel")
        TextLabel.Size = UDim2.fromScale(1, 1)
        TextLabel.BackgroundColor3 = u46.back
        TextLabel.BackgroundTransparency = 0.12
        TextLabel.BorderSizePixel = 0
        TextLabel.Font = RobotoMono
        TextLabel.TextSize = 11
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left
        TextLabel.TextYAlignment = Enum.TextYAlignment.Top
        TextLabel.TextStrokeTransparency = 1
        local UIStroke = Instance.new("UIStroke")
        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke.Color = u46.line
        UIStroke.Thickness = 1
        UIStroke.Parent = TextLabel
        local UIPadding = Instance.new("UIPadding")
        local v6 = UDim.new(0, 4)
        local v7 = UDim.new(0, 2)
        UIPadding.PaddingLeft = v6
        UIPadding.PaddingTop = v7
        UIPadding.Parent = TextLabel
        TextLabel.Parent = BillboardGui
        BillboardGui.Parent = Attachment
        Attachment.Parent = self.aircraft
        v5 = {att = Attachment, bb = BillboardGui, tl = TextLabel}
        self._labels[a2] = v5
    end

    v5.att.Position = a3
    local v8 = string.lower(a4)

    if v5.text == v8 then
        v3, v4 = a5, a6
    else
        v5.text = v8
        v5.tl.Text = v8
        local v9 = 0
        local v10 = 0
        v3, v4, v1, v2 = a5, a6, self, a2

        for i in string.gmatch(v8, "[^\n]+") do
            v9 = v9 + 1
            v10 = math.max(v10, utf8.len(i) or #i)
        end

        v5.bb.Size = UDim2.fromOffset(math.ceil(v10 * 6.7) + 10, v9 * 13 + 5)
    end

    v5.tl.TextColor3 = v3
    v5.bb.SizeOffset = v4 or Vector2.zero
    v5.bb.Enabled = true
    v1._labelUsed[v2] = true
end

function u37:_surfaceLabels(a2)
    -- Line: 2202
    -- upvalues: RigConversion (val), u34 (ref), amber_5 (val), soft_5 (val), ink_6 (val)
    local v1, v2, v3, v4, v5
    local config = self.config or {}
    local wingPanels = a2.wingPanels

    if not wingPanels then
        v2 = a2
    else
        local alphaCirc, liftVec, v6, v7, v8, v9, v10, v11, v12, v13
        local v14 = self:_wingGeometry(wingPanels)
        local v15 = 0.01 < (a2.flaps or 0)
        v1, v2 = self, a2

        for i, v in ipairs(wingPanels) do
            v3 = v14[i]

            if v3 then
                v4 = #v3.stations

                if v4 > 0 then
                    v4 = v3.stations[math.ceil(#v3.stations / 2)]
                    v5 = math.clamp(v.sep or 0, 0, 1)
                    v6 = ("α%+5.1f°/%2.0f sep%3.0f%%"):format(math.deg(v.alphaEff or 0), v.stallDeg or 0, v5 * 100)

                    if v15 then
                        v7 = v.sepF or 0

                        if v5 + 0.01 < v7 then
                            v6 = v6 .. (" F%3.0f%%"):format((math.clamp(v.sepF, 0, 1)) * 100)
                        end
                    end

                    liftVec = v.liftVec or v.lift or Vector3.new(0, 0, 0)
                    v8 = ("CL%5.2f L%6.1fkN"):format(v.cl or 0, liftVec.Magnitude * (config and config.KG_PER_MASS_UNIT or RigConversion.KgPerRobloxMass(u34)) / u34 / 1000 * (if not (liftVec.Y < 0) then 1 else -1))

                    if 0.02 < (math.abs(v.vCn or 0)) then
                        v8 = v8 .. (" DS%+.2f"):format(v.vCn)
                    end

                    v9 = v.alphaEff or 0
                    alphaCirc = v.alphaCirc or v.alphaEff or 0
                    v7 = v9 - alphaCirc

                    if 0.3 < (math.abs((math.deg(v7)))) then
                        v8 = v8 .. (" lag%+.1f°"):format((math.deg(v7)))
                    end

                    if (v.multNow or 1) < 0.99 then
                        v8 = v8 .. (" hp%3.0f%%"):format((v.multNow or 0) * 100)
                    end

                    v10 = v4.pos + v3.normal * (0.45 * u34)
                    v11 = v6 .. "\n" .. v8
                    v13 = math.max(v5, v15 and v.sepF or 0)
                    v12 = if not (v13 >= 0.5) then
                        if not (v13 > 0.02) then ink_6 else soft_5
                    else
                        amber_5

                    v1:_label("w" .. i, v10, v11, v12)
                end
            end
        end
    end

    local tailFlow = v2.tailFlow
    local stations_3 = v2.stations or {}
    local ctl = v2.aero and v2.aero.ctl or {}

    if tailFlow and tailFlow.tail and tailFlow.tail.on and stations_3.tail then
        local tail = tailFlow.tail
        local tail_2 = stations_3.tail
        v3 = ("TAIL α%+5.1f° sep%3.0f%%\nL%+6.1fkN q%3.0f%%"):format(math.deg(tail.alpha or 0), (tail.sep or 0) * 100, (tail.lift or Vector3.new(0, 0, 0)).Y * (config and config.KG_PER_MASS_UNIT or RigConversion.KgPerRobloxMass(u34)) / u34 / 1000, (ctl.tailQ or 1) * 100)
        v5 = tail.sep or 0
        v4 = if not (v5 >= 0.5) then if not (v5 > 0.02) then ink_6 else soft_5 else amber_5

        v1:_label("tail", tail_2 + Vector3.new(0, 0.45 * u34 * 2, 0), v3, v4)
    end

    if tailFlow and tailFlow.fin and tailFlow.fin.on and stations_3.fin then
        local fin = tailFlow.fin
        local fin_2 = stations_3.fin
        v3 = ("FIN β%+5.1f° sep%3.0f%%\nY%+6.1fkN q%3.0f%%"):format(math.deg(fin.alpha or 0), (fin.sep or 0) * 100, (fin.lift or Vector3.new(0, 0, 0)).X * (config and config.KG_PER_MASS_UNIT or RigConversion.KgPerRobloxMass(u34)) / u34 / 1000, (ctl.finQ or 1) * 100)
        v5 = fin.sep or 0
        v4 = if not (v5 >= 0.5) then if not (v5 > 0.02) then ink_6 else soft_5 else amber_5

        v1:_label("fin", fin_2 + Vector3.new(0, 0.45 * u34 * 4, 0), v3, v4)
    end
end

function u37:_cardText(a2, a3) -- Line: 2251; upvalues: u34 (ref), u227 (val)
    local config = self.config or {}
    local aero = a2.aero or {}
    local v1 = {}
    v1[#v1 + 1] = (("TAS %4.0f m/s %4.0f kt  IAS %4.0f kt  M%.2f"):format(a3.tas, a3.tas * 1.943844, a3.ias * 1.943844, a3.mach))
    v1[#v1 + 1] = (("α%+5.1f° β%+5.1f°  n%+5.2f  q %5.1f kPa"):format(math.deg(a3.alpha), math.deg(a3.beta), a3.n, a3.q / 1000))
    v1[#v1 + 1] = (("L %6.1f kN  D %5.1f kN  L/D %4.1f  T %5.1f kN"):format(a3.liftKN, a3.dragKN, a3.ld, a3.thrustKN))
    local vsMS = aero.vsMS
    local v2 = #v1 + 1
    local v3 = if not a2.flags then "" else if not a2.flags.stalled then "" else "STALL "
    local v4 = vsMS and vsMS > 0 and a3.ias / vsMS or 0
    v1[v2] = (("%sVs %4.0f kt (x%.2f)  stall %2.0f°  CLmax x%.2f"):format(v3, (vsMS or 0) * 1.943844, v4, aero.stallDeg or 0, aero.fClMax or 1))
    v1[#v1 + 1] = (("Mcr %.2f  trans %3.0f%%  CLa x%.2f  AC +%2.0f%%c  Di x%.2f"):format(aero.machCrit or 0, (aero.transonic or 0) * 100, aero.kSlope or 1, (aero.acShift or 0) * 100, aero.idMult or 1))
    v1[#v1 + 1] = (("Re %5.1fM  Cf x%.2f  CDwave %.4f"):format((aero.reynolds or 0) / 1000000, aero.cfRatio or 1, aero.waveCD or 0))
    local powerplant = a2.powerplant

    if not powerplant then
        if not powerplant then
            if powerplant then
                v1[#v1 + 1] = (("PROP %4.0f rpm MP %4.1f\"  η%.2f J%.2f"):format(powerplant.rpm or 0, powerplant.map or 0, powerplant.eta or 0, powerplant.J or 0))
            end
        elseif powerplant.ng then
            v1[#v1 + 1] = (("TPROP Ng %3.0f TQ %3.0f ITT %4.0f  η%.2f J%.2f"):format((powerplant.ng or 0) * 100, (powerplant.tq or 0) * 100, powerplant.itt or 0, powerplant.eta or 0, powerplant.J or 0))
        elseif powerplant then
            v1[#v1 + 1] = (("PROP %4.0f rpm MP %4.1f\"  η%.2f J%.2f"):format(powerplant.rpm or 0, powerplant.map or 0, powerplant.eta or 0, powerplant.J or 0))
        end
    elseif powerplant.n1 then
        v2 = ("JET N1 %3.0f N2 %3.0f EGT %4.0f"):format((powerplant.n1 or 0) * 100, (powerplant.n2 or 0) * 100, powerplant.egt or 0)

        if a3.lapseDry then
            v2 = v2 .. ("  lapse %.2f"):format(a3.lapseDry)
        end

        if not a2.flags then
            if aero.abLighting then
                v2 = v2 .. "  AB lighting"
            end
        elseif a2.flags.ab then
            v2 = v2 .. ("  AB x%.2f"):format(a3.abMult or 0)
        elseif aero.abLighting then
            v2 = v2 .. "  AB lighting"
        end

        v1[#v1 + 1] = v2
    elseif not powerplant then
        if powerplant then
            v1[#v1 + 1] = (("PROP %4.0f rpm MP %4.1f\"  η%.2f J%.2f"):format(powerplant.rpm or 0, powerplant.map or 0, powerplant.eta or 0, powerplant.J or 0))
        end
    elseif powerplant.ng then
        v1[#v1 + 1] = (("TPROP Ng %3.0f TQ %3.0f ITT %4.0f  η%.2f J%.2f"):format((powerplant.ng or 0) * 100, (powerplant.tq or 0) * 100, powerplant.itt or 0, powerplant.eta or 0, powerplant.J or 0))
    elseif powerplant then
        v1[#v1 + 1] = (("PROP %4.0f rpm MP %4.1f\"  η%.2f J%.2f"):format(powerplant.rpm or 0, powerplant.map or 0, powerplant.eta or 0, powerplant.J or 0))
    end

    v2 = ("WIND %4.1f m/s %03.0f°"):format(((a3.windMean or a3.wind) + (a3.windRegion or Vector3.new(0, 0, 0))).Magnitude, a3.windFrom % 360)

    if a3.windGust then
        v2 = v2
            .. ("  gust %4.1f  σ %.1f m/s"):format(a3.windGust.Magnitude, a3.sigmaTurb or 0)
    end

    if 0.01 < (a3.shear or 0) then
        v2 = v2 .. ("  SHEAR %.2f"):format(a3.shear)
    end

    v1[#v1 + 1] = v2
    local stations = a2.stations or {}

    if stations.staticMargin then
        local WING_CHORD = config.WING_CHORD
        local staticMargin = stations.staticMargin
        local v5 = #v1 + 1
        local v6 = type(WING_CHORD) == "number"
            and WING_CHORD > 0 and (" (%+3.0f%% MAC)"):format(100 * staticMargin / WING_CHORD)
            or ""
        local v7 = (stations.cpShift or 0) / u34
        v1[v5] = (("SM %+.2f m%s  CoP +%.2f m"):format(staticMargin / u34, v6, v7))
    end

    local ctl = aero.ctl

    if ctl then
        if (ctl.tailQ or 1) < 0.97
            or (ctl.finQ or 1) < 0.97
            or 0.03 < (ctl.ailSep or 0)
            or 0.03 < (ctl.tailSep or 0) then
            v1[#v1 + 1] = (("CTL tail q%3.0f%% sep%3.0f%%  fin q%3.0f%%  ail sep%3.0f%%"):format((ctl.tailQ or 1) * 100, (ctl.tailSep or 0) * 100, (ctl.finQ or 1) * 100, (ctl.ailSep or 0) * 100))
        end
    end

    local buffet = aero.buffet

    if buffet then
        if 0.01 < (buffet.stall or 0)
            or 0.01 < (buffet.mach or 0)
            or 0.01 < (buffet.overspeed or 0)
            or 0.01 < (buffet.flutter or 0) then
            v1[#v1 + 1] = (("BUFFET stall %.2f mach %.2f vne %.2f flutter %.2f"):format(buffet.stall or 0, buffet.mach or 0, buffet.overspeed or 0, buffet.flutter or 0))
        end
    end

    local ice = aero.ice

    if ice then
        local v8 = ice.k or 0

        if v8 > 0.005 or ice.accreting then
            v8 = #v1 + 1
            v1[v8] = (("ICE %3.0f%% %s  %+.0f°C%s"):format((ice.k or 0) * 100, u227[ice.level or 0] or "?", ice.tempC or 0, if not ice.accreting then "" else "  accreting"))
        end
    end

    return table.concat(v1, "\n")
end

function u37:_updateReadout(a2, a3) -- Line: 2329; upvalues: ink_6 (val)
    local _labelUsed = self._labelUsed or {}
    self._labelUsed = _labelUsed
    local v1 = _G.planedebugaero or "thrust"
    local planedebug = _G.planedebug

    if planedebug then
        planedebug = true
        local planedebuglevel = _G.planedebuglevel

        if type(planedebuglevel) ~= "number" then
            planedebuglevel = if not _G.planedebug then 0 else 1
        end

        if not _G.planedebug then
            planedebuglevel = 0
        end

        if not (planedebuglevel >= 2) then
            planedebug = _G.planedebug
                and (if _G.planedebugtext == nil then
                    script.Parent:GetAttribute("DebugText") == true
                else
                    _G.planedebugtext == true)
        end

        if planedebug then
            planedebug = a2

            if planedebug then
                planedebug = false

                if v1 ~= "off" then
                    planedebug = _G.planedebuglabels ~= false
                end
            end
        end
    end

    if not planedebug then
        if self._labelsLive then
            local _pairs = pairs
            local _labels = self._labels or {}

            for k2, i in _pairs(_labels) do
                i.bb.Enabled = false
            end

            self._labelsLive = false
        end

        return
    end

    self._labelT = (self._labelT or 0) + (a3 or 0)

    if self._labelsLive and self._labelT < 0.1 then
        return
    end

    self._labelT = 0
    self._labelsLive = true
    local _labelUsed_2 = self._labelUsed

    table.clear(_labelUsed_2)
    self:_surfaceLabels(a2)

    if _G.planedebugcard ~= false then
        v1 = self:_aeroNumbers(a2)
        self:_label(
            "card",
            (a2.stations or {}).com or Vector3.new(0, 0, 0),
            self:_cardText(a2, v1),
            ink_6,
            (Vector2.new(0.6, -0.6))
        )
    end

    local _pairs_2 = pairs
    local _labels_2 = self._labels or {}

    for k, v in _pairs_2(_labels_2) do
        if not _labelUsed_2[k] then
            v.bb.Enabled = false
        end
    end
end

function u37:_tag(a2) -- Line: 2364; upvalues: DebugOverlay (val)
    local _tags = self._tags or {}
    self._tags = _tags
    local v1 = self._tags[a2]

    if v1 and v1.Parent then
        return v1
    end

    v1 = DebugOverlay.tag()
    v1.Adornee = self.aircraft
    v1.Parent = self.aircraft
    self._tags[a2] = v1

    return v1
end

function u37:_updateTags(a2) -- Line: 2375; upvalues: u34 (ref), u46 (val)
    local v1
    local v2 = {}
    local wingPanels = a2 and a2.wingPanels

    if not _G.planedebug or not wingPanels then
        v1 = self
    else
        local stations_2, v3, v4, v5, v6, v7, v8
        local v9 = self:_wingGeometry(wingPanels)
        local v10 = {}
        v1, v3 = self, a2

        for i, v in ipairs(wingPanels) do
            v4 = v9[i]
            v5 = math.clamp(v.sep or 0, 0, 1)
            stations_2 = v4
                and v4.stations and v4.stations[math.ceil(#v4.stations / 2)]

            if stations_2 and v5 > 0.05 then
                v7 = if not (stations_2.pos.X < 0) then "r" else "l"

                if not v10[v7] or v10[v7].sep < v5 then
                    v10[v7] = {sep = v5, pn = v, g = v4, st = stations_2}
                end
            end
        end

        for k, i2 in pairs(v10) do
            v4 = "sep" .. k
            v5 = v1:_tag(v4)
            v6 = 0.5 <= i2.sep
            v5.Position = i2.st.pos + i2.g.normal * (0.3 * u34)
            v5.Lines = v6
                and {
                    "stall",
                    (("aoa %.1f°"):format(i2.pn.alphaEff or i2.pn.alpha or 0)),
                }
                or {"separating", (("%d%%"):format((math.floor(i2.sep * 100 + 0.5))))}
            v5.Hot = v6
            v5.Color3 = u46.amber
            v5.Dir = Vector2.new(if k ~= "l" then 1 else -1, -1)
            v5.Visible = true
            v2[v4] = true
        end

        local envelope = v3.envelope

        if envelope then
            v8 = envelope.flutter or 0

            if v8 > 0.01 then
                local tipPos
                v8 = nil

                for i3 in ipairs(wingPanels) do
                    v5 = v9[i3]
                    tipPos = v5
                        and (v5.tipPos
                            or v5.stations
                                and v5.stations[#v5.stations]
                                    and v5.stations[#v5.stations].pos)

                    if tipPos then
                        if not v8 or v8.X < tipPos.X then
                            v8 = tipPos
                        end
                    end
                end

                if v8 then
                    local v11 = v1:_tag("flutter")
                    v11.Position = v8
                    v11.Lines = {
                        "flutter",
                        (("%d%%  vne %d%%"):format(math.floor(envelope.flutter * 100 + 0.5), (math.floor((envelope.vneRatio or 0) * 100 + 0.5)))),
                    }
                    local amber = u46.amber
                    local v12 = Vector2.new(1, 1)
                    v11.Hot = true
                    v11.Color3 = amber
                    v11.Dir = v12
                    v11.Visible = true
                    v2.flutter = true
                end
            end
        end

        local tailFlow = v3.tailFlow
        local stations = v3.stations

        if tailFlow
            and stations
            and stations.tail
            and tailFlow.tail
            and tailFlow.tail.on then
            v8 = tailFlow.tail.sep or 0

            if v8 >= 0.5 then
                v8 = v1:_tag("tail")
                v8.Position = stations.tail
                v8.Lines = {
                    "tail stall",
                    (("%d%%"):format((math.floor(tailFlow.tail.sep * 100 + 0.5)))),
                }
                local amber_2 = u46.amber
                local v13 = Vector2.new(-1, -1)
                v8.Hot = true
                v8.Color3 = amber_2
                v8.Dir = v13
                v8.Visible = true
                v2.tail = true
            end
        end
    end

    local _pairs = pairs
    local _tags = v1._tags or {}

    for k2, j in _pairs(_tags) do
        if not v2[k2] then
            j.Visible = false
        end
    end
end

function u37.Update(a1, a2, a3)
    -- Line: 2439
    -- upvalues: u34 (ref), windVector (val), RigConversion (val), fmtV (val), u227 (val)
    local AssemblyAngularVelocity, AssemblyLinearVelocity, AssemblyLinearVelocity_2, AssemblyMass, AssemblyMass_2,
        CFrame_2, CFrame_3, G, Gravity, KG_PER_MASS_UNIT, LookVector, LookVector_2, Magnitude, Position, Position_2,
        RightVector, STUDS_PER_METER, UpVector, _accum, aim, aircraft, alpha, beta, config, envelope, flags, gEst,
        indiR, inputs, moments, powerplant, spoilers, staticMargin, u138, u8606, u9065, v1, v2, v3, v4, v5, v6, v7,
        v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29,
        v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51,
        v52, v53, v54, v55, v56, v57, v58, v59, v60, v61, v62, v63, v64, v65, v66, v67, v68, v69, v70, v71, v72, v73,
        v74, v75, v76, v77, v78, v79, v80, v81, v82, v83, v84, v85, v86, v87, v88, v89, v90, v91, v92, wash
    local dispatch = 0

    while true do
        if dispatch < 243 then
            if dispatch < 121 then
                if dispatch < 60 then
                    if dispatch < 30 then
                        if dispatch < 15 then
                            if dispatch < 7 then
                                if dispatch < 3 then
                                    if dispatch < 1 then
                                        a1._frames = a1._frames + 1
                                        dispatch = if not a1.config then 2 else 1
                                    elseif dispatch < 2 then
                                        STUDS_PER_METER = a1.config.STUDS_PER_METER
                                        dispatch = if STUDS_PER_METER then 3 else 2
                                    else
                                        STUDS_PER_METER = u34
                                        dispatch = 3
                                    end
                                elseif dispatch < 5 then
                                    if dispatch < 4 then
                                        u34 = STUDS_PER_METER
                                        a1:_updateMarkers(a3)
                                        a1:_updateLegend(false)
                                        a1:_updateTrail(a3)

                                        AssemblyMass = a1.aircraft.AssemblyMass
                                        dispatch = if AssemblyMass ~= (1 / 0) then 5 else 4
                                    else
                                        v42 = 1
                                        dispatch = 6
                                    end
                                elseif dispatch < 6 then
                                    v42 = AssemblyMass
                                    dispatch = 6
                                else
                                    v31 = v42 * workspace.Gravity
                                    a1:_updateForceLines(a3, v31)

                                    dispatch = if not a3 then 8 else 7
                                end
                            elseif dispatch < 11 then
                                if dispatch < 9 then
                                    if dispatch < 8 then
                                        spoilers = a3.spoilers
                                        dispatch = if spoilers then 9 else 8
                                    else
                                        spoilers = 0
                                        dispatch = 9
                                    end
                                elseif dispatch < 10 then
                                    a1._spoilNow = spoilers
                                    a1:_updateSpanLift(a3, v31)
                                    a1:_updateSurfaceLines(a3, v31)
                                    a1:_updateAeroDetail(a3, v31)
                                    a1:_updateReadout(a3, a2)
                                    a1:_updateTags(a3)

                                    dispatch = if not _G.planedebug then 19 else 10
                                else
                                    dispatch = if _G.planedebugtext == nil then 15 else 11
                                end
                            elseif dispatch < 13 then
                                if dispatch < 12 then
                                    dispatch = if _G.planedebugtext == true then 13 else 12
                                else
                                    v20 = false
                                    dispatch = 14
                                end
                            elseif dispatch < 14 then
                                v20 = true
                                dispatch = 14
                            else
                                dispatch = 18
                            end
                        elseif dispatch < 22 then
                            if dispatch < 18 then
                                if dispatch < 16 then
                                    dispatch = if script.Parent:GetAttribute("DebugText") == true then
                                        17
                                    else
                                        16
                                else
                                    v20 = not (dispatch < 17)
                                    dispatch = 18
                                end
                            elseif dispatch < 20 then
                                dispatch = if dispatch < 19 then
                                    if v20 then 21 else 19
                                else
                                    if a1._bufOn then 21 else 20
                            elseif dispatch < 21 then
                                a1._prevVel = a1.aircraft.AssemblyLinearVelocity
                                a1._prevAV = a1.aircraft.AssemblyAngularVelocity

                                return
                            else
                                dispatch = if _G.planedebugfull == true then 23 else 22
                            end
                        elseif dispatch < 26 then
                            if dispatch < 24 then
                                v20 = not (dispatch < 23)
                                dispatch = 24
                            elseif dispatch < 25 then
                                dispatch = if not v20 then 28 else 25
                            else
                                a1._accum = a1._accum + a2
                                dispatch = if not (a1._accum < (_G.planedebugrate or 1)) then
                                    27
                                else
                                    26
                            end
                        elseif dispatch < 28 then
                            if dispatch < 27 then
                                return
                            else
                                _accum = a1._accum
                                a1._accum = 0
                                dispatch = 29
                            end
                        elseif dispatch < 29 then
                            _accum = a2
                            dispatch = 29
                        else
                            aircraft = a1.aircraft
                            CFrame_2 = aircraft.CFrame
                            config = a1.config
                            dispatch = if config then 31 else 30
                        end
                    elseif dispatch < 45 then
                        if dispatch < 37 then
                            if dispatch < 33 then
                                if dispatch < 31 then
                                    config = {}
                                    dispatch = 31
                                elseif dispatch < 32 then
                                    u8606 = u34
                                    Gravity = workspace.Gravity
                                    AssemblyMass_2 = aircraft.AssemblyMass
                                    dispatch = if AssemblyMass_2 ~= (1 / 0) then 33 else 32
                                else
                                    u138 = 0
                                    dispatch = 34
                                end
                            elseif dispatch < 35 then
                                if dispatch < 34 then
                                    u138 = AssemblyMass_2 * Gravity
                                    dispatch = 34
                                else
                                    AssemblyLinearVelocity = aircraft.AssemblyLinearVelocity
                                    AssemblyAngularVelocity = aircraft.AssemblyAngularVelocity
                                    v4 = CFrame_2:VectorToObjectSpace(AssemblyLinearVelocity)
                                    v5 = CFrame_2:VectorToObjectSpace(AssemblyAngularVelocity)
                                    v6 = (AssemblyLinearVelocity - a1._prevVel)
                                        / math.max(_accum, 0.0001)
                                    v7 = CFrame_2:VectorToObjectSpace((AssemblyAngularVelocity - a1._prevAV) / (math.max(_accum, 0.0001)))
                                    a1._prevVel = AssemblyLinearVelocity
                                    a1._prevAV = AssemblyAngularVelocity
                                    v8 = (AssemblyLinearVelocity - (windVector(a3.wind) or Vector3.new(0, 0, 0))).Magnitude
                                        / u8606
                                    v3 = -v4.Z
                                    dispatch = if not a3.coeffs then 36 else 35
                                end
                            elseif dispatch < 36 then
                                alpha = a3.coeffs.alpha
                                dispatch = if alpha then 37 else 36
                            else
                                alpha = math.atan2(-v4.Y, -v4.Z)
                                dispatch = 37
                            end
                        elseif dispatch < 41 then
                            if dispatch < 39 then
                                if dispatch < 38 then
                                    dispatch = if not a3.coeffs then 39 else 38
                                else
                                    beta = a3.coeffs.beta
                                    dispatch = if beta then 40 else 39
                                end
                            elseif dispatch < 40 then
                                beta = math.atan2(v4.X, -v4.Z)
                                dispatch = 40
                            else
                                LookVector = CFrame_2.LookVector
                                UpVector = CFrame_2.UpVector
                                RightVector = CFrame_2.RightVector
                                v53 = math.deg((math.asin((math.clamp(LookVector.Y, -1, 1)))))
                                v14 = math.deg((math.atan2(RightVector.Y, UpVector.Y)))
                                v13 = (math.deg((math.atan2(LookVector.X, -LookVector.Z)))
                                    + 360)
                                    % 360
                                dispatch = if not a1._bufOn then 42 else 41
                            end
                        elseif dispatch < 43 then
                            if dispatch < 42 then
                                a1:_record(_accum, a3, v8, math.deg(alpha), math.deg(beta), v5, v14)
                                return
                            else
                                dispatch = if v20 then 267 else 43
                            end
                        elseif dispatch < 44 then
                            moments = a3.moments
                            dispatch = if moments then 45 else 44
                        else
                            moments = {}
                            dispatch = 45
                        end
                    elseif dispatch < 52 then
                        if dispatch < 48 then
                            if dispatch < 46 then
                                v15 = moments.total or Vector3.new(0, 0, 0)
                                inputs = a3.inputs
                                dispatch = if inputs then 47 else 46
                            elseif dispatch < 47 then
                                inputs = {}
                                dispatch = 47
                            else
                                flags = a3.flags
                                dispatch = if flags then 49 else 48
                            end
                        elseif dispatch < 50 then
                            if dispatch < 49 then
                                flags = {}
                                dispatch = 49
                            else
                                v17 = a3.wingForce or Vector3.new(0, 0, 0)
                                v18, v19, v21 = a1:_axisInertia(a3)
                                powerplant = a3.powerplant
                                dispatch = if not powerplant then 52 else 50
                            end
                        elseif dispatch < 51 then
                            dispatch = if not powerplant.n1 then 52 else 51
                        else
                            v23 = " N1  N2   EGT"
                            v24 = ("%3.0f %3.0f %5.0f"):format((powerplant.n1 or 0) * 100, (powerplant.n2 or 0) * 100, powerplant.egt or 0)
                            dispatch = 58
                        end
                    elseif dispatch < 56 then
                        if dispatch < 54 then
                            dispatch = if dispatch < 53 then
                                if not powerplant then 55 else 53
                            else
                                if not powerplant.ng then 55 else 54
                        elseif dispatch < 55 then
                            v23 = " Ng  TQ  ITT"
                            v24 = ("%3.0f %3.0f %4.0f"):format(powerplant.ng * 100, (powerplant.tq or 0) * 100, powerplant.itt or 0)
                            dispatch = 58
                        else
                            dispatch = if not powerplant then 57 else 56
                        end
                    elseif dispatch < 58 then
                        if dispatch < 57 then
                            v23 = "   rpm    MP"
                            v24 = ("%6.0f %5.1f"):format(powerplant.rpm or 0, powerplant.map or 0)
                        else
                            v23 = "  eng"
                            v24 = "    -"
                        end

                        dispatch = 58
                    elseif dispatch < 59 then
                        aim = a3.aim
                        dispatch = if not aim then 60 else 59
                    else
                        v25 = ("%+5.1f %+5.1f %+5.1f"):format(math.deg(aim.elevErr or 0), math.deg(aim.cmdPitchRate or 0), (math.deg(aim.cmdPitchRate or 0)) - (math.deg(v5.X)))
                        dispatch = if v25 then 61 else 60
                    end
                elseif dispatch < 90 then
                    if dispatch < 75 then
                        if dispatch < 67 then
                            if dispatch < 63 then
                                if dispatch < 61 then
                                    v25 = "   -     -     -"
                                    dispatch = 61
                                elseif dispatch < 62 then
                                    indiR = aim
                                    dispatch = if not indiR then 63 else 62
                                else
                                    indiR = aim.indiR
                                    dispatch = 63
                                end
                            elseif dispatch < 65 then
                                if dispatch < 64 then
                                    dispatch = if not aim then 71 else 64
                                else
                                    v27 = "%+5.0f %+5.0f %+6.1f %+6.1f %6.2f %6.2f"
                                    v29 = math.deg(aim.bankNow or 0)
                                    v30 = math.deg(aim.bankErr or 0)
                                    v32 = math.deg(aim.cmdRollRate or 0)
                                    v33 = (math.deg(aim.cmdRollRate or 0))
                                        - math.deg(v5.Z)
                                    dispatch = if not indiR then 66 else 65
                                end
                            elseif dispatch < 66 then
                                G = indiR.G
                                dispatch = if G then 67 else 66
                            else
                                G = 0
                                dispatch = 67
                            end
                        elseif dispatch < 71 then
                            if dispatch < 69 then
                                if dispatch < 68 then
                                    dispatch = if not indiR then 69 else 68
                                else
                                    gEst = indiR.gEst
                                    dispatch = if gEst then 70 else 69
                                end
                            elseif dispatch < 70 then
                                gEst = 0
                                dispatch = 70
                            else
                                v27 = v27:format(v29, v30, v32, v33, G, gEst)
                                dispatch = if v27 then 72 else 71
                            end
                        elseif dispatch < 73 then
                            if dispatch < 72 then
                                v27 = "    -     -      -      -      -      -"
                                dispatch = 72
                            else
                                dispatch = if not aim then 74 else 73
                            end
                        elseif dispatch < 74 then
                            v26 = ("%5.0f %4.2f %+5.0f %+5.0f %+5.0f %+4.0f %4.2f"):format(math.deg(aim.offAxis or 0), aim.pursuit or 0, math.deg(aim.pursuitBank or 0), math.deg(aim.aimUp or 0), math.deg(aim.aimRight or 0), math.deg(aim.aimElev or 0), aim.altProt or 0)
                            dispatch = if v26 then 75 else 74
                        else
                            v26 = "    -    -     -     -     -    -    -"
                            dispatch = 75
                        end
                    elseif dispatch < 82 then
                        if dispatch < 78 then
                            if dispatch < 76 then
                                dispatch = if not aim then 77 else 76
                            elseif dispatch < 77 then
                                v28 = ("%+5.1f %+5.0f %+5.1f | %+5.2f %+5.2f %+5.2f %+5.2f %+5.2f"):format(math.deg(aim.azimErr or 0), math.deg(aim.bankCmd or 0), math.deg(aim.psiDamp or 0), aim.coordYaw or 0, aim.skid or 0, aim.ariYaw or 0, aim.topRudder or 0, aim.yawDamp or 0)
                                dispatch = if v28 then 78 else 77
                            else
                                v28 = "    -     -     - |     -     -     -     -     -"
                                dispatch = 78
                            end
                        elseif dispatch < 80 then
                            if dispatch < 79 then
                                envelope = a3.envelope
                                dispatch = if envelope then 80 else 79
                            else
                                envelope = {}
                                dispatch = 80
                            end
                        elseif dispatch < 81 then
                            v30 = "%5.2f %5.2f %+5.2f %5.2f"
                            v33 = envelope.mach or 0
                            v34 = envelope.vneRatio or 0
                            dispatch = if not a3.stations then 82 else 81
                        else
                            staticMargin = a3.stations.staticMargin
                            dispatch = if staticMargin then 83 else 82
                        end
                    elseif dispatch < 86 then
                        if dispatch < 84 then
                            if dispatch < 83 then
                                staticMargin = 0
                                dispatch = 83
                            else
                                v35 = staticMargin / u8606
                                dispatch = if not a3.coeffs then 85 else 84
                            end
                        elseif dispatch < 85 then
                            wash = a3.coeffs.wash
                            dispatch = if wash then 86 else 85
                        else
                            wash = 0
                            dispatch = 86
                        end
                    elseif dispatch < 88 then
                        if dispatch < 87 then
                            v30 = v30:format(v33, v34, v35, wash)
                            dispatch = if not aim then 88 else 87
                        else
                            v32 = ("%5.0f %5.0f %4.2f %4.2f %+5.2f %+5.1f %5.0f"):format(math.deg(aim.qLevel or 0), math.deg(aim.qff or 0), aim.levelUpright or 0, aim.levelHold or 0, aim.horizonAuth or 0, math.deg(aim.turnElev or 0), (math.deg(aim.pullRate or 0)))
                            dispatch = if v32 then 89 else 88
                        end
                    elseif dispatch < 89 then
                        v32 = "    -     -    -    -     -     -     -"
                        dispatch = 89
                    else
                        Position = a1.aircraft.Position
                        AssemblyLinearVelocity_2 = a1.aircraft.AssemblyLinearVelocity
                        v36 = math.sqrt(AssemblyLinearVelocity_2.X * AssemblyLinearVelocity_2.X + AssemblyLinearVelocity_2.Z * AssemblyLinearVelocity_2.Z)
                        Magnitude = AssemblyLinearVelocity_2.Magnitude
                        dispatch = if not (v36 > 1) then 92 else 90
                    end
                elseif dispatch < 105 then
                    if dispatch < 97 then
                        if dispatch < 93 then
                            if dispatch < 91 then
                                dispatch = if not (Magnitude > 0.001) then 92 else 91
                            elseif dispatch < 92 then
                                v38 = math.deg((math.asin((math.clamp(AssemblyLinearVelocity_2.Y / Magnitude, -1, 1)))))
                                dispatch = if v38 then 93 else 92
                            else
                                v38 = 0
                                dispatch = 93
                            end
                        elseif dispatch < 95 then
                            if dispatch < 94 then
                                v39 = "%7.0f %6.0f %+6.1f %6.1f %+6.1f"
                                v41 = Position.Y / u8606
                                dispatch = if not aim then 96 else 94
                            else
                                dispatch = if not aim.agl then 96 else 95
                            end
                        elseif dispatch < 96 then
                            v43 = aim.agl / u8606
                            dispatch = if v43 then 97 else 96
                        else
                            v43 = -1
                            dispatch = 97
                        end
                    elseif dispatch < 101 then
                        if dispatch < 99 then
                            if dispatch < 98 then
                                v33 = v39:format(v41, v43, AssemblyLinearVelocity_2.Y / u8606, v36 / u8606, v38)
                                CFrame_3 = a1.aircraft.CFrame
                                LookVector_2 = CFrame_3.LookVector
                                Position_2 = CFrame_3.Position
                                v37 = math.deg((math.atan2(LookVector_2.X, -LookVector_2.Z)))
                                v40 = math.deg((math.asin((math.clamp(LookVector_2.Y, -1, 1)))))
                                dispatch = if not aim then 99 else 98
                            else
                                v38 = aim.aimWorld
                                dispatch = if v38 then 100 else 99
                            end
                        elseif dispatch < 100 then
                            v38 = nil
                            dispatch = 100
                        else
                            dispatch = if not v38 then 102 else 101
                        end
                    elseif dispatch < 103 then
                        if dispatch < 102 then
                            v41 = math.deg((math.atan2(v38.X, -v38.Z)))
                            dispatch = if v41 then 103 else 102
                        else
                            v41 = 0
                            dispatch = 103
                        end
                    elseif dispatch < 104 then
                        v34 = ("%8.0f %8.0f %+6.1f %+6.1f %+6.1f"):format(Position_2.X / u8606, Position_2.Z / u8606, v37, v40, v41)
                        v41 = a3.wind
                        v40 = windVector(v41)
                        v43 = 0
                        v44 = 0
                        v45 = 0
                        dispatch = if not v40 then 105 else 104
                    else
                        v43 = v40.X
                        v44 = v40.Y
                        v45 = v40.Z
                        dispatch = 109
                    end
                elseif dispatch < 113 then
                    if dispatch < 109 then
                        if dispatch < 107 then
                            if dispatch < 106 then
                                dispatch = if typeof(v41) ~= "Vector3" then 107 else 106
                            else
                                v43 = v41.X
                                v44 = v41.Y
                                v45 = v41.Z
                                dispatch = 109
                            end
                        elseif dispatch < 108 then
                            dispatch = if a1._windWarned then 109 else 108
                        else
                            a1._windWarned = true
                            warn(("[FD] d.wind is %s (%s), expected Vector3 -- wind columns read 0"):format(typeof(v41), (tostring(v41))))

                            dispatch = 109
                        end
                    elseif dispatch < 111 then
                        if dispatch < 110 then
                            v41 = tonumber(a3.massNow)
                            v46 = "%+6.1f %+6.1f %+6.1f %7.0f %5.0f"
                            v48 = v43 / u8606
                            v49 = v44 / u8606
                            v50 = v45 / u8606
                            dispatch = if not v41 then 114 else 110
                        else
                            dispatch = if not config then 112 else 111
                        end
                    elseif dispatch < 112 then
                        v52 = config.KG_PER_MASS_UNIT
                        dispatch = if v52 then 113 else 112
                    else
                        v52 = RigConversion.KgPerRobloxMass(u34)
                        dispatch = 113
                    end
                elseif dispatch < 117 then
                    if dispatch < 115 then
                        if dispatch < 114 then
                            v51 = v41 * v52
                            dispatch = if v51 then 115 else 114
                        else
                            v51 = -1
                            dispatch = 115
                        end
                    elseif dispatch < 116 then
                        v35 = v46:format(v48, v49, v50, v51, (tonumber(a3.fuelPct)) or -1)
                        v45 = workspace.CurrentCamera
                        dispatch = if not v45 then 117 else 116
                    else
                        v44 = v45.CFrame
                        v46 = v44.LookVector
                        v47 = v44.UpVector
                        v43 = math.deg((math.atan2(v47:Dot(v44.RightVector), v47.Y)))
                        v36 = ("%+6.1f %+6.1f %+6.1f"):format(math.deg((math.atan2(v46.X, -v46.Z))), math.deg((math.asin((math.clamp(v46.Y, -1, 1))))), v43)
                        dispatch = 118
                    end
                elseif dispatch < 119 then
                    if dispatch < 118 then
                        v36 = "     -      -      -"
                        dispatch = 118
                    else
                        dispatch = if not a1._hdrAt then 120 else 119
                    end
                elseif dispatch < 120 then
                    dispatch = if not (60 <= a1._frames - a1._hdrAt) then 121 else 120
                else
                    a1._hdrAt = a1._frames
                    print("[FD] frame |   tas   aoa   beta |     q     p     r |     P     R     Y  thr | " .. v23 .. " |  L(kN)   T(kN) |     G | Mx(kNm) My(kNm) Mz(kNm) |    aP    aY    aR | eErr  qCmd  qGap |  bank  bErr   rCmd   rGap      G   Gest |  azim  bCmd  psiD |    cY    sk   ari    tR    yD |  off  pur  pBnk    up    rt  aEl  aPr |  mach   vne    sm    pw |   qLv   qff  upr lvlH   hAu  tElv  pull |    altY    agl     vY     vH    gam |     posX     posZ    hdg  theta   aBrg |     wX     wY     wZ    mass  fuel |   cHdg   cPit   cRol | flags")

                    dispatch = 121
                end
            elseif dispatch < 182 then
                if dispatch < 151 then
                    if dispatch < 136 then
                        if dispatch < 128 then
                            if dispatch < 124 then
                                if dispatch < 122 then
                                    v37 = print
                                    v38 = "[FD] %5d | %5.1f %+5.1f %+6.1f | %+5.1f %+5.1f %+5.1f | %+5.2f %+5.2f %+5.2f %3.0f%% | %s | %6.1f %7.2f | %+5.2f | %+7.2f %+7.2f %+7.2f | %+5.2f %+5.2f %+5.2f | %s | %s | %s | %s | %s | %s | %s | %s | %s | %s | %s%s%s%s%s%s%s%s%s%s%s%s%s%s%s%s"
                                    v40 = a1._frames
                                    v41 = v8
                                    v43 = math.deg(alpha)
                                    v44 = math.deg(beta)
                                    v45 = math.deg(v5.X)
                                    v46 = math.deg(v5.Z)
                                    v47 = math.deg(v5.Y)
                                    v48 = inputs.pitch or 0
                                    v49 = inputs.roll or 0
                                    v50 = inputs.yaw or 0
                                    v51 = (inputs.throttle or 0) * 100
                                    v52 = v24
                                    v55 = v17.Y
                                    dispatch = if not config then 123 else 122
                                elseif dispatch < 123 then
                                    v58 = config.KG_PER_MASS_UNIT
                                    dispatch = if v58 then 124 else 123
                                else
                                    v58 = RigConversion.KgPerRobloxMass(u34)
                                    dispatch = 124
                                end
                            elseif dispatch < 126 then
                                if dispatch < 125 then
                                    v54 = v55 * v58 / u34 / 1000
                                    v56 = a3.thrust or 0
                                    dispatch = if not config then 126 else 125
                                else
                                    v59 = config.KG_PER_MASS_UNIT
                                    dispatch = if v59 then 127 else 126
                                end
                            elseif dispatch < 127 then
                                v59 = RigConversion.KgPerRobloxMass(u34)
                                dispatch = 127
                            else
                                v55 = v56 * v59 / u34 / 1000
                                dispatch = if not a3.coeffs then 129 else 128
                            end
                        elseif dispatch < 132 then
                            if dispatch < 130 then
                                if dispatch < 129 then
                                    v56 = a3.coeffs.gNow
                                    dispatch = if v56 then 130 else 129
                                else
                                    v56 = 0
                                    dispatch = 130
                                end
                            elseif dispatch < 131 then
                                v58 = v15.X
                                dispatch = if not config then 132 else 131
                            else
                                v61 = config.KG_PER_MASS_UNIT
                                dispatch = if v61 then 133 else 132
                            end
                        elseif dispatch < 134 then
                            if dispatch < 133 then
                                v61 = RigConversion.KgPerRobloxMass(u34)
                                dispatch = 133
                            else
                                v57 = v58 * v61 / (u34 * u34) / 1000
                                v59 = v15.Y
                                dispatch = if not config then 135 else 134
                            end
                        elseif dispatch < 135 then
                            v62 = config.KG_PER_MASS_UNIT
                            dispatch = if v62 then 136 else 135
                        else
                            v62 = RigConversion.KgPerRobloxMass(u34)
                            dispatch = 136
                        end
                    elseif dispatch < 143 then
                        if dispatch < 139 then
                            if dispatch < 137 then
                                v58 = v59 * v62 / (u34 * u34) / 1000
                                v60 = v15.Z
                                dispatch = if not config then 138 else 137
                            elseif dispatch < 138 then
                                v63 = config.KG_PER_MASS_UNIT
                                dispatch = if v63 then 139 else 138
                            else
                                v63 = RigConversion.KgPerRobloxMass(u34)
                                dispatch = 139
                            end
                        elseif dispatch < 141 then
                            if dispatch < 140 then
                                v59 = v60 * v63 / (u34 * u34) / 1000
                                v60 = v15.X / v18
                                v61 = v15.Y / v19
                                v62 = v15.Z / v21
                                v63 = v25
                                v64 = v27
                                v65 = v28
                                v66 = v26
                                v67 = v30
                                v68 = v32
                                v69 = v33
                                v70 = v34
                                v71 = v35
                                v72 = v36
                                dispatch = if not aim then 141 else 140
                            else
                                v74 = aim.modeName
                                dispatch = if v74 then 142 else 141
                            end
                        elseif dispatch < 142 then
                            v74 = "?"
                            dispatch = 142
                        else
                            dispatch = if not aim then 145 else 143
                        end
                    elseif dispatch < 147 then
                        if dispatch < 145 then
                            if dispatch < 144 then
                                dispatch = if not aim.carried then 145 else 144
                            else
                                v75 = "/C "
                                dispatch = 146
                            end
                        elseif dispatch < 146 then
                            v75 = " "
                            dispatch = 146
                        else
                            v73 = v74 .. v75
                            dispatch = if not aim then 149 else 147
                        end
                    elseif dispatch < 149 then
                        if dispatch < 148 then
                            dispatch = if not aim.frozen then 149 else 148
                        else
                            v74 = "FREELOOK "
                            dispatch = 150
                        end
                    elseif dispatch < 150 then
                        v74 = ""
                        dispatch = 150
                    else
                        dispatch = if not aim then 153 else 151
                    end
                elseif dispatch < 166 then
                    if dispatch < 158 then
                        if dispatch < 154 then
                            if dispatch < 152 then
                                dispatch = if not aim.coordOff then 153 else 152
                            else
                                v75 = if dispatch < 153 then "NOCOORD " else ""
                                dispatch = 154
                            end
                        elseif dispatch < 156 then
                            dispatch = if dispatch < 155 then
                                if not a3.coeffs then 157 else 155
                            else
                                if not (0.05 < (a3.coeffs.letGo or 0)) then 157 else 156
                        elseif dispatch < 157 then
                            v76 = ("LETGO%.0f%% "):format(a3.coeffs.letGo * 100)
                            dispatch = if v76 then 158 else 157
                        else
                            v76 = ""
                            dispatch = 158
                        end
                    elseif dispatch < 162 then
                        if dispatch < 160 then
                            dispatch = if dispatch < 159 then
                                if not a3.coeffs then 162 else 159
                            else
                                if not a3.coeffs.surf then 162 else 160
                        elseif dispatch < 161 then
                            dispatch = if not ((math.min(a3.coeffs.surf.pitch, a3.coeffs.surf.roll, a3.coeffs.surf.yaw))
                                < 0.99) then
                                162
                            else
                                161
                        else
                            v77 = ("SURF p%.2f/r%.2f/y%.2f "):format(a3.coeffs.surf.pitch, a3.coeffs.surf.roll, a3.coeffs.surf.yaw)
                            dispatch = if v77 then 163 else 162
                        end
                    elseif dispatch < 164 then
                        if dispatch < 163 then
                            v77 = ""
                            dispatch = 163
                        else
                            dispatch = if not a3.wingMult then 183 else 164
                        end
                    elseif dispatch < 165 then
                        dispatch = if not (a3.wingMult < 0.99) then 183 else 165
                    else
                        v78 = "WING%.2f@%+.1fm rollM%+.2f col%+.2f com%+.2f geo%+.2f deriv%+.2f "
                        v80 = a3.wingMult
                        v81 = (a3.wingX or 0) / u8606
                        v83 = a3.rollM or 0
                        dispatch = if not config then 167 else 166
                    end
                elseif dispatch < 174 then
                    if dispatch < 170 then
                        if dispatch < 168 then
                            if dispatch < 167 then
                                v87 = config.KG_PER_MASS_UNIT
                                dispatch = if v87 then 168 else 167
                            else
                                v87 = RigConversion.KgPerRobloxMass(u34)
                                dispatch = 168
                            end
                        elseif dispatch < 169 then
                            v82 = v83 * v87 / (u34 * u34) / 1000
                            v83 = (a3.colX or 0) / u8606
                            v85 = (a3.comX or 0) / u8606
                            dispatch = if not a3.moments then 171 else 169
                        else
                            dispatch = if not a3.moments.geo then 171 else 170
                        end
                    elseif dispatch < 172 then
                        if dispatch < 171 then
                            v87 = a3.moments.geo.Z
                            dispatch = if v87 then 172 else 171
                        else
                            v87 = 0
                            dispatch = 172
                        end
                    elseif dispatch < 173 then
                        dispatch = if not config then 174 else 173
                    else
                        v90 = config.KG_PER_MASS_UNIT
                        dispatch = if v90 then 175 else 174
                    end
                elseif dispatch < 178 then
                    if dispatch < 176 then
                        if dispatch < 175 then
                            v90 = RigConversion.KgPerRobloxMass(u34)
                            dispatch = 175
                        else
                            v86 = v87 * v90 / (u34 * u34) / 1000
                            dispatch = if not a3.moments then 178 else 176
                        end
                    elseif dispatch < 177 then
                        dispatch = if not a3.moments.deriv then 178 else 177
                    else
                        v88 = a3.moments.deriv.Z
                        dispatch = if v88 then 179 else 178
                    end
                elseif dispatch < 180 then
                    if dispatch < 179 then
                        v88 = 0
                        dispatch = 179
                    else
                        dispatch = if not config then 181 else 180
                    end
                elseif dispatch < 181 then
                    v91 = config.KG_PER_MASS_UNIT
                    dispatch = if v91 then 182 else 181
                else
                    v91 = RigConversion.KgPerRobloxMass(u34)
                    dispatch = 182
                end
            elseif dispatch < 212 then
                if dispatch < 197 then
                    if dispatch < 189 then
                        if dispatch < 185 then
                            if dispatch < 183 then
                                v78 = v78:format(v80, v81, v82, v83, v85, v86, v88 * v91 / (u34 * u34) / 1000)
                                dispatch = if v78 then 184 else 183
                            elseif dispatch < 184 then
                                v78 = ""
                                dispatch = 184
                            else
                                dispatch = if not a3.coeffs then 188 else 185
                            end
                        elseif dispatch < 187 then
                            dispatch = if dispatch < 186 then
                                if not a3.coeffs.qFeel then 188 else 186
                            else
                                if not (a3.coeffs.qFeel < 0.99) then 188 else 187
                        elseif dispatch < 188 then
                            v79 = ("QFEEL%.2f@%.0f "):format(a3.coeffs.qFeel, a3.coeffs.qRef or 0)
                            dispatch = if v79 then 189 else 188
                        else
                            v79 = ""
                            dispatch = 189
                        end
                    elseif dispatch < 193 then
                        dispatch = if dispatch < 191 then
                            if dispatch < 190 then
                                if not a3.coeffs then 195 else 190
                            else
                                if not a3.coeffs.trim then 195 else 191
                        else
                            if dispatch < 192 then
                                if 0.005 < (math.abs(a3.coeffs.trim.p)) then 194 else 192
                            else
                                if 0.005 < (math.abs(a3.coeffs.trim.r)) then 194 else 193
                    elseif dispatch < 195 then
                        if dispatch < 194 then
                            dispatch = if not (0.005 < (math.abs(a3.coeffs.trim.y))) then
                                195
                            else
                                194
                        else
                            v80 = ("TRIM p%+.2f/r%+.2f/y%+.2f "):format(a3.coeffs.trim.p, a3.coeffs.trim.r, a3.coeffs.trim.y)
                            dispatch = if v80 then 196 else 195
                        end
                    elseif dispatch < 196 then
                        v80 = ""
                        dispatch = 196
                    else
                        dispatch = if not a3.coeffs then 199 else 197
                    end
                elseif dispatch < 204 then
                    if dispatch < 200 then
                        if dispatch < 198 then
                            dispatch = if not (0.01 < (a3.coeffs.trimCap or 0)) then 199 else 198
                        elseif dispatch < 199 then
                            v81 = ("TRIMCAP%.2f "):format(a3.coeffs.trimCap)
                            dispatch = if v81 then 200 else 199
                        else
                            v81 = ""
                            dispatch = 200
                        end
                    elseif not (dispatch < 202) then
                        dispatch = if dispatch < 203 then
                            if not v23 then 206 else 203
                        else
                            if v23[1].on then 207 else 204
                    elseif dispatch < 201 then
                        v23 = a3.coeffs
                        dispatch = if not v23 then 202 else 201
                    else
                        v23 = a3.coeffs.dampK
                        dispatch = 202
                    end
                elseif dispatch < 208 then
                    if dispatch < 206 then
                        dispatch = if dispatch < 205 then
                            if v23[2].on then 207 else 205
                        else
                            if v23[3].on then 207 else 206
                    elseif dispatch < 207 then
                        v82 = ""
                        dispatch = 217
                    else
                        v85 = v23[1].k
                        dispatch = if not v23[1].on then 209 else 208
                    end
                elseif dispatch < 210 then
                    v86 = if dispatch < 209 then "*" else ""
                    dispatch = 210
                elseif dispatch < 211 then
                    v87 = v23[2].k
                    dispatch = if not v23[2].on then 212 else 211
                else
                    v88 = "*"
                    dispatch = 213
                end
            elseif dispatch < 227 then
                if dispatch < 219 then
                    if dispatch < 215 then
                        if dispatch < 213 then
                            v88 = ""
                            dispatch = 213
                        elseif dispatch < 214 then
                            v89 = v23[3].k
                            dispatch = if not v23[3].on then 215 else 214
                        else
                            v90 = "*"
                            dispatch = 216
                        end
                    elseif not (dispatch < 217) then
                        dispatch = if dispatch < 218 then
                            if not aim then 220 else 218
                        else
                            if not aim.rollSat then 220 else 219
                    elseif dispatch < 216 then
                        v90 = ""
                        dispatch = 216
                    else
                        v82 = ("DAMPK p%.1f%s/y%.1f%s/r%.1f%s "):format(v85, v86, v87, v88, v89, v90)
                        dispatch = 217
                    end
                elseif dispatch < 223 then
                    if not (dispatch < 221) then
                        dispatch = if dispatch < 222 then
                            if not aim then 224 else 222
                        else
                            if not aim.qAuthClip then 224 else 223
                    else
                        v83 = if dispatch < 220 then "RSAT " else ""
                        dispatch = 221
                    end
                elseif not (dispatch < 225) then
                    dispatch = if dispatch < 226 then
                        if not aim then 228 else 226
                    else
                        if not aim.rAuthClip then 228 else 227
                else
                    v85 = if dispatch < 224 then "QSAT " else ""
                    dispatch = 225
                end
            elseif dispatch < 235 then
                if dispatch < 231 then
                    if dispatch < 229 then
                        v86 = if dispatch < 228 then "PSAT " else ""
                        dispatch = 229
                    elseif dispatch < 230 then
                        dispatch = if not flags.stalled then 231 else 230
                    else
                        v88 = "STALL "
                        dispatch = 232
                    end
                elseif dispatch < 233 then
                    if dispatch < 232 then
                        v88 = ""
                        dispatch = 232
                    else
                        v90 = a3.tailFlow
                        dispatch = if v90 then 234 else 233
                    end
                elseif dispatch < 234 then
                    v89 = ""
                    dispatch = 245
                else
                    dispatch = if not v90.tail then 238 else 235
                end
            elseif dispatch < 239 then
                if dispatch < 237 then
                    dispatch = if dispatch < 236 then
                        if not v90.tail.on then 238 else 236
                    else
                        if not (0.5 <= (v90.tail.sep or 0)) then 238 else 237
                else
                    v91 = if dispatch < 238 then "TSTALL " else ""
                    dispatch = 239
                end
            elseif dispatch < 241 then
                dispatch = if dispatch < 240 then
                    if not v90.fin then 243 else 240
                else
                    if not v90.fin.on then 243 else 241
            elseif dispatch < 242 then
                dispatch = if not (0.5 <= (v90.fin.sep or 0)) then 243 else 242
            else
                v92 = "FSTALL "
                dispatch = 244
            end
        elseif dispatch < 364 then
            if dispatch < 303 then
                if dispatch < 273 then
                    if dispatch < 258 then
                        if dispatch < 250 then
                            if dispatch < 246 then
                                if dispatch < 244 then
                                    v92 = ""
                                    dispatch = 244
                                elseif dispatch < 245 then
                                    v89 = v91 .. v92
                                    dispatch = 245
                                else
                                    v87 = v88 .. v89
                                    dispatch = if not (0 < (envelope.flutter or 0)) then 247 else 246
                                end
                            elseif not (dispatch < 248) then
                                dispatch = if dispatch < 249 then
                                    if not a3.coeffs then 251 else 249
                                else
                                    if not a3.coeffs.clamped then 251 else 250
                            elseif dispatch < 247 then
                                v88 = ("FLUTTER%.0f%% "):format(envelope.flutter * 100)
                                dispatch = if v88 then 248 else 247
                            else
                                v88 = ""
                                dispatch = 248
                            end
                        elseif dispatch < 254 then
                            if dispatch < 252 then
                                v90 = if dispatch < 251 then "CLAMPED " else ""
                                dispatch = 252
                            else
                                dispatch = if dispatch < 253 then
                                    if not a3.coeffs then 255 else 253
                                else
                                    if not (0.01 < (a3.coeffs.spin or 0)) then 255 else 254
                            end
                        elseif not (dispatch < 256) then
                            dispatch = if dispatch < 257 then
                                if not flags.stalled then 260 else 257
                            else
                                if not v5 then 260 else 258
                        elseif dispatch < 255 then
                            v91 = ("DEEP%.0f%% "):format((a3.coeffs.spin or 0) * 100)
                            dispatch = if v91 then 256 else 255
                        else
                            v91 = ""
                            dispatch = 256
                        end
                    elseif dispatch < 265 then
                        if dispatch < 261 then
                            if dispatch < 259 then
                                dispatch = if not (30 < (math.abs((math.deg(v5.Y))))) then
                                    260
                                else
                                    259
                            else
                                v92 = if dispatch < 260 then "SPIN " else ""
                                dispatch = 261
                            end
                        elseif dispatch < 263 then
                            if dispatch < 262 then
                                v89 = v90 .. v91 .. v92
                                dispatch = if not aim then 265 else 262
                            else
                                dispatch = if not aim.bind then 265 else 263
                            end
                        elseif dispatch < 264 then
                            dispatch = if aim.bind == "none" then 265 else 264
                        else
                            v90 = ("<%s %.0f%%>"):format(aim.bind, (aim.bindRatio or 1) * 100)
                            dispatch = if v90 then 266 else 265
                        end
                    elseif dispatch < 269 then
                        if dispatch < 267 then
                            if not (dispatch < 266) then
                                v37(v38:format(v40, v41, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v54, v55, v56, v57, v58, v59, v60, v61, v62, v63, v64, v65, v66, v67, v68, v69, v70, v71, v72, v73, v74, v75, v76, v77, v78, v79, v80, v81, v82, v83, v85, v86, v87, v88, v89, v90))
                                return
                            end

                            v90 = ""
                            dispatch = 266
                        elseif dispatch < 268 then
                            u9065 = {}

                            function v15(a1) -- Line: 2738; upvalues: u9065 (val)
                                table.insert(u9065, a1)
                            end

                            function v16(a1) -- Line: 2739; upvalues: u138 (val)
                                return u138 > 0 and a1 / u138 or 0
                            end

                            table.insert(u9065, "")
                            table.insert(u9065, (("================ FLIGHT DEBUG  t+%.1fs  frame %d ================"):format(time(), a1._frames)))

                            v17 = a1:_aeroNumbers(a3)
                            dispatch = if not config then 269 else 268
                        else
                            KG_PER_MASS_UNIT = config.KG_PER_MASS_UNIT
                            dispatch = if KG_PER_MASS_UNIT then 270 else 269
                        end
                    elseif dispatch < 271 then
                        if dispatch < 270 then
                            KG_PER_MASS_UNIT = RigConversion.KgPerRobloxMass(u34)
                            dispatch = 270
                        else
                            function v19(a1) -- Line: 2746; upvalues: config (val), RigConversion (upval), u34 (upval)
                                local KG_PER_MASS_UNIT = config and config.KG_PER_MASS_UNIT
                                    or RigConversion.KgPerRobloxMass(u34)
                                return a1 * KG_PER_MASS_UNIT / u34 / 1000
                            end

                            function v21(a1)
                                -- Line: 2747
                                -- upvalues: fmtV (upval), KG_PER_MASS_UNIT (val), u8606 (val)
                                return fmtV(a1 * (KG_PER_MASS_UNIT / u8606 / 1000), 2)
                            end

                            function v22(a1)
                                -- Line: 2748
                                -- upvalues: fmtV (upval), KG_PER_MASS_UNIT (val), u8606 (val)
                                return fmtV(a1 * (KG_PER_MASS_UNIT / (u8606 * u8606) / 1000), 2)
                            end

                            v23 = "MASS      %.0f kg  weight %.2f kN  g %.2f m/s^2  air sigma %.3f (rho %.3f kg/m^3)  scale %.3f studs/m"
                            v25 = AssemblyMass_2 * KG_PER_MASS_UNIT
                            dispatch = if not config then 272 else 271
                        end
                    elseif dispatch < 272 then
                        v29 = config.KG_PER_MASS_UNIT
                        dispatch = if v29 then 273 else 272
                    else
                        v29 = RigConversion.KgPerRobloxMass(u34)
                        dispatch = 273
                    end
                elseif dispatch < 288 then
                    if dispatch < 280 then
                        if dispatch < 276 then
                            if dispatch < 274 then
                                v23 = v23:format(v25, u138 * v29 / u34 / 1000, Gravity / u8606, a3.airDensity or 0, v17.rho, u8606)
                                table.insert(u9065, v23)
                                table.insert(u9065, "-- ATTITUDE (world) ------------------------------------------------")
                                table.insert(u9065, (("  pitch %+7.2f deg   roll %+7.2f deg   heading %6.1f deg"):format(v53, v14, v13)))
                                table.insert(u9065, (("  look  (%s)"):format((fmtV(LookVector, 3)))))
                                table.insert(u9065, (("  up    (%s)"):format((fmtV(UpVector, 3)))))

                                v26 = aircraft.Position / u8606
                                v14 = ("%%+.%df"):format(0)

                                table.insert(u9065, (("  pos   (%s) m   altAGL %.1f m"):format((v14 .. ", " .. v14 .. ", " .. v14):format(v26.X, v26.Y, v26.Z), (a3.heightAGL or 0) / u8606)))
                                table.insert(u9065, "-- AIRFLOW ---------------------------------------------------------")
                                table.insert(u9065, (("  TAS %.1f m/s (%.0f kt)   IAS %.1f m/s (%.0f kt)   ground %.1f m/s   Mach %.3f   q %.2f kPa"):format(v8, v8 * 1.943844, v17.ias, v17.ias * 1.943844, AssemblyLinearVelocity.Magnitude / u8606, v17.mach, v17.q / 1000)))
                                table.insert(u9065, (("  AoA(alpha) %+6.2f deg   sideslip(beta) %+6.2f deg"):format(math.deg(alpha), (math.deg(beta)))))

                                v26 = v4 / u8606
                                v13 = ("%%+.%df"):format(1)

                                table.insert(u9065, (("  vel body   (%s) m/s  [+X right, +Y up, -Z fwd, ground-relative]  fwd %.1f"):format((v13 .. ", " .. v13 .. ", " .. v13):format(v26.X, v26.Y, v26.Z), v3 / u8606)))

                                v12 = a3.wind
                                dispatch = if not v12 then 278 else 274
                            elseif dispatch < 275 then
                                v11 = v12.mean or Vector3.new(0, 0, 0)
                                v10 = v12.gust or Vector3.new(0, 0, 0)
                                v26 = v11 / u8606
                                v9 = ("%%+.%df"):format(1)
                                v25 = (v9 .. ", " .. v9 .. ", " .. v9):format(v26.X, v26.Y, v26.Z)
                                v26 = v11.Magnitude / u8606
                                v27 = v11.Magnitude / u8606 * 1.943844
                                v28 = v17.windFrom
                                v30 = v10 / u8606
                                v8 = ("%%+.%df"):format(1)

                                table.insert(u9065, (("  wind mean  (%s) m/s  %.1f m/s (%.0f kt) from %03.0f   gust (%s) m/s  %.1f m/s (%.0f kt)"):format(v25, v26, v27, v28, (v8 .. ", " .. v8 .. ", " .. v8):format(v30.X, v30.Y, v30.Z), v10.Magnitude / u8606, v10.Magnitude / u8606 * 1.943844)))
                                table.insert(u9065, (("  turbulence sigma %.2f m/s RMS   rolling gust %+.2f deg alpha split"):format(v12.sigma or 0, v12.split or 0)))

                                v11 = v12.region
                                dispatch = if not v11 then 278 else 275
                            else
                                dispatch = if 0.01 < v11.Magnitude then 277 else 276
                            end
                        elseif dispatch < 278 then
                            if dispatch < 277 then
                                dispatch = if not (0 < (v12.shear or 0)) then 278 else 277
                            else
                                v26 = v11 / u8606
                                v10 = ("%%+.%df"):format(1)

                                table.insert(u9065, (("  region wind (%s) m/s  %.1f m/s (%.0f kt)   shear proximity %.2f"):format((v10 .. ", " .. v10 .. ", " .. v10):format(v26.X, v26.Y, v26.Z), v11.Magnitude / u8606, v11.Magnitude / u8606 * 1.943844, v12.shear or 0)))

                                dispatch = 278
                            end
                        elseif dispatch < 279 then
                            table.insert(u9065, "-- RATES (body) ----------------------------------------------------")
                            table.insert(u9065, (("  p(roll) %+7.1f   q(pitch) %+7.1f   r(yaw) %+7.1f  deg/s"):format(math.deg(v5.Z), math.deg(v5.X), (math.deg(v5.Y)))))
                            table.insert(u9065, (("  angAccel pitch %+7.2f  yaw %+7.2f  roll %+7.2f  rad/s^2"):format(v7.X, v7.Y, v7.Z)))

                            v26 = v6 / u8606
                            v12 = ("%%+.%df"):format(1)

                            table.insert(u9065, (("  linAccel   (%s) m/s^2  = %.2f g"):format((v12 .. ", " .. v12 .. ", " .. v12):format(v26.X, v26.Y, v26.Z), v6.Magnitude / Gravity)))

                            v6 = a3.inputs
                            dispatch = if v6 then 280 else 279
                        else
                            v6 = {}
                            dispatch = 280
                        end
                    elseif dispatch < 284 then
                        if dispatch < 282 then
                            if dispatch < 281 then
                                table.insert(u9065, "-- INPUTS ----------------------------------------------------------")
                                table.insert(u9065, (("  pitch %+5.2f   roll %+5.2f   yaw %+5.2f   throttle %5.1f%%"):format(v6.pitch or 0, v6.roll or 0, v6.yaw or 0, (v6.throttle or 0) * 100)))

                                v6 = a3.wingForce or Vector3.new(0, 0, 0)
                                v4 = a3.finForce or Vector3.new(0, 0, 0)
                                v3 = a3.fuseDrag or Vector3.new(0, 0, 0)
                                v2 = a3.thrust or 0

                                table.insert(u9065, "-- FORCES (body frame, kN; x weight in brackets) -------------------")

                                v23 = "  wing lift+drag   (%s)  [%.2f w]"
                                v26 = v6 * (KG_PER_MASS_UNIT / u8606 / 1000)
                                v1 = ("%%+.%df"):format(2)
                                v25 = (v1 .. ", " .. v1 .. ", " .. v1):format(v26.X, v26.Y, v26.Z)
                                v27 = v6.Magnitude
                                dispatch = if not (u138 > 0) then 282 else 281
                            else
                                v26 = v27 / u138
                                dispatch = if v26 then 283 else 282
                            end
                        elseif dispatch < 283 then
                            v26 = 0
                            dispatch = 283
                        else
                            v23 = v23:format(v25, v26)
                            table.insert(u9065, v23)

                            v23 = "  fin  side force  (%s)  [%.2f w]"
                            v26 = v4 * (KG_PER_MASS_UNIT / u8606 / 1000)
                            v6 = ("%%+.%df"):format(2)
                            v25 = (v6 .. ", " .. v6 .. ", " .. v6):format(v26.X, v26.Y, v26.Z)
                            v27 = v4.Magnitude
                            dispatch = if not (u138 > 0) then 285 else 284
                        end
                    elseif dispatch < 286 then
                        if dispatch < 285 then
                            v26 = v27 / u138
                            dispatch = if v26 then 286 else 285
                        else
                            v26 = 0
                            dispatch = 286
                        end
                    elseif dispatch < 287 then
                        v23 = v23:format(v25, v26)
                        table.insert(u9065, v23)

                        v4 = a3.tailForce or Vector3.new(0, 0, 0)
                        v23 = "  tailplane        (%s)  [%.2f w]"
                        v26 = v4 * (KG_PER_MASS_UNIT / u8606 / 1000)
                        v84 = ("%%+.%df"):format(2)
                        v25 = (v84 .. ", " .. v84 .. ", " .. v84):format(v26.X, v26.Y, v26.Z)
                        v27 = v4.Magnitude
                        dispatch = if not (u138 > 0) then 288 else 287
                    else
                        v26 = v27 / u138
                        dispatch = if v26 then 289 else 288
                    end
                elseif dispatch < 295 then
                    if dispatch < 291 then
                        if dispatch < 289 then
                            v26 = 0
                            dispatch = 289
                        elseif dispatch < 290 then
                            v23 = v23:format(v25, v26)
                            table.insert(u9065, v23)

                            v4 = a3.forceSplit
                            dispatch = if not v4 then 304 else 290
                        else
                            dispatch = if typeof(v4.parasite) ~= "Vector3" then 304 else 291
                        end
                    elseif dispatch < 293 then
                        if dispatch < 292 then
                            v23 = "  parasite         (%s)  [%.2f w]  profile %.2f  spoiler %.2f  gear %.2f kN"
                            v27 = v4.parasite * (KG_PER_MASS_UNIT / u8606 / 1000)
                            v53 = ("%%+.%df"):format(2)
                            v25 = (v53 .. ", " .. v53 .. ", " .. v53):format(v27.X, v27.Y, v27.Z)
                            v27 = v4.parasite.Magnitude
                            dispatch = if not (u138 > 0) then 293 else 292
                        else
                            v26 = v27 / u138
                            dispatch = if v26 then 294 else 293
                        end
                    elseif dispatch < 294 then
                        v26 = 0
                        dispatch = 294
                    else
                        v28 = (v4.profile or Vector3.new(0, 0, 0)).Magnitude
                        dispatch = if not config then 296 else 295
                    end
                elseif dispatch < 299 then
                    if dispatch < 297 then
                        if dispatch < 296 then
                            v32 = config.KG_PER_MASS_UNIT
                            dispatch = if v32 then 297 else 296
                        else
                            v32 = RigConversion.KgPerRobloxMass(u34)
                            dispatch = 297
                        end
                    elseif dispatch < 298 then
                        v27 = v28 * v32 / u34 / 1000
                        v29 = (v4.spoilerDrag or Vector3.new(0, 0, 0)).Magnitude
                        dispatch = if not config then 299 else 298
                    else
                        v33 = config.KG_PER_MASS_UNIT
                        dispatch = if v33 then 300 else 299
                    end
                elseif dispatch < 301 then
                    if dispatch < 300 then
                        v33 = RigConversion.KgPerRobloxMass(u34)
                        dispatch = 300
                    else
                        v28 = v29 * v33 / u34 / 1000
                        v30 = (v4.gearDrag or Vector3.new(0, 0, 0)).Magnitude
                        dispatch = if not config then 302 else 301
                    end
                elseif dispatch < 302 then
                    v34 = config.KG_PER_MASS_UNIT
                    dispatch = if v34 then 303 else 302
                else
                    v34 = RigConversion.KgPerRobloxMass(u34)
                    dispatch = 303
                end
            elseif dispatch < 333 then
                if dispatch < 318 then
                    if dispatch < 310 then
                        if dispatch < 306 then
                            if dispatch < 304 then
                                v23 = v23:format(v25, v26, v27, v28, v30 * v34 / u34 / 1000)
                                table.insert(u9065, v23)

                                dispatch = 304
                            elseif dispatch < 305 then
                                table.insert(u9065, (("  WHOLE AIRFRAME   L %.2f kN  D %.2f kN  L/D %.1f   (thrust excluded, on the relative wind)"):format(v17.liftKN, v17.dragKN, v17.ld)))

                                v23 = a3.tailFlow
                                v24 = a1._tailDeflSep
                                dispatch = if v24 then 306 else 305
                            else
                                v24 = {}
                                dispatch = 306
                            end
                        elseif dispatch < 308 then
                            dispatch = if dispatch < 307 then
                                if not v23 then 315 else 307
                            else
                                if not v23.tail then 315 else 308
                        elseif dispatch < 309 then
                            dispatch = if not v23.tail.on then 315 else 309
                        else
                            v27 = math.deg(v23.tail.alpha or 0)
                            v28 = (v23.tail.sep or 0) * 100
                            v30 = v23.tail.sep or 0
                            dispatch = if not (v30 >= 0.5) then 311 else 310
                        end
                    elseif dispatch < 314 then
                        if dispatch < 312 then
                            if dispatch < 311 then
                                v29 = "STALLED"
                                dispatch = 314
                            else
                                dispatch = if not (v30 > 0.01) then 313 else 312
                            end
                        else
                            v29 = if dispatch < 313 then "SEPARATING" else "attached"
                            dispatch = 314
                        end
                    elseif not (dispatch < 316) then
                        dispatch = if dispatch < 317 then
                            if not v23.fin then 324 else 317
                        else
                            if not v23.fin.on then 324 else 318
                    elseif dispatch < 315 then
                        table.insert(u9065, (("  tailplane  alpha %+6.1f deg  separated %3.0f%%  %-10s (elevator %3.0f%%)"):format(v27, v28, v29, (v24.tail or 0) * 100)))

                        dispatch = 315
                    else
                        dispatch = if not v23 then 324 else 316
                    end
                elseif dispatch < 325 then
                    if dispatch < 321 then
                        if dispatch < 319 then
                            v27 = math.deg(v23.fin.alpha or 0)
                            v28 = (v23.fin.sep or 0) * 100
                            v30 = v23.fin.sep or 0
                            dispatch = if not (v30 >= 0.5) then 320 else 319
                        elseif dispatch < 320 then
                            v29 = "STALLED"
                            dispatch = 323
                        else
                            dispatch = if not (v30 > 0.01) then 322 else 321
                        end
                    elseif dispatch < 323 then
                        v29 = if dispatch < 322 then "SEPARATING" else "attached"
                        dispatch = 323
                    elseif dispatch < 324 then
                        table.insert(u9065, (("  fin        beta  %+6.1f deg  separated %3.0f%%  %-10s (rudder   %3.0f%%)"):format(v27, v28, v29, (v24.fin or 0) * 100)))

                        dispatch = 324
                    else
                        v25 = "  fuselage drag    (%s)  [%.2f w]"
                        v28 = v3 * (KG_PER_MASS_UNIT / u8606 / 1000)
                        v24 = ("%%+.%df"):format(2)
                        v27 = (v24 .. ", " .. v24 .. ", " .. v24):format(v28.X, v28.Y, v28.Z)
                        v29 = v3.Magnitude
                        dispatch = if not (u138 > 0) then 326 else 325
                    end
                elseif dispatch < 329 then
                    if dispatch < 327 then
                        if dispatch < 326 then
                            v28 = v29 / u138
                            dispatch = if v28 then 327 else 326
                        else
                            v28 = 0
                            dispatch = 327
                        end
                    elseif dispatch < 328 then
                        v25 = v25:format(v27, v28)
                        table.insert(u9065, v25)

                        v25 = "  thrust           %.2f kN along the thrust axis  [%.2f w]  T/W"
                        dispatch = if not config then 329 else 328
                    else
                        v30 = config.KG_PER_MASS_UNIT
                        dispatch = if v30 then 330 else 329
                    end
                elseif dispatch < 331 then
                    if dispatch < 330 then
                        v30 = RigConversion.KgPerRobloxMass(u34)
                        dispatch = 330
                    else
                        v27 = v2 * v30 / u34 / 1000
                        dispatch = if not (u138 > 0) then 332 else 331
                    end
                elseif dispatch < 332 then
                    v28 = v2 / u138
                    dispatch = if v28 then 333 else 332
                else
                    v28 = 0
                    dispatch = 333
                end
            elseif dispatch < 348 then
                if dispatch < 340 then
                    if dispatch < 336 then
                        if dispatch < 334 then
                            v25 = v25:format(v27, v28)
                            table.insert(u9065, v25)

                            v23 = a3.powerplant
                            dispatch = if not v23 then 352 else 334
                        elseif dispatch < 335 then
                            dispatch = if not v23.n1 then 352 else 335
                        else
                            table.insert(u9065, (("  jet   %-5s N1 %3.0f%%  N2 %3.0f%%  EGT %4.0f C  ff %.2f"):format(v23.state or "?", (v23.n1 or 0) * 100, (v23.n2 or 0) * 100, v23.egt or 0, v23.wf or 0)))

                            v25 = "        gross %+7.2f   ram %+7.2f   net %+7.2f  kN (lead engine)"
                            v28 = v23.gross or 0
                            dispatch = if not config then 337 else 336
                        end
                    elseif dispatch < 338 then
                        if dispatch < 337 then
                            v32 = config.KG_PER_MASS_UNIT
                            dispatch = if v32 then 338 else 337
                        else
                            v32 = RigConversion.KgPerRobloxMass(u34)
                            dispatch = 338
                        end
                    elseif dispatch < 339 then
                        v27 = v28 * v32 / u34 / 1000
                        v30 = v23.ram or 0
                        dispatch = if not config then 340 else 339
                    else
                        v34 = config.KG_PER_MASS_UNIT
                        dispatch = if v34 then 341 else 340
                    end
                elseif dispatch < 344 then
                    if dispatch < 342 then
                        if dispatch < 341 then
                            v34 = RigConversion.KgPerRobloxMass(u34)
                            dispatch = 341
                        else
                            v28 = -(v30 * v34 / u34 / 1000)
                            v30 = v23.thrust or 0
                            dispatch = if not config then 343 else 342
                        end
                    elseif dispatch < 343 then
                        v34 = config.KG_PER_MASS_UNIT
                        dispatch = if v34 then 344 else 343
                    else
                        v34 = RigConversion.KgPerRobloxMass(u34)
                        dispatch = 344
                    end
                elseif dispatch < 346 then
                    if dispatch < 345 then
                        v25 = v25:format(v27, v28, v30 * v34 / u34 / 1000)
                        table.insert(u9065, v25)

                        dispatch = if not v17.lapseDry then 354 else 345
                    else
                        v25 = "        lapse dry %.3f  wet %.3f  (wet/dry x%.2f -> AB x%.2f)  theta0 %.3f delta0 %.3f%s"
                        v27 = v17.lapseDry
                        v28 = v17.lapseWet
                        v29 = v17.wetDry
                        v30 = v17.abMult
                        v32 = (a3.aero.theta or 1) * (1 + 0.2 * v17.mach * v17.mach)
                        v33 = (a3.aero.delta or 1)
                            * (1 + 0.2 * v17.mach * v17.mach) ^ 3.5
                        dispatch = if not a3.flags then 348 else 346
                    end
                elseif dispatch < 347 then
                    dispatch = if not a3.flags.ab then 348 else 347
                else
                    v34 = "  AB LIT"
                    dispatch = 351
                end
            elseif dispatch < 356 then
                if dispatch < 352 then
                    if dispatch < 350 then
                        if dispatch < 349 then
                            dispatch = if not a3.aero.abLighting then 350 else 349
                        else
                            v34 = "  AB lighting"
                            dispatch = 351
                        end
                    elseif dispatch < 351 then
                        v34 = ""
                        dispatch = 351
                    else
                        v25 = v25:format(v27, v28, v29, v30, v32, v33, v34)
                        table.insert(u9065, v25)

                        dispatch = 354
                    end
                elseif dispatch < 354 then
                    if dispatch < 353 then
                        dispatch = if not v23 then 354 else 353
                    else
                        table.insert(u9065, (("  prop  %-5s %5.0f rpm  beta %.2f  MP %4.1f\"   J %.2f  eta %.2f"):format(v23.state or "?", v23.rpm or 0, v23.beta or 0, v23.map or 0, v23.J or 0, v23.eta or 0)))
                        table.insert(u9065, (("        power %+.3f   absorb %+.3f   net %+.3f  (fractions of rated)"):format(v23.power or 0, v23.absorbed or 0, (v23.power or 0) - (v23.absorbed or 0))))

                        dispatch = 354
                    end
                elseif dispatch < 355 then
                    dispatch = if not a3.aeroTotal then 368 else 355
                else
                    v25 = "  AeroForce TOTAL  |%.2f| kN  [%.2f w]   vertical %+.2f kN  [%.2f w]  (incl. thrust)"
                    v28 = a3.aeroTotal.Magnitude
                    dispatch = if not config then 357 else 356
                end
            elseif dispatch < 360 then
                if dispatch < 358 then
                    if dispatch < 357 then
                        v32 = config.KG_PER_MASS_UNIT
                        dispatch = if v32 then 358 else 357
                    else
                        v32 = RigConversion.KgPerRobloxMass(u34)
                        dispatch = 358
                    end
                elseif dispatch < 359 then
                    v27 = v28 * v32 / u34 / 1000
                    v29 = a3.aeroTotal.Magnitude
                    dispatch = if not (u138 > 0) then 360 else 359
                else
                    v28 = v29 / u138
                    dispatch = if v28 then 361 else 360
                end
            elseif dispatch < 362 then
                if dispatch < 361 then
                    v28 = 0
                    dispatch = 361
                else
                    v30 = a3.aeroTotal.Y
                    dispatch = if not config then 363 else 362
                end
            elseif dispatch < 363 then
                v34 = config.KG_PER_MASS_UNIT
                dispatch = if v34 then 364 else 363
            else
                v34 = RigConversion.KgPerRobloxMass(u34)
                dispatch = 364
            end
        elseif dispatch < 427 then
            if dispatch < 394 then
                if dispatch < 379 then
                    if dispatch < 371 then
                        if dispatch < 367 then
                            if dispatch < 365 then
                                v29 = v30 * v34 / u34 / 1000
                                v32 = a3.aeroTotal.Y
                                dispatch = if not (u138 > 0) then 366 else 365
                            elseif dispatch < 366 then
                                v30 = v32 / u138
                                dispatch = if v30 then 367 else 366
                            else
                                v30 = 0
                                dispatch = 367
                            end
                        elseif dispatch < 369 then
                            if dispatch < 368 then
                                v25 = v25:format(v27, v28, v29, v30)
                                table.insert(u9065, v25)

                                dispatch = 368
                            else
                                v23 = a3.stations
                                dispatch = if v23 then 370 else 369
                            end
                        elseif dispatch < 370 then
                            v23 = {}
                            dispatch = 370
                        else
                            v21 = a3.moments
                            dispatch = if v21 then 372 else 371
                        end
                    elseif dispatch < 375 then
                        if dispatch < 373 then
                            if dispatch < 372 then
                                v21 = {}
                                dispatch = 372
                            else
                                v25 = v21.geo or Vector3.new(0, 0, 0)
                                v26 = v21.deriv or Vector3.new(0, 0, 0)
                                v27 = v21.total or Vector3.new(0, 0, 0)

                                table.insert(u9065, "-- STATIONS (body, from HullNode, m) -------------------------------")

                                v32 = (v23.com or Vector3.new(0, 0, 0)) / u8606
                                v21 = ("%%+.%df"):format(2)
                                v30 = (v21 .. ", " .. v21 .. ", " .. v21):format(v32.X, v32.Y, v32.Z)
                                v33 = (v23.np or Vector3.new(0, 0, 0)) / u8606
                                v16 = ("%%+.%df"):format(2)

                                table.insert(u9065, (("  CoM %s | NP %s | CoP %s"):format(v30, (v16 .. ", " .. v16 .. ", " .. v16):format(v33.X, v33.Y, v33.Z), (fmtV((v23.col or Vector3.new(0, 0, 0)) / u8606, 2)))))

                                v32 = (v23.fin or Vector3.new(0, 0, 0)) / u8606
                                v4 = ("%%+.%df"):format(2)
                                v30 = (v4 .. ", " .. v4 .. ", " .. v4):format(v32.X, v32.Y, v32.Z)
                                v33 = (v23.tail or Vector3.new(0, 0, 0)) / u8606
                                v3 = ("%%+.%df"):format(2)
                                v32 = (v3 .. ", " .. v3 .. ", " .. v3):format(v33.X, v33.Y, v33.Z)
                                v34 = (v23.thrust or Vector3.new(0, 0, 0)) / u8606
                                v2 = ("%%+.%df"):format(2)

                                table.insert(u9065, (("  fin %s | tail %s | thrust %s   CoP aft of AC %+.3f m"):format(v30, v32, (v2 .. ", " .. v2 .. ", " .. v2):format(v34.X, v34.Y, v34.Z), (v23.cpShift or 0) / u8606)))

                                v42 = a3.envelope
                                dispatch = if not v42 then 383 else 373
                            end
                        elseif dispatch < 374 then
                            v28 = "  ENVELOPE  IAS %5.1f / Vne %5.1f m/s = %.2f%s   |   Mach %.3f%s"
                            v30 = v42.iasMS or 0
                            v32 = v42.vneMS or 0
                            v33 = v42.vneRatio or 0
                            dispatch = if not (0 < (v42.flutter or 0)) then 375 else 374
                        else
                            v34 = ("  FLUTTER %.0f%% -- wing failing"):format(v42.flutter * 100)
                            dispatch = if v34 then 376 else 375
                        end
                    elseif dispatch < 377 then
                        if dispatch < 376 then
                            v34 = ""
                            dispatch = 376
                        else
                            v35 = v42.mach or 0
                            v37 = v42.mach or 0
                            dispatch = if not a3.aero then 378 else 377
                        end
                    elseif dispatch < 378 then
                        v38 = a3.aero.machCrit
                        dispatch = if v38 then 379 else 378
                    else
                        v38 = 0.72
                        dispatch = 379
                    end
                elseif dispatch < 386 then
                    if dispatch < 382 then
                        if dispatch < 380 then
                            dispatch = if not (v38 < v37) then 381 else 380
                        else
                            v36 = if dispatch < 381 then "  TRANSONIC -- CL, controls and CoP all moving" else ""
                            dispatch = 382
                        end
                    elseif dispatch < 384 then
                        if dispatch < 383 then
                            v28 = v28:format(v30, v32, v33, v34, v35, v36)
                            table.insert(u9065, v28)

                            dispatch = 383
                        else
                            dispatch = if not v23.staticMargin then 394 else 384
                        end
                    elseif dispatch < 385 then
                        v42 = v23.staticMargin
                        v28 = config.WING_CHORD
                        v29 = "  static margin %+.3f m%s (design %+.3f m, %+.0f%%)   %s"
                        v32 = v42 / u8606
                        dispatch = if type(v28) ~= "number" then 387 else 385
                    else
                        dispatch = if not (v28 > 0) then 387 else 386
                    end
                elseif dispatch < 390 then
                    if dispatch < 388 then
                        if dispatch < 387 then
                            v33 = (" = %+.1f%% MAC"):format(100 * v42 / v28)
                            dispatch = if v33 then 388 else 387
                        else
                            v33 = ""
                            dispatch = 388
                        end
                    elseif dispatch < 389 then
                        v34 = (v23.designMargin or v42) / u8606
                        v35 = (v42 - (v23.designMargin or v42))
                            / math.max(math.abs(v23.designMargin or 1), 0.001)
                            * 100
                        dispatch = if not (v42 < 0) then 390 else 389
                    else
                        v36 = "UNSTABLE -- CoM aft of the neutral point"
                        dispatch = 393
                    end
                elseif dispatch < 392 then
                    if dispatch < 391 then
                        dispatch = if not (v42 < (v23.designMargin or v42) * 0.5) then 392 else 391
                    else
                        v36 = "aft-loaded"
                        dispatch = 393
                    end
                elseif dispatch < 393 then
                    v36 = "stable"
                    dispatch = 393
                else
                    v29 = v29:format(v32, v33, v34, v35, v36)
                    table.insert(u9065, v29)

                    dispatch = 394
                end
            elseif dispatch < 411 then
                if dispatch < 401 then
                    if dispatch < 397 then
                        if dispatch < 395 then
                            v23 = a3.coeffs
                            dispatch = if v23 then 396 else 395
                        elseif dispatch < 396 then
                            v23 = {}
                            dispatch = 396
                        else
                            table.insert(u9065, "-- MOMENTS (kN*m; +X noseUp, +Y yawLeft, +Z rollLeft) --------------")
                            table.insert(u9065, (("  qbar(rig) %.0f   Cm %+.4f  Cn %+.4f  Cl %+.4f"):format(v23.qbar or 0, v23.Cm or 0, v23.Cn or 0, v23.Cl or 0)))
                            table.insert(u9065, (("  geometric   (%s)"):format((v22(v25)))))
                            table.insert(u9065, (("  derivative  (%s)"):format((v22(v26)))))

                            v28 = "  TOTAL       (%s)   |%.2f|"
                            v32 = v27 * (KG_PER_MASS_UNIT / (u8606 * u8606) / 1000)
                            v26 = ("%%+.%df"):format(2)
                            v30 = (v26 .. ", " .. v26 .. ", " .. v26):format(v32.X, v32.Y, v32.Z)
                            v33 = v27.Magnitude
                            dispatch = if not config then 398 else 397
                        end
                    elseif dispatch < 399 then
                        if dispatch < 398 then
                            v36 = config.KG_PER_MASS_UNIT
                            dispatch = if v36 then 399 else 398
                        else
                            v36 = RigConversion.KgPerRobloxMass(u34)
                            dispatch = 399
                        end
                    elseif dispatch < 400 then
                        v28 = v28:format(v30, v33 * v36 / (u34 * u34) / 1000)
                        table.insert(u9065, v28)

                        dispatch = if not v23.ctlMoment then 401 else 400
                    else
                        table.insert(u9065, (("  control     (%s)   (the surfaces' own share, blowdown/Mach/q included)"):format((v22(v23.ctlMoment)))))

                        dispatch = 401
                    end
                elseif dispatch < 407 then
                    if dispatch < 403 then
                        dispatch = if dispatch < 402 then
                            if not a3.panelMults then 422 else 402
                        else
                            if not (#a3.panelMults > 0) then 422 else 403
                    elseif dispatch < 406 then
                        v25 = {}
                        local dispatchExit = nil

                        for i4, j in ipairs(a3.panelMults) do
                            local dispatch2 = 404

                            while true do
                                v25[#v25 + 1] = (("x%+.1fm %.2f"):format(j.x / u8606, j.mult))
                                break
                            end

                            if dispatchExit then
                                break
                            end
                        end

                        dispatch = 406
                    else
                        v23 = a3.coeffs
                        dispatch = if v23 then 408 else 407
                    end
                elseif dispatch < 409 then
                    if dispatch < 408 then
                        v23 = {}
                        dispatch = 408
                    else
                        dispatch = if not v23.ctlMoment then 410 else 409
                    end
                elseif dispatch < 410 then
                    v22 = math.abs(v23.ctlMoment.Z)
                    dispatch = if v22 then 411 else 410
                else
                    v22 = 0
                    dispatch = 411
                end
            elseif dispatch < 419 then
                if dispatch < 415 then
                    if dispatch < 413 then
                        if dispatch < 412 then
                            v28 = "  WING panels  %s   rollM %+.2f   aileron %+.2f kN*m   %s"
                            v30 = table.concat(v25, "  ")
                            v33 = a3.rollM or 0
                            dispatch = if not config then 413 else 412
                        else
                            v36 = config.KG_PER_MASS_UNIT
                            dispatch = if v36 then 414 else 413
                        end
                    elseif dispatch < 414 then
                        v36 = RigConversion.KgPerRobloxMass(u34)
                        dispatch = 414
                    else
                        v32 = v33 * v36 / (u34 * u34) / 1000
                        dispatch = if not config then 416 else 415
                    end
                elseif dispatch < 417 then
                    if dispatch < 416 then
                        v36 = config.KG_PER_MASS_UNIT
                        dispatch = if v36 then 417 else 416
                    else
                        v36 = RigConversion.KgPerRobloxMass(u34)
                        dispatch = 417
                    end
                elseif dispatch < 418 then
                    v33 = v22 * v36 / (u34 * u34) / 1000
                    dispatch = if not (1 < (math.abs(a3.rollM or 0))) then 420 else 418
                else
                    dispatch = if not (math.abs(a3.rollM or 0) < v22) then 420 else 419
                end
            elseif dispatch < 423 then
                if dispatch < 421 then
                    v34 = if dispatch < 420 then "<- AILERON OUT-MUSCLES THE ASYMMETRY" else ""
                    dispatch = 421
                elseif dispatch < 422 then
                    v28 = v28:format(v30, v32, v33, v34)
                    table.insert(u9065, v28)

                    dispatch = 422
                else
                    v28, v29, v30, v32 = a1:_axisInertia(a3)
                    v33 = Vector3.new(v27.X / v28, v27.Y / v29, v27.Z / v30)

                    function v27(a1, a2) -- Line: 2921
                        if (math.abs(a2)) < 0.05 then
                            return "  -  "
                        end

                        return ("%5.2f"):format(a1 / a2)
                    end

                    v36 = v33.X
                    v37 = v33.Y
                    v38 = v33.Z
                    dispatch = if not v32 then 424 else 423
                end
            elseif dispatch < 425 then
                v39 = if dispatch < 424 then "measured tensor" else "point-mass FALLBACK"
                dispatch = 425
            elseif dispatch < 426 then
                table.insert(u9065, (("  -> implied angAccel  pitch %+.2f  yaw %+.2f  roll %+.2f  rad/s^2  (I %s: %.3g / %.3g / %.3g kg m^2)"):format(v36, v37, v38, v39, v28 * KG_PER_MASS_UNIT / (u8606 * u8606), v29 * KG_PER_MASS_UNIT / (u8606 * u8606), v30 * KG_PER_MASS_UNIT / (u8606 * u8606))))

                v36 = v7.X
                v37 = v7.Y
                v38 = v7.Z
                v40 = v7.X
                v41 = v33.X
                dispatch = if not ((math.abs(v41)) < 0.05) then 427 else 426
            else
                v39 = "  -  "
                dispatch = 428
            end
        elseif dispatch < 480 then
            if dispatch < 442 then
                if dispatch < 434 then
                    if dispatch < 430 then
                        if dispatch < 428 then
                            v39 = ("%5.2f"):format(v40 / v41)
                            dispatch = 428
                        elseif dispatch < 429 then
                            v41 = v7.Y
                            v43 = v33.Y
                            dispatch = if not ((math.abs(v43)) < 0.05) then 430 else 429
                        else
                            v40 = "  -  "
                            dispatch = 431
                        end
                    elseif dispatch < 432 then
                        if dispatch < 431 then
                            v40 = ("%5.2f"):format(v41 / v43)
                            dispatch = 431
                        else
                            table.insert(u9065, (("     measured         pitch %+.2f  yaw %+.2f  roll %+.2f  rad/s^2  (measured/implied %s %s %s)"):format(v36, v37, v38, v39, v40, (v27(v7.Z, v33.Z)))))

                            v33 = a3.aero
                            dispatch = if not v33 then 447 else 432
                        end
                    elseif dispatch < 433 then
                        table.insert(u9065, "-- AERO LAWS -------------------------------------------------------")
                        table.insert(u9065, (("  Mach %.3f   Mcr %.3f   transonic %3.0f%%   CLa x%.3f   CLmax x%.3f   induced x%.2f   AC +%.1f%% chord"):format(v17.mach, v33.machCrit or 0, (v33.transonic or 0) * 100, v33.kSlope or 1, v33.fClMax or 1, v33.idMult or 1, (v33.acShift or 0) * 100)))

                        v36 = v33.reynolds or 0
                        v37 = v33.cfRatio or 1
                        v38 = v33.waveCD or 0
                        v40 = v33.airTK
                        dispatch = if v40 then 434 else 433
                    else
                        v40 = 288.15
                        dispatch = 434
                    end
                elseif dispatch < 438 then
                    if dispatch < 436 then
                        if dispatch < 435 then
                            table.insert(u9065, (("  Re %.3g on the MAC   skin friction x%.3f of the tuned point   wave CD %.5f   OAT %.1f C"):format(v36, v37, v38, v40 - 273.15)))

                            v34 = "  stall: effective %.1f deg (flap-shifted)   Vs1g %.1f m/s (%.0f kt)   IAS/Vs %.2f   Vne %.1f m/s"
                            v36 = v33.stallDeg or 0
                            v37 = v33.vsMS or 0
                            v38 = (v33.vsMS or 0) * 1.943844
                            dispatch = if not v33.vsMS then 437 else 435
                        else
                            dispatch = if not (0 < v33.vsMS) then 437 else 436
                        end
                    elseif dispatch < 437 then
                        v39 = v17.ias / v33.vsMS
                        dispatch = if v39 then 438 else 437
                    else
                        v39 = 0
                        dispatch = 438
                    end
                elseif dispatch < 440 then
                    if dispatch < 439 then
                        v34 = v34:format(v36, v37, v38, v39, v33.vneMS or 0)
                        table.insert(u9065, v34)

                        v32 = v33.ctl
                        dispatch = if not v32 then 440 else 439
                    else
                        table.insert(u9065, (("  control flow: tail q %.2f sep %.2f | fin q %.2f | aileron sep %.2f | wing sep %.2f | tail in wake %.2f"):format(v32.tailQ or 1, v32.tailSep or 0, v32.finQ or 1, v32.ailSep or 0, v32.wingSep or 0, v33.tailShield or 0)))

                        dispatch = 440
                    end
                elseif dispatch < 441 then
                    v32 = v33.buffet
                    dispatch = if not v32 then 442 else 441
                else
                    table.insert(u9065, (("  buffet: stall %.2f  mach %.2f  overspeed %.2f  flutter %.2f"):format(v32.stall or 0, v32.mach or 0, v32.overspeed or 0, v32.flutter or 0)))

                    dispatch = 442
                end
            elseif dispatch < 449 then
                if dispatch < 445 then
                    if dispatch < 443 then
                        v32 = v33.ice
                        dispatch = if not v32 then 447 else 443
                    elseif dispatch < 444 then
                        v36 = (v32.k or 0) * 100
                        v37 = u227[v32.level or 0] or "?"
                        v38 = v32.tempC or 0
                        v39 = v32.wet or 0
                        dispatch = if not v32.accreting then 445 else 444
                    else
                        v40 = "  ACCRETING"
                        dispatch = 446
                    end
                elseif dispatch < 447 then
                    if dispatch < 446 then
                        v40 = ""
                        dispatch = 446
                    else
                        table.insert(u9065, (("  ICE %.0f%% (%s)  OAT at the hull %+.1f C  moisture %.2f%s"):format(v36, v37, v38, v39, v40)))

                        dispatch = 447
                    end
                elseif dispatch < 448 then
                    v33 = a3.wingPanels
                    dispatch = if not v33 then 473 else 448
                else
                    dispatch = if not (#v33 > 0) then 473 else 449
                end
            elseif dispatch < 476 then
                if dispatch < 474 then
                    if dispatch < 473 then
                        table.insert(u9065, "-- PANELS (x m | alpha_eff circ deg / stall | sep sepF | CL | L Di plate dmg kN | DS) --")

                        local dispatchExit2 = nil

                        for i5, k in ipairs(v33) do
                            local dispatch3 = 450

                            while true do
                                if dispatch3 < 461 then
                                    if dispatch3 < 455 then
                                        if dispatch3 < 452 then
                                            if dispatch3 < 451 then
                                                v30 = k.liftVec or Vector3.new(0, 0, 0)
                                                v39 = "  x%+6.2f | %+6.2f %+6.2f /%4.1f | %4.2f %4.2f | %+5.2f | %+7.2f %6.3f %6.3f %6.3f | %+5.2f%s"
                                                v41 = (k.x or 0) / u8606
                                                v43 = math.deg(k.alphaEff or 0)
                                                v45 = k.alphaCirc
                                                dispatch3 = if v45 then 453 else 451
                                            else
                                                v45 = k.alphaEff
                                                dispatch3 = if v45 then 453 else 452
                                            end
                                        elseif dispatch3 < 453 then
                                            v45 = 0
                                            dispatch3 = 453
                                        elseif dispatch3 < 454 then
                                            v44 = math.deg(v45)
                                            v45 = k.stallDeg or 0
                                            v46 = k.sep or 0
                                            v47 = k.sepF or 0
                                            v48 = k.cl or 0
                                            v51 = v30.Magnitude
                                            dispatch3 = if not config then 455 else 454
                                        else
                                            v55 = config.KG_PER_MASS_UNIT
                                            dispatch3 = if v55 then 456 else 455
                                        end
                                    elseif dispatch3 < 458 then
                                        if dispatch3 < 456 then
                                            v55 = RigConversion.KgPerRobloxMass(u34)
                                            dispatch3 = 456
                                        elseif dispatch3 < 457 then
                                            v50 = v51 * v55 / u34 / 1000
                                            dispatch3 = if not (v30.Y < 0) then 458 else 457
                                        else
                                            v51 = -1
                                            dispatch3 = 459
                                        end
                                    elseif dispatch3 < 459 then
                                        v51 = 1
                                        dispatch3 = 459
                                    elseif dispatch3 < 460 then
                                        v49 = v50 * v51
                                        v51 = (k.dragVec or Vector3.new(0, 0, 0)).Magnitude
                                        dispatch3 = if not config then 461 else 460
                                    else
                                        v55 = config.KG_PER_MASS_UNIT
                                        dispatch3 = if v55 then 462 else 461
                                    end
                                elseif dispatch3 < 466 then
                                    if dispatch3 < 463 then
                                        if dispatch3 < 462 then
                                            v55 = RigConversion.KgPerRobloxMass(u34)
                                            dispatch3 = 462
                                        else
                                            v50 = v51 * v55 / u34 / 1000
                                            v52 = (k.plateVec or Vector3.new(0, 0, 0)).Magnitude
                                            dispatch3 = if not config then 464 else 463
                                        end
                                    elseif dispatch3 < 464 then
                                        v56 = config.KG_PER_MASS_UNIT
                                        dispatch3 = if v56 then 465 else 464
                                    elseif dispatch3 < 465 then
                                        v56 = RigConversion.KgPerRobloxMass(u34)
                                        dispatch3 = 465
                                    else
                                        v51 = v52 * v56 / u34 / 1000
                                        v54 = (k.damageDrag or Vector3.new(0, 0, 0)).Magnitude
                                        dispatch3 = if not config then 467 else 466
                                    end
                                elseif dispatch3 < 469 then
                                    if dispatch3 < 467 then
                                        v57 = config.KG_PER_MASS_UNIT
                                        dispatch3 = if v57 then 468 else 467
                                    elseif dispatch3 < 468 then
                                        v57 = RigConversion.KgPerRobloxMass(u34)
                                        dispatch3 = 468
                                    else
                                        v52 = v54 * v57 / u34 / 1000
                                        v54 = k.vCn or 0
                                        dispatch3 = if not k.destroyed then 470 else 469
                                    end
                                else
                                    if dispatch3 < 470 then
                                        v55 = "  DESTROYED"
                                    else
                                        if not (dispatch3 < 471) then
                                            v39 = v39:format(v41, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v54, v55)
                                            table.insert(u9065, v39)
                                            break
                                        end

                                        v55 = ""
                                    end

                                    dispatch3 = 471
                                end
                            end

                            if dispatchExit2 then
                                break
                            end
                        end

                        if not dispatchExit2 then end

                        dispatch = 473
                    else
                        v33 = a3.aim
                        dispatch = if not v33 then 506 else 474
                    end
                elseif dispatch < 475 then
                    table.insert(u9065, "-- MOUSE AIM (cascade; each multiplier can kill the pull) ----------")
                    table.insert(u9065, (("  elev err %+7.2f deg   azim err %+7.2f deg   pursuit %.2f"):format(math.deg(v33.elevErr or 0), math.deg(v33.azimErr or 0), v33.pursuit or 0)))

                    v36 = math.deg(v33.offAxis or 0)
                    dispatch = if not (1.5707963267948966 < (v33.offAxis or 0)) then 476 else 475
                else
                    v37 = "BEHIND the beam"
                    dispatch = 477
                end
            elseif dispatch < 478 then
                if dispatch < 477 then
                    v37 = "forward hemisphere"
                    dispatch = 477
                else
                    v38 = math.deg(v33.aimUp or 0)
                    v39 = math.deg(v33.aimRight or 0)
                    v40 = math.deg(v33.pursuitBank or 0)
                    dispatch = if not v33.frozen then 479 else 478
                end
            else
                v41 = if dispatch < 479 then "   [FREELOOK -- aim frozen in the world]" else ""
                dispatch = 480
            end
        elseif dispatch < 495 then
            if dispatch < 487 then
                if dispatch < 483 then
                    if dispatch < 481 then
                        table.insert(u9065, (("  reticle  %5.1f deg off the nose (%s)   %+.0f up  %+.0f right   pursuit wants %+.0f deg bank%s"):format(v36, v37, v38, v39, v40, v41)))

                        v36 = math.deg(v33.bankNow or 0)
                        v37 = math.deg(v33.bankCmd or 0)
                        v38 = math.deg(v33.bankErr or 0)
                        v39 = math.deg(v33.rollDemand or 0)
                        dispatch = if not (0.17453292519943295
                            < (math.abs((v33.rollDemand or 0) - (v33.bankErr or 0)))) then
                            482
                        else
                            481
                    else
                        v40 = if dispatch < 482 then "   <- ROLL REFUSED by the ceiling" else ""
                        dispatch = 483
                    end
                elseif dispatch < 485 then
                    if dispatch < 484 then
                        table.insert(u9065, (("  bank now %+7.2f deg   cmd %+7.2f deg   err %+7.2f deg   asked %+7.2f deg%s"):format(v36, v37, v38, v39, v40)))
                        table.insert(u9065, (("  DEMAND    errRate %+6.1f + qff %+6.1f  =  %+6.1f deg/s"):format(math.deg(v33.errRate or 0), math.deg(v33.qff or 0), (math.deg((v33.errRate or 0) + (v33.qff or 0))))))
                        table.insert(u9065, (("  budget    pull %6.1f  push %6.1f   hard  pull %6.1f  push %6.1f deg/s"):format(math.deg(v33.pullRate or 0), math.deg(v33.pushRate or 0), math.deg(v33.hardPull or 0), (math.deg(v33.hardPush or 0)))))

                        v36 = v33.alphaScale or 1
                        v37 = math.deg(v33.alphaNow or 0)
                        v38 = v33.rollFade or 1
                        v39 = v33.qNorm or 1
                        v40 = v33.pitchSched or 1
                        dispatch = if not v33.satP then 485 else 484
                    else
                        v41 = "   SATURATED"
                        dispatch = 486
                    end
                elseif dispatch < 486 then
                    v41 = ""
                    dispatch = 486
                else
                    table.insert(u9065, (("  x alpha %.2f (a=%+.1f deg)   x rollPri %.2f   x qbar %.2f   x sched %.2f%s"):format(v36, v37, v38, v39, v40, v41)))
                    table.insert(u9065, (("  -> commanded %+6.1f deg/s   ACTUAL q %+6.1f deg/s   (shortfall %+6.1f)"):format(math.deg(v33.cmdPitchRate or 0), math.deg(v5.X), (math.deg((v33.cmdPitchRate or 0) - v5.X)))))
                    table.insert(u9065, (("  out       dPitch %+5.2f  dRoll %+5.2f   integrator P %+5.2f  R %+5.2f"):format(v33.dPitch or 0, v33.dRoll or 0, v33.iP or 0, v33.iR or 0)))

                    v29 = math.deg(v33.elevErr or 0)
                    dispatch = if not (1 < (math.abs(v29))) then 499 else 487
                end
            elseif dispatch < 491 then
                if dispatch < 489 then
                    if dispatch < 488 then
                        v28 = v33.bind or "none"
                        v27 = v33.bindRatio or 1
                        dispatch = if v28 ~= "none" then 491 else 488
                    else
                        dispatch = if not ((math.abs((v33.cmdPitchRate or 0) - v5.X))
                            < 0.03490658503988659) then
                            490
                        else
                            489
                    end
                else
                    v34 = if dispatch < 490 then
                        "nothing is limiting it -- rate IS being met, standing error wants integrator (AIM_I_LEAK)"
                    else
                        "nothing is limiting it -- the airframe is lagging the demand"
                    dispatch = 495
                end
            elseif dispatch < 493 then
                if dispatch < 492 then
                    v35 = {
                        alphaGuard = "AIM_ALPHA_LIMIT",
                        rollPriority = "AIM_ROLL_PRIORITY",
                        horizonAuth = "AIM_STEEP_BANK_DEG",
                        ["Gbudget-pull"] = "AIM_G_FRACTION",
                        ["Gbudget-push"] = "AIM_MAX_PUSH_RATE",
                        ["Glimit-pull"] = "G_LIMIT_PITCH",
                        ["Glimit-push"] = "G_LIMIT_NEG",
                        elevatorAuthority = "AIM_PITCH_AUTH_TAU (or the axis is out of authority)",
                        ["Gcapability-pull"] = "G_LIMIT_PITCH -- the wing cannot make this pull rate at this speed (goes as 1/V)",
                        ["Gcapability-push"] = "G_LIMIT_NEG -- the wing cannot make this push rate at this speed (goes as 1/V)",
                        pursuitLevel = "pursuit pull bounded to a level turn + aim elevation (AimController, THE TURN PULL)",
                        bankedPush = "BANKED_PUSH_G_FLOOR (AimController) -- banked, the assist unloads instead of pushing",
                        bankLimit = "bank ceiling = acos(1/(G_LIMIT_PITCH*AIM_G_FRACTION)) -- raise G_LIMIT_PITCH, or author AIM_BANK_LIMIT_DEG to override",
                        altProtect = "AIM_ALT_PROTECT_MARGIN / _MIN_BANK_DEG -- the cap itself is derived from G, alpha and pitch-rate limits (AIM_ALT_PROTECT_MAX_BANK_DEG overrides)",
                        terrainGuard = "AIM_TERRAIN_MAX_BANK_DEG",
                    }
                    v19 = v35[v28]
                    v35 = "%s is binding -- %.0f%% of the demand survived it%s"
                    v37 = v28
                    v38 = v27 * 100
                    dispatch = if not v19 then 493 else 492
                else
                    v39 = " (" .. v19 .. ")"
                    dispatch = if v39 then 494 else 493
                end
            elseif dispatch < 494 then
                v39 = ""
                dispatch = 494
            else
                v34 = v35:format(v37, v38, v39)
                dispatch = 495
            end
        elseif dispatch < 503 then
            if dispatch < 499 then
                if dispatch < 497 then
                    if dispatch < 496 then
                        v37 = math.abs(v29)
                        dispatch = if not (v29 > 0) then 497 else 496
                    else
                        v38 = "BELOW"
                        dispatch = 498
                    end
                elseif dispatch < 498 then
                    v38 = "ABOVE"
                    dispatch = 498
                else
                    table.insert(u9065, (("  NOSE IS %.1f deg %s THE AIM: %s"):format(v37, v38, v34)))

                    dispatch = 499
                end
            elseif dispatch < 501 then
                if dispatch < 500 then
                    v34 = "  bank ceiling %5.1f deg (%s)   authority x %.2f = min(horizon %.2f, rollPri %.2f)%s"
                    v36 = math.deg(v33.limitNow or 0)
                    v37 = v33.limitSrc or "?"
                    v38 = v33.authScale or 1
                    v39 = v33.horizonFade or 1
                    v40 = v33.rollFade or 1
                    dispatch = if not v33.rollCommit then 504 else 500
                else
                    dispatch = if not (0 < v33.rollCommit) then 502 else 501
                end
            else
                v44 = if dispatch < 502 then "+" else "-"
                dispatch = 503
            end
        elseif dispatch < 507 then
            if dispatch < 505 then
                if dispatch < 504 then
                    v41 = ("   roll committed %s"):format(v44)
                    dispatch = if v41 then 505 else 504
                else
                    v41 = ""
                    dispatch = 505
                end
            elseif dispatch < 506 then
                v34 = v34:format(v36, v37, v38, v39, v40, v41)
                table.insert(u9065, v34)

                dispatch = 508
            else
                dispatch = if a3.aimActive ~= false then 508 else 507
            end
        elseif not (dispatch < 509) then
            if not (dispatch < 510) then
                table.insert(u9065, "-- FLAGS -----------------------------------------------------------")
                table.insert(u9065, (("  stalled %-5s  groundEffect %-5s  engineOn %-5s  afterburner %-5s"):format(tostring(v33.stalled), tostring(v33.inGE), tostring(v33.engineOn), (tostring(v33.ab)))))
                table.insert(u9065, "====================================================================")
                print(table.concat(u9065, "\n"))

                return
            end

            v33 = {}
            dispatch = 510
        elseif dispatch < 508 then
            table.insert(u9065, "-- MOUSE AIM: inactive (yoke enabled or MOUSE_AIM_ENABLED = false) --")

            dispatch = 508
        else
            v33 = a3.flags
            dispatch = if v33 then 510 else 509
        end
    end
end

return u37