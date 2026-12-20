-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsRoactCommon.CoreScriptsRoactCommon.useScreenSize
-- Decompile time: 1.53 ms

local Parent = script.Parent.Parent
local React = require(Parent.React)

return function() -- Line: 6; upvalues: React (val)
    local v1, u7 = React.useState(Vector2.new(0, 0))
    local u12, u13 = React.useState(workspace.CurrentCamera)

    React.useEffect(
        function() -- Line: 10; upvalues: u13 (val)
            local u8 = (workspace:GetPropertyChangedSignal("CurrentCamera")):Connect(function()
                -- Line: 11
                -- upvalues: u13 (upval)
                u13(workspace.CurrentCamera)
            end)
            u13(workspace.CurrentCamera)

            return function() -- Line: 17; upvalues: u8 (val)
                u8:Disconnect()
            end
        end,
        {}
    )

    local v2 = {u12}
    React.useEffect(
        function() -- Line: 22; upvalues: u12 (val), u7 (val)
            if not u12 then
                return
            end

            u7(u12.ViewportSize)

            local u13 = (u12:GetPropertyChangedSignal("ViewportSize")):Connect(function()
                -- Line: 28
                -- upvalues: u7 (upval), u12 (upval)
                u7(u12.ViewportSize)
            end)

            return function() -- Line: 32; upvalues: u13 (val)
                u13:Disconnect()
            end
        end,
        v2
    )

    return v1
end