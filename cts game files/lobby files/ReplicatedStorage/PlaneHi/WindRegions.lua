-- Script path: game:GetService("ReplicatedStorage").PlaneHi.WindRegions
-- Decompile time: 28.41 ms

local u0 = {}
u0.__index = u0
local u1 = {}
u1.CROSSWIND = {
    defaultMps = 12,
    shear = false,
    warn = false,
    label = "CROSSWIND",
    colour = Color3.fromRGB(255, 170, 60),
}
u1.WINDSHEAR = {
    defaultMps = 15,
    shear = true,
    warn = true,
    label = "WIND SHEAR",
    colour = Color3.fromRGB(255, 70, 70),
}
u1.UPDRAFT = {
    defaultMps = 8,
    shear = false,
    warn = false,
    convective = true,
    label = "UPDRAFT",
    colour = Color3.fromRGB(120, 220, 255),
}
local units = require((game:GetService("ReplicatedStorage")):WaitForChild("units"))
local WindProfile = require(script.Parent.WindProfile)
local u36 = 1
local u37 = 1

local function readDay() -- Line: 166; upvalues: u36 (ref), u37 (ref), WindProfile (val)
    local Attribute = workspace:GetAttribute("wind_base_mps")
    u36 = not (type(Attribute) ~= "number") and Attribute >= 0 and Attribute / 12 or 1
    local Attribute_2 = workspace:GetAttribute("ambient_temp_c")
    u37 = not (type(Attribute_2) ~= "number") and WindProfile.convectiveScale(Attribute_2) or 1
end

readDay()
;(workspace:GetAttributeChangedSignal("wind_base_mps")):Connect(readDay)
;(workspace:GetAttributeChangedSignal("ambient_temp_c")):Connect(readDay)

local u71 = require((game:GetService("ReplicatedStorage")):WaitForChild("RigConversion")).WorldStudsPerMeter()
local u72 = nil

local function weatherWind(a1) -- Line: 199; upvalues: u72 (ref)
    local v1, v2

    if u72 then
        v1, v2 = u72.windat(a1)
        return v1, v2 or 0
    end

    local skies = (game:GetService("ReplicatedStorage")):FindFirstChild("skies")

    if not skies then
        return Vector3.new(0, 0, 0), 0
    end

    local success, err = pcall(require, skies)

    if success and type(err) == "table" and type(err.windat) == "function" then
        v1, v2 = err.windat(a1)
        return v1, v2 or 0
    end

    return Vector3.new(0, 0, 0), 0
end

local u74 = {}
local u75 = true
local u76 = 0
local u77 = {}

local function markDirty() -- Line: 221; upvalues: u75 (ref)
    u75 = true
end

local function findFolder() -- Line: 235
    local Map = workspace:FindFirstChild("Map")
    return Map and Map:FindFirstChild("Weather")
end

local function disconnectPartConns() -- Line: 240; upvalues: u77 (val)
    for i, v in ipairs(u77) do
        v:Disconnect()
    end

    table.clear(u77)
end

local u81 = false

local function connectFolder(a1) -- Line: 247; upvalues: u81 (ref), markDirty (val)
    if u81 then
        return
    end

    u81 = true
    a1.ChildAdded:Connect(markDirty)
    a1.ChildRemoved:Connect(markDirty)
end

