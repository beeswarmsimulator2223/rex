-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.Responsive.Hooks.useViewportBreakpoint
-- Decompile time: 3.23 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)

require(Foundation.Enums.Breakpoint)

local Flags = require(Foundation.Utility.Flags)
local ViewportBreakpointContext = require(Foundation.Providers.Overlay.ViewportBreakpointContext)
local useBreakpoint = require(Foundation.Providers.Responsive.Hooks.useBreakpoint)
local useResponsive = require(Foundation.Providers.Responsive.useResponsive)
local useScreen = require(Foundation.Providers.Overlay.useScreen)

return function()
    -- Line: 15
    -- upvalues: useScreen (val), Flags (val), React (val), ViewportBreakpointContext (val), useResponsive (val)
    -- upvalues: useBreakpoint (val)
    local v1 = useScreen()

    if not Flags.FoundationSharedViewportBreakpoint then
        return (useBreakpoint(v1))
    end

    local v2 = React.useContext(ViewportBreakpointContext)
    local breakpoint = (useResponsive()).config.breakpoint
    local v3 = if not v2 then
        nil
    else
        if v2.screen ~= v1 then nil else if v2.breakpointConfig ~= breakpoint then nil else v2
    local register = if not v3 then nil else v3.register
    local v4 = {register}

    React.useLayoutEffect(
        function() -- Line: 28; upvalues: register (val)
            if register then
                return (register())
            end

            return nil
        end,
        v4
    )

    local v5 = useBreakpoint(if not v3 then v1 else nil)

    if v3 then
        return v3.breakpoint
    end

    return v5
end