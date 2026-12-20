-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalInput.useInputMotionStates
-- Decompile time: 1.90 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent

require(Foundation.Components.Types)
require(Foundation.Providers.Style.Tokens)
require(Parent.React)

local Motion = require(Parent.Motion)
local TransitionPreset = Motion.TransitionPreset

return function(a1, a2) -- Line: 38; upvalues: Motion (val), TransitionPreset (val)
    local backgroundStyle = if not a2 then
        a1.Color.Content.Default
    else
        if not a2.backgroundStyle then
            a1.Color.Content.Default
        else
            a2.backgroundStyle
    local checkedStyle = if not a2 then
        a1.Color.ActionSubEmphasis.Background
    else
        if not a2.checkedStyle then
            a1.Color.ActionSubEmphasis.Background
        else
            a2.checkedStyle
    local Emphasis = a1.Color.Content.Emphasis
    local v1 = {}
    local createState = Motion.createState
    local v2 = {}
    local v3 = {Color3 = backgroundStyle.Color3}
    v3.Transparency = if not a2 then
        1
    else
        if not a2.backgroundStyle then 1 else a2.backgroundStyle.Transparency
    v2.backgroundStyle = v3
    v2.strokeStyle = backgroundStyle
    v2.labelStyle = Emphasis
    v1.Default = createState(
        v2,
        {
            default = Motion.transition(
                TransitionPreset.Default,
                {duration = 0.2}
            ),
            transparency = Motion.transition({duration = 0.2, easingStyle = Enum.EasingStyle.Linear}),
        }
    )
    v1.Checked = Motion.createState(
        {backgroundStyle = checkedStyle, strokeStyle = checkedStyle, labelStyle = Emphasis},
        {
            default = Motion.transition(
                TransitionPreset.Default,
                {duration = 0.2}
            ),
            transparency = Motion.transition({duration = 0.2, easingStyle = Enum.EasingStyle.Linear}),
        }
    )

    return v1
end