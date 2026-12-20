-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Songbird.Songbird.Components.AudioPlaybackTimeline
-- Decompile time: 4.76 ms

local Songbird = script:FindFirstAncestor("Songbird")
local React = require(Songbird.Parent.React)
local Foundation = require(Songbird.Parent.Foundation)
local ReactUtils = require(Songbird.Parent.ReactUtils)
local ProgressCountdown = require(Songbird.Components.ProgressCountdown)
local createNextOrder = ReactUtils.createNextOrder

return function(a1)
    -- Line: 22
    -- upvalues: createNextOrder (val), React (val), Foundation (val), ProgressCountdown (val)
    -- types: a1: table
    local v1 = createNextOrder()
    return React.createElement(
        Foundation.View,
        {
            tag = "size-full-0 auto-y row flex-between align-y-center gap-large",
            LayoutOrder = a1.LayoutOrder,
        },
        {
            TimeElapsed = React.createElement(
                ProgressCountdown,
                {
                    counterType = "Elapsed",
                    timeLength = a1.duration,
                    timePosition = a1.elapsed,
                    LayoutOrder = v1(),
                }
            ),
            ProgressBar = React.createElement(
                Foundation.View,
                {tag = "size-full-0 auto-y shrink padding-top-xxsmall", LayoutOrder = v1()},
                {
                    Slider = React.createElement(
                        Foundation.Slider,
                        {
                            value = a1.elapsed:map(function(a1_2) -- Line: 41; upvalues: a1 (val); types: a1_2: number
                                if 0 < a1.duration then
                                    return a1_2 / a1.duration
                                end

                                return 0
                            end),
                            onValueChanged = a1.onDragTimeline,
                            onDragStarted = a1.onDragTimelineStart,
                            onDragEnded = a1.onDragTimelineEnd,
                            size = Foundation.Enums.InputSize.Medium,
                            knobVisibility = Foundation.Enums.ScrollBarVisibility.Auto,
                            variant = Foundation.Enums.SliderVariant.Standard,
                        }
                    ),
                }
            ),
            TimeRemaining = React.createElement(
                ProgressCountdown,
                {
                    timeLength = a1.duration,
                    timePosition = a1.elapsed,
                    LayoutOrder = v1(),
                }
            ),
        }
    )
end