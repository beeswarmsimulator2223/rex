-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.Panel.CommentsPanelStateView
-- Decompile time: 2.87 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Foundation = require(Parent.Foundation)
local FoundationCloudAssets = require(Parent.FoundationCloudAssets)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local CommentsListSkeletonView = require(Moments.Components.Comments.List.CommentsListSkeletonView)
local useLocalization = Localization.Hooks.useLocalization
local Button = Foundation.Button
local Empty = Foundation.Empty
local Text = Foundation.Text
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconSize = Foundation.Enums.IconSize
local InputSize = Foundation.Enums.InputSize
local u36 = {
    empty = "Feature.Moments.Label.NoCommentsYet",
    emptyInvite = "Feature.Moments.Label.FirstCommentInvite",
    disabled = "Feature.Moments.Label.CommentsDisabled",
    unavailable = "Feature.Moments.Label.CommentsUnavailable",
    retry = "Feature.Moments.Action.Retry",
}

FoundationCloudAssets.preloadAsset("pictograms/chat")

return function(a1)
    -- Line: 41
    -- upvalues: useLocalization (val), u36 (val), React (val), CommentsListSkeletonView (val), Empty (val)
    -- upvalues: IconSize (val), View (val), Text (val), Button (val), InputSize (val), ButtonVariant (val)
    -- types: a1: table
    local v1 = useLocalization(u36)

    if a1.state == "loading" then
        return React.createElement(
            CommentsListSkeletonView,
            {testId = ("moments-comments-state-%*"):format(a1.state)}
        )
    end

    if a1.state == "empty" then
        local createElement_2 = React.createElement
        local v2 = {icon = {name = "pictograms/chat", size = IconSize.XXLarge}}
        local empty = if not a1.isReadOnly then v1.emptyInvite else v1.empty
        v2.text = empty
        v2.testId = ("moments-comments-state-%*"):format(a1.state)

        return createElement_2(Empty, v2)
    end

    return React.createElement(
        View,
        {
            tag = "col gap-medium size-full-0 auto-y",
            testId = ("moments-comments-state-%*"):format(a1.state),
        },
        {
            Message = React.createElement(
                Text,
                {tag = "auto-xy text-body-medium content-emphasis", Text = v1[a1.state]}
            ),
            Retry = if a1.onRetry == nil then
                nil
            else
                React.createElement(
                    Button,
                    {
                        text = v1.retry,
                        onActivated = a1.onRetry,
                        size = InputSize.Small,
                        variant = ButtonVariant.Standard,
                    }
                ),
        }
    )
end