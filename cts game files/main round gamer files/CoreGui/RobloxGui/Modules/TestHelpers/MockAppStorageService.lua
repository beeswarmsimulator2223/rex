-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TestHelpers.MockAppStorageService
-- Decompile time: 0.81 ms

local u0 = {}
u0.__index = u0

function u0.new(a1) -- Line: 4; upvalues: u0 (val)
    local v1 = a1 or {}
    local v2 = {__index = u0}

    setmetatable(v1, v2)

    return v1
end

function u0.GetItem(a1, a2) -- Line: 13
    return a1[a2]
end

function u0.SetItem(a1, a2, a3) -- Line: 18
    a1[a2] = (tostring(a3))
end

function u0.flush(a1) -- Line: 22
end

return u0