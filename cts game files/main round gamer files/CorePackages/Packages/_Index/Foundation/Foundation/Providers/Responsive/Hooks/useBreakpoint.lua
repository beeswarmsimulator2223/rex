-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.Responsive.Hooks.useBreakpoint
-- Decompile time: 7.66 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Dash = require(Parent.Dash)
local React = require(Parent.React)
local usePrevious = (require(Parent.ReactUtils)).usePrevious
local Instance = (require(Foundation.Utility.Wrappers)).Instance

require(Foundation.Enums.Breakpoint)

local Constants = require(Foundation.Constants)
require(Foundation.Providers.Responsive.ResponsiveContext)

local useResponsive = require(Foundation.Providers.Responsive.useResponsive)
local withDefaults = require(Foundation.Utility.withDefaults)

local function calculateBreakpointFromWidth(a1, a2) -- Line: 28; types: a2: number
    local v1 = a1.order[#a1.order]

    for i, j in a1.order do
        if a2 <= a1.widths[j] then
            return j
        end
    end

    return v1
end

local function getBreakpointIndex(a1, a2) -- Line: 41; upvalues: Dash (val)
    return Dash.findIndex(
        a1.order,
        function(a1) -- Line: 42; upvalues: a2 (val)
            return a1 == a2
        end
    )
end

local function shouldChangeBreakpoint(a1, a2, a3, a4) -- Line: 47; upvalues: Dash (val); types: a2: number
    if not a4 then
        return true
    end

    if a3 == a4 then
        return false
    end

    if (Dash.findIndex(
        a1.order,
        function(a1) -- Line: 42; upvalues: a4 (val)
            return a1 == a4
        end
    ))
        < Dash.findIndex(
            a1.order,
            function(a1) -- Line: 42; upvalues: a3 (val)
                local v1

                if a1 == a3 then
                    v1 = true
                else
                    v1 = false
                end

                return v1
            end
        ) then
        return a1.widths[a4] + 5 < a2
    end

    return a2 < a1.widths[a3] - 5
end

return function(a1, a2)
    -- Line: 74
    -- upvalues: withDefaults (val), Constants (val), useResponsive (val), React (val), usePrevious (val), Dash (val)
    -- upvalues: Instance (val)
    -- types: a1: userdata?, a2: table?
    local u10 = withDefaults(
        a2 or {},
        {throttleTime = Constants.DEFAULT_DELAY_TIME}
    )
    local breakpoint = useResponsive().config.breakpoint
    local u18, u19 = React.useState(Vector2.zero)
    local X = u18.X
    local u24 = breakpoint.order[#breakpoint.order]

    for i, j in breakpoint.order do
        if X <= breakpoint.widths[j] then
            u24 = j
            break
        end
    end

    local v1, u46 = React.useState(u24)
    local u49 = usePrevious(v1)
    local useMemo = React.useMemo
    local v2 = {u10.throttleTime}
    local u59 = useMemo(
        function() -- Line: 87; upvalues: Dash (upval), u19 (val), u10 (val)
            return Dash.throttle(
                u19,
                u10.throttleTime,
                {leading = true, trailing = true}
            )
        end,
        v2
    )
    local v3 = {a1}

    React.useEffect(
        function() -- Line: 95; upvalues: a1 (val), Instance (upval), u59 (val), u19 (val)
            local u11 = nil

            if a1 then
                u11 = (Instance.GetPropertyChangedSignal(a1, "AbsoluteSize")):Connect(function()
                    -- Line: 99
                    -- upvalues: u59 (upval), a1 (upval)
                    u59(a1.AbsoluteSize)
                end)
                u19(a1.AbsoluteSize)
            end

            return function() -- Line: 105; upvalues: u11 (ref)
                if u11 then
                    u11:Disconnect()
                end
            end
        end,
        v3
    )

    local useEffect_2 = React.useEffect
    v3 = {breakpoint, u18.X, u24, u49}

    useEffect_2(
        function() -- Line: 112; upvalues: breakpoint (val), u18 (val), u24 (val), u49 (val), Dash (upval), u46 (val)
            local X = u18.X
            local u3 = u24
            local u4 = u49

            if if not u4 then
                true
            else
                if u3 ~= u4 then
                    if not ((Dash.findIndex(
                        breakpoint.order,
                        function(a1) -- Line: 42; upvalues: u4 (val)
                            return a1 == u4
                        end
                    ))
                        < Dash.findIndex(
                            breakpoint.order,
                            function(a1) -- Line: 42; upvalues: u3 (val)
                                return a1 == u3
                            end
                        )) then
                        X < breakpoint.widths[u3] - 5
                    else
                        breakpoint.widths[u4] + 5 < X
                else
                    false then
                u46(u24)
            end
        end,
        v3
    )

    return v1, u18
end