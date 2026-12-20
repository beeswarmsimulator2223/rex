-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Button.useSpinnerMotionStates
-- Decompile time: 0.73 ms

local Parent = script:FindFirstAncestor("Foundation").Parent
require(Parent.React)

local Motion = require(Parent.Motion)
local TransitionPreset = Motion.TransitionPreset

return function() -- Line: 24; upvalues: Motion (val), TransitionPreset (val)
    return {
        Default = Motion.createState(
            {scale = 0, transparency = 1},
            {
                default = Motion.transition(
                    TransitionPreset.Default,
                    {duration = 0.2}
                ),
                transparency = Motion.transition({duration = 0.2, easingStyle = Enum.EasingStyle.Linear}),
            }
        ),
        Loading = Motion.createState(
            {scale = 1, transparency = 0},
            {
                default = Motion.transition(
                    TransitionPreset.Default,
                    {duration = 0.2, delay = 0.1}
                ),
                transparency = Motion.transition({duration = 0.2, easingStyle = Enum.EasingStyle.Linear}),
            }
        ),
    }
end