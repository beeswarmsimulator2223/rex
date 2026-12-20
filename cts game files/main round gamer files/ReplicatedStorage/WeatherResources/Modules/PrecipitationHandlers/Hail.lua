-- Script path: game:GetService("ReplicatedStorage").WeatherResources.Modules.PrecipitationHandlers.Hail
-- Decompile time: 185.90 ms

local new_3, v1, v2, v3
local v4 = Color3.new(1, 1, 1)
local v5 = NumberSequence.new(0.5)
local v6 = NumberRange.new(0.7)
local v7 = NumberSequence.new(0.5)
local v8 = NumberRange.new(0.7)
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
local u83 = {None = 0, Whitelist = 1, Blacklist = 2, Function = 3}
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local NumberValue = Instance.new("NumberValue")
NumberValue.Value = 1
local u103 = {}
local u104 = true
local unit = Vector3.new(0, -1, 0)
local u106 = nil
local None = u83.None
local u108 = nil
local u109 = nil
local u110 = 1
local u111 = 1
local u112 = 0
local u113 = 0
local u114 = 0
local new = Vector3.new
local u120 = NumberSequenceKeypoint.new(0, 1, 0)
local u125 = NumberSequenceKeypoint.new(1, 1, 0)
local u126 = {}

for k, v in pairs(v14) do
    table.insert(u126, v * 35)
end

table.sort(
    u126,
    function(a1, a2) -- Line: 149
        return a1.magnitude < a2.magnitude
    end
)

local u147 = Instance.new("SoundGroup")
u147.Name = "__RainSoundGroup"
u147.Volume = 0.2
u147.Archivable = false
local Sound = Instance.new("Sound")
Sound.Name = "RainSound"
Sound.Volume = u114
Sound.SoundId = "rbxassetid://0"
Sound.Looped = true
Sound.SoundGroup = u147
Sound.Parent = u147
Sound.Archivable = false
local u163 = Instance.new("Part")
u163.Transparency = 1
u163.Anchored = true
u163.CanCollide = false
u163.Locked = false
u163.Archivable = false
u163.TopSurface = Enum.SurfaceType.Smooth
u163.BottomSurface = Enum.SurfaceType.Smooth
u163.Name = "__RainEmitter"
u163.Size = Vector3.new(0.05000000074505806, 0.05000000074505806, 0.05000000074505806)
u163.Archivable = false
local ParticleEmitter = Instance.new("ParticleEmitter")
ParticleEmitter.Name = "RainStraight"
ParticleEmitter.LightEmission = 1
ParticleEmitter.LightInfluence = 0
ParticleEmitter.Size = v5
ParticleEmitter.Texture = "rbxassetid://99851851"
ParticleEmitter.LockedToPart = true
ParticleEmitter.Enabled = false
ParticleEmitter.Lifetime = v6
ParticleEmitter.Rate = 300
ParticleEmitter.Speed = NumberRange.new(130)
ParticleEmitter.EmissionDirection = Enum.NormalId.Bottom
ParticleEmitter.Parent = u163
local ParticleEmitter_2 = Instance.new("ParticleEmitter")
ParticleEmitter_2.Name = "RainTopDown"
ParticleEmitter_2.LightEmission = 1
ParticleEmitter_2.LightInfluence = 0
ParticleEmitter_2.Size = v7
ParticleEmitter_2.Texture = "rbxassetid://99851851"
ParticleEmitter_2.LockedToPart = true
ParticleEmitter_2.Enabled = false
ParticleEmitter_2.Rotation = v9
ParticleEmitter_2.Lifetime = v8
ParticleEmitter_2.Rate = 300
ParticleEmitter_2.Speed = NumberRange.new(130)
ParticleEmitter_2.EmissionDirection = Enum.NormalId.Bottom
ParticleEmitter_2.Parent = u163
local u209 = {}
local u210 = {}

