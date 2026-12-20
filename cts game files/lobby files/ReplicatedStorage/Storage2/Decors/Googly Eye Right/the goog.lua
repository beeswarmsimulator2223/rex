-- Script path: game:GetService("ReplicatedStorage").Storage2.Decors["Googly Eye Right"]["the goog"]
-- Decompile time: 3.06 ms

local RunService = game:GetService("RunService")
local SpringModule = require(game.ReplicatedStorage.SpringModule)
local eye1 = script.Parent:WaitForChild("eye1")
local eye2 = script.Parent:WaitForChild("eye2")
local u27 = (eye1.Size.Z - eye2.Size.Z) / 2
local u31 = SpringModule.new(Vector3.new(0, 0, 0), (Vector3.new(0, 0, 0)))
u31.zeta = 0.2
u31.omega = 10
local u35 = Vector3.new()

local function toPolar(a1, a2) -- Line: 14
    return (a1 ^ 2 + a2 ^ 2) ^ 0.5, (math.atan2(a2, a1))
end

local function toCartesian(a1, a2) -- Line: 20
    return a1 * math.cos(a2), a1 * math.sin(a2)
end

local u38 = nil
u38 = (RunService.Heartbeat:Connect(function(a1)
    -- Line: 26
    -- upvalues: eye1 (val), u38 (ref), u35 (ref), u31 (val), u27 (val), eye2 (val)
    if not eye1.Parent then
        u38:Disconnect()
        return
    end

    local v1 = eye1.CFrame:VectorToObjectSpace(eye1.AssemblyLinearVelocity)
    local v2 = -(v1 - u35) / a1
    u35 = v1
    u31.pos = u31.pos + Vector3.new(0, v2.Y, v2.Z) * a1 / 20
    local Y_2 = u31.pos.Y
    local Z_2 = u31.pos.Z
    v2 = (Y_2 ^ 2 + Z_2 ^ 2) ^ 0.5
    local v3 = math.atan2(Z_2, Y_2)
    local v4 = math.min(v2, u27)
    u31.pos = Vector3.new(0, v4 * math.cos(v3), v4 * math.sin(v3))

    u31:update(a1)

    eye2.CFrame = eye1.CFrame * CFrame.new(u31.pos)
        * CFrame.Angles(0, 0, 1.5707963267948966)
        * CFrame.new(0, -0.03, 0)
        * CFrame.Angles(0, 1.5707963267948966, 0)
end))