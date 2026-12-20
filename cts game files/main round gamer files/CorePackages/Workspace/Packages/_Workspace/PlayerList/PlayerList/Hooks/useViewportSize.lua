-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Hooks.useViewportSize
-- Decompile time: 2.09 ms

local Parent = script.Parent.Parent.Parent
local React = require(Parent.React)

return function() -- Line: 6; upvalues: React (val)
    local CurrentCamera = workspace.CurrentCamera
    local v1, u12 = React.useState(if not CurrentCamera then Vector2.new(1280, 720) else CurrentCamera.ViewportSize)

    React.useEffect(
        function() -- Line: 11; upvalues: u12 (val)
            local CurrentCamera = workspace.CurrentCamera

            if not CurrentCamera then
                return function() -- Line: 14
                end
            end

            u12(CurrentCamera.ViewportSize)

            local u13 = (CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(function()
                -- Line: 17
                -- upvalues: u12 (upval), CurrentCamera (val)
                u12(CurrentCamera.ViewportSize)
            end)

            return function() -- Line: 20; upvalues: u13 (val)
                u13:Disconnect()
            end
        end,
        {}
    )

    return v1
end