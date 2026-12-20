-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.Overlay.useSharedViewportBreakpoint
-- Decompile time: 2.72 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)

require(Foundation.Enums.Breakpoint)
require(script.Parent.ViewportBreakpointContext)

local useBreakpoint = require(Foundation.Providers.Responsive.Hooks.useBreakpoint)
local useResponsive = require(Foundation.Providers.Responsive.useResponsive)

return function(a1)
    -- Line: 16
    -- upvalues: React (val), useResponsive (val), useBreakpoint (val)
    -- types: a1: userdata?
    local v1, u5 = React.useState(false)
    local u9 = React.useRef(0)
    local breakpoint = useResponsive().config.breakpoint
    local u19 = useBreakpoint(if not v1 then nil else a1)
    local u26 = React.useCallback(
        function() -- Line: 22; upvalues: u9 (val), u5 (val)
            local v1 = u9
            v1.current = v1.current + 1

            u5(true)

            return function() -- Line: 26; upvalues: u9 (upval), u5 (upval)
                local v1 = u9
                v1.current = v1.current - 1

                if u9.current == 0 then
                    u5(false)
                end
            end
        end,
        {}
    )

    return React.useMemo(
        function() -- Line: 34; upvalues: a1 (val), breakpoint (val), u19 (val), u26 (val)
            return {screen = a1, breakpointConfig = breakpoint, breakpoint = u19, register = u26}
        end,
        {a1, breakpoint, u19, u26}
    )
end