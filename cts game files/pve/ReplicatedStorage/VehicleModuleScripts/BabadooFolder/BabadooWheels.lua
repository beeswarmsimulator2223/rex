-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.BabadooFolder.BabadooWheels
-- Decompile time: 12.21 ms

local v1 = {}
local RunService = game:GetService("RunService")
local TrackUtils = require(script.Parent.TrackUtils)
local TrackEffects = require(script.Parent.TrackEffects)

function v1.createBaba(a1) -- Line: 8; upvalues: TrackEffects (val), RunService (val), TrackUtils (val)
    local Attachment
    local u1 = nil
    local u2 = true
    local HullNode = a1:FindFirstChild("HullNode")

    if not HullNode then
        return
    end

    local u7 = 0
    local u9 = RaycastParams.new()
    u9.CollisionGroup = "2MAP"
    u9.IgnoreWater = false
    local u12 = {}
    local u13 = {}
    local WheelsFolder = a1:FindFirstChild("WheelsFolder")
        or a1.Hull[a1.HullStr.Value]:FindFirstChild("Wheels")

    for k, v in next, WheelsFolder and WheelsFolder:GetDescendants() or {} do
        if v:IsA("Attachment") then
            table.insert(u12, v)

            Attachment = Instance.new("Attachment")
            Attachment.Name = "ayo"
            Attachment.Parent = HullNode

            table.insert(u13, Attachment)
        end
    end

    local u44 = {}

    for k2, i in next, u13 do
        table.insert(u44, (TrackEffects.ParticleDust(i)))
    end

    local u58 = TrackEffects.getDustProperties()
    local u59 = {}
    local u60 = {}
    local u71 = NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5), (NumberSequenceKeypoint.new(1, 4))})
    local u86 = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.1, 0.9),
        (NumberSequenceKeypoint.new(1, 1)),
    })
    local u90 = NumberRange.new(1, 1)
    u1 = (RunService.Heartbeat:Connect(function(a1_2)
        -- Line: 44
        -- upvalues: a1 (val), u7 (ref), u2 (ref), TrackUtils (upval), HullNode (val), u44 (val), u12 (val), u9 (val)
        -- upvalues: u13 (val), u59 (val), u60 (val), u58 (val), u71 (val), u86 (val), u90 (val), u1 (ref)
        if not a1:FindFirstChild("HullNode") then
            u1:Disconnect()
            return
        end

        if shared.TrackParticles and shared.TrackParticles.Value == 1 then
            u7 = u7 + 1

            if u7 % 2 ~= 0 then
                return
            end

            u2 = TrackUtils.onScreen(HullNode)

            if u2 then
                local Instance_2, Material, v1, v2, v3, v4
                local v5 = math.clamp(math.floor((math.abs((HullNode:GetAttribute("SyncVel") or HullNode.AssemblyLinearVelocity).Magnitude / 6))), 0, 6)

                if v5 == 0 then
                    for k2, i in next, u44 do
                        i.Rate = 0
                    end

                    return
                end

                local _next_2 = next
                local v6 = nil

                for k, v in _next_2, u44, v6 do
                    v1 = u12[k]
                    v3 = workspace:Raycast(v1.WorldPosition, Vector3.new(0, -v1.Parent.Size.Y / 2 - 0.1, 0), u9)

                    if not v3 then
                        v.Rate = 0
                    else
                        v4 = u13[k]
                        v4.WorldPosition = v3.Position
                        Instance_2 = v3.Instance
                        Material = v3.Material
                        v.Rate = v5

                        if Instance_2 ~= u59[k] or Material ~= u60[k] then
                            u59[k] = Instance_2
                            u60[k] = Material
                            v2 = u58[Material]
                            v.Size = v2 and v2.Size or u71
                            v.Transparency = v2 and v2.Transparency or u86
                            v.Lifetime = v2 and v2.Lifetime or u90
                            v.Color = ColorSequence.new(Instance_2.Color)
                        end
                    end
                end
            end
        end
    end))
end

return v1