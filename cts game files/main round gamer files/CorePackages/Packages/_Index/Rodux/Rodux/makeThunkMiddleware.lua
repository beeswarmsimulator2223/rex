-- Script path: game:GetService("CorePackages").Packages._Index.Rodux.Rodux.makeThunkMiddleware
-- Decompile time: 1.23 ms

local function tracebackReporter(a1) -- Line: 9
    return debug.traceback(a1)
end

return function(a1) -- Line: 13; upvalues: tracebackReporter (val)
    return function(a1_2, a2) -- Line: 14; upvalues: a1 (val), tracebackReporter (upval)
        return function(a1_3) -- Line: 15; upvalues: a2 (val), a1 (upval), tracebackReporter (upval), a1_2 (val)
            if typeof(a1_3) ~= "function" then
                return a1_2(a1_3)
            end

            local v1 = tracebackReporter
            local success, result = xpcall(
                function() -- Line: 17; upvalues: a1_3 (val), a2 (upval), a1 (upval)
                    return a1_3(a2, a1)
                end,
                v1
            )

            if success then
                return result
            end

            a2._errorReporter.reportReducerError(
                a2:getState(),
                a1_3,
                {message = "Caught error in thunk", thrownValue = result}
            )

            return nil
        end
    end
end