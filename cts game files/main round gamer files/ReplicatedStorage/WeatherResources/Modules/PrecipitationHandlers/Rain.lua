-- Script path: game:GetService("ReplicatedStorage").WeatherResources.Modules.PrecipitationHandlers.Rain
-- Decompile time: 135.32 ms

local new_4, v1, v2, v3
local v4 = Color3.new(1, 1, 1)
local v5 = NumberSequence.new(10)
local v6 = NumberRange.new(0.8)
local v7 = NumberSequence.new({NumberSequenceKeypoint.new(0, 5.33, 2.75), (NumberSequenceKeypoint.new(1, 5.33, 2.75))})
local v8 = NumberRange.new(0.8)
local v9 = NumberRange.new(0, 360)
local v10 = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0),
    NumberSequenceKeypoint.new(0.4, 3),
    (NumberSequenceKeypoint.new(1, 0)),
})
local v11 = NumberRange.new(0.1, 0.15)
local v12 = NumberRange.new(0, 360)
local v13 = Vector2.new(10, 10)
local v14 = {
    Vector3.new(0.1414213627576828, 0, 0.1414213627576828),
    Vector3.new(-0.1414213627576828, 0, 0.1414213627576828),
    Vector3.new(-0.1414213627576828, 0, -0.1414213627576828),
    Vector3.new(0.1414213627576828, 0, -0.1414213627576828),
    Vector3.new(0.4000000059604645, 0, 0),
    Vector3.new(0.2828427255153656, 0, 0.2828427255153656),
    Vector3.new(2.4492937051703357e-17, 0, 0.4000000059604645),
    Vector3.new(-0.2828427255153656, 0, 0.2828427255153656),
    Vector3.new(-0.4000000059604645, 0, 4.8985874103406714e-17),
    Vector3.new(-0.2828427255153656, 0, -0.2828427255153656),
    Vector3.new(-7.347880453766517e-17, 0, -0.4000000059604645),
    Vector3.new(0.2828427255153656, 0, -0.2828427255153656),
    Vector3.new(0.6000000238418579, 0, 0),
    Vector3.new(0.485410213470459, 0, 0.35267114639282227),
    Vector3.new(0.18541020154953003, 0, 0.5706339478492737),
    Vector3.new(-0.18541020154953003, 0, 0.5706339478492737),
    Vector3.new(-0.485410213470459, 0, 0.35267114639282227),
    Vector3.new(-0.6000000238418579, 0, 7.347881115511007e-17),
    Vector3.new(-0.485410213470459, 0, -0.35267114639282227),
    Vector3.new(-0.18541020154953003, 0, -0.5706339478492737),
    Vector3.new(0.18541020154953003, 0, -0.5706339478492737),
    Vector3.new(0.485410213470459, 0, -0.35267114639282227),
    Vector3.new(0.7727406620979309, 0, 0.2070552408695221),
    Vector3.new(0.5656854510307312, 0, 0.5656854510307312),
    Vector3.new(0.2070552408695221, 0, 0.7727406620979309),
    Vector3.new(-0.2070552408695221, 0, 0.7727406620979309),
    Vector3.new(-0.5656854510307312, 0, 0.5656854510307312),
    Vector3.new(-0.7727406620979309, 0, 0.2070552408695221),
    Vector3.new(-0.7727406620979309, 0, -0.2070552408695221),
    Vector3.new(-0.5656854510307312, 0, -0.5656854510307312),
    Vector3.new(-0.2070552408695221, 0, -0.7727406620979309),
    Vector3.new(0.2070552408695221, 0, -0.7727406620979309),
    Vector3.new(0.5656854510307312, 0, -0.5656854510307312),
    (Vector3.new(0.7727406620979309, 0, -0.2070552408695221)),
}
local u93 = {None = 0, Whitelist = 1, Blacklist = 2, Function = 3}
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local NumberValue = Instance.new("NumberValue")
NumberValue.Value = 1
local u113 = {}
local u114 = true
local unit = Vector3.new(0, -1, 0)
local u116 = nil
local None = u93.None
local u118 = nil
local u119 = nil
local u120 = 1
local u121 = 1
local u122 = 0
local u123 = 0
local u124 = 0
local new = Vector3.new
local u130 = NumberSequenceKeypoint.new(0, 1, 0)
local u135 = NumberSequenceKeypoint.new(1, 1, 0)
local u136 = {}

for k, v in pairs(v14) do
    table.insert(u136, v * 35)
end

table.sort(
    u136,
    function(a1, a2) -- Line: 152
        return a1.magnitude < a2.magnitude
    end
)