local function rebuild()
    -- Line: 254
    -- upvalues: u75 (ref), u77 (val), u74 (val), u81 (ref), markDirty (val), u1 (val), u71 (val)
    local CFrame, LookVector, Position, Size, colour, defaultMps, label, v1, v2, v3, v4, v5, v6, v7, v8, v9
    u75 = false

    for i, v in ipairs(u77) do
        v:Disconnect()
    end

    table.clear(u77)
    table.clear(u74)

    local Map = workspace:FindFirstChild("Map")
    local v10 = Map and Map:FindFirstChild("Weather")

    if not v10 then
        return
    end

    if not u81 then
        u81 = true
        v10.ChildAdded:Connect(markDirty)
        v10.ChildRemoved:Connect(markDirty)
    end

    for i2, i3 in ipairs(v10:GetChildren()) do
        v8 = i3:IsA("BasePart") and u1[string.upper(i3.Name)]

        if v8 then
            CFrame = i3.CFrame
            Size = i3.Size
            v9 = Size.X * 0.5
            v1 = Size.Y * 0.5
            v2 = Size.Z * 0.5
            defaultMps = tonumber((i3:GetAttribute("wind_mps"))) or v8.defaultMps
            v3 = tonumber((i3:GetAttribute("fade_m")))
                or math.max(250, (v9 + v1 + v2) / 3 / u71 * 1)
            v4 = v3 * u71
            v3 = tonumber((i3:GetAttribute("pulse"))) or 0.35
            v5 = math.sqrt(v9 * v9 + v1 * v1 + v2 * v2)
            LookVector = CFrame.LookVector

            if v8.convective and LookVector.Y < 0.5 then
                LookVector = Vector3.new(0, 1, 0)
            end

            Position = CFrame.Position
            v6 = #u74 + 1
            v7 = {part = i3}
            label = v8.label or string.upper(i3.Name)
            v7.label = label
            colour = v8.colour or Color3.new(1, 1, 1)
            v7.colour = colour
            v7.cf = CFrame
            v7.cx = Position.X
            v7.cy = Position.Y
            v7.cz = Position.Z
            v7.hx = v9
            v7.hy = v1
            v7.hz = v2
            v7.boundR2 = (v5 + v4) * (v5 + v4)
            v7.fade = v4
            v7.invFade = 1 / v4
            v7.dirX = LookVector.X
            v7.dirY = LookVector.Y
            v7.dirZ = LookVector.Z
            v7.strength = defaultMps * u71
            v7.convective = v8.convective or false
            v7.shear = v8.shear
            v7.warn = v8.warn
            v7.pulse = v3
            v7.seed = Position.X * 0.0137 + Position.Z * 0.0091
            u74[v6] = v7

            table.insert(u77, ((i3:GetPropertyChangedSignal("CFrame")):Connect(markDirty)))
            table.insert(u77, ((i3:GetPropertyChangedSignal("Size")):Connect(markDirty)))
            table.insert(u77, (i3.AttributeChanged:Connect(markDirty)))
        end
    end
end

local function evalField(a1, a2, a3, a4, a5) -- Line: 327
    local v1 = (math.abs(a2)) - a1.hx

    if v1 < 0 then
        v1 = 0
    end

    local v2 = (math.abs(a3)) - a1.hy

    if v2 < 0 then
        v2 = 0
    end

    local v3 = (math.abs(a4)) - a1.hz

    if v3 < 0 then
        v3 = 0
    end

    local v4 = v1 * v1 + v2 * v2 + v3 * v3

    if a1.fade * a1.fade <= v4 then
        return 0
    end

    v3 = 1

    if v4 > 0 then
        v2 = 1 - (math.sqrt(v4)) * a1.invFade
        v3 = v2 * v2 * (3 - 2 * v2)
    end

    if not a1.shear then
        return a5 * v3
    end

    v4 = math.clamp(a3 / a1.hy, -1, 1)

    return a5 * v3 * v4
end

local function pulsedStrength(a1, a2) -- Line: 357; upvalues: u37 (ref), u36 (ref)
    local strength = a1.strength
    local v1 = strength * (a1.convective and u37 or u36)

    if a1.pulse <= 0 then
        return v1
    end

    return v1
        * (1 + a1.pulse * math.noise((a2 * 0.05 + a1.seed) % 256, 17.3, 41.7) * 2)
end

local function bearingOf(a1, a2) -- Line: 375
    return (math.deg((math.atan2(a1, -a2))) + 360) % 360
end

function u0.GetRegions() -- Line: 379; upvalues: u75 (ref), rebuild (val), u74 (val)
    if u75 then
        rebuild()
    end

    return u74
end

