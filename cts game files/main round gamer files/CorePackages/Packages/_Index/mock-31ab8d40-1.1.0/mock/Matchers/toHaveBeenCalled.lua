-- Script path: game:GetService("CorePackages").Packages._Index["mock-31ab8d40-1.1.0"].mock.Matchers.toHaveBeenCalled
-- Decompile time: 1.71 ms

local Parent = script.Parent.Parent
local MagicMock = require(Parent.MagicMock)
local Spy = require(Parent.Spy)
local getCalls = require(Parent.getCalls)

return function(a1, a2) -- Line: 6; upvalues: MagicMock (val), Spy (val), getCalls (val)
    local v1, v2
    local v3 = MagicMock.is(a1) or Spy.is(a1)

    if not v3 then
        return {
            pass = false,
            message = string.format("expect(mock) must be a MagicMock or Spy when .toHaveBeenCalled is used. Given %s instead", (tostring(a1))),
        }
    end

    local v4 = #getCalls(a1)

    if not a2 then
        v2 = v4 > 0
            and string.format("Expected %s to never have been called. Was called %d times instead.", tostring(a1), v4)
            or string.format("Expected %s to have been called at least once.", (tostring(a1)))
        return {pass = v1, message = v2}
    end

    v2 = false

    if type(a2) == "number" then
        v2 = false

        if a2 > 0 then
            v2 = a2 % 1 == 0
        end
    end

    if not v2 then
        return {
            pass = false,
            message = string.format("expectedTimesCalled must be a positive integer. Given %s instead.", (tostring(a2))),
        }
    end

    local v5 = a2 == v4
        and string.format("Expected %s to not have been called exactly %d times.", tostring(a1), a2)
        or string.format("Expected %s to have been called %d times. Was called %d times instead.", tostring(a1), a2, v4)

    return {pass = v1, message = v5}
end