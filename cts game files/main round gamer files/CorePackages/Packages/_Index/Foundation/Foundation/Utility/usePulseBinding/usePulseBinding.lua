-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.usePulseBinding.usePulseBinding
-- Decompile time: 1.73 ms

local Parent = script:FindFirstAncestor("Foundation").Parent
local React = require(Parent.React)
local useClock = (require(Parent.ReactUtils)).useClock
local u16 = NumberRange.new(0, 1)

return function(a1, a2)
    -- Line: 15
    -- upvalues: useClock (val), u16 (val), React (val)
    -- types: a1: number?, a2: userdata?
    local u3 = useClock()
    local u4 = a1 or 1
    local u6 = if not a2 then u16 else a2

    return React.useMemo(
        function() -- Line: 22; upvalues: u3 (val), u4 (val), u6 (val)
            return u3:map(function(a1) -- Line: 23; upvalues: u4 (upval), u6 (upval); types: a1: number
                return math.map(math.sin(a1 * 3.141592653589793 / u4) ^ 2, 0, 1, u6.Min, u6.Max)
            end)
        end,
        {a1, a2}
    )
end