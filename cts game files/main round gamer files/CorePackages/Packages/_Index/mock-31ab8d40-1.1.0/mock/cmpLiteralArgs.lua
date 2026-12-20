-- Script path: game:GetService("CorePackages").Packages._Index["mock-31ab8d40-1.1.0"].mock.cmpLiteralArgs
-- Decompile time: 0.95 ms

local fmtArgs = require(script.Parent.fmtArgs)
return function(a1, a2) -- Line: 4; upvalues: fmtArgs (val)
    if a1.n ~= a2.n then
        return false,
            "number of literals in "
                .. (fmtArgs(a1)) .. " does not match number of args in " .. fmtArgs(a2)
    end

    local n = a1.n

    for i = 1, n do
        if a1[i] ~= a2[i] then
            return false, "expected " .. (fmtArgs(a1)) .. ", got " .. fmtArgs(a2)
        end
    end

    return true
end