-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Progress.Progress
-- Decompile time: 1.71 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Dash = require(Parent.Dash)
local React = require(Parent.React)
local ProgressBar = require(script.Parent.ProgressBar)
local ProgressCircle = require(script.Parent.ProgressCircle)
local ProgressShape = require(Foundation.Enums.ProgressShape)

require(Foundation.Enums.ProgressSize)

local withDefaults = require(Foundation.Utility.withDefaults)
require(Foundation.Providers.Style.Tokens)

local u39 = {testId = "--foundation-progress"}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 30
        -- upvalues: withDefaults (val), u39 (val), ProgressShape (val), React (val), ProgressCircle (val), Dash (val)
        -- upvalues: ProgressBar (val)
        local v1 = withDefaults(a1, u39)

        if v1.shape == ProgressShape.Circle then
            return React.createElement(
                ProgressCircle,
                Dash.join(
                    v1,
                    {ref = a2}
                )
            )
        end

        return React.createElement(
            ProgressBar,
            Dash.join(
                v1,
                {ref = a2}
            )
        )
    end)
)