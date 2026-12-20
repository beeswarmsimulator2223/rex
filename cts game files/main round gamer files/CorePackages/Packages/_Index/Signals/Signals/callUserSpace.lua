-- Script path: game:GetService("CorePackages").Packages._Index.Signals.Signals.callUserSpace
-- Decompile time: 1.39 ms

local __SIGNALS_VALIDATION_ENABLED__ = _G.__SIGNALS_VALIDATION_ENABLED__ or _G.__DEV__

local function handleNoYieldValidation(a1, a2, ...) -- Line: 3; types: a1: thread, a2: boolean
    if not a2 then
        local v1 = ...

        if typeof(v1) ~= "string" then
            error(tostring(v1), 2)
        else
            error(debug.traceback(a1, v1), 2)
        end
    end

    if coroutine.status(a1) ~= "dead" then
        error(debug.traceback(a1, "Attempted to yield!"), 2)
    end

    return ...
end

if __SIGNALS_VALIDATION_ENABLED__ then
    return function(a1, ...) -- Line: 20; upvalues: handleNoYieldValidation (val); types: a1: function
        local v1 = coroutine.create(a1)
        return handleNoYieldValidation(v1, coroutine.resume(v1, ...))
    end
end

return function(a1, ...) -- Line: 25; types: a1: function
    return a1(...)
end