for i = 1, 20 do
    v9 = Instance.new("Attachment")
    v9.Name = "__RainSplashAttachment"
    v8 = Instance.new("ParticleEmitter")
    v8.LightEmission = 1
    v8.LightInfluence = 0
    v8.Size = v10
    v8.Texture = "rbxassetid://0"
    v8.Rotation = v12
    v8.Lifetime = v11
    new_3 = NumberSequence.new
    v1 = {}
    v2 = NumberSequenceKeypoint.new(0, 0.6, 0)
    v3 = NumberSequenceKeypoint.new(1, 0.6, 0)
    v1[1] = u120
    v1[2] = v2
    v1[3] = v3
    v1[4] = u125
    v8.Transparency = new_3(v1)
    v8.Enabled = false
    v8.Rate = 0
    v8.Speed = NumberRange.new(0)
    v8.Name = "RainSplash"
    v8.Parent = v9
    v9.Archivable = false

    table.insert(u209, v9)

    v9 = Instance.new("Attachment")
    v9.Name = "__RainOccludedAttachment"
    v8 = u163.RainStraight:Clone()
    v8.Speed = NumberRange.new(70, 100)
    v8.SpreadAngle = v13
    v8.LockedToPart = false
    v8.Enabled = false
    v8.Parent = v9
    v8 = u163.RainTopDown:Clone()
    v8.Speed = NumberRange.new(70, 100)
    v8.SpreadAngle = v13
    v8.LockedToPart = false
    v8.Enabled = false
    v8.Parent = v9
    v9.Archivable = false

    table.insert(u210, v9)
end

local u306 = {u163}
local u309 = {}

u309[u83.None] = function(a1, a2) -- Line: 266; upvalues: u163 (ref), Players (val), u306 (val)
    return workspace:FindPartOnRayWithIgnoreList(
        a1,
        a2 and {u163, Players.LocalPlayer and Players.LocalPlayer.Character} or u306
    )
end

u309[u83.Blacklist] = function(a1) -- Line: 269; upvalues: u108 (ref)
    return workspace:FindPartOnRayWithIgnoreList(a1, u108)
end

u309[u83.Whitelist] = function(a1) -- Line: 272; upvalues: u108 (ref)
    return workspace:FindPartOnRayWithWhitelist(a1, u108)
end

u309[u83.Function] = function(a1) -- Line: 275; upvalues: u306 (val), u109 (ref)
    local v1, v2, v3, v4
    local v5 = a1.Origin + a1.Direction
    local v6 = a1

    while 0.001 < v6.Direction.magnitude do
        v1, v2, v3, v4 = workspace:FindPartOnRayWithIgnoreList(v6, u306)

        if v1 and not u109(v1) then
            v4 = v2 + v6.Direction.Unit * 0.001
            v6 = Ray.new(v4, v5 - v4)
            continue
        end

        return v1, v2, v3, v4
    end
end

local u333 = u309[None]

