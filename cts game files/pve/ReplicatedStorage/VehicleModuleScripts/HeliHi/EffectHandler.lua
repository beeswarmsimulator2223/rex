-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliHi.EffectHandler
-- Decompile time: 14.93 ms

local u0 = {}
u0.__index = u0
local ReplicatedStorage = game:GetService("ReplicatedStorage")

function u0.new(a1, a2, a3) -- Line: 6; upvalues: u0 (val), ReplicatedStorage (val)
    local v1 = setmetatable(
        {},
        u0
    )
    v1.model = a1
    v1.config = a2
    v1.heliModules = a3
    v1.ROTOR_WASH_MIN_RPM = a2.ROTOR_WASH_MIN_RPM or 150
    v1.ROTOR_WASH_MAX_AGL = a2.ROTOR_WASH_MAX_AGL or 40
    v1.engineSmokeActive = false
    v1.rotorWashActive = false
    v1.rotorWashIntensity = 0
    local attach = a1:FindFirstChild("attach")
    v1.groundEffectAttachment = attach and attach:FindFirstChild("GroundEffect")
    local Dust = script.Effects:FindFirstChild("Dust")
    v1.dustEmitters = {}

    if Dust and v1.groundEffectAttachment then
        local v2

        for i, v in ipairs(Dust:GetChildren()) do
            if v:IsA("ParticleEmitter") then
                v2 = v:Clone()
                v2.Enabled = false
                v2.Parent = v1.groundEffectAttachment

                table.insert(v1.dustEmitters, v2)
            end
        end
    end

    local Shockwave = script.Effects:FindFirstChild("Shockwave")
    v1.shockwaveref = Shockwave
    local v3 = Shockwave:Clone()
    v3.Enabled = false
    v3.Parent = a1
    v1.shockwaveEmitter = v3
    v1.raycastParams = RaycastParams.new()
    v1.raycastParams.ExcludeInstances = {a1.Parent}
    v1.raycastParams.RespectCanCollide = true
    v1.replicator = ReplicatedStorage:FindFirstChild("heli_fx_rep")

    return v1
end

function u0:_UpdateGroundEffectAttachment() -- Line: 55
    local groundEffectAttachment = self.groundEffectAttachment

    if not groundEffectAttachment then
        return
    end

    local CFrame = self.model.CFrame
    local Position = CFrame.Position
    local v1 = -CFrame.UpVector * 1000
    local v2 = workspace:Raycast(Position, v1, self.raycastParams)

    if not v2 then
        return
    end

    groundEffectAttachment.WorldPosition = v2.Position
end

function u0:_UpdateEngineSmoke(a2, a3) -- Line: 70
    self.engineSmokeActive = a2
end

function u0:_UpdateRotorWash(a2, a3) -- Line: 75; upvalues: u0 (val), ReplicatedStorage (val)
    local heli_rotor_wash
    local v1 = (math.clamp((a2 - self.ROTOR_WASH_MIN_RPM) / (274 - self.ROTOR_WASH_MIN_RPM), 0, 1))
        * math.clamp(1 - a3 / self.ROTOR_WASH_MAX_AGL, 0, 1)
    self.rotorWashIntensity = v1
    local v2 = v1 > 0

    if v2 ~= self.rotorWashActive then
        u0.lastwashupd = tick()
        self.rotorWashActive = v2

        for i, v in ipairs(self.dustEmitters) do
            v.Enabled = v2
        end

        heli_rotor_wash = ReplicatedStorage:FindFirstChild("heli_rotor_wash")

        if heli_rotor_wash and self.groundEffectAttachment then
            heli_rotor_wash:FireServer(v2, self.groundEffectAttachment, self.groundEffectAttachment.CFrame)
        end
    elseif u0.lastwashupd and 2 <= tick() - u0.lastwashupd then
        u0.lastwashupd = tick()
        self.rotorWashActive = v2

        for i2, i3 in ipairs(self.dustEmitters) do
            i3.Enabled = v2
        end

        heli_rotor_wash = ReplicatedStorage:FindFirstChild("heli_rotor_wash")

        if heli_rotor_wash and self.groundEffectAttachment then
            heli_rotor_wash:FireServer(v2, self.groundEffectAttachment, self.groundEffectAttachment.CFrame)
        end
    end
end

function u0.TriggerImpactExplosion(a1) -- Line: 102; upvalues: ReplicatedStorage (val)
    local shockwaveEmitter = a1.shockwaveEmitter

    if not shockwaveEmitter then
        return
    end

    shockwaveEmitter.Enabled = true
    shockwaveEmitter.Size = NumberSequence.new(120, 120)

    shockwaveEmitter:Emit(10)

    if ReplicatedStorage:FindFirstChild("heli_fx_rep") then
        ReplicatedStorage.heli_fx_rep:FireServer(
            a1.shockwaveref,
            a1.model,
            {emit = 10, properties = {Size = NumberSequence.new(120, 120)}}
        )
    end
end

function u0.Update(a1, a2, a3, a4, a5, a6) -- Line: 120
    a1:_UpdateEngineSmoke(a3, a4)
    a1:_UpdateRotorWash(a5, a6)
    a1:_UpdateGroundEffectAttachment()
end

return u0