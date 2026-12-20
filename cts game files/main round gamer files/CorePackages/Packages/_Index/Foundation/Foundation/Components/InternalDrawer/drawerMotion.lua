-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalDrawer.drawerMotion
-- Decompile time: 1.88 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Otter = require(Parent.Otter)
local React = require(Parent.React)

require(Foundation.Providers.Style.Tokens)

return {
    animate = function(a1, a2, a3, a4) -- Line: 37; upvalues: Otter (val); types: a1: table, a2: boolean, a4: boolean
        local v1 = a1.drag:getValue()
        local v2 = if v1 == nil then nil else 1 - v1

        if a4 then
            a1.setPanelGoal(Otter.instant(if not a2 then 0 else 1))
            a1.setBackdropGoal(Otter.instant(if not a2 then 1 else 0))
        elseif not a2 then
            a1.setPanelGoal(
                Otter.ease(
                    0,
                    {
                        easingStyle = a3.Ease.StandardIn,
                        duration = a3.Time.Time_100,
                        startingValue = v1,
                    }
                )
            )

            a1.setBackdropGoal(
                Otter.ease(
                    1,
                    {duration = a3.Time.Time_100, startingValue = v2}
                )
            )
        else
            a1.setPanelGoal(
                Otter.ease(
                    1,
                    {
                        easingStyle = a3.Ease.StandardOut,
                        duration = a3.Time.Time_300,
                        startingValue = v1,
                    }
                )
            )

            a1.setBackdropGoal(
                Otter.ease(
                    0,
                    {duration = a3.Time.Time_100, startingValue = v2}
                )
            )
        end

        if v1 ~= nil then
            a1.setDrag(nil)
        end
    end,
    hold = function(a1) -- Line: 32; upvalues: Otter (val); types: a1: table
        a1.setPanelGoal(Otter.instant(a1.panelProgress:getValue()))
        a1.setBackdropGoal(Otter.instant(a1.backdropTransparency:getValue()))
    end,
    useDrag = function() -- Line: 23; upvalues: React (val)
        local v1 = React.useState(function() -- Line: 24; upvalues: React (upval)
            local v1, v2 = React.createBinding(nil)
            return {drag = v1, setDrag = v2}
        end)
        return v1.drag, v1.setDrag
    end,
}