local function connectLoop()
    -- Line: 290
    -- upvalues: u103 (ref), RunService (val), u333 (ref), unit (ref), u106 (ref), u114 (ref), u104 (ref)
    -- upvalues: TweenService (val), Sound (val), u163 (ref), new (val), u120 (val), u110 (ref), u125 (val), u111 (ref)
    -- upvalues: u210 (ref), u126 (val), u113 (ref), u209 (ref), u112 (ref)
    local u1 = Random.new()
    local u2 = true
    local u3 = 6

    table.insert(
        u103,
        (RunService.RenderStepped:connect(function()
            -- Line: 297
            -- upvalues: u333 (upval), unit (upval), u106 (upval), u114 (upval), u104 (upval), TweenService (upval)
            -- upvalues: Sound (upval), u3 (ref), u163 (upval), new (upval), u2 (ref)
            local v1 = u333(Ray.new(workspace.CurrentCamera.CFrame.p, -unit * 1000), true)

            if u106 and not (workspace.CurrentCamera.CFrame.p.y <= u106) then
                u163.RainStraight.Enabled = false
                u163.RainTopDown.Enabled = false
                u2 = true

                return
            end

            if v1 then
                u163.RainStraight.Enabled = false
                u163.RainTopDown.Enabled = false
                u2 = true

                return
            end

            if u114 < 1 and not u104 then
                u114 = 1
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
            local v4 = u163
            local v5 = (1 - v2) * 0 + 100
            v4.Size = new(100, 100, v5)
            u163.CFrame = (CFrame.new(p.x, p.y, p.z, v3.x, -unit.x, unit_3.x, v3.y, -unit.y, unit_3.y, v3.z, -unit.z, unit_3.z))
                + (1 - v2) * workspace.CurrentCamera.CFrame.lookVector * u163.Size.Z
                    / 3
                - v2 * unit * 20
            u163.RainStraight.Enabled = true
            u163.RainTopDown.Enabled = true
            u2 = false
        end))
    )

    local Stepped = RunService:IsRunning() and RunService.Stepped or RunService.RenderStepped
    table.insert(
        u103,
        (Stepped:connect(function()
            -- Line: 350
            -- upvalues: u3 (ref), unit (upval), u120 (upval), u110 (upval), u125 (upval), u111 (upval), u2 (ref)
            -- upvalues: u210 (upval), u104 (upval), u106 (upval), u126 (upval), u333 (upval), u114 (upval)
            -- upvalues: TweenService (upval), Sound (upval), u163 (upval), u113 (upval), u209 (upval), u1 (val)
            -- upvalues: new (upval), u112 (upval)
            local Y, Y_2, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11
            u3 = u3 + 1

            if u3 >= 6 then
                v1 = math.abs((workspace.CurrentCamera.CFrame.lookVector:Dot(unit)))
                v2 = NumberSequence.new({
                    u120,
                    NumberSequenceKeypoint.new(0, (1 - v1) * u110 + v1, 0),
                    NumberSequenceKeypoint.new(1, (1 - v1) * u110 + v1, 0),
                    u125,
                })
                v7 = NumberSequence.new({
                    u120,
                    NumberSequenceKeypoint.new(0, v1 * u111 + (1 - v1), 0),
                    NumberSequenceKeypoint.new(1, v1 * u111 + (1 - v1), 0),
                    u125,
                })
                v1 = (workspace.Camera.CFrame:inverse())
                    * (workspace.Camera.CFrame.p - unit)
                v8 = NumberRange.new((math.deg((math.atan2(-v1.x, v1.y)))))

                if not u2 then
                    u163.RainStraight.Transparency = v2
                    u163.RainStraight.Rotation = v8
                    u163.RainTopDown.Transparency = v7
                else
                    for k, v in pairs(u210) do
                        v.RainStraight.Transparency = v2
                        v.RainStraight.Rotation = v8
                        v.RainTopDown.Transparency = v7
                    end

                    if not u104 then
                        local magnitude, v12, v13
                        v1 = 0

                        if not u106 then
                            magnitude = 35
                            v12 = -unit * 1000
                            v13 = #u126

                            for i = 1, v13 do
                                if not u333(Ray.new(workspace.CurrentCamera.CFrame * u126[i], v12), true) then
                                    magnitude = u126[i].magnitude
                                    break
                                end
                            end

                            v1 = 1 - magnitude / 35
                        elseif workspace.CurrentCamera.CFrame.p.y <= u106 then
                            magnitude = 35
                            v12 = -unit * 1000
                            v13 = #u126

                            for j = 1, v13 do
                                if not u333(Ray.new(workspace.CurrentCamera.CFrame * u126[j], v12), true) then
                                    magnitude = u126[j].magnitude
                                    break
                                end
                            end

                            v1 = 1 - magnitude / 35
                        end

                        if 0.01 < (math.abs(v1 - u114)) then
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
            local v14 = u113

            for k2 = 1, v14 do
                v2 = u209[k2]
                v1 = u210[k2]
                v9 = u1:NextNumber(-100, 100)
                v10 = u1:NextNumber(-100, 100)
                v11, v3, v4 = u333(Ray.new(v8 * new(v9, 500, v10), v7))

                if v11 then
                    v2.Position = v3 + v4 * 0.5
                    v2.RainSplash:Emit(1)

                    if u2 then
                        v5 = v3 - unit * 50

                        if u106 then
                            Y = v5.Y

                            if u106 < Y and unit.Y < 0 then
                                v5 = v5 + unit * (u106 - v5.Y) / unit.Y
                            end
                        end

                        v1.CFrame = v8 - v8.p + v5
                        v1.RainStraight:Emit(u112)
                        v1.RainTopDown:Emit(u112)
                    end
                elseif u2 then
                    v6 = u1:NextNumber(20, 100)
                    v5 = v8 * new(v9, v6, v10)

                    if u106 then
                        Y_2 = v5.Y

                        if u106 < Y_2 and unit.Y < 0 then
                            v5 = v5 + unit * (u106 - v5.Y) / unit.Y
                        end
                    end

                    v1.CFrame = v8 - v8.p + v5
                    v1.RainStraight:Emit(u112)
                    v1.RainTopDown:Emit(u112)
                end
            end
        end))
    )
