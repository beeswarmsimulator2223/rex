-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.useWizardViewportLayout
-- Decompile time: 1.44 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local Responsive = require(Parent.Responsive)
local getWizardViewportLayout = require(Parent_2.getWizardViewportLayout)

return function() -- Line: 8; upvalues: Responsive (val), React (val), getWizardViewportLayout (val)
    local v1 = Responsive.useDeviceInsets()
    local v2, u7 = React.useState(nil)
    local v3 = React.useCallback(
        function(a1) -- Line: 11; upvalues: u7 (val); types: a1: userdata?
            if a1 == nil then
                return
            end

            local u6 = Rect.new(a1.AbsolutePosition, a1.AbsolutePosition + a1.AbsoluteSize)
            u7(function(a1) -- Line: 16; upvalues: u6 (val); types: a1: userdata?
                if a1 == u6 then
                    return a1
                end

                return u6
            end)
        end,
        {}
    )
    local v4 = Responsive.HardwareSafeAreaInsets.fullscreenGui()
    local v5 = Rect.new(v4.AbsolutePosition, v4.AbsolutePosition + v4.AbsoluteSize)

    return if not v2 then
        nil
    else
        if not (0 < v2.Width) then
            nil
        else
            if not (0 < v2.Height) then nil else getWizardViewportLayout(v2, v5, v1), v3
end