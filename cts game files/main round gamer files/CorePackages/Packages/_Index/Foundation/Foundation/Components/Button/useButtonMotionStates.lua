-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Button.useButtonMotionStates
-- Decompile time: 2.48 ms

local Parent = script:FindFirstAncestor("Foundation").Parent
require(Parent.React)

local Motion = require(Parent.Motion)
local TransitionPreset = Motion.TransitionPreset

return function(a1, a2) -- Line: 27; upvalues: Motion (val), TransitionPreset (val); types: a1: number?, a2: number
    return {
        Default = Motion.createState(
            {iconScale = 1, transparency = a1 or 0, textTransparency = a1 or 0},
            {
                iconTransparency = Motion.transition(
                    TransitionPreset.Default,
                    {duration = 0.5, easingStyle = Enum.EasingStyle.Linear}
                ),
                transparency = Motion.transition({duration = 0.2, easingStyle = Enum.EasingStyle.Linear}),
                default = Motion.transition(
                    TransitionPreset.Default,
                    {duration = 0.2}
                ),
            }
        ),
        Loading = Motion.createState(
            {transparency = 0, textTransparency = 1, iconTransparency = 1, iconScale = 0},
            {
                iconTransparency = Motion.transition(
                    TransitionPreset.Default,
                    {duration = 0.2, easingStyle = Enum.EasingStyle.Linear}
                ),
                default = Motion.transition(
                    TransitionPreset.Default,
                    {duration = 0.2}
                ),
            }
        ),
        Disabled = Motion.createState(
            {transparency = a2, textTransparency = a2},
            {
                default = Motion.transition({duration = 0.1, easingStyle = Enum.EasingStyle.Linear}),
            }
        ),
    }
end