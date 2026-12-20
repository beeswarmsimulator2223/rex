-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FocusNavigationUtils.FocusNavigationUtils.PendingActivationOnFocus
-- Decompile time: 1.13 ms

local u0 = nil
local u1 = {}

function u1.get() -- Line: 14; upvalues: u0 (ref)
    return u0
end

function u1.set(a1) -- Line: 18; upvalues: u0 (ref); types: a1: table?
    u0 = a1
end

function u1.cancel() -- Line: 22; upvalues: u0 (ref)
    local v1 = u0

    if v1 == nil then
        return
    end

    u0 = nil
    pcall(task.cancel, v1.thread)
end

function u1.flush() -- Line: 34; upvalues: u0 (ref), u1 (val)
    local v1 = u0

    if v1 == nil then
        return nil
    end

    u1.cancel()

    return v1.activate()
end

return u1