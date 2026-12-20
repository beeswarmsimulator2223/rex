-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HoverControls.Pid
-- Decompile time: 1.85 ms

local u0 = {}
u0.__index = u0

function u0.new() -- Line: 4; upvalues: u0 (val)
    local v1 = setmetatable(
        {},
        u0
    )
    v1.P = 1
    v1.I = 1
    v1.D = 1
    v1._integral = 0
    v1._pastErr = 0
    v1.FixedDt = 0.016666666666666666
    v1.TimeAccumulator = 0
    v1.LastOutput = 0
    v1.Bounds = {Min = (-1 / 0), Max = (1 / 0)}

    return v1
end

function u0.Calculate(a1, a2, a3) -- Line: 25
    a1.TimeAccumulator = a1.TimeAccumulator + a3

    if a1.FixedDt <= a1.TimeAccumulator then
        local FixedDt = a1.FixedDt
        a1.TimeAccumulator = a1.TimeAccumulator - a1.FixedDt
        local v1 = a1.P * a2
        local v2 = a1.D * (a2 - a1._pastErr) / FixedDt
        local v3 = a1._integral + a2 * FixedDt
        local v4 = v1 + a1.I * v3 + v2
        v2 = math.clamp(v4, a1.Bounds.Min, a1.Bounds.Max)

        if v4 == v2 then
            a1._integral = v3
        elseif not (a1.Bounds.Max < v4) then
            if v4 < a1.Bounds.Min and a2 > 0 then
                a1._integral = v3
            end
        elseif a2 < 0 or v4 < a1.Bounds.Min and a2 > 0 then
            a1._integral = v3
        end

        a1._pastErr = a2
        a1.LastOutput = -v2
    end

    return a1.LastOutput
end

function u0.ResetIntegral(a1) -- Line: 57
    a1._integral = 0
end

return u0