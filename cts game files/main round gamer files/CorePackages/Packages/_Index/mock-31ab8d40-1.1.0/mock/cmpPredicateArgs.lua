-- Script path: game:GetService("CorePackages").Packages._Index["mock-31ab8d40-1.1.0"].mock.cmpPredicateArgs
-- Decompile time: 1.35 ms

local fmtArgs = require(script.Parent.fmtArgs)
return function(a1, a2) -- Line: 4; upvalues: fmtArgs (val)
    if a1.n ~= a2.n then
        return false, "number of args in " .. (fmtArgs(a2)) .. " does not match number of predicates"
    end

    local n = a2.n

    for i = 1, n do
        if not a1[i](a2[i]) then
            return false, (fmtArgs(a2)) .. " does not match predicates at position " .. i
        end
    end

    return true
end