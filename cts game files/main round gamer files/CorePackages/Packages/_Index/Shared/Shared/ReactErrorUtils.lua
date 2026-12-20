-- Script path: game:GetService("CorePackages").Packages._Index.Shared.Shared.ReactErrorUtils
-- Decompile time: 1.58 ms

local invariant = require(script.Parent.invariant)
local invokeGuardedCallbackImpl = require(script.Parent.invokeGuardedCallbackImpl)
local u10 = nil
local u11 = false
local u12 = nil
local u13 = false
local u14 = nil
local u15 = {}

function u15.onError(a1) -- Line: 25; upvalues: u11 (ref), u12 (ref)
    u11 = true
    u12 = a1
end

local u17 = {}

function u17.invokeGuardedCallback(...)
    -- Line: 45
    -- upvalues: u11 (ref), u12 (ref), invokeGuardedCallbackImpl (val), u15 (val)
    u11 = false
    u12 = nil

    invokeGuardedCallbackImpl(u15, ...)
end

function u17.invokeGuardedCallbackAndCatchFirstError(...)
    -- Line: 62
    -- upvalues: u17 (val), u11 (ref), u10 (ref), u13 (ref), u14 (ref)
    u17.invokeGuardedCallback(...)

    if u11 then
        local v1 = u10()

        if not u13 then
            u13 = true
            u14 = v1
        end
    end
end

function u17.rethrowCaughtError() -- Line: 80; upvalues: u13 (ref), u14 (ref)
    if u13 then
        local v1 = u14
        u13 = false
        u14 = nil

        error(v1)
    end
end

function u17.hasCaughtError() -- Line: 89; upvalues: u11 (ref)
    return u11
end

function u10() -- Line: 93; upvalues: u11 (ref), u12 (ref), invariant (val)
    if not u11 then
        invariant(false, "clearCaughtError was called but no error was captured. This error is likely caused by a bug in React. Please file an issue.")
        return nil
    end

    local v1 = u12
    u11 = false
    u12 = nil

    return v1
end

u17.clearCaughtError = u10

return u17