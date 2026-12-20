-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.useScrollAwayHeaderPosition
-- Decompile time: 2.59 ms

local Parent = script:FindFirstAncestor("SduiSharedUtilities").Parent
local React = require(Parent.React)
local useDeviceInsets = (require(Parent.Responsive)).useDeviceInsets
local AppNavBar = require(Parent.AppNavBar)
local VisibilityControl = AppNavBar.VisibilityControl
local getScrollAwayEnabled = AppNavBar.getScrollAwayEnabled

return function(a1)
    -- Line: 21
    -- upvalues: getScrollAwayEnabled (val), useDeviceInsets (val), React (val), VisibilityControl (val)
    -- types: a1: table
    local headerHeightBinding = a1.headerHeightBinding
    local u11 = false

    if a1.enabled == true then
        u11 = getScrollAwayEnabled()

        if u11 then
            u11 = false

            if a1.scrollAwayHeight ~= nil then
                u11 = 0 < a1.scrollAwayHeight
            end
        end
    end

    local top = useDeviceInsets().top

    return React.useMemo(
        function()
            -- Line: 29
            -- upvalues: u11 (val), a1 (val), top (val), headerHeightBinding (val), VisibilityControl (upval)
            if u11 and a1.scrollAwayHeight then
                local scrollAwayHeight = a1.scrollAwayHeight
                local u10 = if not (top > 0) then
                    (-1 / 0)
                else
                    if not (top < scrollAwayHeight) then (-1 / 0) else top - scrollAwayHeight

                return (if headerHeightBinding == nil then (VisibilityControl.getHeaderBinding()):map(function(a1)
                    -- Line: 41
                    -- upvalues: scrollAwayHeight (val)
                    -- types: a1: number
                    return a1 * scrollAwayHeight
                end) else headerHeightBinding):map(function(a1)
                    -- Line: 44
                    -- upvalues: scrollAwayHeight (val), u10 (val)
                    -- types: a1: number
                    return UDim2.new(0, 0, 0, (math.max(a1 - scrollAwayHeight, u10)))
                end)
            end

            return UDim2.fromOffset(0, 0)
        end,
        {u11, a1.scrollAwayHeight, top, headerHeightBinding}
    )
end