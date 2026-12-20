-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.List.Rows.CommentRow.CommentRowView
-- Decompile time: 39.66 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactUtils = require(Parent.ReactUtils)
local FFlagMomentsCommentRowRedesign = require(Moments.Flags.FFlagMomentsCommentRowRedesign)
local FFlagMomentsCommentRowTrailingReaction = require(Moments.Flags.FFlagMomentsCommentRowTrailingReaction)
local FFlagMomentsCommentsAttachSheetScroller = require(Moments.Flags.FFlagMomentsCommentsAttachSheetScroller)
local FFlagMomentsEngagementToasts = require(Moments.Flags.FFlagMomentsEngagementToasts)
local ImageWithSkeleton = require(Moments.Components.ImageWithSkeleton)
local CommentActionsMenu = require(script.Parent.CommentActionsMenu)
local CommentDeleteConfirmationDialog = require(script.Parent.CommentDeleteConfirmationDialog)
local CommentReactionButton = require(script.Parent.CommentReactionButton)
local CommentRowHighlight = require(script.Parent.CommentRowHighlight)
local CommentTranslationToggle = require(script.Parent.CommentTranslationToggle)
local getLineHeights = require(script.Parent.Parent.getLineHeights)
local Radius = Foundation.Enums.Radius
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local ThumbnailSize = Foundation.Enums.ThumbnailSize
local ThumbnailType = Foundation.Enums.ThumbnailType
local getRbxThumb = Foundation.Utility.getRbxThumb
local useComposedRef = ReactUtils.useComposedRef
local useTokens = Foundation.Hooks.useTokens

local function noop() -- Line: 79
end

