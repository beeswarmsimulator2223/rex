-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.MediaSelectionPage.CaptureSelectionView
-- Decompile time: 4.78 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local View = Foundation.View
local FFlagBuildExperienceLocalizeCaptureShowMore = require(BuildExperience.Flags.FFlagBuildExperienceLocalizeCaptureShowMore)
local MediaPreview = require(script.Parent.MediaPreview)
local CaptureGridItem = require(script.Parent.CaptureGridItem)
local useCaptureSelectionViewModel = require(script.Parent.useCaptureSelectionViewModel)
local ScrollingGridView = MomentsCommon.ScrollingGridView

local function renderEmptyState() -- Line: 27; upvalues: React (val), View (val)
    return React.createElement(
        View,
        {tag = "align-x-center align-y-center size-full"}
    )
end

local function CaptureSelectionView(a1)
    -- Line: 38
    -- upvalues: React (val), CaptureGridItem (val), View (val), MediaPreview (val), ScrollingGridView (val)
    -- upvalues: renderEmptyState (val), FFlagBuildExperienceLocalizeCaptureShowMore (val), Button (val)
    -- upvalues: Foundation (val), InputSize (val), ButtonVariant (val)
    return React.createElement(
        View,
        {tag = "col gap-medium size-full padding-large"},
        {
            Preview = React.createElement(
                View,
                {
                    LayoutOrder = 1,
                    tag = "align-x-center align-y-center size-full-0 padding-x-xlarge",
                    Size = UDim2.new(1, 0, 0.4, 0),
                },
                {
                    PreviewContent = React.createElement(
                        MediaPreview,
                        {mediaType = "image", isIcon = false, imageContent = a1.previewContent}
                    ),
                }
            ),
            CaptureGrid = React.createElement(
                View,
                {LayoutOrder = 2, tag = "fill size-full"},
                {
                    Grid = React.createElement(
                        ScrollingGridView,
                        {
                            aspectRatio = 1,
                            layoutOrder = 1,
                            itemConfig = {padding = 2, maxItemsPerRow = 4, minItemsPerPage = 8, minItemWidth = 80},
                            items = a1.captures,
                            onShowMoreCallback = a1.onShowMore,
                            renderEmptyState = renderEmptyState,
                            renderItem = React.useCallback(
                                function(a1_2, a2)
                                    -- Line: 39
                                    -- upvalues: React (upval), CaptureGridItem (upval), a1 (val)
                                    -- types: a2: number
                                    return React.createElement(
                                        CaptureGridItem,
                                        {
                                            capture = a1_2,
                                            isSelected = a1.selectedCapture == a1_2,
                                            onActivated = a1.onCaptureSelected,
                                        }
                                    )
                                end,
                                {a1.selectedCapture, a1.onCaptureSelected}
                            ),
                            shouldShowShowMoreButton = not a1.isFinished,
                            showMoreButtonText = if not FFlagBuildExperienceLocalizeCaptureShowMore then
                                "Show More"
                            else
                                a1.showMoreText,
                        }
                    ),
                }
            ),
            ConfirmButton = React.createElement(
                View,
                {LayoutOrder = 3, tag = "size-full-0 auto-y"},
                {
                    Button = React.createElement(
                        Button,
                        {
                            text = "Continue",
                            fillBehavior = Foundation.Enums.FillBehavior.Fill,
                            isDisabled = a1.selectedCapture == nil,
                            onActivated = a1.onConfirm,
                            size = InputSize.Medium,
                            variant = ButtonVariant.Emphasis,
                        }
                    ),
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 102
    -- upvalues: useCaptureSelectionViewModel (val), React (val), CaptureSelectionView (val)
    -- types: a1: table
    return React.createElement(
        CaptureSelectionView,
        (useCaptureSelectionViewModel({captureSource = a1.captureSource, onCaptureConfirmed = a1.onCaptureConfirmed}))
    )
end