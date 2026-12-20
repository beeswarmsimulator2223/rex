-- Script path: game:GetService("CorePackages").Packages._Index.SignalsFlags.SignalsFlags
-- Decompile time: 0.92 ms

local result, result_2, result_3, result_4, result_5
_, result = xpcall(
    function() -- Line: 1
        return game:DefineFastFlag("SignalsSchedulerResetStateAfterErrors", false)
    end,
    function() -- Line: 3
        return true
    end
)
_, result_2 = xpcall(
    function() -- Line: 7
        return game:DefineFastFlag("SignalsEffectCleanup", false)
    end,
    function() -- Line: 9
        return true
    end
)
_, result_3 = xpcall(
    function() -- Line: 13
        return game:DefineFastFlag("SignalsCompactSignal", false)
    end,
    function() -- Line: 15
        return true
    end
)
_, result_4 = xpcall(
    function() -- Line: 19
        return game:DefineFastFlag("SignalsCompactComputed", false)
    end,
    function() -- Line: 21
        return true
    end
)
_, result_5 = xpcall(
    function() -- Line: 25
        return game:DefineFastFlag("SignalsCompactEffect", false)
    end,
    function() -- Line: 27
        return true
    end
)

return {
    SignalsSchedulerResetStateAfterErrors = result,
    SignalsEffectCleanup = result_2,
    SignalsCompactSignal = result_3,
    SignalsCompactComputed = result_4,
    SignalsCompactEffect = result_5,
}