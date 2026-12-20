-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.ChromeShared.Unibar.ComponentHosts.NineDotActivityIndicator
-- Decompile time: 0.74 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local Foundation = require(CorePackages.Packages.Foundation)
local StatusIndicator = Foundation.StatusIndicator
local StatusIndicatorVariant = Foundation.Enums.StatusIndicatorVariant
local View = Foundation.View

return function(a1)
    -- Line: 16
    -- upvalues: React (val), View (val), StatusIndicator (val), StatusIndicatorVariant (val)
    -- types: a1: table
    if a1.visible and not a1.hasNotificationBadge then
        return React.createElement(
            View,
            {
                tag = "anchor-top-left auto-xy padding-xxsmall radius-circle bg-surface-0",
                testId = "nine-dot-activity-indicator",
                Position = a1.position,
            },
            {
                Indicator = React.createElement(
                    StatusIndicator,
                    {variant = StatusIndicatorVariant.Emphasis}
                ),
            }
        )
    end

    return nil
end