-- Script path: game:GetService("ReplicatedStorage").PlaneCockpit.abscache
-- Decompile time: 1.89 ms

local v1 = {}
local u4 = setmetatable(
    {},
    {__mode = "k"}
)
local u8 = setmetatable(
    {},
    {__mode = "k"}
)

function v1.size(a1) -- Line: 14; upvalues: u4 (val)
    local AbsoluteSize = u4[a1]

    if AbsoluteSize == nil then
        u4[a1] = a1.AbsoluteSize
        ;(a1:GetPropertyChangedSignal("AbsoluteSize")):Connect(function() -- Line: 21; upvalues: u4 (upval), a1 (val)
            u4[a1] = a1.AbsoluteSize
        end)
    end

    return AbsoluteSize
end

function v1.position(a1) -- Line: 29; upvalues: u8 (val)
    local AbsolutePosition = u8[a1]

    if AbsolutePosition == nil then
        u8[a1] = a1.AbsolutePosition
        ;(a1:GetPropertyChangedSignal("AbsolutePosition")):Connect(function()
            -- Line: 36
            -- upvalues: u8 (upval), a1 (val)
            u8[a1] = a1.AbsolutePosition
        end)
    end

    return AbsolutePosition
end

return v1