local u157 = Instance.new("SoundGroup")
u157.Name = "__RainSoundGroup"
u157.Volume = 0.2
u157.Archivable = false
local Sound = Instance.new("Sound")
Sound.Name = "RainSound"
Sound.Volume = u124
Sound.SoundId = "rbxassetid://1516791621"
Sound.Looped = true
Sound.SoundGroup = u157
Sound.Parent = u157
Sound.Archivable = false
local u173 = Instance.new("Part")
u173.Transparency = 1
u173.Anchored = true
u173.CanCollide = false
u173.Locked = false
u173.Archivable = false
u173.TopSurface = Enum.SurfaceType.Smooth
u173.BottomSurface = Enum.SurfaceType.Smooth
u173.Name = "__RainEmitter"
u173.Size = Vector3.new(0.05000000074505806, 0.05000000074505806, 0.05000000074505806)
u173.Archivable = false
local ParticleEmitter = Instance.new("ParticleEmitter")
ParticleEmitter.Name = "RainStraight"
ParticleEmitter.LightEmission = 0.05
ParticleEmitter.LightInfluence = 0.9
ParticleEmitter.Size = v5
ParticleEmitter.Texture = "rbxassetid://1822883048"
ParticleEmitter.LockedToPart = false
ParticleEmitter.Enabled = false
ParticleEmitter.Lifetime = v6
ParticleEmitter.Rate = 600
ParticleEmitter.Speed = NumberRange.new(60)
ParticleEmitter.EmissionDirection = Enum.NormalId.Bottom
ParticleEmitter.Parent = u173
local ParticleEmitter_2 = Instance.new("ParticleEmitter")
ParticleEmitter_2.Name = "RainTopDown"
ParticleEmitter_2.LightEmission = 0.05
ParticleEmitter_2.LightInfluence = 0.9
ParticleEmitter_2.Size = v7
ParticleEmitter_2.Texture = "rbxassetid://1822856633"
ParticleEmitter_2.LockedToPart = false
ParticleEmitter_2.Enabled = false
ParticleEmitter_2.Rotation = v9
ParticleEmitter_2.Lifetime = v8
ParticleEmitter_2.Rate = 600
ParticleEmitter_2.Speed = NumberRange.new(60)
ParticleEmitter_2.EmissionDirection = Enum.NormalId.Bottom
ParticleEmitter_2.Parent = u173
local u219 = {}
local u220 = {}

for i = 1, 20 do
    v9 = Instance.new("Attachment")
    v9.Name = "__RainSplashAttachment"
    v8 = Instance.new("ParticleEmitter")
    v8.LightEmission = 0.05
    v8.LightInfluence = 0.9
    v8.Size = v10
    v8.Texture = "rbxassetid://1822856633"
    v8.Rotation = v12
    v8.Lifetime = v11
    new_4 = NumberSequence.new
    v1 = {}
    v2 = NumberSequenceKeypoint.new(0.25, 0.6, 0)
    v3 = NumberSequenceKeypoint.new(0.75, 0.6, 0)
    v1[1] = u130
    v1[2] = v2
    v1[3] = v3
    v1[4] = u135
    v8.Transparency = new_4(v1)
    v8.Enabled = false
    v8.Rate = 0
    v8.Speed = NumberRange.new(0)
    v8.Name = "RainSplash"
    v8.Parent = v9
    v9.Archivable = false

    table.insert(u219, v9)

    v9 = Instance.new("Attachment")
    v9.Name = "__RainOccludedAttachment"
    v8 = u173.RainStraight:Clone()
    v8.Speed = NumberRange.new(70, 100)
    v8.SpreadAngle = v13
    v8.LockedToPart = false
    v8.Enabled = false
    v8.Parent = v9
    v8 = u173.RainTopDown:Clone()
    v8.Speed = NumberRange.new(70, 100)
    v8.SpreadAngle = v13
    v8.LockedToPart = false
    v8.Enabled = false
    v8.Parent = v9
    v9.Archivable = false

    table.insert(u220, v9)
end

local u316 = {u173}
local u319 = {}

u319[u93.None] = function(a1, a2) -- Line: 269; upvalues: u173 (ref), Players (val), u316 (val)
    return workspace:FindPartOnRayWithIgnoreList(
        a1,
        a2 and {u173, Players.LocalPlayer and Players.LocalPlayer.Character} or u316
    )
end

u319[u93.Blacklist] = function(a1) -- Line: 272; upvalues: u118 (ref)
    return workspace:FindPartOnRayWithIgnoreList(a1, u118)
end

u319[u93.Whitelist] = function(a1) -- Line: 275; upvalues: u118 (ref)
    return workspace:FindPartOnRayWithWhitelist(a1, u118)
end

