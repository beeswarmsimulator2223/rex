-- Script path: game:GetService("ReplicatedStorage").modifier_reward_scale
-- Decompile time: 3.67 ms

local u0 = {}
local u1 = {100, 800, 3500, 4250, 7000, 10000, 14000, 36200, 47000, 58500, 70125, 85000}
local u14 = #u1
u0.TOP = u14
u0.weights = {yen = 1, xp = 0.5, coal = 0.5}

function u0.tierratio(a1) -- Line: 15; upvalues: u14 (val), u1 (val)
    return u1[math.clamp(math.floor(tonumber(a1) or u14), 1, u14)] / u1[u14]
end

function u0.mult(a1, a2) -- Line: 21; upvalues: u0 (val)
    return 1 - (u0.weights[a1] or 1) * (1 - u0.tierratio(a2))
end

function u0.tier() -- Line: 27; upvalues: u14 (val)
    local v1
    local v2 = tonumber(shared and shared.highesttier)
        or tonumber((workspace:GetAttribute("highest_tier")))

    if v2 and v2 > 0 then
        return (math.clamp(math.floor(v2), 1, u14))
    end

    v2 = 0

    for i, v in ipairs(game:GetService("Players"):GetPlayers()) do
        v1 = tonumber((v:GetAttribute("fielded_tier"))) or tonumber((v:GetAttribute("brought_tier")))

        if v1 and v2 < v1 then
            v2 = v1
        end
    end

    return v2 > 0 and math.clamp(math.floor(v2), 1, u14) or u14
end

function u0.scale(a1, a2, a3) -- Line: 47; upvalues: u0 (val)
    local v1 = tonumber(a1) or 0

    if v1 == 0 then
        return 0
    end

    local v2 = math.floor(v1 * (u0.mult(a2, a3 or u0.tier())) + 0.5)

    if v1 > 0 and v2 < 1 then
        return 1
    end

    return v2
end

return u0