end

local function disconnectLoop() -- Line: 478; upvalues: u103 (ref)
    if #u103 > 0 then
        for k, v in pairs(u103) do
            v:disconnect()
        end

        u103 = {}
    end
end

local function disableSound(a1) -- Line: 488; upvalues: u114 (ref), TweenService (val), Sound (val)
    u114 = 0
    local u8 = TweenService:Create(
        Sound,
        a1,
        {Volume = 0}
    )

    u8.Completed:connect(function(a1) -- Line: 492; upvalues: Sound (upval), u8 (val)
        if a1 == Enum.PlaybackState.Completed then
            Sound:Stop()
        end

        u8:Destroy()
    end)

    u8:Play()
end

local function disable() -- Line: 502; upvalues: disconnectLoop (val), u163 (ref), u104 (ref), disableSound (val)
    disconnectLoop()

    u163.RainStraight.Enabled = false
    u163.RainTopDown.Enabled = false
    u163.Size = Vector3.new(0.05000000074505806, 0.05000000074505806, 0.05000000074505806)

    if not u104 then
        disableSound(TweenInfo.new(1))
    end
end

local function makeProperty(a1, a2, a3) -- Line: 516
    local v1 = Instance.new(a1)

    if a2 then
        v1.Value = a2
    end

    v1.Changed:connect(a3)
    a3(v1.Value)

    return v1
end

local function v15(a1) -- Line: 526; upvalues: u163 (ref), u209 (ref), u210 (ref)
    local v1 = ColorSequence.new(a1)
    u163.RainStraight.Color = v1
    u163.RainTopDown.Color = v1

    for k, v in pairs(u209) do
        v.RainSplash.Color = v1
    end

    for k2, i in pairs(u210) do
        i.RainStraight.Color = v1
        i.RainTopDown.Color = v1
    end
end

local u386 = Instance.new("Color3Value")

if v4 then
    u386.Value = v4
end

u386.Changed:connect(v15)
v15(u386.Value)

local function updateTransparency(a1)
    -- Line: 543
    -- upvalues: NumberValue (val), u110 (ref), u111 (ref), u120 (val), u125 (val), u209 (ref)
    local v1 = (1 - a1) * (1 - NumberValue.Value)
    local v2 = 1 - v1
    u110 = 0.7 * v1 + v2
    u111 = 0.7 * v1 + v2
    local new = NumberSequence.new
    local v3 = {}
    local v4 = NumberSequenceKeypoint.new(0, v1 * 0.6 + v2, 0)
    local v5 = NumberSequenceKeypoint.new(1, v1 * 0.6 + v2, 0)
    v3[1] = u120
    v3[2] = v4
    v3[3] = v5
    v3[4] = u125
    local v6 = new(v3)

    for k, v in pairs(u209) do
        v.RainSplash.Transparency = v6
    end