u319[u93.Function] = function(a1) -- Line: 278; upvalues: u316 (val), u119 (ref)
    local v1, v2, v3, v4
    local v5 = a1.Origin + a1.Direction
    local v6 = a1

    while 0.001 < v6.Direction.magnitude do
        v1, v2, v3, v4 = workspace:FindPartOnRayWithIgnoreList(v6, u316)

        if v1 and not u119(v1) then
            v4 = v2 + v6.Direction.Unit * 0.001
            v6 = Ray.new(v4, v5 - v4)
            continue
        end

        return v1, v2, v3, v4
    end
end

local u343 = u319[None]

local function connectLoop()
    -- Line: 293
    -- upvalues: u113 (ref), RunService (val), u343 (ref), unit (ref), u116 (ref), u124 (ref), u114 (ref)
    -- upvalues: TweenService (val), Sound (val), u173 (ref), new (val), u130 (val), u120 (ref), u135 (val), u121 (ref)
    -- upvalues: u220 (ref), u136 (val), u123 (ref), u219 (ref), u122 (ref)
    local u1 = Random.new()
    local u2 = true
    local u3 = 6

    table.insert(
        u113,
        (RunService.RenderStepped:connect(function()
            -- Line: 300
            -- upvalues: u343 (upval), unit (upval), u116 (upval), u124 (upval), u114 (upval), TweenService (upval)
            -- upvalues: Sound (upval), u3 (ref), u173 (upval), new (upval), u2 (ref)
            local v1 = u343(Ray.new(workspace.CurrentCamera.CFrame.p, -unit * 1000), true)

            if u116 and not (workspace.CurrentCamera.CFrame.p.y <= u116) then
                u173.RainStraight.Enabled = false
                u173.RainTopDown.Enabled = false
                u2 = true

                return
            end

            if v1 then
                u173.RainStraight.Enabled = false
                u173.RainTopDown.Enabled = false
                u2 = true

                return
            end

            if u124 < 1 and not u114 then
                u124 = 1
                TweenService:Create(
                    Sound,
                    TweenInfo.new(0.5),
                    {Volume = 1}
                ):Play()
            end

            u3 = 6
            local v2 = math.abs((workspace.CurrentCamera.CFrame.lookVector:Dot(unit)))
            local p = workspace.CurrentCamera.CFrame.p
            local v3 = workspace.CurrentCamera.CFrame.lookVector:Cross(-unit)
            v3 = 0.001 < v3.magnitude and v3.unit or -unit
            local unit_3 = unit:Cross(v3).unit
            local v4 = u173
            local v5 = (1 - v2) * 60 + 40
            v4.Size = new(40, 40, v5)
            u173.CFrame = (CFrame.new(p.x, p.y, p.z, v3.x, -unit.x, unit_3.x, v3.y, -unit.y, unit_3.y, v3.z, -unit.z, unit_3.z))
                + (1 - v2) * workspace.CurrentCamera.CFrame.lookVector * u173.Size.Z
                    / 3
                - v2 * unit * 20
            u173.RainStraight.Enabled = true
            u173.RainTopDown.Enabled = true
            u2 = false
        end))
    )

    local Stepped = RunService:IsRunning() and RunService.Stepped or RunService.RenderStepped
    table.insert(
        u113,
        (Stepped:connect(function()
            -- Line: 353
            -- upvalues: u3 (ref), unit (upval), u130 (upval), u120 (upval), u135 (upval), u121 (upval), u2 (ref)
            -- upvalues: u220 (upval), u114 (upval), u116 (upval), u136 (upval), u343 (upval), u124 (upval)
            -- upvalues: TweenService (upval), Sound (upval), u173 (upval), u123 (upval), u219 (upval), u1 (val)
            -- upvalues: new (upval), u122 (upval)
            local Y, Y_2, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11
            u3 = u3 + 1

            if u3 >= 6 then
                v1 = math.abs((workspace.CurrentCamera.CFrame.lookVector:Dot(unit)))
                v2 = NumberSequence.new({
                    u130,
                    NumberSequenceKeypoint.new(0.25, (1 - v1) * u120 + v1, 0),
                    NumberSequenceKeypoint.new(0.75, (1 - v1) * u120 + v1, 0),
                    u135,
                })
                v7 = NumberSequence.new({
                    u130,
                    NumberSequenceKeypoint.new(0.25, v1 * u121 + (1 - v1), 0),
                    NumberSequenceKeypoint.new(0.75, v1 * u121 + (1 - v1), 0),
                    u135,
                })
                v1 = (workspace.Camera.CFrame:inverse())
                    * (workspace.Camera.CFrame.p - unit)
                v8 = NumberRange.new((math.deg((math.atan2(-v1.x, v1.y)))))

                if not u2 then
                    u173.RainStraight.Transparency = v2
                    u173.RainStraight.Rotation = v8
                    u173.RainTopDown.Transparency = v7
                else
                    for k, v in pairs(u220) do
                        v.RainStraight.Transparency = v2
                        v.RainStraight.Rotation = v8
                        v.RainTopDown.Transparency = v7
                    end

                    if not u114 then
                        local magnitude, v12, v13
                        v1 = 0

                        if not u116 then
                            magnitude = 35
                            v12 = -unit * 1000
                            v13 = #u136

                            for i = 1, v13 do
                                if not u343(Ray.new(workspace.CurrentCamera.CFrame * u136[i], v12), true) then
                                    magnitude = u136[i].magnitude
                                    break
                                end
                            end

                            v1 = 1 - magnitude / 35
                        elseif workspace.CurrentCamera.CFrame.p.y <= u116 then
                            magnitude = 35
                            v12 = -unit * 1000
                            v13 = #u136

                            for j = 1, v13 do
                                if not u343(Ray.new(workspace.CurrentCamera.CFrame * u136[j], v12), true) then
                                    magnitude = u136[j].magnitude
                                    break
                                end
                            end

                            v1 = 1 - magnitude / 35
                        end

                        if 0.01 < (math.abs(v1 - u124)) then
                            TweenService:Create(
                                Sound,
                                TweenInfo.new(1),
                                {Volume = v1}
                            ):Play()
                        end
                    end
                end

                u3 = 0
            end

            local p = workspace.CurrentCamera.CFrame.p
            v2 = workspace.CurrentCamera.CFrame.lookVector:Cross(-unit)
            v2 = 0.001 < v2.magnitude and v2.unit or -unit
            local unit_3 = unit:Cross(v2).unit
            v8 = CFrame.new(p.x, p.y, p.z, v2.x, -unit.x, unit_3.x, v2.y, -unit.y, unit_3.y, v2.z, -unit.z, unit_3.z)
            v7 = unit * 550
            local v14 = u123

            for k2 = 1, v14 do
                v2 = u219[k2]
                v1 = u220[k2]
                v9 = u1:NextNumber(-100, 100)
                v10 = u1:NextNumber(-100, 100)
                v11, v3, v4 = u343(Ray.new(v8 * new(v9, 500, v10), v7))

                if v11 then
                    v2.Position = v3 + v4 * 0.5
                    v2.RainSplash:Emit(1)

                    if u2 then
                        v5 = v3 - unit * 50

                        if u116 then
                            Y = v5.Y

                            if u116 < Y and unit.Y < 0 then
                                v5 = v5 + unit * (u116 - v5.Y) / unit.Y
                            end
                        end

                        v1.CFrame = v8 - v8.p + v5
                        v1.RainStraight:Emit(u122)
                        v1.RainTopDown:Emit(u122)
                    end
                elseif u2 then
                    v6 = u1:NextNumber(20, 100)
                    v5 = v8 * new(v9, v6, v10)

                    if u116 then
                        Y_2 = v5.Y

                        if u116 < Y_2 and unit.Y < 0 then
                            v5 = v5 + unit * (u116 - v5.Y) / unit.Y
                        end
                    end

                    v1.CFrame = v8 - v8.p + v5
                    v1.RainStraight:Emit(u122)
                    v1.RainTopDown:Emit(u122)
                end
            end
        end))
    )
