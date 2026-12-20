-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VoiceChat.Helpers.useSnackbarSlideMotionFromBottom
-- Decompile time: 3.91 ms

local CorePackages = game:GetService("CorePackages")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local React = require(CorePackages.Packages.React)
local Foundation = require(CorePackages.Packages.Foundation)
local Motion = require(CorePackages.Packages.Motion)
local Responsive = require(CorePackages.Workspace.Packages.Responsive)

return function(a1)
    -- Line: 37
    -- upvalues: Foundation (val), Responsive (val), React (val), UserGameSettings (val), Motion (val)
    -- types: a1: number?
    local u4 = Foundation.Hooks.useTokens()
    local v1 = Responsive.useDeviceInsets()
    local current = React.useRef(UserGameSettings.ReducedMotion).current
    local u21 = math.max(a1 or u4.Padding.XLarge, v1.bottom)
    local v2 = {u4, current}
    local u30 = React.useMemo(
        function() -- Line: 43; upvalues: Motion (upval), current (val), u4 (val)
            return Motion.createState(
                {
                    anchorPoint = Vector2.new(0.5, 0),
                    position = UDim2.fromScale(0.5, 1),
                },
                {
                    default = {
                        duration = if not current then 0.15 else 0,
                        easingStyle = u4.Ease.StandardIn,
                    },
                }
            )
        end,
        v2
    )
    local v3 = {u4, current, u21}
    local u38 = React.useMemo(
        function() -- Line: 56; upvalues: Motion (upval), u21 (val), current (val), u4 (val)
            return Motion.createState(
                {
                    anchorPoint = Vector2.new(0.5, 1),
                    position = UDim2.new(0.5, 0, 1, -u21),
                },
                {
                    default = {
                        duration = if not current then u4.Time.Time_200 else 0,
                        easingStyle = u4.Ease.StandardOut,
                    },
                }
            )
        end,
        v3
    )
    v3 = if not current then u30 else u38
    v2, v3 = Motion.useMotion(v3)
    local u50 = React.useRef(v3)
    u50.current = v3
    local u54 = React.useRef(false)
    local u59 = React.useRef(u38)
    u59.current = u38
    local v4 = {u38}

    React.useEffect(
        function() -- Line: 80; upvalues: u54 (val), u50 (val), u38 (val)
            if not u54.current then
                u50.current(u38)
            end
        end,
        v4
    )

    v4 = {u30}
    local v5 = React.useCallback(
        function(a1) -- Line: 86; upvalues: u54 (val), u50 (val), u30 (val); types: a1: function
            u54.current = true
            u50.current(
                u30,
                {
                    onAnimationComplete = function(a1_2) -- Line: 89; upvalues: a1 (val)
                        if a1_2 == true then
                            a1()
                        end
                    end,
                }
            )
        end,
        v4
    )

    return {
        anchorPoint = v2.anchorPoint,
        position = v2.position,
        enter = React.useCallback(
            function() -- Line: 97; upvalues: u54 (val), u50 (val), u59 (val)
                if u54.current then
                    u54.current = false
                    u50.current(u59.current)
                end
            end,
            {}
        ),
        exit = v5,
    }
end