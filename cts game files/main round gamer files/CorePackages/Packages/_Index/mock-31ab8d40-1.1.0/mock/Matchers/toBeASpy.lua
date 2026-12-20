-- Script path: game:GetService("CorePackages").Packages._Index["mock-31ab8d40-1.1.0"].mock.Matchers.toBeASpy
-- Decompile time: 0.59 ms

local Parent_2 = script.Parent.Parent
local Spy = require(Parent_2.Spy)

return function(a1) -- Line: 4; upvalues: Spy (val)
    local v1 = Spy.is(a1)
    return {
        pass = v1,
        message = if not v1 then
            string.format("Expected object to be a Spy. Got %q instead.", (tostring(a1)))
        else
            "Expected object to be anything but a Spy.",
    }
end