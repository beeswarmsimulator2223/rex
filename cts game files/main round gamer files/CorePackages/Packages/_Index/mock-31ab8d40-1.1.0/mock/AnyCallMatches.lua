-- Script path: game:GetService("CorePackages").Packages._Index["mock-31ab8d40-1.1.0"].mock.AnyCallMatches
-- Decompile time: 1.43 ms

local getCalls = require(script.Parent.getCalls)
local cmpLiteralArgs = require(script.Parent.cmpLiteralArgs)
local cmpPredicateArgs = require(script.Parent.cmpPredicateArgs)
local fmtArgs = require(script.Parent.fmtArgs)
local u20 = {}

function u20.args(a1, a2) -- Line: 10; upvalues: getCalls (val), fmtArgs (val)
    local v1, v2
    local v3 = getCalls(a1)
    local v4 = #v3

    if v4 == 0 then
        return false, "mock was not called"
    end

    local v5 = nil

    for i = 1, v4 do
        v2, v1 = a2(v3[i].args)
        v5 = v1

        if v2 then
            return true
        end
    end

    if not v5 then
        v5 = (fmtArgs(v3[v4].args)) .. " did not match"
    end

    if v4 > 1 then
        v5 = v5 .. " (+" .. v4 - 1 .. " other calls)"
    end

    return false, v5
end

function u20.literals(a1, ...) -- Line: 36; upvalues: u20 (val), cmpLiteralArgs (val)
    local u3 = table.pack(...)
    return u20.args(
        a1,
        function(a1) -- Line: 38; upvalues: cmpLiteralArgs (upval), u3 (val)
            return cmpLiteralArgs(u3, a1)
        end
    )
end

function u20.predicates(a1, ...) -- Line: 43; upvalues: u20 (val), cmpPredicateArgs (val)
    local u3 = table.pack(...)
    return u20.args(
        a1,
        function(a1) -- Line: 45; upvalues: cmpPredicateArgs (upval), u3 (val)
            return cmpPredicateArgs(u3, a1)
        end
    )
end

return u20