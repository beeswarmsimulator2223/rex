-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.FailureReasonsAccumulator
-- Decompile time: 0.54 ms

local u0 = {}
u0.__index = u0

function u0.new() -- Line: 4; upvalues: u0 (val)
    return (setmetatable(
        {passed = true, reasons = {}},
        u0
    ))
end

function u0.updateReasons(a1, a2, a3) -- Line: 13; types: a1: table, a2: boolean, a3: table?
    if a2 then
        return
    end

    table.insert(a1.reasons, (table.concat(a3, "\n")))

    a1.passed = false
end

function u0.getFinalResults(a1) -- Line: 22
    if a1.passed then
        return true
    end

    return false, a1.reasons
end

return u0