end

local NumberValue_2 = Instance.new("NumberValue")
NumberValue_2.Value = 0

NumberValue_2.Changed:connect(updateTransparency)
updateTransparency(NumberValue_2.Value)
NumberValue.Changed:connect(updateTransparency)

local u432 = Instance.new("NumberValue")
u432.Value = 1

u432.Changed:connect(function(a1) -- Line: 566; upvalues: u163 (ref)
    u163.RainStraight.Speed = NumberRange.new(a1 * 130)
    u163.RainTopDown.Speed = NumberRange.new(a1 * 130)
end)

local Value = u432.Value
u163.RainStraight.Speed = NumberRange.new(Value * 130)
u163.RainTopDown.Speed = NumberRange.new(Value * 130)
local u454 = Instance.new("NumberValue")
u454.Value = 1

u454.Changed:connect(function(a1) -- Line: 573; upvalues: u163 (ref), u112 (ref), u113 (ref)
    u163.RainStraight.Rate = 300 * a1
    u163.RainTopDown.Rate = 300 * a1
    u112 = math.ceil(2 * a1)
    u113 = 20 * a1
end)

local Value_2 = u454.Value
u163.RainStraight.Rate = 300 * Value_2
u163.RainTopDown.Rate = 300 * Value_2
u112 = (math.ceil(2 * Value_2))
u113 = 20 * Value_2

local function v16(a1) -- Line: 583; upvalues: u163 (ref), u210 (ref), u209 (ref)
    u163.RainStraight.LightEmission = a1
    u163.RainTopDown.LightEmission = a1

    for k, v in pairs(u210) do
        v.RainStraight.LightEmission = a1
        v.RainTopDown.LightEmission = a1
    end

    for k2, i in pairs(u209) do
        i.RainSplash.LightEmission = a1
    end
end

local u480 = Instance.new("NumberValue")
u480.Value = 1

u480.Changed:connect(v16)
v16(u480.Value)

function v2(a1) -- Line: 598; upvalues: u163 (ref), u210 (ref), u209 (ref)
    u163.RainStraight.LightInfluence = a1
    u163.RainTopDown.LightInfluence = a1

    for k, v in pairs(u210) do
        v.RainStraight.LightInfluence = a1
        v.RainTopDown.LightInfluence = a1
    end

    for k2, i in pairs(u209) do
        i.RainSplash.LightInfluence = a1
    end
end

local u494 = Instance.new("NumberValue")
u494.Value = 0

u494.Changed:connect(v2)
v2(u494.Value)

local u509 = Instance.new("Vector3Value")
u509.Value = Vector3.new(0, -1, 0)

u509.Changed:connect(function(a1) -- Line: 613; upvalues: unit (ref)
    if 0.001 < a1.magnitude then
        unit = a1.unit
    end
end)

local Value_3 = u509.Value

if 0.001 < Value_3.magnitude then
    unit = Value_3.unit
end

