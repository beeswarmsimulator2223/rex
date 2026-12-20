-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Hooks.useScreenSize
-- Decompile time: 2.86 ms

local Parent = (script:FindFirstAncestor("MomentsCommon")).Parent
local React = require(Parent.React)

return function() -- Line: 21; upvalues: React (val)
    local v1, u4 = React.useState(function() -- Line: 22
        local CurrentCamera = workspace.CurrentCamera

        if CurrentCamera then
            return CurrentCamera.ViewportSize
        end

        return (Vector2.new((1 / 0), (1 / 0)))
    end)
    local u9, u10 = React.useState(workspace.CurrentCamera)

    React.useEffect(
        function() -- Line: 28; upvalues: u4 (val), u10 (val)
            local CurrentCamera = workspace.CurrentCamera

            if CurrentCamera then
                u4(CurrentCamera.ViewportSize)
            end

            local u13 = (workspace:GetPropertyChangedSignal("CurrentCamera")):Connect(function()
                -- Line: 34
                -- upvalues: u10 (upval)
                u10(workspace.CurrentCamera)
            end)

            return function() -- Line: 38; upvalues: u13 (val)
                u13:Disconnect()
            end
        end,
        {}
    )

    local v2 = {u9}
    React.useEffect(
        function() -- Line: 43; upvalues: u9 (val), u4 (val)
            if not u9 then
                return
            end

            u4(u9.ViewportSize)

            local u13 = (u9:GetPropertyChangedSignal("ViewportSize")):Connect(function()
                -- Line: 54
                -- upvalues: u9 (upval), u4 (upval)
                if u9 then
                    u4(u9.ViewportSize)
                end
            end)

            return function() -- Line: 60; upvalues: u13 (val)
                u13:Disconnect()
            end
        end,
        v2
    )

    return v1
end