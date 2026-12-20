-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ShareLinkComponents.GameCardComponents.GameCardError
-- Decompile time: 2.92 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useTokens = Foundation.Hooks.useTokens
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local u25 = require(AppChat.Utils.loadFoundationCloudAsset)("pictograms/alert")

function GameCardError()
    -- Line: 14
    -- upvalues: useTokens (val), useLocalization (val), React (val), Foundation (val), u25 (val)
    local v1 = useTokens()
    return React.createElement(
        Foundation.View,
        {tag = "size-full-0 auto-xy bg-action-subtle align-x-center col padding-xxlarge"},
        {
            LoadingFailedImage = React.createElement(
                Foundation.Image,
                {
                    tag = "size-1600",
                    Image = u25,
                    imageStyle = v1.Color.System.Contrast,
                    ScaleType = Enum.ScaleType.Fit,
                }
            ),
            LoadingFailedText = React.createElement(
                Foundation.Text,
                {
                    tag = "auto-xy text-wrap",
                    LayoutOrder = 2,
                    Text = (useLocalization({contentLoadingFailed = "Feature.Chat.Label.ContentLoadingFailed"})).contentLoadingFailed,
                    textStyle = v1.Color.System.Contrast,
                    fontStyle = v1.Typography.BodyLarge,
                }
            ),
        }
    )
end

return React.memo(GameCardError)