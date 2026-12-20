-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Components.TimeoutBanner.TimeoutBanner
-- Decompile time: 2.31 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(script.Parent.useTimeoutBannerProps)

return function(a1) -- Line: 17; upvalues: React (val), Foundation (val)
    if not a1.shouldShow then
        return nil
    end

    return React.createElement(
        Foundation.View,
        {
            tag = "auto-y size-full-0 padding-x-medium padding-y-small row align-x-center align-y-center gap-small",
            onActivated = a1.onBannerActivated or nil,
        },
        {
            WarningIcon = React.createElement(
                Foundation.Image,
                {tag = "content-system-warning size-600", Image = "icons/status/alert", LayoutOrder = 1}
            ),
            Text = React.createElement(
                Foundation.Text,
                {
                    tag = "auto-xy text-title-large text-wrap content-emphasis",
                    LayoutOrder = 2,
                    Text = a1.messageText,
                }
            ),
        }
    )
end