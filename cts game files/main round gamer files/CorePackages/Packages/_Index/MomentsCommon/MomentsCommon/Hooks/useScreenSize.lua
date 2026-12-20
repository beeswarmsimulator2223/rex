-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCommon.MomentsCommon.Hooks.useScreenSize
-- Decompile time: 2.37 ms

local Parent = (script:FindFirstAncestor("MomentsCommon")).Parent
local React = require(Parent.React)

return function() -- Line: 6; upvalues: React (val)
    local v1, u7 = React.useState(Vector2.new((1 / 0), (1 / 0)))
    local u12, u13 = React.useState(workspace.CurrentCamera)

    React.useEffect(
        function() -- Line: 10; upvalues: u13 (val), u12 (val), u7 (val)
            local u8 = (workspace:GetPropertyChangedSignal("CurrentCamera")):Connect(function()
                -- Line: 11
                -- upvalues: u13 (upval)
                u13(workspace.CurrentCamera)
            end)

            if u12 then
                u7(u12.ViewportSize)
            end

            return function() -- Line: 19; upvalues: u8 (val)
                u8:Disconnect()
            end
        end,
        {}
    )

    local v2 = {u12}
    React.useEffect(
        function() -- Line: 24; upvalues: u12 (val), u7 (val)
            if not u12 then
                return
            end

            local u9 = (u12:GetPropertyChangedSignal("ViewportSize")):Connect(function()
                -- Line: 29
                -- upvalues: u12 (upval), u7 (upval)
                if u12 then
                    u7(u12.ViewportSize)
                end
            end)

            return function() -- Line: 35; upvalues: u9 (val)
                u9:Disconnect()
            end
        end,
        v2
    )

    return v1
end