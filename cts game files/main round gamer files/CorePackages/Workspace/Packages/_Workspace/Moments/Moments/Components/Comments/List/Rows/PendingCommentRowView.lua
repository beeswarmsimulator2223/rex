-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.List.Rows.PendingCommentRowView
-- Decompile time: 4.19 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local CommentRowView = require(script.Parent.CommentRow.CommentRowView)
local useLocalization = Localization.Hooks.useLocalization
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local u27 = {
    retry = "Feature.Moments.Action.Retry",
    edit = "Feature.Moments.Action.Edit",
    sending = "Feature.Moments.Label.CommentSending",
    sendStatusUnknown = "Feature.Moments.Label.CommentSendStatusUnknown",
}

return function(a1)
    -- Line: 34
    -- upvalues: useLocalization (val), u27 (val), React (val), Foundation (val), InputSize (val), ButtonVariant (val)
    -- upvalues: CommentRowView (val)
    -- types: a1: table
    local v1 = useLocalization(u27)
    local u6 = if a1.status ~= "Sending" then 0 else 0.5
    local v2, u12 = React.useBinding(u6)
    local v3 = {u6}

    React.useEffect(
        function() -- Line: 38; upvalues: u12 (val), u6 (val)
            u12(u6)
        end,
        v3
    )

    local v4 = nil

    if a1.status == "OutcomeUnknown" and a1.onEdit ~= nil then
        v4 = React.createElement(
            Foundation.View,
            {tag = "row align-y-center gap-small auto-xy"},
            {
                Retry = if a1.onRetry == nil then
                    nil
                else
                    React.createElement(
                        Foundation.Button,
                        {
                            LayoutOrder = 1,
                            text = v1.retry,
                            size = InputSize.XSmall,
                            variant = ButtonVariant.Link,
                            onActivated = a1.onRetry,
                            testId = ("moments-comment-retry-%*"):format(a1.rowKey),
                        }
                    ),
                Edit = React.createElement(
                    Foundation.Button,
                    {
                        LayoutOrder = 2,
                        text = v1.edit,
                        size = InputSize.XSmall,
                        variant = ButtonVariant.Link,
                        onActivated = a1.onEdit,
                        testId = ("moments-comment-edit-%*"):format(a1.rowKey),
                    }
                ),
            }
        )
    end

    local createElement_4 = React.createElement
    local v5 = {
        isAuthorLoading = false,
        LayoutOrder = a1.LayoutOrder,
        commentId = a1.rowKey,
        authorLabel = a1.viewerUsername,
        text = a1.text,
    }
    local sending = if a1.status ~= "Sending" then v1.sendStatusUnknown else v1.sending
    v5.metadataLabel = sending
    v5.avatarBackgroundStyle = a1.avatarBackgroundStyle
    v5.GroupTransparency = v2
    v5.headerAction = if v4 ~= nil then
        v4
    else
        if a1.status ~= "OutcomeUnknown" or a1.onRetry == nil then
            nil
        else
            React.createElement(
                Foundation.Button,
                {
                    text = v1.retry,
                    size = InputSize.XSmall,
                    variant = ButtonVariant.Link,
                    onActivated = a1.onRetry,
                    testId = ("moments-comment-retry-%*"):format(a1.rowKey),
                }
            )

    return createElement_4(CommentRowView, v5)
end