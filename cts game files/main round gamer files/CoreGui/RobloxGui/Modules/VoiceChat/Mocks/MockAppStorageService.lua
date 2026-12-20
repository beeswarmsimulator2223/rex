-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VoiceChat.Mocks.MockAppStorageService
-- Decompile time: 1.11 ms

local u0 = {}
u0.__index = u0

function u0.new(a1) -- Line: 4; upvalues: u0 (val)
    return (setmetatable(
        {_privateValues = table.clone(a1)},
        u0
    ))
end

function u0.GetItem(a1, a2) -- Line: 12
    return a1._privateValues[a2]
end

function u0.SetItem(a1, a2, a3) -- Line: 16
    a1._privateValues[a2] = a3
end

function u0.Flush(a1) -- Line: 20
end

function u0._DeepEquals(a1, a2) -- Line: 23
    for i, j in a2 do
        if a1._privateValues[i] ~= j then
            return false
        end
    end

    return true
end

return u0