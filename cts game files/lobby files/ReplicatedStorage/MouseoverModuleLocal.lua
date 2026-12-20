-- Script path: game:GetService("ReplicatedStorage").MouseoverModuleLocal
-- Decompile time: 1.59 ms

local v1 = {}
local u1 = {}
local u2 = {}
local u3 = {}

game.ReplicatedStorage.Loaded.OnClientEvent:Connect(function(a1, a2, a3, a4, a5)
    -- Line: 4
    -- upvalues: u1 (ref), u2 (ref), u3 (ref)
    for k, v in next, u1 do
        u1[k] = nil
    end

    for k2, i in next, u2 do
        u2[k2] = nil
    end

    for k3, j in next, u3 do
        u3[k3] = nil
    end

    u1 = a3
    u2 = a4
    u3 = a5
end)

function v1.getTbls() -- Line: 19; upvalues: u1 (ref), u2 (ref), u3 (ref)
    return u1, u2, u3
end

return v1