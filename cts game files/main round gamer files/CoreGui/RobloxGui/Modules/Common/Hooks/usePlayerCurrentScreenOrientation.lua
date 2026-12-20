-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Common.Hooks.usePlayerCurrentScreenOrientation
-- Decompile time: 0.98 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local usePlayerGui = require(script.Parent.usePlayerGui)

return function() -- Line: 5; upvalues: usePlayerGui (val), React (val)
    local u1 = usePlayerGui()
    local v1, u6 = React.useState(nil)
    local v2 = {u1}

    React.useEffect(
        function() -- Line: 9; upvalues: u1 (val), u6 (val)
            local u15 = nil

            if u1 then
                u6(u1.CurrentScreenOrientation)

                u15 = (u1:GetPropertyChangedSignal("CurrentScreenOrientation")):Connect(function()
                    -- Line: 15
                    -- upvalues: u6 (upval), u1 (upval)
                    u6(u1.CurrentScreenOrientation)
                end)
            end

            return function() -- Line: 20; upvalues: u15 (ref)
                if u15 then
                    u15:Disconnect()
                end
            end
        end,
        v2
    )

    return v1
end