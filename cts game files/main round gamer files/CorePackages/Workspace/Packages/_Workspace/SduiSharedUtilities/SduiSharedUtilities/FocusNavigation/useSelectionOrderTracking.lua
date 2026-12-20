-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.FocusNavigation.useSelectionOrderTracking
-- Decompile time: 2.15 ms

local Parent = (script:FindFirstAncestor("SduiSharedUtilities")).Parent
local React = require(Parent.React)

return function(a1) -- Line: 8; upvalues: React (val); types: a1: table
    React.useEffect(
        function() -- Line: 9; upvalues: a1 (val)
            local current = a1.current

            if not current then
                return
            end

            local u2 = -1
            local u7 = current.SelectionChanged:Connect(function(a1, a2, a3)
                -- Line: 17
                -- upvalues: current (val), u2 (ref)
                -- types: a1: boolean, a2: userdata?, a3: userdata?
                if a3 ~= nil
                    and a2 ~= nil
                    and a3:IsDescendantOf(current)
                    and a2:IsDescendantOf(current) then
                    a3.SelectionOrder = u2
                    u2 = u2 - 1
                end
            end)

            return function() -- Line: 31; upvalues: u7 (val)
                u7:Disconnect()
            end
        end,
        {}
    )
end