-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.HeightReveal
-- Decompile time: 8.14 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local Motion = require(Parent.Motion)
local React = require(Parent.React)
local View = Foundation.View
local UserGameSettings = UserSettings():GetService("UserGameSettings")

return function(a1)
    -- Line: 33
    -- upvalues: Foundation (val), UserGameSettings (val), React (val), Motion (val), View (val)
    -- types: a1: table
    local u4 = Foundation.Hooks.useTokens()
    local isOpen = a1.isOpen
    local u8 = a1.isHeldOpen == true
    local u11 = isOpen or u8
    local reducedMotion = Foundation.Hooks.usePreferences().reducedMotion

    if not reducedMotion then
        reducedMotion = UserGameSettings.ReducedMotion
    end

    local u22, u23 = React.useBinding(0)
    local v1, u29 = React.useState({isAnimating = false, isMounted = u11})
    local u38, u39 = Motion.useMotion({progress = if not u11 then 0 else 1})
    local u44 = React.useRef(u11)
    local u50 = React.useRef(isOpen)
    local u56 = React.useRef(u8)
    local u60 = React.useRef(0)
    local v2 = {reducedMotion, u4}
    local u72 = React.useMemo(
        function() -- Line: 50; upvalues: u4 (val), Motion (upval), reducedMotion (val)
            local StandardOut = u4.Ease.StandardOut
            local v1 = Motion.transition({
                duration = if not reducedMotion then u4.Time.Time_200 else 0,
                easingStyle = StandardOut,
            })
            local v2 = Motion.transition({duration = 0, easingStyle = StandardOut})

            return {
                open = Motion.createState(
                    {progress = 1},
                    {default = v1}
                ),
                closed = Motion.createState(
                    {progress = 0},
                    {default = v1}
                ),
                openAtOnce = Motion.createState(
                    {progress = 1},
                    {default = v2}
                ),
                closedAtOnce = Motion.createState(
                    {progress = 0},
                    {default = v2}
                ),
            }
        end,
        v2
    )

    React.useLayoutEffect(
        function() -- Line: 69; upvalues: u60 (val)
            return function() -- Line: 70; upvalues: u60 (upval)
                local v1 = u60
                v1.current = v1.current + 1
            end
        end,
        {}
    )

    local v3 = {u11, isOpen, u8, reducedMotion, u72, u39}
    React.useLayoutEffect(
        function()
            -- Line: 76
            -- upvalues: u50 (val), isOpen (val), u56 (val), u8 (val), u44 (val), u11 (val), u60 (val), u29 (val)
            -- upvalues: u39 (val), u72 (val), reducedMotion (val)
            local v1
            local v2 = u50.current ~= isOpen
            local v3 = u56.current ~= u8
            u50.current = isOpen
            u56.current = u8

            if u44.current == u11 then
                if u11 and not isOpen then
                    if v2 or v3 then
                        v1 = u60
                        v1.current = v1.current + 1

                        u29(function(a1) -- Line: 85; types: a1: table
                            if a1.isAnimating then
                                return {isMounted = true, isAnimating = false}
                            end

                            return a1
                        end)

                        u39(u72.openAtOnce)
                    end
                end

                return
            end

            u44.current = u11
            v1 = u60
            v1.current = v1.current + 1
            local current = u60.current

            if not reducedMotion and v2 and not v3 then
                local open = if not u11 then u72.closed else u72.open
                u29({isMounted = true, isAnimating = true})

                u39(
                    open,
                    {
                        onAnimationComplete = function(a1) -- Line: 106; upvalues: u60 (upval), current (val), u29 (upval), u11 (upval)
                            if a1 == true and u60.current == current then
                                u29({isAnimating = false, isMounted = u11})
                            end
                        end,
                    }
                )

                return
            end

            u29({isAnimating = false, isMounted = u11})
            u39(if not u11 then u72.closedAtOnce else u72.openAtOnce)
        end,
        v3
    )

    local useMemo_2 = React.useMemo
    v3 = {u38.progress, u22}
    local v4 = useMemo_2(
        function() -- Line: 114; upvalues: React (upval), u38 (val), u22 (val)
            return React.joinBindings({u38.progress, u22}):map(function(a1) -- Line: 115; types: a1: table
                return UDim2.new(1, 0, 0, (math.round(a1[1] * a1[2])))
            end)
        end,
        v3
    )
    local v5 = {u23}
    v2 = React.useCallback(
        function(a1) -- Line: 119; upvalues: u23 (val); types: a1: userdata
            u23(a1.AbsoluteSize.Y)
        end,
        v5
    )

    if not v1.isMounted then
        return nil
    end

    local isAnimating = v1.isAnimating

    return React.createElement(
        View,
        {
            tag = "col",
            LayoutOrder = a1.LayoutOrder,
            Size = if not isAnimating then UDim2.fromScale(1, 0) else v4,
            AutomaticSize = if not isAnimating then Enum.AutomaticSize.Y else Enum.AutomaticSize.None,
            ClipsDescendants = isAnimating,
            testId = a1.testId or "HeightReveal",
        },
        {
            Content = React.createElement(
                View,
                {tag = "col size-full-0 auto-y", onAbsoluteSizeChanged = v2},
                a1.children
            ),
        }
    )
end