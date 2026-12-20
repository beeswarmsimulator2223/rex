-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.ProgressLoadingAssets
-- Decompile time: 4.77 ms

local Parent = script:FindFirstAncestor("ProgressLoading").Parent
local React = require(Parent.React)
local Motion = require(Parent.Motion)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Progress = Foundation.Progress
local ProgressShape = Foundation.Enums.ProgressShape
local useTokens = Foundation.Hooks.useTokens
local computeSpan = require(script.Parent.computeSpan)
local Constants = require(script.Parent.Constants)
local u31 = {}
u31.visible = Motion.createState({groupTransparency = 0, barScale = 1})
u31.hidden = Motion.createState(
    {groupTransparency = 1, barScale = 0},
    {default = Motion.transition({duration = 0.1})}
)

return React.memo(function(a1)
    -- Line: 34
    -- upvalues: useTokens (val), Motion (val), u31 (val), React (val), computeSpan (val), Constants (val), View (val)
    -- upvalues: Progress (val), ProgressShape (val)
    -- types: a1: table
    local Scale = useTokens().Config.UI.Scale
    local v1, u11 = Motion.useMotion(u31.visible)
    local useEffect = React.useEffect
    local v2 = {a1.isVisible, a1.onHideComplete}

    useEffect(
        function() -- Line: 40; upvalues: a1 (val), u11 (val), u31 (upval)
            local u0 = false

            if a1.isVisible ~= false then
                u11(u31.visible)
            else
                u11(
                    u31.hidden,
                    {
                        onAnimationComplete = function(a1_2) -- Line: 44; upvalues: u0 (ref), a1 (upval)
                            if not u0 and a1_2 == true and a1.onHideComplete then
                                a1.onHideComplete()
                            end
                        end,
                    }
                )
            end

            return function() -- Line: 53; upvalues: u0 (ref)
                u0 = true
            end
        end,
        v2
    )

    local v3, u23 = React.useBinding(0)

    return React.createElement(
        View,
        {
            tag = "size-full col align-x-center align-y-center bg-surface-0",
            GroupTransparency = v1.groupTransparency,
            onAbsoluteSizeChanged = React.useCallback(
                function(a1) -- Line: 69; upvalues: u23 (val); types: a1: userdata
                    u23(a1.AbsoluteSize.X)
                end,
                {}
            ),
        },
        {
            ProgressBarContainer = React.createElement(
                View,
                {
                    tag = "auto-y",
                    Size = React.joinBindings({
                        width = v3:map(function(a1) -- Line: 59; upvalues: computeSpan (upval), Scale (val), Constants (upval)
                            return computeSpan(a1, Scale, Constants.PROGRESS_BAR_MARGIN, Constants.PROGRESS_BAR_MAX_WIDTH)
                        end),
                        barScale = v1.barScale,
                    }):map(function(a1) -- Line: 65; types: a1: table
                        return UDim2.fromOffset(a1.width * a1.barScale, 0)
                    end),
                },
                {
                    ProgressBar = React.createElement(
                        Progress,
                        {testId = "progress-loading-assets-bar", shape = ProgressShape.Bar}
                    ),
                }
            ),
        }
    )
end)