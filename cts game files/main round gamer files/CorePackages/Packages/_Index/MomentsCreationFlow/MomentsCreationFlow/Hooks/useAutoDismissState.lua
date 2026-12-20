-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCreationFlow.MomentsCreationFlow.Hooks.useAutoDismissState
-- Decompile time: 1.47 ms

local Parent = (script:FindFirstAncestor("MomentsCreationFlow")).Parent
local React = require(Parent.React)
local useCallback = React.useCallback
local useEffect = React.useEffect
local useRef = React.useRef
local useState = React.useState

return function(a1, a2)
    -- Line: 13
    -- upvalues: useRef (val), useState (val), useCallback (val), useEffect (val)
    -- types: a1: boolean?, a2: number?
    local u4 = useRef(nil)
    local v1, u8 = useState(a1 or true)
    local v2 = {a2, v1}
    local u14 = useCallback(
        function() -- Line: 17; upvalues: u4 (val), u8 (val), a2 (val)
            if u4.current then
                task.cancel(u4.current)
            end

            u8(true)

            u4.current = task.delay(
                a2 or 5,
                function() -- Line: 23; upvalues: u8 (upval)
                    u8(false)
                end
            )
        end,
        v2
    )
    local v3 = {a2}

    useEffect(
        function() -- Line: 28; upvalues: u14 (val), u4 (val)
            u14()
            return function() -- Line: 31; upvalues: u4 (upval)
                if u4.current then
                    task.cancel(u4.current)

                    u4.current = nil
                end
            end
        end,
        v3
    )

    return v1, u14
end