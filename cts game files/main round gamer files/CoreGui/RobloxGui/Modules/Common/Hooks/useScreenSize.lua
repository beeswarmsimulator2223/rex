-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Common.Hooks.useScreenSize
-- Decompile time: 1.92 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)

return function() -- Line: 4; upvalues: React (val)
    local u0 = nil
    local u1 = nil
    local v1, u9 = React.useState(Vector2.new(0, 0))

    local function u10() -- Line: 9; upvalues: u9 (val)
        local CurrentCamera = workspace.CurrentCamera

        if CurrentCamera then
            u9(Vector2.new(CurrentCamera.ViewportSize.X, CurrentCamera.ViewportSize.Y))
        end
    end

    local function u11() -- Line: 16; upvalues: u1 (ref), u10 (val)
        local CurrentCamera = workspace.CurrentCamera

        if u1 then
            pcall(function() -- Line: 20; upvalues: u1 (upval)
                u1:Disconnect()
            end)

            u1 = nil
        end

        if CurrentCamera then
            u1 = (CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(u10)
        end
    end

    React.useEffect(
        function() -- Line: 31; upvalues: u0 (ref), u11 (val), u9 (val), u1 (ref)
            u0 = (workspace:GetPropertyChangedSignal("CurrentCamera")):Connect(u11)
            u11()

            local CurrentCamera = workspace.CurrentCamera

            if CurrentCamera then
                u9(Vector2.new(CurrentCamera.ViewportSize.X, CurrentCamera.ViewportSize.Y))
            end

            return function() -- Line: 36; upvalues: u0 (upval), u1 (upval)
                if u0 then
                    u0:Disconnect()
                end

                if u1 then
                    u1:Disconnect()
                end
            end
        end,
        {}
    )

    return v1
end