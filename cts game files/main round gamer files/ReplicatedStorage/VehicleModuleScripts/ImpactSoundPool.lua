-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.ImpactSoundPool
-- Decompile time: 11.68 ms

local v1 = {}
local u1 = {}

local function entryName(a1, a2) -- Line: 10
    return "ImpactPool_" .. (a1:gsub("%D", "")) .. "_" .. a2
end

local function buildEntry(a1, a2) -- Line: 14
    local Terrain = workspace.Terrain
    local v1 = Terrain:FindFirstChild(a2)
    local Impact = v1 and v1:FindFirstChild("Impact")

    if not Impact then
        if v1 then
            v1:Destroy()
        end

        v1 = Instance.new("Attachment")
        v1.Name = a2
        Impact = a1:Clone()
        Impact.Name = "Impact"
        local DistantSound = Impact:FindFirstChild("DistantSound")

        if DistantSound then
            DistantSound:SetAttribute("BaseVolume", DistantSound.Volume)

            DistantSound.Parent = v1
        end

        local EQ = Impact:FindFirstChild("EQ")

        if EQ then
            Impact:SetAttribute("BaseMidGain", EQ.MidGain)
            Impact:SetAttribute("BaseHighGain", EQ.HighGain)
        end

        local Reverb = Impact:FindFirstChild("Reverb")

        if Reverb then
            Impact:SetAttribute("BaseWetLevel", Reverb.WetLevel)
        end

        Impact.Parent = v1
        v1.Parent = Terrain
    end

    return {attachment = v1, sound = Impact, distant = v1:FindFirstChild("DistantSound")}
end

function v1.play(a1, a2, a3, a4) -- Line: 51; upvalues: u1 (val), buildEntry (val)
    if not a1 then
        return
    end

    local v1 = u1[a1.SoundId]

    if not v1 then
        u1[a1.SoundId] = {step = 1, entries = {}}
    end

    local step = v1.step
    v1.step = step % 4 + 1
    local u38 = v1.entries[step]

    if not u38 or not u38.attachment.Parent or not u38.sound.Parent then
        u38 = buildEntry(a1, "ImpactPool_" .. (a1.SoundId:gsub("%D", "")) .. "_" .. step)
        v1.entries[step] = u38
    end

    local sound = u38.sound
    v1 = (workspace.CurrentCamera.CFrame.Position - a2).Magnitude / 3.57
    local v2 = v1 / 343
    local v3 = v2 >= 0.03
    sound.Volume = a3 or a1.Volume
    sound.PlaybackSpeed = a4 or a1.PlaybackSpeed
    local EQ = sound:FindFirstChild("EQ")

    if EQ then
        if not v3 then
            EQ.MidGain = sound:GetAttribute("BaseMidGain") or 0
            EQ.HighGain = sound:GetAttribute("BaseHighGain") or 0
        else
            EQ.MidGain = -v1 ^ 2 / 12000
            EQ.HighGain = -v1 ^ 2 / 4000
        end
    end

    local Reverb = sound:FindFirstChild("Reverb")

    if Reverb then
        local Attribute = v3 and v1 ^ 2 / 100000 or sound:GetAttribute("BaseWetLevel") or 0
        Reverb.WetLevel = Attribute
    end

    local function fire() -- Line: 92; upvalues: u38 (ref), a2 (val), sound (val)
        if not u38.attachment.Parent then
            return
        end

        u38.attachment.WorldPosition = a2
        sound.TimePosition = 0

        sound:Play()

        local distant = u38.distant

        if distant then
            local v1 = (distant:GetAttribute("Min") or 6) * 3.57
            distant.Volume = if not ((workspace.CurrentCamera.CFrame.Position - a2).Magnitude
                < v1) then
                distant:GetAttribute("BaseVolume") or distant.Volume
            else
                0
            distant.PlaybackSpeed = sound.PlaybackSpeed
            distant.TimePosition = 0

            distant:Play()
        end
    end

    if not v3 then
        fire()
    else
        task.delay(v2, fire)
    end
end

return v1