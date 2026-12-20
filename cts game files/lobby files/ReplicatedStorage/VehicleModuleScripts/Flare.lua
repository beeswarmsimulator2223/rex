-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.Flare
-- Decompile time: 4.58 ms

local v1 = {}
game:GetService("RunService")

local Debris = game:GetService("Debris")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local v2 = RaycastParams.new()
v2.ExcludeInstances = {workspace.Vehicles, workspace.Projectiles}
local Particles = ReplicatedStorage.VehicleModuleScripts.Particles
local GrenadeSparks = Particles:FindFirstChild("GrenadeSparks")
local GrenadeSmoke = Particles:FindFirstChild("GrenadeSmoke")

local function playSound(a1, a2) -- Line: 22; upvalues: ReplicatedStorage (val), Debris (val)
    local v1 = ReplicatedStorage[a2]:Clone()
    v1.SoundGroup = game.SoundService.Sounds
    v1.Parent = a1
    v1.PlaybackSpeed = math.random(900, 1100) / 1000
    v1.Playing = true

    Debris:AddItem(v1, v1.TimeLength / v1.PlaybackSpeed + 1)
end

local function emitParticles(a1) -- Line: 31; upvalues: GrenadeSparks (val), GrenadeSmoke (val)
    if not GrenadeSparks then
        return
    end

    local GrenadeSparks_2 = a1:FindFirstChild("GrenadeSparks")

    if not GrenadeSparks_2 then
        GrenadeSparks:Clone().Parent = a1
        GrenadeSmoke:Clone().Parent = a1
        GrenadeSparks_2 = a1:FindFirstChild("GrenadeSparks")
    end

    GrenadeSparks_2:Emit(5)
end

function v1.initCountermeasures(a1) -- Line: 42
    local Flare
    local v1 = {Flare = {}, Chaff = {}}

    for i, j in a1:GetDescendants() do
        if j:IsA("BasePart") and j.Name == "Countermeasure" then
            Flare = j:FindFirstChild("Flare") or j:FindFirstChild("Chaff")

            if Flare and Flare:IsA("Attachment") then
                table.insert(
                    v1[Flare.Name],
                    {part = j, attachment = Flare, type = Flare.Name}
                )
            end
        end
    end

    return v1
end

function v1.launchFlare(a1, a2, a3, a4)
    -- Line: 59
    -- upvalues: playSound (val), emitParticles (val), ReplicatedStorage (val)
    if _G.controllingdrone then
        return
    end

    local part = a1.part
    local attachment = a1.attachment

    if part:GetAttribute("Expended") then
        return
    end

    if not part:GetAttribute("Amount") then
        warn("No Amount attribute on", part:GetFullName())
        return
    end

    local Attribute = part:GetAttribute("LaunchVelocity")
    local Attribute_2 = part:GetAttribute("Size")
    local Attribute_3 = part:GetAttribute("Duration")

    if Attribute and Attribute_2 and Attribute_3 then
        playSound(attachment, "Flare")
        emitParticles(attachment)
        ReplicatedStorage.flare:FireServer(part, (math.random()))

        if a3 then
            for i, j in _G.countermeasureframes or {} do
                if (j:GetAttribute("group")) == attachment.Name then
                    j.BackgroundColor3 = Color3.fromRGB(125, 125, 125)
                    j.BackgroundTransparency = 0.35
                end
            end
        end

        return
    end

    warn("Missing attributes on", part:GetFullName(), "launchSpeed:", Attribute, "size:", Attribute_2, "duration:", Attribute_3)
end

return v1