function u0.Describe(a1, a2) -- Line: 398; upvalues: u37 (ref), u36 (ref), u71 (val), units (val)
    local v1
    local v2 = (a2 or workspace:GetServerTimeNow()) - 1787000000
    local strength = a1.strength
    local v3 = strength * (a1.convective and u37 or u36)
    v2 = (if not (a1.pulse <= 0) then
        v3
            * (1 + a1.pulse * math.noise((v2 * 0.05 + a1.seed) % 256, 17.3, 41.7) * 2)
    else
        v3)
        / u71
        * 1.94384

    if 0.7 < (math.abs(a1.dirY)) then
        v1 = ("%s %s"):format(units.fmt("wind", math.abs(v2) / 1.94384), if 0 <= a1.dirY ~= (v2 >= 0) then "DOWN" else "UP")
    elseif not a1.shear then
        v3 = (math.deg((math.atan2(a1.dirX, -a1.dirZ))) + 360) % 360

        if v2 >= 0 then
            v3 = (v3 + 180) % 360
        end

        v1 = ("%s  from %03.0f°"):format(units.fmt("wind", math.abs(v2) / 1.94384), v3)
    else
        v3 = (math.deg((math.atan2(a1.dirX, -a1.dirZ))) + 360) % 360
        local v4 = units.fmt("wind", math.abs(v2) / 1.94384)
        local v5 = (v3 + 180) % 360
        v1 = ("%s%s  %03.0f° aloft / %03.0f° low"):format(if not (v2 < 0) then "±" else "-", v4, v5, v3)
    end

    return a1.label, v1, a1.colour
end

function u0.new(a1) -- Line: 436; upvalues: u0 (val), u71 (val)
    local v1 = setmetatable(
        {},
        u0
    )
    v1.enabled = a1.WIND_REGIONS_ENABLED ~= false
    local STUDS_PER_METER = a1.STUDS_PER_METER or u71
    v1.spm = STUDS_PER_METER
    v1.maxStuds = (a1.REGION_MAX_MPS or 45) * v1.spm
    v1.dAlphaClamp = a1.REGION_DALPHA_CLAMP or 0.12
    v1.lastWind = Vector3.new(0, 0, 0)
    v1.lastSplit = 0
    v1.lastSeverity = 0
    v1.lastWeather = Vector3.new(0, 0, 0)
    v1.lastChop = 0
    v1.heldAt = nil
    v1.heldWind = Vector3.new(0, 0, 0)
    v1.heldClock = 0
    v1.open = 1
    v1.openClock = nil

    return v1
end

local u92 = WindProfile.speedFraction(10)

function u0:Open(a2, a3) -- Line: 461; upvalues: u72 (ref)
    local v1 = os.clock()

    if self.openClock and v1 - self.openClock < 0.25 then
        return self.open
    end

    if u72 and u72.open then
        local v2 = {}

        if a3 then
            table.insert(v2, a3)
        end

        local LocalPlayer = game:GetService("Players").LocalPlayer

        if LocalPlayer and LocalPlayer.Character then
            table.insert(v2, LocalPlayer.Character)
        end

        local v3 = u72.open(a2, v2)

        if not self.openClock then
            self.open = v3
        else
            self.open = self.open
                + (v3 - self.open) * (1 - math.exp(-(v1 - self.openClock) / 0.5))
        end

        self.openClock = v1

        return self.open
    end

    return self.open
end

function u0:Weather(a2, a3, a4) -- Line: 479; upvalues: weatherWind (val), WindProfile (val), u92 (val)
    local v1, v2
    debug.profilebegin("WindRegions:Weather")

    local v3 = Vector3.new(0, 0, 0)
    local v4 = 0

    if self.enabled then
        v1, v2 = weatherWind(a2)
        v3 = v1
        v4 = v2

        if 0.001 < v3.Magnitude or v4 > 0 then
            v1 = self:Open(a2, a4)
            v3 = v3 * v1
            v4 = v4 * v1
        end

        local Magnitude = v3.Magnitude

        if self.maxStuds < Magnitude then
            v3 = v3 * (self.maxStuds / Magnitude)
        end
    end

    v1 = v3

    if a3 then
        v2 = (math.max(a3, 0)) / self.spm
        local v5 = math.min((WindProfile.speedFraction(v2)) / u92, 1)
        v1 = Vector3.new(v3.X * v5, v3.Y * v5 * math.min(v2 / 10, 1), v3.Z * v5)
    end

    v2 = os.clock()
    self.heldAt = a2
    self.heldWind = v1
    self.heldClock = v2
    self.lastWeather = v3
    self.lastChop = v4

    debug.profileend()

    return v3, v4
end

function u0.GetWeather(a1) -- Line: 506
    return a1.lastWeather, a1.lastChop
end

function u0.GetWind(a1) -- Line: 507
    return a1.lastWind
end

function u0.GetSplit(a1) -- Line: 508
    return a1.lastSplit
end

function u0.GetSeverity(a1) -- Line: 511
    return a1.lastSeverity
