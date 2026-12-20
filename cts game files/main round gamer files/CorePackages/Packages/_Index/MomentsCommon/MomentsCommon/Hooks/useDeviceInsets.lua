-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCommon.MomentsCommon.Hooks.useDeviceInsets
-- Decompile time: 1.04 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local React = require(Parent.React)
local HardwareSafeAreaInsets = require(MomentsCommon.Utils.HardwareSafeAreaInsets)

return function() -- Line: 8; upvalues: React (val), HardwareSafeAreaInsets (val)
    local u5, u6 = React.useState(HardwareSafeAreaInsets.deviceInsets())
    React.useLayoutEffect(
        function() -- Line: 10; upvalues: HardwareSafeAreaInsets (upval), u6 (val), u5 (val)
            local u4 = HardwareSafeAreaInsets:connect(u6)

            if HardwareSafeAreaInsets.diffInsets(u5, HardwareSafeAreaInsets.deviceInsets()) then
                u6(HardwareSafeAreaInsets.deviceInsets)
            end

            return function() -- Line: 15; upvalues: u4 (val)
                u4.disconnect()
            end
        end,
        {}
    )

    return u5
end