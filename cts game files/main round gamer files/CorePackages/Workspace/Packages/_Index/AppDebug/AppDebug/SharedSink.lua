-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppDebug.AppDebug.SharedSink
-- Decompile time: 1.08 ms

local u0 = {}
u0.__index = u0

function u0.new(a1) -- Line: 14; upvalues: u0 (val)
    local v1 = {log = a1}
    setmetatable(v1, u0)

    return v1
end

function u0.newSink(a1, a2) -- Line: 23
    return {
        maxLevel = a2,
        log = function(a1_2, a2, a3) -- Line: 26; upvalues: a1 (val)
            if a3 ~= a1.lastContext then
                a1.lastContext = a3
                a1.log(a1_2, a2, a3)
            end
        end,
    }
end

return u0