-- Script path: game:GetService("ReplicatedStorage").SpawnRules
-- Decompile time: 0.94 ms

local u0 = {DAMAGE = "spawn_damage", HIGHLIGHT = "spawn_highlight"}

function u0.damage() -- Line: 14; upvalues: u0 (val)
    local Attribute = workspace:GetAttribute(u0.DAMAGE)

    if Attribute ~= nil then
        return Attribute == true
    end

    return not workspace:GetAttribute("custom") and not workspace:GetAttribute("disable_spawn_damage")
end

function u0.highlight() -- Line: 24; upvalues: u0 (val)
    local Attribute = workspace:GetAttribute(u0.HIGHLIGHT)

    if Attribute ~= nil then
        return Attribute == true
    end

    return not workspace:GetAttribute("trailer") and not workspace:GetAttribute("tm")
end

return u0