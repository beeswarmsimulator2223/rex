-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.DetailsPageLayout.DetailsPageLayoutActions
-- Decompile time: 2.81 ms

local Parent = script:FindFirstAncestor("AppBlox").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local DetailsPageLayoutContext = require(script.Parent.DetailsPageLayoutContext)

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 24
        -- upvalues: React (val), DetailsPageLayoutContext (val), View (val), StateLayerAffordance (val)
        -- types: a1: table
        local v1 = React.useContext(DetailsPageLayoutContext)
        local setHasActions = v1.setHasActions
        local setActionBarHeight = v1.setActionBarHeight
        local testId = v1.testId

        assert(setHasActions and setActionBarHeight and testId, "DetailsPageLayout.Actions must be used within DetailsPageLayout.Root")

        React.useEffect(
            function() -- Line: 35; upvalues: setHasActions (val), setActionBarHeight (val)
                setHasActions(true)
                return function() -- Line: 37; upvalues: setHasActions (upval), setActionBarHeight (upval)
                    setHasActions(false)
                    setActionBarHeight(0)
                end
            end,
            {}
        )

        return React.createElement(
            View,
            {
                tag = "row size-full-0 auto-y bg-surface-0 stroke-muted stroke-standard position-bottom-left anchor-bottom-left align-y-center gap-small align-x-center padding-top-large padding-bottom-medium padding-x-large",
                ZIndex = 2,
                onAbsoluteSizeChanged = function(a1) -- Line: 45; upvalues: setActionBarHeight (val); types: a1: userdata
                    setActionBarHeight(a1.AbsoluteSize.Y)
                end,
                testId = if not testId then nil else ("%*--actions"):format(testId),
                onActivated = function() -- Line: 50
                end,
                selection = {Selectable = false},
                stateLayer = {affordance = StateLayerAffordance.None},
                ref = a2,
            },
            a1.children
        )
    end)
)