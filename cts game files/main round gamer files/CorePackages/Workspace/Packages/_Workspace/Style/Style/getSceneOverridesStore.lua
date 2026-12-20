-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Style.Style.getSceneOverridesStore
-- Decompile time: 1.85 ms

local u0 = nil
local u1 = {}
local u2 = {}

function u2.getSceneOverrides() -- Line: 24; upvalues: u0 (ref)
    return u0
end

function u2.setSceneOverrides(a1) -- Line: 27; upvalues: u0 (ref), u1 (val)
    u0 = a1

    for i, j in u1 do
        j(a1)
    end
end

function u2.subscribe(a1) -- Line: 33; upvalues: u1 (val)
    table.insert(u1, a1)
    return function() -- Line: 35; upvalues: u1 (upval), a1 (val)
        local v1 = table.find(u1, a1)

        if v1 then
            table.remove(u1, v1)
        end
    end
end

return function() -- Line: 44; upvalues: u2 (val)
    return u2
end