-- Script path: game:GetService("ReplicatedStorage").RoPID.Util.Vec3
-- Decompile time: 1.94 ms

local Parent = require(script.Parent.Parent)
local u5 = {}
u5.__index = u5

function u5.new(...) -- Line: 6; upvalues: Parent (val), u5 (val)
    return (setmetatable(
        {_comp = Parent.Compound(3, ...)},
        u5
    ))
end

function u5.Is(a1) -- Line: 12; upvalues: u5 (val)
    local v1 = false

    if typeof(a1) == "table" then
        v1 = (getmetatable(a1)) == u5
    end

    return v1
end

function u5:Calculate(a2, a3, a4) -- Line: 16; types: self: table, a2: vector, a3: vector, a4: number
    local _comp = self._comp
    return (Vector3.new(_comp[1]:Calculate(a2.X, a3.X, a4), _comp[2]:Calculate(a2.Y, a3.Y, a4), (_comp[3]:Calculate(a2.Z, a3.Z, a4))))
end

return u5