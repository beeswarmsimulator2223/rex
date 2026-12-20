-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Common.Hooks.usePlayerGui
-- Decompile time: 1.06 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local useLocalPlayer = require(script.Parent.useLocalPlayer)

return function() -- Line: 5; upvalues: useLocalPlayer (val), React (val)
    local u1 = useLocalPlayer()
    local v1, u6 = React.useState(nil)
    local v2 = {u1}

    React.useEffect(
        function() -- Line: 9; upvalues: u1 (val), u6 (val)
            local u15 = nil

            if u1 then
                u6(u1:FindFirstChildOfClass("PlayerGui"))

                u15 = u1.ChildAdded:Connect(function(a1) -- Line: 15; upvalues: u6 (upval)
                    if a1:IsA("PlayerGui") then
                        u6(a1)
                    end
                end)
            end

            return function() -- Line: 22; upvalues: u15 (ref)
                if u15 then
                    u15:Disconnect()
                end
            end
        end,
        v2
    )

    return v1
end