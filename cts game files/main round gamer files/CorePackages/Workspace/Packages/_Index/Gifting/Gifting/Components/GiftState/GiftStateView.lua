-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Gifting.Gifting.Components.GiftState.GiftStateView
-- Decompile time: 4.04 ms

local Parent = script:FindFirstAncestor("Gifting").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local FoundationCloudAssets = require(Parent.FoundationCloudAssets)
local Button = Foundation.Button
local Image = Foundation.Image
local Loading = Foundation.Loading
local Text = Foundation.Text
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local useTokens = Foundation.Hooks.useTokens
local Assets = FoundationCloudAssets.Assets
local preloadAsset = FoundationCloudAssets.preloadAsset

preloadAsset("pictograms/collaborators")
preloadAsset("pictograms/alert")

local GiftStateEnum = require(script.Parent.GiftStateEnum)

return React.memo(function(a1)
    -- Line: 37
    -- upvalues: useTokens (val), GiftStateEnum (val), Assets (val), React (val), View (val), Loading (val), Image (val)
    -- upvalues: Text (val), Button (val), ButtonVariant (val)
    -- types: a1: table
    local v1 = false

    if a1.retryLabel ~= nil then
        v1 = a1.onRetry ~= nil
    end

    local v2 = useTokens()
    local state = a1.state
    local v3 = if state ~= GiftStateEnum.Empty then
        if state == GiftStateEnum.Error then
            Assets["pictograms/alert"]
        else
            if state ~= GiftStateEnum.Blocked then nil else Assets["pictograms/alert"]
    else
        Assets["pictograms/collaborators"]

    return React.createElement(
        View,
        {
            tag = "col align-x-center gap-medium size-full-0 auto-y padding-y-xxlarge",
            testId = ("gift-state-%*"):format((string.lower(state))),
        },
        {
            Loading = if state ~= GiftStateEnum.Loading then
                nil
            else
                React.createElement(
                    Loading,
                    {testId = "gift-state-loading-indicator", LayoutOrder = 1}
                ),
            Illustration = if not v3 then
                nil
            else
                React.createElement(
                    Image,
                    {
                        testId = "gift-state-illustration",
                        LayoutOrder = 1,
                        Image = v3.assetId,
                        imageStyle = v2.Color.Content.Emphasis,
                        ScaleType = Enum.ScaleType.Fit,
                        Size = UDim2.fromOffset(320 * v2.Config.UI.Scale, 180 * v2.Config.UI.Scale),
                    }
                ),
            Title = if not a1.titleText then
                nil
            else
                React.createElement(
                    Text,
                    {
                        tag = "size-full-0 auto-y text-title-medium text-wrap text-align-x-center content-emphasis",
                        testId = "gift-state-title",
                        LayoutOrder = 2,
                        Text = a1.titleText,
                    }
                ),
            Body = if not a1.bodyText then
                nil
            else
                React.createElement(
                    Text,
                    {
                        tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-center content-default",
                        testId = "gift-state-body",
                        LayoutOrder = 3,
                        Text = a1.bodyText,
                    }
                ),
            Retry = if not v1 then
                nil
            else
                React.createElement(
                    Button,
                    {
                        testId = "gift-state-retry",
                        LayoutOrder = 4,
                        text = a1.retryLabel,
                        variant = ButtonVariant.Standard,
                        onActivated = a1.onRetry,
                    }
                ),
        }
    )
end)