end

local function disconnectLoop() -- Line: 481; upvalues: u113 (ref)
    if #u113 > 0 then
        for k, v in pairs(u113) do
            v:disconnect()
        end

        u113 = {}
    end
end

local function disableSound(a1) -- Line: 491; upvalues: u124 (ref), TweenService (val), Sound (val)
    u124 = 0
    local u8 = TweenService:Create(
        Sound,
        a1,
        {Volume = 0}
    )

    u8.Completed:connect(function(a1) -- Line: 495; upvalues: Sound (upval), u8 (val)
        if a1 == Enum.PlaybackState.Completed then
            Sound:Stop()
        end

        u8:Destroy()
    end)

    u8:Play()
end

local function disable() -- Line: 505; upvalues: disconnectLoop (val), u173 (ref), u114 (ref), disableSound (val)
    disconnectLoop()

    u173.RainStraight.Enabled = false
    u173.RainTopDown.Enabled = false
    u173.Size = Vector3.new(0.05000000074505806, 0.05000000074505806, 0.05000000074505806)

    if not u114 then
        disableSound(TweenInfo.new(1))
    end
end

local function makeProperty(a1, a2, a3) -- Line: 519
    local v1 = Instance.new(a1)

    if a2 then
        v1.Value = a2
    end

    v1.Changed:connect(a3)
    a3(v1.Value)

    return v1
