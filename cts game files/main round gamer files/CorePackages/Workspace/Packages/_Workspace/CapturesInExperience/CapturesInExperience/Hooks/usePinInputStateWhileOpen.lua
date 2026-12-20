-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Hooks.usePinInputStateWhileOpen
-- Decompile time: 3.68 ms

local UserInputService = game:GetService("UserInputService")
local Parent_3 = script.Parent.Parent.Parent
local React = require(Parent_3.React)
local Default = Enum.MouseBehavior.Default

return function(a1, a2)
    -- Line: 30
    -- upvalues: React (val), UserInputService (val), Default (val)
    -- types: a1: boolean?
    local v1 = {a1, a2}
    React.useEffect(
        function() -- Line: 31; upvalues: a1 (val), a2 (val), UserInputService (upval), Default (upval)
            if not a1 then
                return
            end

            local u3 = if a2 == nil then UserInputService else a2
            local u4 = {
                MouseBehavior = u3.MouseBehavior,
                MouseIconEnabled = u3.MouseIconEnabled,
                MouseIcon = u3.MouseIcon,
            }

            local function pin(a1, a2) -- Line: 44; upvalues: u3 (val); types: a1: string
                u3[a1] = a2
            end

            u3.MouseBehavior = Default
            u3.MouseIconEnabled = true
            u3.MouseIcon = ""

            local function watch(a1, a2) -- Line: 52; upvalues: u3 (val), u4 (val); types: a1: string
                return (u3:GetPropertyChangedSignal(a1)):Connect(function()
                    -- Line: 53
                    -- upvalues: u3 (upval), a1 (val), a2 (val), u4 (upval)
                    local v1 = u3[a1]

                    if v1 ~= a2 then
                        u4[a1] = v1
                        u3[a1] = a2
                    end
                end)
            end

            local u14 = {}
            local u15 = Default
            local PropertyChangedSignal = u3:GetPropertyChangedSignal("MouseBehavior")
            local u20 = "MouseBehavior"
            local v1 = PropertyChangedSignal:Connect(function()
                -- Line: 53
                -- upvalues: u3 (val), u20 (val), u15 (val), u4 (val)
                local v1 = u3[u20]

                if v1 ~= u15 then
                    u4[u20] = v1
                    u3[u20] = u15
                end
            end)
            local PropertyChangedSignal_2 = u3:GetPropertyChangedSignal("MouseIconEnabled")
            local u30 = "MouseIconEnabled"
            local u31 = true
            local v2 = PropertyChangedSignal_2:Connect(function()
                -- Line: 53
                -- upvalues: u3 (val), u30 (val), u31 (val), u4 (val)
                local v1 = u3[u30]

                if v1 ~= u31 then
                    u4[u30] = v1
                    u3[u30] = u31
                end
            end)
            u14[1] = v1
            u14[2] = v2
            u14[3] = watch("MouseIcon", "")

            return function() -- Line: 68; upvalues: u14 (val), u3 (val), u4 (val)
                for i, j in u14 do
                    j:Disconnect()
                end

                u3.MouseBehavior = u4.MouseBehavior
                u3.MouseIconEnabled = u4.MouseIconEnabled
                u3.MouseIcon = u4.MouseIcon
            end
        end,
        v1
    )
end