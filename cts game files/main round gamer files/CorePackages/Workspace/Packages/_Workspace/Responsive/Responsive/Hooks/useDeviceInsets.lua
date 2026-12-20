-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Responsive.Responsive.Hooks.useDeviceInsets
-- Decompile time: 3.53 ms

local Parent = (script:FindFirstAncestor("Responsive")).Parent
local React = require(Parent.React)
local HardwareSafeAreaInsets = require(script.Parent.Parent.HardwareSafeAreaInsets)

return function() -- Line: 6; upvalues: React (val), HardwareSafeAreaInsets (val)
    local u5, u6 = React.useState(HardwareSafeAreaInsets.deviceInsets())
    React.useLayoutEffect(
        function() -- Line: 8; upvalues: HardwareSafeAreaInsets (upval), u6 (val), u5 (val)
            local u4 = HardwareSafeAreaInsets:connect(u6)

            if HardwareSafeAreaInsets.diffInsets(u5, HardwareSafeAreaInsets.deviceInsets()) then
                u6(HardwareSafeAreaInsets.deviceInsets)
            end

            return function() -- Line: 13; upvalues: u4 (val)
                u4:disconnect()
            end
        end,
        {}
    )

    return u5
end