v5 = {
    CollisionMode = u83,
    Enable = function(a1, a2)
        -- Line: 623
        -- upvalues: disconnectLoop (val), u163 (ref), u209 (ref), u210 (ref), RunService (val), u147 (val)
        -- upvalues: connectLoop (val), TweenService (val), NumberValue (val), Sound (val), u104 (ref)
        local v1

        if a2 ~= nil and typeof(a2) ~= "TweenInfo" then
            error("bad argument #1 to 'Enable' (TweenInfo expected, got " .. (typeof(a2)) .. ")", 2)
        end

        disconnectLoop()

        u163.RainStraight.Enabled = true
        u163.RainTopDown.Enabled = true
        u163.Parent = workspace.CurrentCamera

        for i = 1, 20 do
            v1 = u209[i]
            v1.Parent = workspace.Terrain
            v1 = u210[i]
            v1.Parent = workspace.Terrain
        end

        if RunService:IsRunning() then
            u147.Parent = game:GetService("SoundService")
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

        u104 = false
    end,
    Disable = function(a1, a2)
        -- Line: 661
        -- upvalues: TweenService (val), NumberValue (val), disconnectLoop (val), u163 (ref), u104 (ref)
        -- upvalues: disableSound (val)
        if a2 ~= nil and typeof(a2) ~= "TweenInfo" then
            error("bad argument #1 to 'Disable' (TweenInfo expected, got " .. (typeof(a2)) .. ")", 2)
        end

        if not a2 then
            NumberValue.Value = 1
            disconnectLoop()

            u163.RainStraight.Enabled = false
            u163.RainTopDown.Enabled = false
            u163.Size = Vector3.new(0.05000000074505806, 0.05000000074505806, 0.05000000074505806)

            if not u104 then
                disableSound(TweenInfo.new(1))
            end
        else
            local u21 = TweenService:Create(
                NumberValue,
                a2,
                {Value = 1}
            )
            u21.Completed:connect(function(a1)
                -- Line: 669
                -- upvalues: disconnectLoop (upval), u163 (upval), u104 (upval), disableSound (upval), u21 (val)
                if a1 == Enum.PlaybackState.Completed then
                    disconnectLoop()

                    u163.RainStraight.Enabled = false
                    u163.RainTopDown.Enabled = false
                    u163.Size = Vector3.new(0.05000000074505806, 0.05000000074505806, 0.05000000074505806)

                    if not u104 then
                        disableSound(TweenInfo.new(1))
                    end
                end

                u21:Destroy()
            end)

            u21:Play()
            disableSound(a2)
        end

        u104 = true
    end,
    SetColor = function(a1, a2, a3) -- Line: 688; upvalues: TweenService (val), u386 (val)
        if typeof(a2) ~= "Color3" then
            error("bad argument #1 to 'SetColor' (Color3 expected, got " .. (typeof(a2)) .. ")", 2)
        elseif a3 ~= nil and typeof(a3) ~= "TweenInfo" then
            error("bad argument #2 to 'SetColor' (TweenInfo expected, got " .. (typeof(a3)) .. ")", 2)
        end

        if a3 then
            TweenService:Create(
                u386,
                a3,
                {Value = a2}
            ):Play()
            return
        end

        u386.Value = a2
    end,
}

local function makeRatioSetter(a1, a2) -- Line: 704; upvalues: TweenService (val)
    return function(a1_2, a2_2, a3) -- Line: 706; upvalues: a1 (val), TweenService (upval), a2 (val)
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

local u550 = "SetTransparency"

function v5.SetTransparency(a1, a2, a3) -- Line: 706; upvalues: u550 (val), TweenService (val), NumberValue_2 (val)
    if typeof(a2) ~= "number" then
        error("bad argument #1 to '" .. u550 .. "' (number expected, got " .. (typeof(a2)) .. ")", 2)
    elseif a3 ~= nil and typeof(a3) ~= "TweenInfo" then
        error("bad argument #2 to '" .. u550 .. "' (TweenInfo expected, got " .. (typeof(a3)) .. ")", 2)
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

local u553 = "SetSpeedRatio"

function v5.SetSpeedRatio(a1, a2, a3) -- Line: 706; upvalues: u553 (val), TweenService (val), u432 (val)
    if typeof(a2) ~= "number" then
        error("bad argument #1 to '" .. u553 .. "' (number expected, got " .. (typeof(a2)) .. ")", 2)
    elseif a3 ~= nil and typeof(a3) ~= "TweenInfo" then
        error("bad argument #2 to '" .. u553 .. "' (TweenInfo expected, got " .. (typeof(a3)) .. ")", 2)
    end

    local v1 = math.clamp(a2, 0, 1)

    if a3 then
        TweenService:Create(
            u432,
            a3,
            {Value = v1}
        ):Play()
        return
    end

    u432.Value = v1
