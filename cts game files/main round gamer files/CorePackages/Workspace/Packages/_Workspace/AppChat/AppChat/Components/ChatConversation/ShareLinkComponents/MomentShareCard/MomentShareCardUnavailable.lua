-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ShareLinkComponents.MomentShareCard.MomentShareCardUnavailable
-- Decompile time: 2.05 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local u23 = require(AppChat.Utils.loadFoundationCloudAsset)("pictograms/alert")

return React.memo(function() -- Line: 13; upvalues: useLocalization (val), React (val), Foundation (val), u23 (val)
    return React.createElement(
        Foundation.View,
        {
            tag = "col align-x-center size-full-0 auto-xy padding-xxlarge bg-action-subtle",
            testId = "MomentShareCardUnavailable",
        },
        {
            UnavailableImage = React.createElement(
                Foundation.Image,
                {
                    tag = "size-1600 content-system-contrast",
                    testId = "MomentShareCardUnavailableImage",
                    LayoutOrder = 1,
                    Image = u23,
                    ScaleType = Enum.ScaleType.Fit,
                }
            ),
            UnavailableText = React.createElement(
                Foundation.Text,
                {
                    tag = "auto-xy text-body-large text-wrap text-align-x-center content-system-contrast",
                    LayoutOrder = 2,
                    Text = (useLocalization({momentUnavailable = "Feature.Moments.Label.MomentUnavailableDefault"})).momentUnavailable,
                }
            ),
        }
    )
end)