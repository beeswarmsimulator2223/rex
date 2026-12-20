-- Script path: game:GetService("ReplicatedStorage").Wave
-- Decompile time: 18.67 ms

local u0 = {}
u0.__index = u0
local new = CFrame.new
local u3 = new()
local u5 = Vector2.new()
local noise = math.noise
local random = math.random
local Heartbeat = game:GetService("RunService").Heartbeat
local LocalPlayer = game:GetService("Players").LocalPlayer
local u20 = {
    WaveLength = 85,
    Gravity = 1,
    Steepness = 0.05,
    TimeModifier = 4,
    MaxDistance = 9999,
}
u20.Direction = Vector2.new(0, -1)

local function Gerstner(a1, a2, a3, a4, a5, a6)
    -- Line: 25
    -- types: a1: vector, a2: number, a3: userdata, a4: number, a5: number, a6: number
    local v1 = 6.283185307179586 / a2
    local v2 = a4 / v1
    local Unit = a3.Unit
    local v3 = math.sqrt(a5 / v1)
    local v4 = v1 * Unit:Dot((Vector2.new(a1.X, a1.Z))) - v3 * a6
    v3 = math.cos(v4)

    return (Vector3.new(Unit.X * (v2 * v3), v2 * math.sin(v4), Unit.Y * (v2 * v3)))
end

local function CreateSettings(a1, a2) -- Line: 39; upvalues: u20 (val); types: a1: userdata, a2: userdata
    local v1 = a2 or {}
    local v2 = a1 or u20
    local v3 = {}
    local WaveLength = v2.WaveLength or v1.WaveLength or u20.WaveLength
    v3.WaveLength = WaveLength
    local Gravity = v2.Gravity or v1.Gravity or u20.Gravity
    v3.Gravity = Gravity
    local Direction = v2.Direction or v1.Direction or u20.Direction
    v3.Direction = Direction
    local PushPoint = v2.PushPoint or v1.PushPoint or u20.PushPoint
    v3.PushPoint = PushPoint
    local Steepness = v2.Steepness or v1.Steepness or u20.Steepness
    v3.Steepness = Steepness
    local TimeModifier = v2.TimeModifier or v1.TimeModifier or u20.TimeModifier
    v3.TimeModifier = TimeModifier
    local MaxDistance = v2.MaxDistance or v1.MaxDistance or u20.MaxDistance
    v3.MaxDistance = MaxDistance

    return v3
end

local function GetDirection(a1, a2) -- Line: 54
    local Direction = a1.Direction
    local PushPoint = a1.PushPoint

    if PushPoint then
        local Unit, WorldPosition

        if PushPoint:IsA("Attachment") then
            WorldPosition = PushPoint.WorldPosition
            Unit = (WorldPosition - a2).Unit
            Direction = Vector2.new(Unit.X, Unit.Z)
        elseif not PushPoint:IsA("BasePart") then
            warn("Invalid class for FollowPart, must be BasePart or Attachment")
            return
        else
            WorldPosition = PushPoint.Position
            Unit = (WorldPosition - a2).Unit
            Direction = Vector2.new(Unit.X, Unit.Z)
        end
    end

    return Direction
end

function u0.new(a1, a2, a3)
    -- Line: 77
    -- upvalues: CreateSettings (val), u0 (val)
    -- types: a1: userdata, a2: userdata?, a3: userdata?
    if a3 == nil then
        for k, v in pairs(a1:GetDescendants()) do
            if v:IsA("Bone") then
                table.insert(
                    {},
                    v
                )
            end
        end
    end

    os.time()

    return (setmetatable(
        {
            _time = 0,
            _instance = a1,
            _bones = a3,
            _connections = {},
            _noise = {},
            _settings = CreateSettings(a2),
        },
        u0
    ))
end

function u0:Update() -- Line: 100; upvalues: u5 (val), noise (val), GetDirection (val), new (val), Gerstner (val)
    local WorldPosition, X, Z, _settings, v1, v2
    local v3 = self

    for k, v in pairs(self._bones) do
        WorldPosition = v.WorldPosition
        _settings = v3._settings

        if _settings.Direction ~= u5 then
            v1 = GetDirection(_settings, WorldPosition)
        else
            v2 = v3._noise[v]
            X = v2 and v3._noise[v].X
            Z = v2 and v3._noise[v].Z

            if not v2 then
                v3._noise[v] = {}
                X = noise(WorldPosition.X / 1, WorldPosition.Z / 1, 1)
                Z = noise(WorldPosition.X / 1, WorldPosition.Z / 1, 0)
                v3._noise[v].X = X
                v3._noise[v].Z = Z
            end

            v1 = Vector2.new(X, Z)
        end

        v.Transform = new((Gerstner(WorldPosition, _settings.WaveLength, v1, _settings.Steepness, _settings.Gravity, v3._time)))
    end
end

function u0:Refresh() -- Line: 132; upvalues: u3 (val)
    for k, v in pairs(self._bones) do
        v.Transform = u3
    end
end

function u0.UpdateSettings(a1, a2) -- Line: 138; upvalues: CreateSettings (val)
    a1._settings = CreateSettings(a2, a1._settings)
end

function u0.ConnectHeartbeat(a1) -- Line: 142; upvalues: Heartbeat (val), LocalPlayer (val)
    local v1 = Heartbeat:Connect(function() -- Line: 143; upvalues: LocalPlayer (upval), a1 (val)
        if not game:IsLoaded() then
            return
        end

        local Character = LocalPlayer.Character
        local _settings = a1._settings

        if Character
            and not ((Character.PrimaryPart.Position - a1._instance.Position).Magnitude
                < _settings.MaxDistance) then
            a1:Refresh()
            return
        end

        a1._time = DateTime.now().UnixTimestampMillis / 1000 / _settings.TimeModifier
        a1:Update()
    end)
    table.insert(a1._connections, v1)

    return v1
end

function u0.Destroy(a1) -- Line: 159
    a1._instance = nil

    for k, v in pairs(a1._connections) do
        pcall(function() -- Line: 162; upvalues: v (val)
            v:Disconnect()
        end)
    end

    a1._bones = {}
    a1._settings = {}
end

function u0.GerstnerPoint(a1, a2)
    -- Line: 172
    -- upvalues: u5 (val), noise (val), GetDirection (val), new (val), Gerstner (val)
    -- types: a1: table, a2: vector
    local _settings = a1._settings
    local v1 = new((Gerstner(a2, _settings.WaveLength, if _settings.Direction ~= u5 then GetDirection(_settings, a2) else Vector2.new(noise(a2.X / 1, a2.Z / 1, 1), noise(a2.X / 1, a2.Z / 1, 0)), _settings.Steepness, _settings.Gravity, a1._time)))

    return v1, a2 + v1
end

return u0