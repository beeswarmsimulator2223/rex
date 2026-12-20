-- Script path: game:GetService("ReplicatedStorage").AntennaModuleScript
-- Decompile time: 11.51 ms

local v1 = {}
local SpringModule = require(game.ReplicatedStorage.SpringModule)
local AntennaManager = require(game.ReplicatedStorage.AntennaManager)

function v1.createAntenna(a1, a2, a3) -- Line: 8; upvalues: SpringModule (val), AntennaManager (val)
    local u3 = nil
    local _next = next
    local Children, Children_2 = a1:GetChildren()

    for k, v in _next, Children, Children_2 do
        if v:FindFirstChildWhichIsA("Bone") then
            u3 = v
            break
        end
    end

    if not u3 then
        error("CANNOT FIND ROOTPART WITH BONE")
    end

    local u28 = u3.Bone["Bone.001"]
    local u41 = u3.Size.Y / u3.Size.X / u3.Size.X / 1000 * a3
    local u46 = SpringModule.new(u28.Orientation, (Vector3.new(0, 0, 0)))
    u46.zeta = 0.1 / u41
    u46.omega = 20 / u41
    local AssemblyLinearVelocity = u3.AssemblyLinearVelocity
    local u59 = AntennaManager.register(
        a2,
        u3,
        function(a1, a2, a3, a4, a5, a6)
            -- Line: 32
            -- upvalues: u3 (ref), AssemblyLinearVelocity (ref), u46 (val), u41 (val), u28 (val)
            local AssemblyLinearVelocity_2 = u3.AssemblyLinearVelocity
            local v1 = (AssemblyLinearVelocity_2 - AssemblyLinearVelocity) / a1
            AssemblyLinearVelocity = AssemblyLinearVelocity_2
            local v2 = a3:VectorToObjectSpace(AssemblyLinearVelocity_2)
            local v3 = math.sqrt(AssemblyLinearVelocity_2.Magnitude + a6)
            local v4 = math.sin(a2 * v3) * v3 / 8
            local Orientation = u3.Orientation
            local v5 = Vector3.new(a4 * math.sin((math.rad(Orientation.Z))), 0, -a4 * (math.sin((math.rad(Orientation.X)))))
                * 10
            v3 = a3:VectorToObjectSpace(v1) + v5
            v5 = -a3:VectorToObjectSpace(a5) * 1
            v1 = v2.Z + v5.Z + v4
            local v6 = v3.Z + v5.Z + v4
            local v7 = v2.X + v5.X + v4
            v2 = v3.X + v5.X + v4
            u46.target = (Vector3.new(-math.sign(v1) * math.sqrt((math.abs(v1))) * 2 + -math.sign(v6) * math.sqrt((math.abs(v6))) * 0.5, 0, (math.sign(v7)) * math.sqrt((math.abs(v7))) * 2 + (math.sign(v2)) * math.sqrt((math.abs(v2))) * 0.5))
                * u41

            u46:update(a1)

            local pos = u46.pos
            u28.Orientation = Vector3.new(math.clamp(pos.X, -80, 80), 0, (math.clamp(pos.Z, -80, 80)))
        end
    )

    a2.Destroying:Connect(function() -- Line: 70; upvalues: AntennaManager (upval), u59 (val)
        AntennaManager.unregister(u59)
    end)

    return true
end

return v1