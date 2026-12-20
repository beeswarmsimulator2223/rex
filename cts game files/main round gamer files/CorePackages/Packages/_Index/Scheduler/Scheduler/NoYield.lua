-- Script path: game:GetService("CorePackages").Packages._Index.Scheduler.Scheduler.NoYield
-- Decompile time: 0.91 ms

local function resultHandler(a1, a2, ...) -- Line: 28; types: a1: thread, a2: boolean
    if not a2 then
        local v1 = ...

        if typeof(v1) ~= "string" then
            error(v1, 3)
        else
            error(debug.traceback(a1, v1), 3)
        end
    end

    if coroutine.status(a1) ~= "dead" then
        error(debug.traceback(a1, "\nYielding is not allowed inside components or hooks.\n\nYielding in a component stalls React's scheduler, freezing the entire application until the yield completes.\nCheck the stack trace below to find the exact location of the yield.\n\nFor more details and how to fix this, see: go/react-yield-error\n"), 3)
    end

    return ...
end

return function(a1, ...) -- Line: 52; upvalues: resultHandler (val); types: a1: function
    local v1 = coroutine.create(a1)
    return resultHandler(v1, coroutine.resume(v1, ...))
end