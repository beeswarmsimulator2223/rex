-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Stores.GetTransparencyStore.usePausableTimeout
-- Decompile time: 1.92 ms

local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local React = require(Parent.React)

return function(a1, a2, a3) -- Line: 9; upvalues: React (val); types: a1: boolean, a2: number, a3: function
    local u6 = React.useRef(0)
    local v1 = {a1, a2, a3}

    React.useEffect(
        function() -- Line: 11; upvalues: a2 (val), a1 (val), u6 (val), a3 (val)
            if not (a2 <= 0) and a1 then
                local u4 = os.clock()
                local u15 = task.delay(math.max(0, a2 - u6.current), a3)

                return function() -- Line: 18; upvalues: u6 (upval), u4 (val), u15 (val)
                    local v1 = u6
                    v1.current = v1.current + (os.clock() - u4)

                    pcall(task.cancel, u15)
                end
            end

            return nil
        end,
        v1
    )
end