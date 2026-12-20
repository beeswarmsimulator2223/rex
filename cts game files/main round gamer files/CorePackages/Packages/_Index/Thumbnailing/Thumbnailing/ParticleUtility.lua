-- Script path: game:GetService("CorePackages").Packages._Index.Thumbnailing.Thumbnailing.ParticleUtility
-- Decompile time: 1.98 ms

local recurFastForwardParticles, recurReparentOrphanedEffects
local u0 = {}

function u0.InstanceIsAParticleEffect(a1) -- Line: 10; types: a1: userdata
    return a1:IsA("ParticleEmitter") or a1:IsA("Fire") or a1:IsA("Smoke") or a1:IsA("Sparkles")
end

function recurFastForwardParticles(a1)
    -- Line: 14
    -- upvalues: u0 (val), recurFastForwardParticles (val)
    -- types: a1: userdata
    if u0.InstanceIsAParticleEffect(a1) then
        a1:FastForward(240)
    end

    for i, j in (a1:GetChildren()) do
        recurFastForwardParticles(j)
    end
end

function u0.FastForwardParticles(a1) -- Line: 25; upvalues: recurFastForwardParticles (val); types: a1: userdata
    recurFastForwardParticles(a1)
end

local function findNearestBasePart(a1) -- Line: 30; types: a1: userdata
    local Handle, PrimaryPart
    local Parent = a1.Parent

    while Parent do
        if Parent:IsA("BasePart") then
            return Parent
        end

        if Parent:IsA("Tool") then
            Handle = Parent:FindFirstChild("Handle")

            if Handle and Handle:IsA("BasePart") then
                return Handle
            end
        end

        if Parent:IsA("Model") then
            PrimaryPart = Parent.PrimaryPart

            if PrimaryPart then
                return PrimaryPart
            end
        end

        Parent = Parent.Parent
    end

    return nil
end

function recurReparentOrphanedEffects(a1)
    -- Line: 60
    -- upvalues: u0 (val), findNearestBasePart (val), recurReparentOrphanedEffects (val)
    -- types: a1: userdata
    if not u0.InstanceIsAParticleEffect(a1) then
        for i, j in a1:GetChildren() do
            recurReparentOrphanedEffects(j)
        end

        return
    end

    local Parent = a1.Parent

    if Parent and not Parent:IsA("BasePart") and not Parent:IsA("Attachment") then
        local v1 = findNearestBasePart(a1)

        if v1 then
            a1.Parent = v1
        end
    end
end

function u0.ReparentOrphanedParticleEffects(a1)
    -- Line: 77
    -- upvalues: recurReparentOrphanedEffects (val)
    -- types: a1: userdata
    recurReparentOrphanedEffects(a1)
end

return u0