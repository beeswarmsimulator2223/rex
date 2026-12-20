-- Script path: game:GetService("CorePackages").Packages._Index.tutils.tutils.unitTests.expectTable
-- Decompile time: 1.33 ms

local shallowEqual = require(script.Parent.Parent.shallowEqual)
local toString = require(script.Parent.Parent.toString)

return function(a1) -- Line: 4; upvalues: shallowEqual (val), toString (val)
    return {
        toEqual = function(a1_2) -- Line: 6; upvalues: shallowEqual (upval), a1 (val), toString (upval)
            assert(shallowEqual(a1, a1_2), (string.format("expected: %s\ninstead got: %s", toString(a1_2), (toString(a1)))))
        end,
    }
end