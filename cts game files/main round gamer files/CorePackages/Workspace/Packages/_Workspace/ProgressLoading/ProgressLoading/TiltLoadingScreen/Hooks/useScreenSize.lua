-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.TiltLoadingScreen.Hooks.useScreenSize
-- Decompile time: 4.54 ms

local Parent_2 = (script:FindFirstAncestor("TiltLoadingScreen")).Parent.Parent
local React = require(Parent_2.React)

return function() -- Line: 7; upvalues: React (val)
    local v1, u4 = React.useState(function() -- Line: 8
        local CurrentCamera = workspace.CurrentCamera

        if CurrentCamera then
            return CurrentCamera.ViewportSize
        end

        return (Vector2.new(0, 0))
    end)
    local u9, u10 = React.useState(workspace.CurrentCamera)

    React.useEffect(
        function() -- Line: 14; upvalues: u10 (val)
            local u8 = (workspace:GetPropertyChangedSignal("CurrentCamera")):Connect(function()
                -- Line: 15
                -- upvalues: u10 (upval)
                u10(workspace.CurrentCamera)
            end)
            u10(workspace.CurrentCamera)

            return function() -- Line: 21; upvalues: u8 (val)
                u8:Disconnect()
            end
        end,
        {}
    )

    local v2 = {u9}
    React.useEffect(
        function() -- Line: 26; upvalues: u9 (val), u4 (val)
            if not u9 then
                return
            end

            u4(u9.ViewportSize)

            local u13 = (u9:GetPropertyChangedSignal("ViewportSize")):Connect(function()
                -- Line: 32
                -- upvalues: u4 (upval), u9 (upval)
                u4(u9.ViewportSize)
            end)

            return function() -- Line: 36; upvalues: u13 (val)
                u13:Disconnect()
            end
        end,
        v2
    )

    return v1
end