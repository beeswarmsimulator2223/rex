-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.VersionHistory.useScrollEndReached
-- Decompile time: 2.41 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local React = require(Parent.React)

return function(a1, a2, a3) -- Line: 8; upvalues: React (val); types: a2: number, a3: function
    local v1 = {a1, a2, a3}
    React.useEffect(
        function() -- Line: 13; upvalues: a1 (val), a2 (val), a3 (val)
            local current = a1.current

            if current == nil then
                return
            end

            local u3 = {}

            for i, j in {"CanvasPosition", "AbsoluteCanvasSize", "AbsoluteWindowSize"} do
                table.insert(
                    u3,
                    ((current:GetPropertyChangedSignal(j)):Connect(function()
                        -- Line: 19
                        -- upvalues: current (val), a2 (upval), a3 (upval)
                        local Y = current.AbsoluteWindowSize.Y

                        if current.AbsoluteCanvasSize.Y - Y - current.CanvasPosition.Y
                            <= Y * a2 then
                            a3()
                        end
                    end))
                )
            end

            local Y = current.AbsoluteWindowSize.Y

            if current.AbsoluteCanvasSize.Y - Y - current.CanvasPosition.Y <= Y * a2 then
                a3()
            end

            return function() -- Line: 34; upvalues: u3 (val)
                for i, j in u3 do
                    j:Disconnect()
                end
            end
        end,
        v1
    )
end