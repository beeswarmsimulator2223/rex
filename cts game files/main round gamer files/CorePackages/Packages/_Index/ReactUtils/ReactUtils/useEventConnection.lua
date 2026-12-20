-- Script path: game:GetService("CorePackages").Packages._Index.ReactUtils.ReactUtils.useEventConnection
-- Decompile time: 1.50 ms

local Parent = script:FindFirstAncestor("ReactUtils").Parent
local React = require(Parent.React)

require(Parent.GoodSignal)

return function(a1, a2, a3) -- Line: 8; upvalues: React (val); types: a2: function, a3: table?
    local u7 = React.useMemo(
        function() -- Line: 13; upvalues: a2 (val)
            return a2
        end,
        a3
    )
    local v1 = {a1, u7}

    React.useEffect(
        function() -- Line: 17; upvalues: a1 (val), u7 (val)
            if a1 == nil then
                return nil
            end

            if typeof(a1) == "RBXScriptSignal" then
                local u9 = a1:Connect(u7)
                return function() -- Line: 26; upvalues: u9 (val)
                    u9:Disconnect()
                end
            end

            local u15 = a1:Connect(u7)

            return function() -- Line: 33; upvalues: u15 (val)
                u15:Disconnect()
            end
        end,
        v1
    )
end