end

local function v15(a1) -- Line: 529; upvalues: u173 (ref), u219 (ref), u220 (ref)
    local v1 = ColorSequence.new(a1)
    u173.RainStraight.Color = v1
    u173.RainTopDown.Color = v1

    for k, v in pairs(u219) do
        v.RainSplash.Color = v1
    end

    for k2, i in pairs(u220) do
        i.RainStraight.Color = v1
        i.RainTopDown.Color = v1
    end
end

local u396 = Instance.new("Color3Value")

if v4 then
    u396.Value = v4
end

u396.Changed:connect(v15)
v15(u396.Value)

local function updateTransparency(a1)
    -- Line: 546
    -- upvalues: NumberValue (val), u120 (ref), u121 (ref), u130 (val), u135 (val), u219 (ref)
    local v1 = (1 - a1) * (1 - NumberValue.Value)
    local v2 = 1 - v1
    u120 = 0.7 * v1 + v2
    u121 = 0.85 * v1 + v2
    local new = NumberSequence.new
    local v3 = {}
    local v4 = NumberSequenceKeypoint.new(0.25, v1 * 0.6 + v2, 0)
    local v5 = NumberSequenceKeypoint.new(0.75, v1 * 0.6 + v2, 0)
    v3[1] = u130
    v3[2] = v4
    v3[3] = v5
    v3[4] = u135
    local v6 = new(v3)

    for k, v in pairs(u219) do
        v.RainSplash.Transparency = v6
    end
end

local NumberValue_2 = Instance.new("NumberValue")
NumberValue_2.Value = 0

NumberValue_2.Changed:connect(updateTransparency)
updateTransparency(NumberValue_2.Value)
NumberValue.Changed:connect(updateTransparency)

local u442 = Instance.new("NumberValue")
u442.Value = 1

u442.Changed:connect(function(a1) -- Line: 569; upvalues: u173 (ref)
    u173.RainStraight.Speed = NumberRange.new(a1 * 60)
    u173.RainTopDown.Speed = NumberRange.new(a1 * 60)
end)

local Value = u442.Value
u173.RainStraight.Speed = NumberRange.new(Value * 60)
u173.RainTopDown.Speed = NumberRange.new(Value * 60)
local u464 = Instance.new("NumberValue")
u464.Value = 1

u464.Changed:connect(function(a1) -- Line: 576; upvalues: u173 (ref), u122 (ref), u123 (ref)
    u173.RainStraight.Rate = 600 * a1
    u173.RainTopDown.Rate = 600 * a1
    u122 = math.ceil(2 * a1)
    u123 = 20 * a1
end)

local Value_2 = u464.Value
u173.RainStraight.Rate = 600 * Value_2
u173.RainTopDown.Rate = 600 * Value_2
u122 = (math.ceil(2 * Value_2))
u123 = 20 * Value_2

local function v16(a1) -- Line: 586; upvalues: u173 (ref), u220 (ref), u219 (ref)
    u173.RainStraight.LightEmission = a1
    u173.RainTopDown.LightEmission = a1

    for k, v in pairs(u220) do
        v.RainStraight.LightEmission = a1
        v.RainTopDown.LightEmission = a1
    end

    for k2, i in pairs(u219) do
        i.RainSplash.LightEmission = a1
    end
end

local u490 = Instance.new("NumberValue")
u490.Value = 0.05

u490.Changed:connect(v16)
v16(u490.Value)

function v2(a1) -- Line: 601; upvalues: u173 (ref), u220 (ref), u219 (ref)
    u173.RainStraight.LightInfluence = a1
    u173.RainTopDown.LightInfluence = a1

    for k, v in pairs(u220) do
        v.RainStraight.LightInfluence = a1
        v.RainTopDown.LightInfluence = a1
    end

    for k2, i in pairs(u219) do
        i.RainSplash.LightInfluence = a1
    end
end

local u504 = Instance.new("NumberValue")
u504.Value = 0.9

u504.Changed:connect(v2)
v2(u504.Value)

local u519 = Instance.new("Vector3Value")
u519.Value = Vector3.new(0, -1, 0)

u519.Changed:connect(function(a1) -- Line: 616; upvalues: unit (ref)
    if 0.001 < a1.magnitude then
        unit = a1.unit
    end
end)

local Value_3 = u519.Value

if 0.001 < Value_3.magnitude then
    unit = Value_3.unit
end

