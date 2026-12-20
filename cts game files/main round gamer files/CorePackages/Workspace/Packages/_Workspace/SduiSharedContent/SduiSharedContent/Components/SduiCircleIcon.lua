-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiCircleIcon
-- Decompile time: 2.63 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local React = require(Parent.React)
local useTokens = require(Parent.Foundation).Hooks.useTokens

require(Parent.SduiCompat)

local SduiView = require(script.Parent.SduiView)
local SduiIcon = (require(Parent.SduiFoundation)).SduiIcon

return React.memo(function(a1)
    -- Line: 33
    -- upvalues: useTokens (val), React (val), SduiView (val), SduiIcon (val)
    -- types: a1: table
    local v1 = useTokens()
    local createElement = React.createElement
    local v2 = {tag = "radius-circle align-x-center align-y-center aspect-1-1"}
    local size = a1.size or UDim2.fromScale(1, 1)
    v2.size = size
    local backgroundStyle = a1.backgroundStyle or v1.Color.Surface.Surface_100
    v2.backgroundStyle = backgroundStyle
    v2.layoutOrder = a1.layoutOrder
    v2.testId = a1.testId

    return createElement(
        SduiView,
        v2,
        {
            Icon = if not a1.iconName then
                nil
            else
                React.createElement(
                    SduiIcon,
                    {
                        name = a1.iconName,
                        size = a1.iconSize,
                        testId = if not a1.testId then nil else a1.testId .. "-icon",
                    }
                ),
        }
    )
end)