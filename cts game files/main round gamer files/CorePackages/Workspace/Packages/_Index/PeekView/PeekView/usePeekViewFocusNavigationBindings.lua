-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PeekView.PeekView.usePeekViewFocusNavigationBindings
-- Decompile time: 2.06 ms

local Parent = (script:FindFirstAncestor("PeekView")).Parent
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local React = require(Parent.React)

return function(a1) -- Line: 7; upvalues: React (val), RunService (val), UserInputService (val)
    local v1 = {a1}
    React.useEffect(
        function() -- Line: 8; upvalues: RunService (upval), a1 (val), UserInputService (upval)
            local u0 = nil
            local u6 = RunService.Heartbeat:Connect(function(a1_2) -- Line: 10; upvalues: u0 (ref), a1 (upval)
                if u0 and u0.KeyCode == Enum.KeyCode.Thumbstick2 then
                    a1(u0, a1_2)
                end
            end)
            local u12 = UserInputService.InputChanged:Connect(function(a1, a2) -- Line: 15; upvalues: u0 (ref)
                if a1.KeyCode == Enum.KeyCode.Thumbstick2 then
                    if a1.UserInputState == Enum.UserInputState.Change then
                        u0 = a1
                        return
                    end

                    if a1.UserInputState == Enum.UserInputState.End then
                        u0 = nil
                    end
                end
            end)

            return function() -- Line: 25; upvalues: u6 (val), u12 (val)
                u6:Disconnect()
                u12:Disconnect()
            end
        end,
        v1
    )
end