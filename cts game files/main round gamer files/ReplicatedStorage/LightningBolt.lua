-- Script path: game:GetService("ReplicatedStorage").LightningBolt
-- Decompile time: 50.57 ms

local clock = os.clock
local RunService = game:GetService("RunService")
local Terrain = workspace:FindFirstChildOfClass("Terrain")
local Part = Instance.new("Part")
local Smooth = Enum.SurfaceType.Smooth
local Smooth_2 = Enum.SurfaceType.Smooth
Part.TopSurface = Smooth
Part.BottomSurface = Smooth_2
Part.Anchored = true
Part.CanCollide = false
Part.Locked = true
Part.CastShadow = false
Part.CanTouch = false
Part.CanQuery = false
Part.Shape = Enum.PartType.Cylinder
Part.Name = "BoltPart"
Part.Material = Enum.Material.Neon
Part.Color = Color3.new(1, 1, 1)
Part.Transparency = 1
local u46 = require((script:WaitForChild("PartCache")):WaitForChild("PartCache")).new(Part, 5000, Terrain)

local function CubicBezier(a1, a2, a3, a4, a5) -- Line: 23; types: a2: vector, a3: vector, a4: vector, a5: vector
    local v1 = tonumber(a1) or 0
    return a2 * (1 - v1) ^ 3 + a3 * 3 * v1 * (1 - v1) ^ 2
        + a4 * 3 * (1 - v1) * v1 ^ 2
        + a5 * v1 ^ 3
end

local function DiscretePulse(a1, a2, a3, a4, a5, a6, a7) -- Line: 31
    local v1 = tonumber(a1) or 0
    local v2 = tonumber(a2) or 0
    local v3 = tonumber(a3) or 1
    local v4 = tonumber(a4) or 1000000
    local v5 = tonumber(a5) or 0.5

    return (math.clamp(v4 / (2 * v5) - math.abs((v1 - v2 * v3 + 0.5 * v4) / v5), tonumber(a6) or 0, (tonumber(a7)) or 1))
end

local function ExtrudeCenter(a1) -- Line: 42
    return (math.exp(-5000 * (((tonumber(a1)) or 0) - 0.5) ^ 10))
end

local function NoiseBetween(a1, a2, a3, a4, a5) -- Line: 47; types: a1: number, a2: number?, a3: number?
    local v1 = tonumber(a4) or 0
    return v1 + ((tonumber(a5) or 1) - v1) * (math.noise(a1, a2, a3) + 0.5)
end

local u57 = CFrame.new(Vector3.new(0, 0, 0), (Vector3.new(1, 0, 0))):Inverse()
local FastSignal = require(script:WaitForChild("FastSignal"))
local u65 = {}
local u66 = {__type = "LightningBolt"}
u66.__index = u66

function u66.new(a1, a2, a3)
    -- Line: 101
    -- upvalues: u66 (val), CubicBezier (val), DiscretePulse (val), ExtrudeCenter (val), FastSignal (val), u46 (val)
    -- upvalues: clock (val), u65 (val)
    local v1 = setmetatable(
        {},
        u66
    )
    local v2 = tonumber(a3) or 30
    v1.Enabled = true
    v1.Attachment0 = a1
    v1.Attachment1 = a2
    v1.CurveSize0 = 0
    v1.CurveSize1 = 0
    v1.MinRadius = 0
    v1.MaxRadius = 2.4
    v1.Frequency = 5
    v1.AnimationSpeed = 7
    v1.Thickness = 1
    v1.MinThicknessMultiplier = 0.2
    v1.MaxThicknessMultiplier = 1
    v1.MinTransparency = 0
    v1.MaxTransparency = 1
    v1.PulseSpeed = 10
    v1.PulseLength = 1000000
    v1.FadeLength = 1
    v1.ContractFrom = 0.5
    v1.Color = Color3.new(1, 1, 1)
    v1.ColorOffsetSpeed = 3
    v1.SpaceCurveFunction = CubicBezier
    v1.OpacityProfileFunction = DiscretePulse
    v1.RadialProfileFunction = ExtrudeCenter
    v1.Destroying = FastSignal.new()
    v1.Destroyed = false
    v1._Parts = {}

    for i = 1, v2 do
        v1._Parts[i] = (u46:GetPart())
    end

    v1._PartsHidden = false
    v1._DisabledTransparency = 1
    v1._StartT = clock()
    v1._RanNum = Random.new():NextNumber(0, 100)
    v1._RefIndex = #u65 + 1
    u65[v1._RefIndex] = v1

    return v1