return function(a1)
    -- Line: 81
    -- upvalues: useTokens (val), React (val), CommentTranslationToggle (val), FFlagMomentsCommentRowRedesign (val)
    -- upvalues: useComposedRef (val), FFlagMomentsEngagementToasts (val), getRbxThumb (val), ThumbnailType (val)
    -- upvalues: ThumbnailSize (val), getLineHeights (val), FFlagMomentsCommentRowTrailingReaction (val)
    -- upvalues: FFlagMomentsCommentsAttachSheetScroller (val), Foundation (val), CommentRowHighlight (val), noop (val)
    -- upvalues: StateLayerAffordance (val), ImageWithSkeleton (val), Radius (val), CommentReactionButton (val)
    -- upvalues: CommentActionsMenu (val), CommentDeleteConfirmationDialog (val)
    -- types: a1: table
    local v1, v2
    local v3 = useTokens()
    local actionsMenu = a1.actionsMenu
    local deleteConfirmation = a1.deleteConfirmation
    local translationToggle = a1.translationToggle
    local v4 = if translationToggle == nil then
        nil
    else
        React.createElement(
            CommentTranslationToggle,
            {
                commentId = a1.commentId,
                isShowingTranslation = translationToggle.isShowingTranslation,
                onToggle = translationToggle.onToggle,
                LayoutOrder = if not FFlagMomentsCommentRowRedesign then 5 else 3,
            }
        )
    local v5 = false

    if actionsMenu ~= nil then
        v5 = actionsMenu.anchorRef ~= nil
    end

    local v6 = false

    if actionsMenu ~= nil then
        v6 = not v5
    end

    local u35, v7 = React.useState(nil)
    local v8 = useComposedRef(a1.gestureRef, v7)
    local v9 = {u35}
    local v10 = React.useMemo(
        function() -- Line: 99; upvalues: u35 (val)
            return {current = u35}
        end,
        v9
    )
    local v11 = if actionsMenu == nil then
        nil
    else
        if not v5 then
            nil
        else
            if not actionsMenu.isOpen then
                if not a1.isLongPressCharging then "Idle" else "Charging"
            else
                "Active"
    v9 = FFlagMomentsEngagementToasts and a1.isPinned == true

    if v9 and v11 == nil then
        v11 = "Idle"
    end

    local v12 = if a1.avatarUserId == nil then
        nil
    else
        getRbxThumb(ThumbnailType.AvatarHeadShot, a1.avatarUserId, ThumbnailSize.Medium)
    local v13 = getLineHeights(if not FFlagMomentsCommentRowRedesign then v3.Typography.TitleSmall else v3.Typography.TitleMedium)
    local v14 = FFlagMomentsCommentRowTrailingReaction and (v6 or a1.showReactionControl == true)
    local v15, u116 = React.useState(0)
    local v16 = React.useCallback(
        function(a1) -- Line: 118; upvalues: u116 (val); types: a1: userdata
            u116(a1.AbsoluteSize.X)
        end,
        {}
    )
    local v17 = nil

    if FFlagMomentsCommentsAttachSheetScroller then
        local Size_800 = if not FFlagMomentsCommentRowRedesign then
            v3.Size.Size_700
        else
            v3.Size.Size_800
        local v18 = Size_800 + v3.Gap.Medium

        if not FFlagMomentsCommentRowTrailingReaction then
            if actionsMenu ~= nil and not v5 then
                v18 = v18 + (v3.Size.Size_600 + v3.Gap.Medium)
            end
        elseif v14 then
            v18 = v18 + (v15 + v3.Gap.Medium)
        end

        v17 = UDim2.new(1, -v18, 0, 0)
    end

    local createElement_2 = React.createElement
    local View = Foundation.View
    local v19 = {
        tag = "size-full-0 auto-y",
        LayoutOrder = a1.LayoutOrder,
        GroupTransparency = a1.GroupTransparency,
    }
    v19.testId = ("moments-comment-row-%*"):format(a1.commentId)
    local v20 = {
        Highlight = if v11 == nil then
            nil
        else
            React.createElement(
                CommentRowHighlight,
                {
                    commentId = a1.commentId,
                    phase = v11,
                    restStyle = if not v9 then nil else v3.Color.Shift.Shift_100,
                }
            ),
    }
    local createElement_4 = React.createElement
    local View_2 = Foundation.View
    local v21 = {
        tag = {
            ["row gap-medium size-full-0 auto-y padding-x-small padding-top-small"] = true,
            ["padding-bottom-small"] = FFlagMomentsCommentRowRedesign or not a1.showReactionControl,
        },
        ref = v8,
        onActivated = if not a1.isGestureSurfaceActive then nil else noop,
        onStateChanged = if not a1.isGestureSurfaceActive then nil else a1.onContentStateChanged,
    }
    v21.stateLayer = if not a1.isGestureSurfaceActive then
        nil
    else
        {affordance = StateLayerAffordance.None}
    v21.selection = {Selectable = false}
    v21.testId = ("moments-comment-row-content-%*"):format(a1.commentId)
    local v22 = {}
    local createElement_5 = React.createElement
    local View_3 = Foundation.View
    local v23 = {
        LayoutOrder = 1,
        tag = {
            ["size-800-800"] = FFlagMomentsCommentRowRedesign,
            ["size-700-700"] = not FFlagMomentsCommentRowRedesign,
        },
    }
    local v24 = if a1.avatarUserId == nil then
        ("moments-comment-avatar-fallback-%*"):format(a1.commentId)
    else
        ("moments-comment-avatar-%*"):format(a1.commentId)
    v23.testId = v24
    v22.Avatar = createElement_5(
        View_3,
        v23,
        {
            Image = React.createElement(
                ImageWithSkeleton,
                {
                    Image = v12,
                    Size = UDim2.fromScale(1, 1),
                    radius = Radius.Circle,
                    backgroundStyle = a1.avatarBackgroundStyle,
                }
            ),
        }
    )
    local createElement_7 = React.createElement
    local View_4 = Foundation.View
    v23 = {
        LayoutOrder = 2,
        tag = {
            ["col auto-y"] = true,
            fill = not FFlagMomentsCommentsAttachSheetScroller,
            ["gap-xsmall"] = FFlagMomentsCommentRowRedesign,
            ["gap-small"] = not FFlagMomentsCommentRowRedesign,
        },
        Size = v17,
    }
    v23.testId = ("moments-comment-content-%*"):format(a1.commentId)
    v24 = {}
    local createElement_8 = React.createElement
    local View_5 = Foundation.View
    local v25 = {
        LayoutOrder = 1,
        tag = {
            ["col size-full-0 auto-y"] = true,
            ["gap-xxsmall"] = FFlagMomentsCommentRowRedesign,
            ["gap-xsmall"] = not FFlagMomentsCommentRowRedesign,
        },
    }
    v25.testId = ("moments-comment-main-content-%*"):format(a1.commentId)
    local v26 = {}
    local createElement_9 = React.createElement
    local View_6 = Foundation.View
    local v27 = {
        tag = "row align-y-center gap-xsmall size-full-0 auto-y clip",
        LayoutOrder = 1,
        testId = ("moments-comment-metadata-%*"):format(a1.commentId),
    }
    local v28 = {}
    local v29 = if not a1.isAuthorLoading then
        React.createElement(
            Foundation.Text,
            {
                LayoutOrder = 1,
                tag = {
                    ["shrink auto-xy text-truncate-end"] = true,
                    ["text-title-medium content-emphasis"] = FFlagMomentsCommentRowRedesign,
                    ["text-title-small content-default"] = not FFlagMomentsCommentRowRedesign,
                },
                Text = a1.authorLabel,
                testId = ("moments-comment-author-%*"):format(a1.commentId),
            }
        )
    else
        React.createElement(
            Foundation.View,
            {
                tag = "row align-y-center",
                LayoutOrder = 1,
                Size = UDim2.fromOffset(v3.Size.Size_2000, v13),
            },
            {
                Bar = React.createElement(
                    Foundation.Skeleton,
                    {
                        Size = UDim2.new(1, 0, 0, v3.Size.Size_300),
                        radius = Radius.Medium,
                        testId = ("moments-comment-author-loading-%*"):format(a1.commentId),
                    }
                ),
            }
        )
    v28.Author = v29
    v28.Separator = if FFlagMomentsCommentRowRedesign or a1.metadataLabel == nil then
        nil
    else
        React.createElement(
            Foundation.Text,
            {tag = "auto-xy text-body-small content-muted", LayoutOrder = 2, Text = "·"}
        )
    v28.Timestamp = if not FFlagMomentsCommentRowRedesign then
        React.createElement(
            Foundation.Text,
            {
                tag = "auto-xy text-body-small text-truncate-end content-muted",
                LayoutOrder = 3,
                Text = a1.metadataLabel or "",
                testId = ("moments-comment-timestamp-%*"):format(a1.commentId),
            }
        )
    else
        nil
    v28.HeaderAction = if FFlagMomentsCommentRowRedesign or a1.headerAction == nil then
        nil
    else
        React.createElement(
            Foundation.View,
            {tag = "auto-xy", LayoutOrder = 4},
            {Action = a1.headerAction}
        )
    v28.TranslationToggle = if not FFlagMomentsCommentRowRedesign then v4 else nil
    v26.Header = createElement_9(View_6, v27, v28)
    local createElement_15 = React.createElement
    local Text_3 = Foundation.Text
    v27 = {tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left", LayoutOrder = 2}
    local bodyText = a1.bodyText or a1.text
    v27.Text = bodyText
    v27.RichText = a1.bodyText ~= nil
    local bodyTextStyle = a1.bodyTextStyle
        or (if not FFlagMomentsCommentRowRedesign then
            v3.Color.Content.Emphasis
        else
            v3.Color.Content.Default)
    v27.textStyle = bodyTextStyle
    v27.ref = a1.bodyRef
    v27.onAbsoluteSizeChanged = a1.onBodyAbsoluteSizeChanged
    v27.testId = ("moments-comment-body-%*"):format(a1.commentId)
    v26.Body = createElement_15(Text_3, v27)
    v26.BodyMeasure = if a1.bodyMeasureRef == nil then
        nil
    else
        React.createElement(
            Foundation.Text,
            {
                tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left",
                LayoutOrder = 3,
                RichText = true,
                Visible = false,
                ref = a1.bodyMeasureRef,
                testId = ("moments-comment-body-measure-%*"):format(a1.commentId),
            }
        )
    v24.MainContent = createElement_8(View_5, v25, v26)

    if FFlagMomentsCommentRowRedesign or not a1.showReactionControl then
        v2 = nil
    else
        local createElement_17 = React.createElement
        v25 = {
            LayoutOrder = 2,
            commentId = a1.commentId,
            isReactionSelected = a1.isReactionSelected == true,
            isReactionDisabled = a1.isReactionDisabled == true,
            reactionCountLabel = a1.reactionCountLabel or "0",
            isReactionCountHidden = a1.isReactionCountHidden,
        }
        local onReactionActivated = a1.onReactionActivated or noop
        v25.onReactionActivated = onReactionActivated
        v2 = createElement_17(CommentReactionButton, v25)
    end

    v24.Reaction = v2

    if not FFlagMomentsCommentRowRedesign then
        v2 = nil
    else
        local View_10, View_9, createElement_18, createElement_19, createElement_22, onReactionActivated_2, v30

        if a1.metadataLabel ~= nil or a1.headerAction ~= nil or a1.showReactionControl then
            createElement_18 = React.createElement
            View_9 = Foundation.View
            v25 = {
                LayoutOrder = 2,
                tag = {
                    ["row align-y-center gap-small"] = true,
                    ["size-full-0 auto-y"] = not FFlagMomentsCommentRowTrailingReaction,
                    ["size-full-600"] = FFlagMomentsCommentRowTrailingReaction,
                },
            }
            v25.testId = ("moments-comment-footer-%*"):format(a1.commentId)
            v26 = {}
            createElement_19 = React.createElement
            View_10 = Foundation.View
            v27 = {
                LayoutOrder = 1,
                tag = {
                    ["row align-y-center fill gap-small auto-y clip"] = true,
                    wrap = translationToggle ~= nil,
                },
                testId = ("moments-comment-footer-metadata-%*"):format(a1.commentId),
            }
            v26.Metadata = createElement_19(
                View_10,
                v27,
                {
                    Timestamp = if a1.metadataLabel == nil then
                        nil
                    else
                        React.createElement(
                            Foundation.Text,
                            {
                                tag = "auto-xy text-body-small text-truncate-end content-muted",
                                LayoutOrder = 1,
                                Text = a1.metadataLabel,
                                testId = ("moments-comment-timestamp-%*"):format(a1.commentId),
                            }
                        ),
                    HeaderAction = if a1.headerAction == nil then
                        nil
                    else
                        React.createElement(
                            Foundation.View,
                            {tag = "auto-xy", LayoutOrder = 2},
                            {Action = a1.headerAction}
                        ),
                    TranslationToggle = v4,
                }
            )

            if FFlagMomentsCommentRowTrailingReaction or not a1.showReactionControl then
                v30 = nil
            else
                createElement_22 = React.createElement
                v27 = {
                    LayoutOrder = 2,
                    commentId = a1.commentId,
                    isReactionSelected = a1.isReactionSelected == true,
                    isReactionDisabled = a1.isReactionDisabled == true,
                    reactionCountLabel = a1.reactionCountLabel or "0",
                    isReactionCountHidden = a1.isReactionCountHidden,
                }
                onReactionActivated_2 = a1.onReactionActivated or noop
                v27.onReactionActivated = onReactionActivated_2
                v30 = createElement_22(CommentReactionButton, v27)
            end

            v26.Reaction = v30
            v2 = createElement_18(View_9, v25, v26)
        elseif translationToggle == nil then
            v2 = nil
        else
            createElement_18 = React.createElement
            View_9 = Foundation.View
            v25 = {
                LayoutOrder = 2,
                tag = {
                    ["row align-y-center gap-small"] = true,
                    ["size-full-0 auto-y"] = not FFlagMomentsCommentRowTrailingReaction,
                    ["size-full-600"] = FFlagMomentsCommentRowTrailingReaction,
                },
            }
            v25.testId = ("moments-comment-footer-%*"):format(a1.commentId)
            v26 = {}
            createElement_19 = React.createElement
            View_10 = Foundation.View
            v27 = {
                LayoutOrder = 1,
                tag = {
                    ["row align-y-center fill gap-small auto-y clip"] = true,
                    wrap = translationToggle ~= nil,
                },
                testId = ("moments-comment-footer-metadata-%*"):format(a1.commentId),
            }
            v26.Metadata = createElement_19(
                View_10,
                v27,
                {
                    Timestamp = if a1.metadataLabel == nil then
                        nil
                    else
                        React.createElement(
                            Foundation.Text,
                            {
                                tag = "auto-xy text-body-small text-truncate-end content-muted",
                                LayoutOrder = 1,
                                Text = a1.metadataLabel,
                                testId = ("moments-comment-timestamp-%*"):format(a1.commentId),
                            }
                        ),
                    HeaderAction = if a1.headerAction == nil then
                        nil
                    else
                        React.createElement(
                            Foundation.View,
                            {tag = "auto-xy", LayoutOrder = 2},
                            {Action = a1.headerAction}
                        ),
                    TranslationToggle = v4,
                }
            )

            if FFlagMomentsCommentRowTrailingReaction or not a1.showReactionControl then
                v30 = nil
            else
                createElement_22 = React.createElement
                v27 = {
                    LayoutOrder = 2,
                    commentId = a1.commentId,
                    isReactionSelected = a1.isReactionSelected == true,
                    isReactionDisabled = a1.isReactionDisabled == true,
                    reactionCountLabel = a1.reactionCountLabel or "0",
                    isReactionCountHidden = a1.isReactionCountHidden,
                }
                onReactionActivated_2 = a1.onReactionActivated or noop
                v27.onReactionActivated = onReactionActivated_2
                v30 = createElement_22(CommentReactionButton, v27)
            end

            v26.Reaction = v30
            v2 = createElement_18(View_9, v25, v26)
        end
    end

    v24.Footer = v2
    v22.TextColumn = createElement_7(View_4, v23, v24)
    v22.ActionsMenu = if FFlagMomentsCommentRowTrailingReaction or actionsMenu == nil or v5 then
        nil
    else
        React.createElement(
            CommentActionsMenu,
            {
                LayoutOrder = 3,
                commentId = a1.commentId,
                items = actionsMenu.items,
                isOpen = actionsMenu.isOpen,
                onButtonActivated = actionsMenu.onButtonActivated,
                onClose = actionsMenu.onClose,
            }
        )

    if not v14 then
        v1 = nil
    else
        local createElement_24 = React.createElement
        local View_12 = Foundation.View
        v23 = {
            tag = "col align-x-right self-stretch auto-x",
            LayoutOrder = 3,
            onAbsoluteSizeChanged = if not FFlagMomentsCommentsAttachSheetScroller then nil else v16,
        }
        v23.testId = ("moments-comment-trailing-%*"):format(a1.commentId)
        v24 = {
            ActionsMenu = if actionsMenu == nil or v5 then
                nil
            else
                React.createElement(
                    CommentActionsMenu,
                    {
                        LayoutOrder = 1,
                        commentId = a1.commentId,
                        items = actionsMenu.items,
                        isOpen = actionsMenu.isOpen,
                        onButtonActivated = actionsMenu.onButtonActivated,
                        onClose = actionsMenu.onClose,
                    }
                ),
        }
        v24.ReactionTopSpacer = if not a1.showReactionControl then
            nil
        else
            React.createElement(
                Foundation.View,
                {
                    tag = "grow",
                    LayoutOrder = 2,
                    Size = UDim2.fromOffset(0, if not v6 then 0 else v3.Gap.XSmall),
                }
            )

        if not a1.showReactionControl then
            v2 = nil
        else
            local createElement_27 = React.createElement
            v25 = {
                LayoutOrder = 3,
                commentId = a1.commentId,
                isReactionSelected = a1.isReactionSelected == true,
                isReactionDisabled = a1.isReactionDisabled == true,
                reactionCountLabel = a1.reactionCountLabel or "0",
                isReactionCountHidden = a1.isReactionCountHidden,
            }
            local onReactionActivated_3 = a1.onReactionActivated or noop
            v25.onReactionActivated = onReactionActivated_3
            v25.rightInset = (v3.Size.Size_600 - v3.Size.Size_400) / 2
            v2 = createElement_27(CommentReactionButton, v25)
        end

        v24.Reaction = v2
        v24.ReactionBottomSpacer = if not a1.showReactionControl then
            nil
        else
            React.createElement(
                Foundation.View,
                {
                    tag = "fill",
                    LayoutOrder = 4,
                    Size = UDim2.fromOffset(0, if not v6 then 0 else v3.Size.Size_600 + v3.Gap.XSmall),
                }
            )
        v1 = createElement_24(View_12, v23, v24)
    end

    v22.Trailing = v1
    v20.Content = createElement_4(View_2, v21, v22)
    v20.RowActionsMenu = if actionsMenu == nil or not v5 or u35 == nil then
        nil
    else
        React.createElement(
            CommentActionsMenu,
            {
                commentId = a1.commentId,
                items = actionsMenu.items,
                isOpen = actionsMenu.isOpen,
                anchorRef = v10,
                onButtonActivated = actionsMenu.onButtonActivated,
                onClose = actionsMenu.onClose,
            }
        )
    v20.DeleteConfirmation = if deleteConfirmation == nil then
        nil
    else
        React.createElement(
            CommentDeleteConfirmationDialog,
            {
                commentId = a1.commentId,
                onConfirm = deleteConfirmation.onConfirm,
                onCancel = deleteConfirmation.onCancel,
            }
        )

    return createElement_2(View, v19, v20)
end