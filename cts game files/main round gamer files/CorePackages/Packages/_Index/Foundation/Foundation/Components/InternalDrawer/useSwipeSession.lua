-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalDrawer.useSwipeSession
-- Decompile time: 1.42 ms

local Parent = (script:FindFirstAncestor("Foundation")).Parent
local React = require(Parent.React)
local gestureInput = require(script.Parent.gestureInput)

return function(a1, a2, a3, a4)
    -- Line: 15
    -- upvalues: React (val), gestureInput (val)
    -- types: a2: function, a3: table, a4: boolean
    local u7 = React.useRef(a1)
    u7.current = a1
    local u11 = React.useState(function() -- Line: 23; upvalues: a2 (val), u7 (val)
        return a2(u7)
    end)
    local v1 = {a4}

    React.useEffect(
        function() -- Line: 28; upvalues: a4 (val), gestureInput (upval), a3 (val), u11 (val)
            if not a4 then
                return
            end

            local u7 = gestureInput.connectPointer({
                onBegan = function(a1) -- Line: 34; upvalues: a3 (upval), u11 (upval); types: a1: userdata
                    return a3.onInputBegan(u11, a1)
                end,
                onChanged = function(a1) -- Line: 37; upvalues: a3 (upval), u11 (upval); types: a1: userdata
                    a3.onInputChanged(u11, a1)
                end,
                onEnded = function(a1) -- Line: 40; upvalues: a3 (upval), u11 (upval); types: a1: userdata
                    return a3.onInputEnded(u11, a1)
                end,
            })

            return function() -- Line: 45; upvalues: u7 (val), a3 (upval), u11 (upval)
                u7()
                a3.reset(u11)
            end
        end,
        v1
    )
end