end

function u0.Sample(a1, a2, a3, a4, a5, a6)
    -- Line: 531
    -- upvalues: u75 (ref), rebuild (val), u74 (val), u76 (ref), u37 (ref), u36 (ref), evalField (val)
    local strength, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12
    debug.profilebegin("WindRegions:Sample")

    a1.lastWind = Vector3.new(0, 0, 0)
    a1.lastSplit = 0
    a1.lastSeverity = 0

    if not a1.enabled then
        debug.profileend()
        return Vector3.new(0, 0, 0), 0, 0
    end

    if a1.heldAt ~= a2 or 0.005 < os.clock() - a1.heldClock then
        a1:Weather(a2)
    end

    local heldWind = a1.heldWind

    if u75 then
        rebuild()
    end

    local v13 = #u74

    if v13 == 0 then
        local v14 = os.clock()

        if u76 <= v14 then
            u76 = v14 + 5
            u75 = true
        end

        a1.lastWind = heldWind
        debug.profileend()

        return heldWind, 0, 0
    end

    local X = a2.X
    local Y = a2.Y
    local Z = a2.Z
    local v15 = 0
    local v16 = 0
    local v17 = 0
    local v18 = 0
    local v19 = 0
    local v20 = workspace:GetServerTimeNow() - 1787000000
    local v21 = math.max(a6 or 0, 1)
    local v22 = a5 or 11.5

    for i = 1, v13 do
        v1 = u74[i]
        v2 = X - v1.cx
        v3 = Y - v1.cy
        v4 = Z - v1.cz
        v5 = v2 * v2 + v3 * v3 + v4 * v4

        if v5 <= v1.boundR2 then
            strength = v1.strength
            v8 = v1.convective and u37 or u36
            v6 = strength * v8
            v5 = if not (v1.pulse <= 0) then
                v6
                    * (1
                        + v1.pulse * math.noise((v20 * 0.05 + v1.seed) % 256, 17.3, 41.7)
                            * 2)
            else
                v6
            v6 = v1.cf:PointToObjectSpace(a2)
            v7 = evalField(v1, v6.X, v6.Y, v6.Z, v5)

            if v7 ~= 0 or v1.warn then
                v15 = v15 + v1.dirX * v7
                v16 = v16 + v1.dirY * v7
                v17 = v17 + v1.dirZ * v7
                v8 = v1.dirX * a4.X + v1.dirY * a4.Y
                    + v1.dirZ * a4.Z

                if v8 > 0.02 or v8 < -0.02 then
                    v9 = v1.cf:VectorToObjectSpace(a3)
                    v10 = v9.X * v22
                    v11 = v9.Y * v22
                    v12 = v9.Z * v22
                    v18 = v18
                        + ((evalField(v1, v6.X - v10, v6.Y - v11, v6.Z - v12, v5))
                            - evalField(v1, v6.X + v10, v6.Y + v11, v6.Z + v12, v5))
                            * v8
                            * 0.5
                            / v21
                end

                if v1.warn then
                    v8 = (math.abs(v6.X)) - v1.hx

                    if v8 < 0 then
                        v8 = 0
                    end

                    v9 = (math.abs(v6.Y)) - v1.hy

                    if v9 < 0 then
                        v9 = 0
                    end

                    v10 = (math.abs(v6.Z)) - v1.hz

                    if v10 < 0 then
                        v10 = 0
                    end

                    v11 = v8 * v8 + v9 * v9 + v10 * v10
                    v10 = 0

                    if v11 < v1.fade * v1.fade then
                        v9 = 1 - (math.sqrt(v11)) * v1.invFade
                        v10 = v11 > 0 and v9 * v9 * (3 - 2 * v9) or 1
                    end

                    if v19 < v10 then
                        v19 = v10
                    end
                end
            end
        end
    end

    v22 = Vector3.new(v15, v16, v17) + heldWind
    local Magnitude = v22.Magnitude

    if a1.maxStuds < Magnitude then
        v22 = v22 * (a1.maxStuds / Magnitude)
    end

    v18 = math.clamp(v18, -a1.dAlphaClamp, a1.dAlphaClamp)
    a1.lastWind = v22
    a1.lastSplit = v18
    a1.lastSeverity = v19

    debug.profileend()

    return v22, v18, v19
end

return u0