-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.OnPlatformSurveys.OnPlatformSurveys.Components.InviteBanner
-- Decompile time: 2.26 ms

local OnPlatformSurveys = script:FindFirstAncestor("OnPlatformSurveys")
local Parent = OnPlatformSurveys.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Icon = Foundation.Icon
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local Text = Foundation.Text
local View = Foundation.View
local InlineSurveyLocalizationKeys = require(OnPlatformSurveys.Constants.InlineSurveyLocalizationKeys)

return React.memo(function(a1)
    -- Line: 21
    -- upvalues: useLocalization (val), InlineSurveyLocalizationKeys (val), React (val), View (val), Text (val)
    -- upvalues: Icon (val), IconName (val), IconSize (val)
    -- types: a1: table
    local v1 = useLocalization({
        title = InlineSurveyLocalizationKeys.inviteTitle,
        body = InlineSurveyLocalizationKeys.inviteBody,
    })
    return React.createElement(
        View,
        {
            tag = "row align-y-center gap-medium size-full-0 auto-y padding-medium stroke-standard stroke-default radius-medium bg-surface-100",
            testId = "InlineSurveyInviteBanner",
            onActivated = a1.onAccept,
        },
        {
            Copy = React.createElement(
                View,
                {tag = "col fill gap-xsmall auto-y", LayoutOrder = 1},
                {
                    Title = React.createElement(
                        Text,
                        {
                            tag = "size-full-0 auto-y text-title-medium text-wrap text-align-x-left content-emphasis",
                            LayoutOrder = 1,
                            Text = v1.title,
                        }
                    ),
                    Body = React.createElement(
                        Text,
                        {
                            tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
                            LayoutOrder = 2,
                            Text = v1.body,
                        }
                    ),
                }
            ),
            Chevron = React.createElement(
                Icon,
                {
                    LayoutOrder = 2,
                    name = IconName.ChevronLargeRight,
                    size = IconSize.Medium,
                }
            ),
        }
    )
end)