v5 = {
    CollisionMode = u93,
    Enable = function(a1, a2)
        -- Line: 626
        -- upvalues: disconnectLoop (val), u173 (ref), u219 (ref), u220 (ref), RunService (val), u157 (val)
        -- upvalues: connectLoop (val), TweenService (val), NumberValue (val), Sound (val), u114 (ref)
        local v1

        if a2 ~= nil and typeof(a2) ~= "TweenInfo" then
            error("bad argument #1 to 'Enable' (TweenInfo expected, got " .. (typeof(a2)) .. ")", 2)
        end

        disconnectLoop()

        u173.RainStraight.Enabled = true
        u173.RainTopDown.Enabled = true
        u173.Parent = workspace.CurrentCamera

        for i = 1, 20 do
            v1 = u219[i]
            v1.Parent = workspace.Terrain
            v1 = u220[i]
            v1.Parent = workspace.Terrain
        end

        if RunService:IsRunning() then
            u157.Parent = game:GetService("SoundService")
        end

        connectLoop()

        if not a2 then
            NumberValue.Value = 0
        else
            TweenService:Create(
                NumberValue,
                a2,
                {Value = 0}
            ):Play()
        end

        if not Sound.Playing then
            Sound:Play()

            Sound.TimePosition = math.random() * Sound.TimeLength
        end

        u114 = false
    end,
    Disable = function(a1, a2)
        -- Line: 664
        -- upvalues: TweenService (val), NumberValue (val), disconnectLoop (val), u173 (ref), u114 (ref)
        -- upvalues: disableSound (val)
        if a2 ~= nil and typeof(a2) ~= "TweenInfo" then
            error("bad argument #1 to 'Disable' (TweenInfo expected, got " .. (typeof(a2)) .. ")", 2)
        end

        if not a2 then
            NumberValue.Value = 1
            disconnectLoop()

            u173.RainStraight.Enabled = false
            u173.RainTopDown.Enabled = false
            u173.Size = Vector3.new(0.05000000074505806, 0.05000000074505806, 0.05000000074505806)

            if not u114 then
                disableSound(TweenInfo.new(1))
            end
        else
            local u21 = TweenService:Create(
                NumberValue,
                a2,
                {Value = 1}
            )
            u21.Completed:connect(function(a1)
                -- Line: 672
                -- upvalues: disconnectLoop (upval), u173 (upval), u114 (upval), disableSound (upval), u21 (val)
                if a1 == Enum.PlaybackState.Completed then
                    disconnectLoop()

                    u173.RainStraight.Enabled = false
                    u173.RainTopDown.Enabled = false
                    u173.Size = Vector3.new(0.05000000074505806, 0.05000000074505806, 0.05000000074505806)

                    if not u114 then
                        disableSound(TweenInfo.new(1))
                    end
                end

                u21:Destroy()
            end)

            u21:Play()
            disableSound(a2)
        end

        u114 = true
    end,
    SetColor = function(a1, a2, a3) -- Line: 691; upvalues: TweenService (val), u396 (val)
        if typeof(a2) ~= "Color3" then
            error("bad argument #1 to 'SetColor' (Color3 expected, got " .. (typeof(a2)) .. ")", 2)
        elseif a3 ~= nil and typeof(a3) ~= "TweenInfo" then
            error("bad argument #2 to 'SetColor' (TweenInfo expected, got " .. (typeof(a3)) .. ")", 2)
        end

        if a3 then
            TweenService:Create(
                u396,
                a3,
                {Value = a2}
            ):Play()
            return
        end

        u396.Value = a2
    end,
}

local function makeRatioSetter(a1, a2) -- Line: 707; upvalues: TweenService (val)
    return function(a1_2, a2_2, a3) -- Line: 709; upvalues: a1 (val), TweenService (upval), a2 (val)
        if typeof(a2_2) ~= "number" then
            error("bad argument #1 to '" .. a1 .. "' (number expected, got " .. (typeof(a2_2)) .. ")", 2)
        elseif a3 ~= nil and typeof(a3) ~= "TweenInfo" then
            error("bad argument #2 to '" .. a1 .. "' (TweenInfo expected, got " .. (typeof(a3)) .. ")", 2)
        end

        local v1 = math.clamp(a2_2, 0, 1)

        if a3 then
            TweenService:Create(
                a2,
                a3,
                {Value = v1}
            ):Play()
            return
        end

        a2.Value = v1
    end
end

local u560 = "SetTransparency"