end

local u556 = "SetIntensityRatio"

function v5.SetIntensityRatio(a1, a2, a3) -- Line: 706; upvalues: u556 (val), TweenService (val), u454 (val)
    if typeof(a2) ~= "number" then
        error("bad argument #1 to '" .. u556 .. "' (number expected, got " .. (typeof(a2)) .. ")", 2)
    elseif a3 ~= nil and typeof(a3) ~= "TweenInfo" then
        error("bad argument #2 to '" .. u556 .. "' (TweenInfo expected, got " .. (typeof(a3)) .. ")", 2)
    end

    local v1 = math.clamp(a2, 0, 1)

    if a3 then
        TweenService:Create(
            u454,
            a3,
            {Value = v1}
        ):Play()
        return
    end

    u454.Value = v1
end

local u559 = "SetLightEmission"

function v5.SetLightEmission(a1, a2, a3) -- Line: 706; upvalues: u559 (val), TweenService (val), u480 (val)
    if typeof(a2) ~= "number" then
        error("bad argument #1 to '" .. u559 .. "' (number expected, got " .. (typeof(a2)) .. ")", 2)
    elseif a3 ~= nil and typeof(a3) ~= "TweenInfo" then
        error("bad argument #2 to '" .. u559 .. "' (TweenInfo expected, got " .. (typeof(a3)) .. ")", 2)
    end

    local v1 = math.clamp(a2, 0, 1)

    if a3 then
        TweenService:Create(
            u480,
            a3,
            {Value = v1}
        ):Play()
        return
    end

    u480.Value = v1
end

local u562 = "SetLightInfluence"

function v5.SetLightInfluence(a1, a2, a3) -- Line: 706; upvalues: u562 (val), TweenService (val), u494 (val)
    if typeof(a2) ~= "number" then
        error("bad argument #1 to '" .. u562 .. "' (number expected, got " .. (typeof(a2)) .. ")", 2)
    elseif a3 ~= nil and typeof(a3) ~= "TweenInfo" then
        error("bad argument #2 to '" .. u562 .. "' (TweenInfo expected, got " .. (typeof(a3)) .. ")", 2)
    end

    local v1 = math.clamp(a2, 0, 1)

    if a3 then
        TweenService:Create(
            u494,
            a3,
            {Value = v1}
        ):Play()
        return
    end

    u494.Value = v1
end

function v5.SetVolume(a1, a2, a3) -- Line: 731; upvalues: TweenService (val), u147 (val)
    if typeof(a2) ~= "number" then
        error("bad argument #1 to 'SetVolume' (number expected, got " .. (typeof(a2)) .. ")", 2)
    elseif a3 ~= nil and typeof(a3) ~= "TweenInfo" then
        error("bad argument #2 to 'SetVolume' (TweenInfo expected, got " .. (typeof(a3)) .. ")", 2)
    end

    if a3 then
        TweenService:Create(
            u147,
            a3,
            {Volume = a2}
        ):Play()
        return
    end

    u147.Volume = a2
end

function v5.SetDirection(a1, a2, a3) -- Line: 747; upvalues: TweenService (val), u509 (val)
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
            u509,
            a3,
            {Value = v1}
        ):Play()
        return
    end

    u509.Value = v1
end

function v5.SetCeiling(a1, a2) -- Line: 768; upvalues: u106 (ref)
    if a2 ~= nil and typeof(a2) ~= "number" then
        error("bad argument #1 to 'SetCeiling' (number expected, got " .. (typeof(a2)) .. ")", 2)
    end

    u106 = a2
end

