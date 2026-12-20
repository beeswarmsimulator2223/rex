-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Components.IconHost
-- Decompile time: 2.78 ms

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent

require(Parent.Chrome)

local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local StatusIndicatorVariant = Foundation.Enums.StatusIndicatorVariant
local StatusIndicator = Foundation.StatusIndicator
local View = Foundation.View
local useNotificationCount = require(InExperienceSideSheet.Hooks.useNotificationCount)

return function(a1)
    -- Line: 24
    -- upvalues: useTokens (val), useNotificationCount (val), React (val), View (val), StatusIndicator (val)
    -- upvalues: StatusIndicatorVariant (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2, v3 = useNotificationCount(a1.notification)

    return React.createElement(
        View,
        {
            tag = {
                ["size-1000"] = true,
                ["position-center-center anchor-center-center"] = a1.centerPosition,
            },
        },
        {
            IconContainer = React.createElement(
                View,
                {tag = "size-full align-x-center align-y-center", ZIndex = 1},
                {Icon = React.createElement(a1.icon)}
            ),
            NotificationBadge = if not v2 then
                nil
            else
                React.createElement(
                    StatusIndicator,
                    {
                        ZIndex = 2,
                        value = v3,
                        variant = StatusIndicatorVariant.Emphasis,
                        AnchorPoint = Vector2.new(0, 0),
                        Position = UDim2.new(0, v1.Gap.XXLarge, 0, v1.Gap.Small),
                    }
                ),
        }
    )
end