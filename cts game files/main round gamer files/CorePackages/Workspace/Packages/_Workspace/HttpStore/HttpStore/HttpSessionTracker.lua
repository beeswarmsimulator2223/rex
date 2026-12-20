-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.HttpStore.HttpStore.HttpSessionTracker
-- Decompile time: 0.50 ms

local v1 = {}
local u1 = 0

function v1.currentSession() -- Line: 5; upvalues: u1 (ref)
    return u1
end

function v1.cancelAll() -- Line: 9; upvalues: u1 (ref)
    u1 = u1 + 1
end

return v1