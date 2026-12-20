-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Hooks.useSlideOpenCloseAnimation
-- Decompile time: 5.73 ms

local Parent = script.Parent.Parent.Parent
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)

local function springOptions(a1, a2) -- Line: 53; types: a1: table, a2: number?
    return {dampingRatio = a1.dampingRatio, frequency = a1.frequency, startingValue = a2}
end

return {
    MENU_ZOOM_CLOSED_SCALE = 1.25,
    PANEL_RECESS_SCALE = 0.95,
    PANEL_RECESS_TRANSPARENCY = 0.6,
    useSlideOpenCloseAnimation = function(a1, a2, a3) -- Line: 61; upvalues: React (val), ReactOtter (val); types: a1: boolean, a2: table
        local v1, u7 = React.useState(a1)
        local u11 = React.useRef(a1)
        u11.current = a1
        local u15 = React.useRef(true)

        if a1 and not v1 then
            u7(true)
        end

        local v2 = React.useCallback(
            function() -- Line: 78; upvalues: u11 (val), u7 (val)
                if not u11.current then
                    u7(false)
                end
            end,
            {}
        )
        local u36, u37 = ReactOtter.useAnimatedBinding(if not a1 then a2.hiddenOffset else 0, v2)
        local v3 = {u36}
        local v4 = React.useMemo(
            function() -- Line: 86; upvalues: u36 (val)
                return u36:map(function(a1) -- Line: 87; types: a1: number
                    return UDim2.new(a1, 0, 0, 0)
                end)
            end,
            v3
        )
        local v5 = {a1, a3, a2}

        React.useEffect(
            function() -- Line: 94; upvalues: u15 (val), a1 (val), u7 (val), a2 (val), u37 (val), ReactOtter (upval)
                local current = u15.current
                u15.current = false

                if not a1 then
                    if current then
                        return
                    end

                    u37(
                        ReactOtter.spring(
                            a2.hiddenOffset,
                            {dampingRatio = a2.dampingRatio, frequency = a2.frequency}
                        )
                    )

                    return
                end

                u7(true)

                if current and not a2.animateInitialOpen then
                    return
                end

                u37(
                    ReactOtter.spring(
                        0,
                        {
                            dampingRatio = a2.dampingRatio,
                            frequency = a2.frequency,
                            startingValue = a2.openStartOffset,
                        }
                    )
                )
            end,
            v5
        )

        return {offset = u36, position = v4, shouldMount = v1}
    end,
    PANEL_SLIDE_CONFIG = {
        hiddenOffset = 1.1,
        openStartOffset = 0.2,
        dampingRatio = 1,
        frequency = 7,
        animateInitialOpen = false,
    },
    PANEL_ZOOM_CONFIG = {
        hiddenOffset = 1,
        openStartOffset = 1,
        dampingRatio = 1,
        frequency = 4,
        animateInitialOpen = false,
    },
    MENU_SLIDE_CONFIG = {
        hiddenOffset = 1,
        openStartOffset = 1,
        dampingRatio = 1,
        frequency = 4,
        animateInitialOpen = true,
    },
    MOBILE_ZOOM_SPRING = {dampingRatio = 1, frequency = 4},
}