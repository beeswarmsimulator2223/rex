-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.OptionSelectorGroup.Item.useOptionSelectorGroupItemMotionStates
-- Decompile time: 1.18 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent

require(Parent.React)

local useTokens = require(Foundation.Providers.Style.useTokens)
local Motion = require(Parent.Motion)
local TransitionPreset = Motion.TransitionPreset

return function(a1, a2)
    -- Line: 27
    -- upvalues: useTokens (val), Motion (val), TransitionPreset (val)
    -- types: a1: number?, a2: number
    local v1 = useTokens()
    return {
        Default = Motion.createState(
            {transparency = a1 or 0, textTransparency = a1 or 0},
            {
                iconTransparency = Motion.transition(
                    TransitionPreset.Default,
                    {
                        easingStyle = Enum.EasingStyle.Linear,
                        duration = v1.Time.Time_500,
                    }
                ),
                transparency = Motion.transition({
                    easingStyle = Enum.EasingStyle.Linear,
                    duration = v1.Time.Time_200,
                }),
                default = Motion.transition(
                    TransitionPreset.Default,
                    {duration = v1.Time.Time_200}
                ),
            }
        ),
        Disabled = Motion.createState(
            {transparency = a2, textTransparency = a2},
            {
                default = Motion.transition({
                    easingStyle = Enum.EasingStyle.Linear,
                    duration = v1.Time.Time_100,
                }),
            }
        ),
    }
end