end

function u66:Destroy() -- Line: 147; upvalues: u66 (val), u65 (val), u46 (val)
    if (getmetatable(self)) ~= u66 then
        return
    end

    u65[self._RefIndex] = nil
    local v1 = #self._Parts

    for i = 1, v1 do
        u46:ReturnPart(self._Parts[i])
    end

    self.Destroying:Fire()

    self.Destroyed = true
end

function u66.DestroyDissipate(a1, a2, a3) -- Line: 161; upvalues: u66 (val), clock (val), RunService (val)
    local v1 = a1

    if (getmetatable(v1)) ~= u66 then
        return
    end

    local u10 = tonumber(a2) or 0.2
    local u14 = tonumber(a3) or 0.5
    local u16 = clock()
    local MinTransparency = a1.MinTransparency
    local ContractFrom = a1.ContractFrom
    local u25 = a1.ContractFrom + 1 / (#a1._Parts * a1.FadeLength)
    local MaxRadius = a1.MaxRadius
    local MinThicknessMultiplier = a1.MinThicknessMultiplier
    local u28 = nil
    u28 = (RunService.Heartbeat:Connect(function()
        -- Line: 173
        -- upvalues: clock (upval), u16 (val), a1 (ref), MinThicknessMultiplier (val), u10 (ref), MinTransparency (val)
        -- upvalues: ContractFrom (val), u25 (val), MaxRadius (val), u14 (ref), u28 (ref)
        local v1
        local v2 = clock() - u16
        a1.MinThicknessMultiplier = MinThicknessMultiplier + (-2 - MinThicknessMultiplier) * v2 / u10

        if v2 < u10 * 0.4 then
            v1 = v2 / (u10 * 0.4)
            a1.MinTransparency = MinTransparency + (ContractFrom - MinTransparency) * v1

            return
        end

        if v2 < u10 then
            v1 = (v2 - u10 * 0.4) / (u10 * 0.6)
            a1.MinTransparency = ContractFrom + (u25 - ContractFrom) * v1
            a1.MaxRadius = MaxRadius * (1 + u14 * v1)
            a1.MinRadius = a1.MinRadius + (a1.MaxRadius - a1.MinRadius) * v1

            return
        end

        if clock() - a1._StartT < (a1.PulseLength + 1) / a1.PulseSpeed then
            a1:Destroy()
        end

        if u28 then
            u28:Disconnect()

            u28 = nil
        end
    end))
end

function u66:_Disable() -- Line: 202
    self.Enabled = false

    for i, v in ipairs(self._Parts) do
        v.Transparency = self._DisabledTransparency
    end
end

RunService.Heartbeat:Connect(function() -- Line: 209; upvalues: u65 (val), clock (val), u57 (val)
    local Angles, AnimationSpeed, Attachment0, Attachment1, CurveSize0, CurveSize1, Frequency, Keypoints, MaxRadius,
        MaxThicknessMultiplier, MinRadius, MinThicknessMultiplier, Position, RadialProfileFunction,
        SpaceCurveFunction, Thickness, WorldPosition, WorldPosition_2, _Parts, _RanNum, v1, v2, v3, v4, v5, v6, v7,
        v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20
    debug.profilebegin("LightningBolt")

    for k, v in pairs(u65) do
        if v.Enabled == true then
            v._PartsHidden = false
            MinRadius = v.MinRadius
            MaxRadius = v.MaxRadius
            _Parts = v._Parts
            v20 = #_Parts
            _RanNum = v._RanNum
            AnimationSpeed = v.AnimationSpeed
            Frequency = v.Frequency
            MinThicknessMultiplier = v.MinThicknessMultiplier
            MaxThicknessMultiplier = v.MaxThicknessMultiplier
            v1 = clock() - v._StartT
            SpaceCurveFunction = v.SpaceCurveFunction
            RadialProfileFunction = v.RadialProfileFunction
            v2 = (v.PulseLength + 1) / v.PulseSpeed
            Attachment0 = v.Attachment0
            Attachment1 = v.Attachment1
            CurveSize0 = v.CurveSize0
            CurveSize1 = v.CurveSize1
            WorldPosition = Attachment0.WorldPosition
            v7 = Attachment0.WorldPosition + Attachment0.WorldAxis * CurveSize0
            v8 = Attachment1.WorldPosition - Attachment1.WorldAxis * CurveSize1
            WorldPosition_2 = Attachment1.WorldPosition
            v6 = SpaceCurveFunction(0, WorldPosition, v7, v8, WorldPosition_2)
            v9 = v6
            v10 = v6

            if not (v2 <= v1) then
                for i = 1, v20 do
                    v6 = _Parts[i]
                    v5 = i / v20
                    v4 = v.OpacityProfileFunction(v5, v1, v.PulseSpeed, v.PulseLength, v.FadeLength, 1 - v.MaxTransparency, 1 - v.MinTransparency)
                    v3 = SpaceCurveFunction(v5, WorldPosition, v7, v8, WorldPosition_2)
                    v11 = -v1
                    v12 = AnimationSpeed * v11 + Frequency * 10 * v5 - 0.2 + _RanNum * 4
                    v13 = 5 * (AnimationSpeed * 0.01 * v11 / 10 + Frequency * v5) + _RanNum * 4
                    v15 = 5 * v12
                    v16 = 1 * v13
                    v17 = tonumber(0) or 0
                    v14 = v17
                        + ((tonumber(0.6283185307179586) or 1) - v17)
                            * (math.noise(v15, 1.5, v16) + 0.5)
                    v16 = 0.5 * v12
                    v17 = 0.1 * v13
                    v18 = tonumber(0) or 0
                    v11 = v14
                        + (v18
                            + ((tonumber(5.654866776461628) or 1) - v18)
                                * (math.noise(v16, 1.5, v17) + 0.5))
                    v16 = tonumber(MinRadius) or 0
                    v14 = (v16
                        + ((tonumber(MaxRadius) or 1) - v16) * (math.noise(3.4, v13, v12) + 0.5))
                        * math.exp((v5 - 0.5) ^ 10 * -5000)
                    v16 = tonumber(MinThicknessMultiplier) or 0
                    v15 = v16
                        + ((tonumber(MaxThicknessMultiplier) or 1) - v16)
                            * (math.noise(2.3, v13, v12) + 0.5)

                    if i == v20 then
                        Position = v3
                    else
                        v18 = (CFrame.new(v10, v3)) * CFrame.Angles(0, 0, v11)
                        Angles = CFrame.Angles
                        v19 = tonumber(6.123233995736766e-17) or 0
                        Position = (v18 * Angles(math.acos((math.clamp(v19 + ((tonumber(1) or 1) - v19) * (math.noise(v13, v12, 2.7) + 0.5), -1, 1))), 0, 0) * CFrame.new(0, 0, -v14)).Position
                            or v3
                    end

                    v14 = 1 - v.ContractFrom
                    Thickness = v.Thickness

                    if v14 < v4 then
                        v6.Size = Vector3.new((Position - v9).Magnitude, Thickness * v15 * v4, Thickness * v15 * v4)
                        v6.CFrame = (CFrame.new(0.5 * (v9 + Position), Position)) * u57
                        v6.Transparency = 1 - v4
                    elseif not (v14 - 1 / (v20 * v.FadeLength) < v4) then
                        v6.Transparency = 1
                    else
                        v17 = 1
                            - (v4 - (v14 - 1 / (v20 * v.FadeLength))) * v20 * v.FadeLength
                        v12 = v17
                            * (if not (v5 < v1 * v.PulseSpeed - 0.5 * v.PulseLength) then
                                -1
                            else
                                1)
                        v6.Size = Vector3.new((1 - math.abs(v12)) * (Position - v9).Magnitude, Thickness * v15 * v4, Thickness * v15 * v4)
                        v6.CFrame = (CFrame.new(v9 + (Position - v9) * ((math.max(0, v12)) + (1 - math.abs(v12)) * 0.5), Position))
                            * u57
                        v6.Transparency = 1 - v4
                    end

                    if typeof(v.Color) ~= "Color3" then
                        v5 = (_RanNum + v5 - v1 * v.ColorOffsetSpeed) % 1
                        Keypoints = v.Color.Keypoints
                        v17 = #Keypoints - 1

                        for j = 1, v17 do
                            if Keypoints[j].Time < v5 and v5 < Keypoints[j + 1].Time then
                                v6.Color = Keypoints[j].Value:Lerp(Keypoints[j + 1].Value, (v5 - Keypoints[j].Time) / (Keypoints[j + 1].Time - Keypoints[j].Time))
                                break
                            end
                        end
                    else
                        v6.Color = v.Color
                    end

                    v9 = Position
                    v10 = v3
                end
            else
                v:Destroy()
            end
        elseif v._PartsHidden == false then
            v._PartsHidden = true
            v:_Disable()
        end
    end

    debug.profileend()
end)

return u66