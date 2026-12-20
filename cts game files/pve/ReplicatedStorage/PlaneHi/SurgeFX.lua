-- Script path: game:GetService("ReplicatedStorage").PlaneHi.SurgeFX
-- Decompile time: 9.01 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local u10 = {}
u10.__index = u10

function u10.new(a1, a2) -- Line: 32; upvalues: u10 (val)
    return (setmetatable(
        {_hull = a1, _getShaker = a2, _per = {}},
        u10
    ))
end

local function aeroFx() -- Line: 37; upvalues: ReplicatedStorage (val)
    local AeroFX = ReplicatedStorage:FindFirstChild("AeroFX")
    return AeroFX and AeroFX:FindFirstChild("CompressorStall")
end

function u10:_rig(a2) -- Line: 44; upvalues: ReplicatedStorage (val)
    local v1, v2
    local v3 = self._per[a2]

    if v3 and v3.att.Parent then
        return v3
    end

    v3 = {emitters = {}, lights = {}}
    local Attachment = Instance.new("Attachment")
    Attachment.Name = "SurgeFX"
    local LookVector = self._hull and self._hull.CFrame.LookVector
        or a2.CFrame.LookVector
    local Size = a2.Size
    local v4 = a2.Position
        - LookVector * (math.max(Size.X, Size.Y, Size.Z) * 0.5)
    Attachment.WorldCFrame = CFrame.lookAt(v4, v4 - LookVector)
    Attachment.Parent = a2
    v3.att = Attachment
    local v5 = ReplicatedStorage:FindFirstChild("AeroFX")
    local CompressorStall = v5 and v5:FindFirstChild("CompressorStall")

    if not CompressorStall then
        v2, v1 = a2, self
    else
        local v6
        local v7 = CompressorStall:GetDescendants()

        table.insert(v7, CompressorStall)

        v2, v1 = a2, self

        for i, v in ipairs(v7) do
            if v:IsA("ParticleEmitter") or v:IsA("Light") or v:IsA("Beam") then
                v6 = v:Clone()
                v6.Parent = Attachment

                if v6:IsA("ParticleEmitter") then
                    v6.Enabled = false
                    table.insert(
                        v3.emitters,
                        {e = v6, rate = v.Rate}
                    )
                elseif v6:IsA("Light") then
                    table.insert(
                        v3.lights,
                        {l = v6, b = v.Brightness}
                    )

                    v6.Brightness = 0
                end
            end
        end
    end

    local CompressorStall_2 = v2:FindFirstChild("CompressorStall")

    if not CompressorStall_2 or not CompressorStall_2:IsA("Sound") then
        CompressorStall_2 = CompressorStall and CompressorStall:FindFirstChildWhichIsA("Sound", true)

        if CompressorStall and CompressorStall:IsA("Sound") then
            CompressorStall_2 = CompressorStall
        end
    end

    if CompressorStall_2 then
        v4 = CompressorStall_2:Clone()
        v4.Name = "SurgeBang"
        v4.Looped = false
        v4.Playing = false
        v4.Parent = Attachment
        local Volume = CompressorStall_2.Volume
        local PlaybackSpeed = CompressorStall_2.PlaybackSpeed
        v3.sound = v4
        v3.vol = Volume
        v3.pitch = PlaybackSpeed
    end

    v1._per[v2] = v3

    return v3
end

function u10.Pop(a1, a2, a3, a4) -- Line: 97; upvalues: TweenService (val)
    local v1, v2
    local v3 = a3 == "strike"
    local part = a4 and a4.part

    if not part or not part.Parent then
        v1 = a1
    else
        local l, new
        local v4 = a1:_rig(part)

        if v4.sound then
            local sound = v4.sound
            local pitch = v4.pitch
            sound.PlaybackSpeed = pitch * (if not v3 then 0.92 + math.random() * 0.16 else 0.85)
            sound.Volume = v4.vol * math.min(a2, 2)
            sound.TimePosition = 0

            sound:Play()
        end

        for i, v in ipairs(v4.emitters) do
            v.e:Emit((math.max(1, (math.floor(v.rate * 0.1 * a2 + 0.5)))))
        end

        v2, v1 = a2, a1

        for i2, i3 in ipairs(v4.lights) do
            i3.l.Brightness = i3.b * math.min(v2, 2)
            l = i3.l
            new = TweenInfo.new

            TweenService:Create(
                l,
                new(if not v3 then 0.2 else 0.4),
                {Brightness = 0}
            ):Play()
        end
    end

    local _getShaker = v1._getShaker and v1._getShaker()

    if _getShaker and _getShaker.ShakeOnce then
        local CameraShake = if shared.CameraShake ~= nil then shared.CameraShake else 1
        local v5 = if not v3 then 0.25 else 0.45

        pcall(_getShaker.ShakeOnce, _getShaker, (if not v3 then 0.6 else 1.4) * math.min(v2, 2) * CameraShake, 10, 0, v5)
    end
end

function u10:Destroy() -- Line: 128
    for k, v in pairs(self._per) do
        if v.att then
            v.att:Destroy()
        end
    end

    self._per = {}
end

return u10