function v5.SetStraightTexture(a1, a2) -- Line: 778; upvalues: u163 (ref), u210 (ref)
    if typeof(a2) ~= "string" then
        error("bad argument #1 to 'SetStraightTexture' (string expected, got " .. (typeof(a2)) .. ")", 2)
    end

    u163.RainStraight.Texture = a2

    for k, v in pairs(u210) do
        v.RainStraight.Texture = a2
    end
end

function v5.SetTopDownTexture(a1, a2) -- Line: 792; upvalues: u163 (ref), u210 (ref)
    if typeof(a2) ~= "string" then
        error("bad argument #1 to 'SetStraightTexture' (string expected, got " .. (typeof(a2)) .. ")", 2)
    end

    u163.RainTopDown.Texture = a2

    for k, v in pairs(u210) do
        v.RainTopDown.Texture = a2
    end
end

function v5.SetSplashTexture(a1, a2) -- Line: 806; upvalues: u209 (ref)
    if typeof(a2) ~= "string" then
        error("bad argument #1 to 'SetStraightTexture' (string expected, got " .. (typeof(a2)) .. ")", 2)
    end

    for k, v in pairs(u209) do
        v.RainSplash.Texture = a2
    end
end

function v5.SetSoundId(a1, a2) -- Line: 818; upvalues: Sound (val)
    if typeof(a2) ~= "string" then
        error("bad argument #1 to 'SetSoundId' (string expected, got " .. (typeof(a2)) .. ")", 2)
    end

    Sound.SoundId = a2
end

function v5.SetCollisionMode(a1, a2, a3)
    -- Line: 828
    -- upvalues: u83 (val), u108 (ref), u109 (ref), u163 (ref), None (ref), u333 (ref), u309 (val)
    if a2 == u83.None then
        u108 = nil
        u109 = nil
    else
        local v1

        if a2 == u83.Blacklist then
            if typeof(a3) == "Instance" then
                u108 = {a3, u163}
            elseif typeof(a3) ~= "table" then
                error("bad argument #2 to 'SetCollisionMode (Instance or array of Instance expected, got " .. (typeof(a3)) .. ")'", 2)
            else
                v1 = #a3

                for k = 1, v1 do
                    if typeof(a3[k]) ~= "Instance" then
                        error("bad argument #2 to 'SetCollisionMode' (blacklist contained a " .. (typeof(a3[k])) .. " on index " .. (tostring(k)) .. " which is not an Instance)", 2)
                    end
                end

                u108 = {u163}
                v1 = #a3

                for n = 1, v1 do
                    table.insert(u108, a3[n])
                end
            end

            u109 = nil
        elseif a2 == u83.Whitelist then
            if typeof(a3) == "Instance" then
                u108 = {a3}
            elseif typeof(a3) ~= "table" then
                error("bad argument #2 to 'SetCollisionMode (Instance or array of Instance expected, got " .. (typeof(a3)) .. ")'", 2)
            else
                v1 = #a3

                for i = 1, v1 do
                    if typeof(a3[i]) ~= "Instance" then
                        error("bad argument #2 to 'SetCollisionMode' (whitelist contained a " .. (typeof(a3[i])) .. " on index " .. (tostring(i)) .. " which is not an Instance)", 2)
                    end
                end

                u108 = {}
                v1 = #a3

                for j = 1, v1 do
                    table.insert(u108, a3[j])
                end
            end

            u109 = nil
        elseif a2 ~= u83.Function then
            error("bad argument #1 to 'SetCollisionMode (Rain.CollisionMode expected, got " .. (typeof(a3)) .. ")'", 2)
        else
            if typeof(a3) ~= "function" then
                error("bad argument #2 to 'SetCollisionMode' (function expected, got " .. (typeof(a3)) .. ")", 2)
            end

            u108 = nil
            u109 = a3
        end
    end

    None = a2
    u333 = u309[a2]
end

return v5