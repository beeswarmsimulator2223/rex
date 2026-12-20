-- Script path: game:GetService("Players").Gloofuzz0782.PlayerScripts.DopplerHandler.DopplerModule
-- Decompile time: 1.13 ms

local v1 = {SCALE = 3.57}
v1.MACH = 343 * v1.SCALE
local u5 = nil
local u6 = {}

function v1.calculateFactorForPart(a1, a2, a3) -- Line: 8; upvalues: u5 (ref), u6 (val)
    local v1 = a3 or 0.016
    local Position = workspace.CurrentCamera.CFrame.Position
    local Position_2 = a2.Position
    local v2 = Vector3.new(0, 0, 0)
    local v3 = Vector3.new(0, 0, 0)

    if u5 then
        v2 = (Position - u5) / v1
    end

    if u6[a2] then
        v3 = (Position_2 - u6[a2]) / v1
    end

    u5 = Position
    u6[a2] = Position_2

    return (math.clamp(1 + ((v3 - v2):Dot((Position - Position_2).Unit)) / a1.MACH * 2, 0.7, 2))
end

function v1.cleanup(a1, a2) -- Line: 35; upvalues: u6 (val)
    u6[a2] = nil
end

return v1