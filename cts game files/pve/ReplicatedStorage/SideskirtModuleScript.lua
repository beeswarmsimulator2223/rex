-- Script path: game:GetService("ReplicatedStorage").SideskirtModuleScript
-- Decompile time: 4.91 ms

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
            -- Line: 31
            -- upvalues: u3 (ref), AssemblyLinearVelocity (ref), u46 (val), u41 (val), u28 (val)
            local AssemblyLinearVelocity_2 = u3.AssemblyLinearVelocity
            local v1 = (AssemblyLinearVelocity_2 - AssemblyLinearVelocity) / a1
            AssemblyLinearVelocity = AssemblyLinearVelocity_2
            local v2 = a3:VectorToObjectSpace(AssemblyLinearVelocity_2)
            local Orientation = u3.Orientation
            local v3 = Vector3.new(a4 * math.sin((math.rad(Orientation.Z))), 0, -a4 * (math.sin((math.rad(Orientation.X)))))
                * 10
            local v4 = a3:VectorToObjectSpace(v1) + v3
            local X_2 = v2.X
            local X_3 = v4.X
            u46.target = (Vector3.new((math.sign(X_2)) * math.sqrt((math.abs(X_2))) * 0.5 + (math.sign(X_3)) * math.sqrt((math.abs(X_3))) * 0.5, 0, 0))
                * u41

            u46:update(a1)

            u28.Orientation = Vector3.new(math.clamp(u46.pos.X, -180, 60), 0, 0)
        end
    )

    a2.Destroying:Connect(function() -- Line: 58; upvalues: AntennaManager (upval), u59 (val)
        AntennaManager.unregister(u59)
    end)
end

return v1