function v5.SetTransparency(a1, a2, a3) -- Line: 709; upvalues: u560 (val), TweenService (val), NumberValue_2 (val)
    if typeof(a2) ~= "number" then
        error("bad argument #1 to '" .. u560 .. "' (number expected, got " .. (typeof(a2)) .. ")", 2)
    elseif a3 ~= nil and typeof(a3) ~= "TweenInfo" then
        error("bad argument #2 to '" .. u560 .. "' (TweenInfo expected, got " .. (typeof(a3)) .. ")", 2)
    end

    local v1 = math.clamp(a2, 0, 1)

    if a3 then
        TweenService:Create(
            NumberValue_2,
            a3,
            {Value = v1}
        ):Play()
        return
    end

    NumberValue_2.Value = v1
end

local u563 = "SetSpeedRatio"

function v5.SetSpeedRatio(a1, a2, a3) -- Line: 709; upvalues: u563 (val), TweenService (val), u442 (val)
    if typeof(a2) ~= "number" then
        error("bad argument #1 to '" .. u563 .. "' (number expected, got " .. (typeof(a2)) .. ")", 2)
    elseif a3 ~= nil and typeof(a3) ~= "TweenInfo" then
        error("bad argument #2 to '" .. u563 .. "' (TweenInfo expected, got " .. (typeof(a3)) .. ")", 2)
    end

    local v1 = math.clamp(a2, 0, 1)

    if a3 then
        TweenService:Create(
            u442,
            a3,
            {Value = v1}
        ):Play()
        return
    end

    u442.Value = v1
end

local u566 = "SetIntensityRatio"

function v5.SetIntensityRatio(a1, a2, a3) -- Line: 709; upvalues: u566 (val), TweenService (val), u464 (val)
    if typeof(a2) ~= "number" then
        error("bad argument #1 to '" .. u566 .. "' (number expected, got " .. (typeof(a2)) .. ")", 2)
    elseif a3 ~= nil and typeof(a3) ~= "TweenInfo" then
        error("bad argument #2 to '" .. u566 .. "' (TweenInfo expected, got " .. (typeof(a3)) .. ")", 2)
    end

    local v1 = math.clamp(a2, 0, 1)

    if a3 then
        TweenService:Create(
            u464,
            a3,
            {Value = v1}
        ):Play()
        return
    end

    u464.Value = v1
end

local u569 = "SetLightEmission"

function v5.SetLightEmission(a1, a2, a3) -- Line: 709; upvalues: u569 (val), TweenService (val), u490 (val)
    if typeof(a2) ~= "number" then
        error("bad argument #1 to '" .. u569 .. "' (number expected, got " .. (typeof(a2)) .. ")", 2)
    elseif a3 ~= nil and typeof(a3) ~= "TweenInfo" then
        error("bad argument #2 to '" .. u569 .. "' (TweenInfo expected, got " .. (typeof(a3)) .. ")", 2)
    end

    local v1 = math.clamp(a2, 0, 1)

    if a3 then
        TweenService:Create(
            u490,
            a3,
            {Value = v1}
        ):Play()
        return
    end

    u490.Value = v1
end

local u572 = "SetLightInfluence"

function v5.SetLightInfluence(a1, a2, a3) -- Line: 709; upvalues: u572 (val), TweenService (val), u504 (val)
    if typeof(a2) ~= "number" then
        error("bad argument #1 to '" .. u572 .. "' (number expected, got " .. (typeof(a2)) .. ")", 2)
    elseif a3 ~= nil and typeof(a3) ~= "TweenInfo" then
        error("bad argument #2 to '" .. u572 .. "' (TweenInfo expected, got " .. (typeof(a3)) .. ")", 2)
    end

    local v1 = math.clamp(a2, 0, 1)

    if a3 then
        TweenService:Create(
            u504,
            a3,
            {Value = v1}
        ):Play()
        return
    end

    u504.Value = v1
end

function v5.SetVolume(a1, a2, a3) -- Line: 734; upvalues: TweenService (val), u157 (val)
    if typeof(a2) ~= "number" then
        error("bad argument #1 to 'SetVolume' (number expected, got " .. (typeof(a2)) .. ")", 2)
    elseif a3 ~= nil and typeof(a3) ~= "TweenInfo" then
        error("bad argument #2 to 'SetVolume' (TweenInfo expected, got " .. (typeof(a3)) .. ")", 2)
    end

    if a3 then
        TweenService:Create(
            u157,
            a3,
            {Volume = a2}
        ):Play()
        return
    end

    u157.Volume = a2
end

function v5.SetDirection(a1, a2, a3) -- Line: 750; upvalues: TweenService (val), u519 (val)
    local v1

    if typeof(a2) ~= "Vector3" then
        error("bad argument #1 to 'SetDirection' (Vector3 expected, got " .. (typeof(a2)) .. ")", 2)
    elseif a3 ~= nil and typeof(a3) ~= "TweenInfo" then
        error("bad argument #2 to 'SetDirection' (TweenInfo expected, got " .. (typeof(a3)) .. ")", 2)
    end

    if 0 < a2.unit.magnitude then
        v1 = a2
    else
        warn("Attempt to set rain direction to a zero-length vector, falling back on default direction = (" .. (tostring((Vector3.new(0, -1, 0)))) .. ")")

        v1 = Vector3.new(0, -1, 0)
    end

    if a3 then
        TweenService:Create(
            u519,
            a3,
            {Value = v1}
        ):Play()
        return
    end

    u519.Value = v1
