-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.ChatCaptureGallery.ChatCaptureGalleryView
-- Decompile time: 6.60 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local ChatCaptureEmptyState = require(script.Parent.ChatCaptureEmptyState)
local ChatCaptureGrid = require(script.Parent.ChatCaptureGrid)

require(script.Parent.ChatCaptureToolbarIllustration)

local FFlagBuildExperienceChatCaptureGalleryEmptyEducationEnabled = require(BuildExperience.Flags.FFlagBuildExperienceChatCaptureGalleryEmptyEducationEnabled)
local Button = Foundation.Button
local Sheet = Foundation.Sheet
local Text = Foundation.Text
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local InputSize = Foundation.Enums.InputSize

return function(a1)
    -- Line: 51
    -- upvalues: FFlagBuildExperienceChatCaptureGalleryEmptyEducationEnabled (val), React (val), Sheet (val), Text (val)
    -- upvalues: ChatCaptureEmptyState (val), ChatCaptureGrid (val), Button (val), FillBehavior (val), InputSize (val)
    -- upvalues: ButtonVariant (val)
    -- types: a1: table
    local education = if not FFlagBuildExperienceChatCaptureGalleryEmptyEducationEnabled then
        nil
    else
        if a1.education == nil then
            nil
        else
            if not a1.education.isShown then nil else a1.education
    local createElement = React.createElement
    local Root = Sheet.Root
    local v1 = {
        testId = "ChatCaptureGalleryView",
        defaultSnapPointIndex = if education == nil then 1 else 2,
        isOpen = a1.isOpen,
        onClose = a1.onClose,
        snapPoints = {0.5, 1},
    }
    local v2 = {
        Header = React.createElement(
            Sheet.Header,
            {hasCloseAffordance = true},
            {
                Title = React.createElement(
                    Text,
                    {
                        LayoutOrder = 1,
                        tag = "fill auto-y padding-y-small text-heading-small text-align-x-left content-emphasis",
                        Text = a1.titleText,
                        TextXAlignment = Enum.TextXAlignment.Left,
                    }
                ),
                SelectionCount = React.createElement(
                    Text,
                    {
                        LayoutOrder = 2,
                        tag = "auto-xy text-caption-small content-muted",
                        Text = a1.selectionCountText,
                        Visible = education == nil,
                    }
                ),
            }
        ),
        Content = React.createElement(
            Sheet.Content,
            nil,
            {
                EmptyState = if education == nil then
                    nil
                else
                    React.createElement(
                        ChatCaptureEmptyState,
                        {
                            descriptionText = education.descriptionText,
                            emptyText = a1.emptyText,
                            howToSteps = education.howToSteps,
                            toolbarLayout = education.toolbarLayout,
                        }
                    ),
                Grid = if education ~= nil then
                    nil
                else
                    React.createElement(
                        ChatCaptureGrid,
                        {
                            captures = a1.captures,
                            isFinished = a1.isFinished,
                            isLoading = a1.isLoading,
                            isSelected = a1.isSelected,
                            emptyText = a1.emptyText,
                            onCaptureToggled = a1.onCaptureToggled,
                            onShowMore = a1.onShowMore,
                            shouldProgressivelyLoad = a1.shouldProgressivelyLoad,
                            showMoreText = a1.showMoreText,
                        }
                    ),
            }
        ),
    }
    local createElement_8 = React.createElement
    local Actions = Sheet.Actions
    local v3 = {}
    local createElement_9 = React.createElement
    local v4 = {
        testId = "ChatCaptureGalleryView.Confirm",
        fillBehavior = FillBehavior.Fill,
        onActivated = a1.onConfirm,
        size = InputSize.Medium,
    }
    local dismissText = if education == nil then a1.addText else education.dismissText
    v4.text = dismissText
    v4.variant = ButtonVariant.Emphasis
    v3.Confirm = createElement_9(Button, v4)
    v2.Actions = createElement_8(Actions, nil, v3)

    return createElement(Root, v1, v2)
end