-- Script path: game:GetService("CorePackages").Packages._Index["mock-31ab8d40-1.1.0"].mock.Matchers.toBeAMagicMock
-- Decompile time: 0.44 ms

local Parent_2 = script.Parent.Parent
local MagicMock = require(Parent_2.MagicMock)

return function(a1) -- Line: 4; upvalues: MagicMock (val)
    local v1 = MagicMock.is(a1)
    return {
        pass = v1,
        message = if not v1 then
            string.format("Expected object to be a MagicMock. Got %q instead.", (tostring(a1)))
        else
            "Expected object to be anything but a MagicMock.",
    }
end