end

function v5.SetCeiling(a1, a2) -- Line: 771; upvalues: u116 (ref)
    if a2 ~= nil and typeof(a2) ~= "number" then
        error("bad argument #1 to 'SetCeiling' (number expected, got " .. (typeof(a2)) .. ")", 2)
    end

    u116 = a2
end

function v5.SetStraightTexture(a1, a2) -- Line: 781; upvalues: u173 (ref), u220 (ref)
    if typeof(a2) ~= "string" then
        error("bad argument #1 to 'SetStraightTexture' (string expected, got " .. (typeof(a2)) .. ")", 2)
    end

    u173.RainStraight.Texture = a2

    for k, v in pairs(u220) do
        v.RainStraight.Texture = a2
    end
end

function v5.SetTopDownTexture(a1, a2) -- Line: 795; upvalues: u173 (ref), u220 (ref)
    if typeof(a2) ~= "string" then
        error("bad argument #1 to 'SetStraightTexture' (string expected, got " .. (typeof(a2)) .. ")", 2)
    end

    u173.RainTopDown.Texture = a2

    for k, v in pairs(u220) do
        v.RainTopDown.Texture = a2
    end
end

function v5.SetSplashTexture(a1, a2) -- Line: 809; upvalues: u219 (ref)
    if typeof(a2) ~= "string" then
        error("bad argument #1 to 'SetStraightTexture' (string expected, got " .. (typeof(a2)) .. ")", 2)
    end

    for k, v in pairs(u219) do
        v.RainSplash.Texture = a2
    end
end

function v5.SetSoundId(a1, a2) -- Line: 821; upvalues: Sound (val)
    if typeof(a2) ~= "string" then
        error("bad argument #1 to 'SetSoundId' (string expected, got " .. (typeof(a2)) .. ")", 2)
    end

    Sound.SoundId = a2
end

function v5.SetCollisionMode(a1, a2, a3)
    -- Line: 831
    -- upvalues: u93 (val), u118 (ref), u119 (ref), u173 (ref), None (ref), u343 (ref), u319 (val)
    if a2 == u93.None then
        u118 = nil
        u119 = nil
    else
        local v1

        if a2 == u93.Blacklist then
            if typeof(a3) == "Instance" then
                u118 = {a3, u173}
            elseif typeof(a3) ~= "table" then
                error("bad argument #2 to 'SetCollisionMode (Instance or array of Instance expected, got " .. (typeof(a3)) .. ")'", 2)
            else
                v1 = #a3

                for k = 1, v1 do
                    if typeof(a3[k]) ~= "Instance" then
                        error("bad argument #2 to 'SetCollisionMode' (blacklist contained a " .. (typeof(a3[k])) .. " on index " .. (tostring(k)) .. " which is not an Instance)", 2)
                    end
                end

                u118 = {u173}
                v1 = #a3

                for n = 1, v1 do
                    table.insert(u118, a3[n])
                end
            end

            u119 = nil
        elseif a2 == u93.Whitelist then
            if typeof(a3) == "Instance" then
                u118 = {a3}
            elseif typeof(a3) ~= "table" then
                error("bad argument #2 to 'SetCollisionMode (Instance or array of Instance expected, got " .. (typeof(a3)) .. ")'", 2)
            else
                v1 = #a3

                for i = 1, v1 do
                    if typeof(a3[i]) ~= "Instance" then
                        error("bad argument #2 to 'SetCollisionMode' (whitelist contained a " .. (typeof(a3[i])) .. " on index " .. (tostring(i)) .. " which is not an Instance)", 2)
                    end
                end

                u118 = {}
                v1 = #a3

                for j = 1, v1 do
                    table.insert(u118, a3[j])
                end
            end

            u119 = nil
        elseif a2 ~= u93.Function then
            error("bad argument #1 to 'SetCollisionMode (Rain.CollisionMode expected, got " .. (typeof(a3)) .. ")'", 2)
        else
            if typeof(a3) ~= "function" then
                error("bad argument #2 to 'SetCollisionMode' (function expected, got " .. (typeof(a3)) .. ")", 2)
            end

            u118 = nil
            u119 = a3
        end
    end

    None = a2
    u343 = u319[a2]
end

return v5