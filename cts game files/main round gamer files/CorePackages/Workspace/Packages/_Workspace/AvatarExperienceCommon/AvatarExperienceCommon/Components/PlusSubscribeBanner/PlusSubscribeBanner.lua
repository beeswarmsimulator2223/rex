-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Components.PlusSubscribeBanner.PlusSubscribeBanner
-- Decompile time: 4.66 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local FFlagAXPlusSubscribeBannerRestyle = require(script.Parent.FFlagAXPlusSubscribeBannerRestyle)
local View = Foundation.View
local Text = Foundation.Text
local Icon = Foundation.Icon
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local useTokens = Foundation.Hooks.useTokens

return React.memo(function(a1)
    -- Line: 29
    -- upvalues: useTokens (val), React (val), View (val), FFlagAXPlusSubscribeBannerRestyle (val), Icon (val)
    -- upvalues: IconName (val), IconSize (val), Text (val)
    -- types: a1: table
    local v1 = useTokens()
    local showPlusIcon = a1.showPlusIcon
    local v2 = a1.testId or "PlusSubscribeBanner"

    return React.createElement(
        View,
        {
            tag = {
                ["size-full-0 auto-y padding-medium radius-medium bg-action-standard"] = FFlagAXPlusSubscribeBannerRestyle,
                ["size-full-0 auto-y padding-medium stroke-standard stroke-position-inner stroke-default radius-medium"] = not FFlagAXPlusSubscribeBannerRestyle,
            },
            LayoutOrder = a1.LayoutOrder,
            testId = v2,
        },
        {
            Content = React.createElement(
                View,
                {tag = "row flex-between align-y-center gap-small size-full-0 auto-y"},
                {
                    Leading = React.createElement(
                        View,
                        {tag = "row align-y-center fill gap-small auto-xy", LayoutOrder = 1},
                        {
                            PlusIcon = if not showPlusIcon then
                                nil
                            else
                                React.createElement(
                                    Icon,
                                    {
                                        LayoutOrder = 1,
                                        name = IconName.RobloxPlus,
                                        size = IconSize.Medium,
                                        style = v1.Color.Content.Emphasis,
                                        testId = ("%*PlusIcon"):format(v2),
                                    }
                                ),
                            Message = React.createElement(
                                Text,
                                {
                                    tag = "fill text-body-small text-align-x-left content-emphasis",
                                    LayoutOrder = 2,
                                    Text = a1.message,
                                }
                            ),
                        }
                    ),
                    Subscribe = React.createElement(
                        View,
                        {
                            tag = "auto-xy",
                            LayoutOrder = 2,
                            onActivated = a1.onActivated,
                            testId = ("%*Action"):format(v2),
                        },
                        {
                            Label = React.createElement(
                                Text,
                                {
                                    tag = "auto-xy text-body-small content-default",
                                    RichText = true,
                                    Text = ("<u>%*</u>"):format(a1.actionText),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end)