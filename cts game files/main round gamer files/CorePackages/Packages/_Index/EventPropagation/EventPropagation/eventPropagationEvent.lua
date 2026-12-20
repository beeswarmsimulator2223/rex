-- Script path: game:GetService("CorePackages").Packages._Index.EventPropagation.EventPropagation.eventPropagationEvent
-- Decompile time: 0.96 ms

local u0 = {}
u0.__index = u0

function u0.new(a1, a2, a3, a4, a5, a6)
    -- Line: 18
    -- upvalues: u0 (val)
    -- types: a1: userdata, a2: userdata, a3: string, a4: string, a5: boolean?
    local v1 = {
        cancelled = false,
        phase = a4,
        currentInstance = a2,
        targetInstance = a1,
        eventName = a3,
        synthetic = a5 or false,
    }
    v1.eventData = if type(a6) ~= "table" then
        a6
    else
        if table.isfrozen(a6) then a6 else table.freeze(a6)

    setmetatable(v1, u0)

    return v1
end

function u0.cancel(a1) -- Line: 41
    a1.cancelled = true
end

return u0