-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Components.SplitPaneEducationalTourView
-- Decompile time: 7.39 ms

local Parent = script:FindFirstAncestor("SplitPane").Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local Foundation = require(Parent.Foundation)
local SplitPaneEducationalTourChrome = require(script.Parent.SplitPaneEducationalTourChrome)
local SplitPaneEducationalTourScrim = require(script.Parent.SplitPaneEducationalTourScrim)
local SplitPaneEducationalTourVideo = require(script.Parent.SplitPaneEducationalTourVideo)

require(script.Parent.getSplitPaneEducationalTourPresentation)
require(script.Parent.getSplitPaneEducationalTourTooltipModel)

local ButtonVariant = Foundation.Enums.ButtonVariant
local EducationalTooltip = Foundation.EducationalTooltip

local function toOverlayLocalRect(a1, a2) -- Line: 22; types: a1: userdata, a2: userdata
    return Rect.new(a1.Min - a2, a1.Max - a2)
end

local Frame = Instance.new("Frame")
Frame.BackgroundTransparency = 1

return function(a1)
    -- Line: 56
    -- upvalues: ButtonVariant (val), React (val), EducationalTooltip (val), SplitPaneEducationalTourVideo (val)
    -- upvalues: ReactRoblox (val), SplitPaneEducationalTourScrim (val), Frame (val)
    -- upvalues: SplitPaneEducationalTourChrome (val)
    -- types: a1: table
    local v1, v2, v3
    local v4 = {}

    if a1.tooltipModel ~= nil then
        if not a1.tooltipModel.isFinal then
            table.insert(
                v4,
                {
                    testId = "split-pane-educational-tour--action-next",
                    text = a1.tooltipModel.primaryActionText,
                    variant = ButtonVariant.Emphasis,
                    onActivated = a1.onNext,
                    ref = a1.setPrimaryActionRef,
                }
            )

            table.insert(
                v4,
                {
                    testId = "split-pane-educational-tour--action-skip",
                    text = a1.tooltipModel.skipActionText or "",
                    variant = ButtonVariant.Standard,
                    onActivated = a1.onEnd,
                }
            )
        else
            table.insert(
                v4,
                {
                    testId = "split-pane-educational-tour--action-finish-tour",
                    text = a1.tooltipModel.primaryActionText,
                    variant = ButtonVariant.Emphasis,
                    onActivated = a1.onEnd,
                    ref = a1.setPrimaryActionRef,
                }
            )
        end
    end

    local tooltipModel = a1.tooltipModel
    local v5 = nil

    if a1.presentation.isAnchorReady
        and tooltipModel ~= nil
        and a1.presentation.anchorRef ~= nil then
        v5 = React.createElement(
            EducationalTooltip,
            {
                isOpen = true,
                hasArrow = false,
                testId = "split-pane-educational-tour",
                ref = a1.setTooltipContentRef,
                anchorRef = a1.presentation.anchorRef,
                side = tooltipModel.side,
                align = tooltipModel.align,
                title = tooltipModel.title,
                text = tooltipModel.text,
                media = React.createElement(
                    SplitPaneEducationalTourVideo,
                    {
                        videoAssetId = tooltipModel.videoAssetId,
                        mediaWidth = a1.mediaWidth,
                        videoAspectRatio = a1.videoAspectRatio,
                        topRadius = a1.tokens.Radius.Medium,
                    }
                ),
                steps = {current = tooltipModel.stepIndex, total = tooltipModel.totalSteps},
                actions = v4,
                selectionGroup = {
                    SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
                    SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
                    SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
                    SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
                },
            }
        )
    end

    if a1.supportPaneRect == nil then
        v1 = nil
    else
        local supportPaneRect = a1.supportPaneRect
        local overlayOrigin = a1.overlayOrigin
        v1 = Rect.new(supportPaneRect.Min - overlayOrigin, supportPaneRect.Max - overlayOrigin)
    end

    if a1.presentation.spotlightRect == nil then
        v2 = nil
    else
        local spotlightRect = a1.presentation.spotlightRect
        local overlayOrigin_2 = a1.overlayOrigin
        v2 = Rect.new(spotlightRect.Min - overlayOrigin_2, spotlightRect.Max - overlayOrigin_2)
    end

    local v6 = if a1.presentation.dimEndX == nil then
        nil
    else
        a1.presentation.dimEndX - a1.overlayOrigin.X
    local isAnchorReady = a1.presentation.isAnchorReady and a1.isTooltipContentVisible
    local v7 = {}

    if a1.overlayInstance == nil then
        v3 = nil
    else
        local createPortal = ReactRoblox.createPortal
        local createElement_3 = React.createElement
        local Fragment = React.Fragment
        local v8 = {
            GamepadCollapsedTooltipAnchor = if not a1.presentation.isGamepadCollapsedStepOne then
                nil
            else
                React.createElement(
                    "Frame",
                    {
                        Name = "GamepadCollapsedTooltipAnchor",
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        ref = a1.setGamepadCollapsedTooltipAnchorInstance,
                        Position = UDim2.new(0.5, a1.mediaWidth / 2 + a1.tokens.Padding.Small, 0.5, 0),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Size = UDim2.fromOffset(1, 1),
                    }
                ),
        }
        v8.Scrim = if a1.hasPresentedTooltip then
            React.createElement(
                SplitPaneEducationalTourScrim,
                {
                    targetRect = if not isAnchorReady then nil else v2,
                    dimEndX = if not isAnchorReady then nil else v6,
                    isTransparent = not a1.hasPresentedTooltip,
                }
            )
        else
            if not a1.holdsInputBeforeTooltip then
                nil
            else
                React.createElement(
                    SplitPaneEducationalTourScrim,
                    {
                        targetRect = if not isAnchorReady then nil else v2,
                        dimEndX = if not isAnchorReady then nil else v6,
                        isTransparent = not a1.hasPresentedTooltip,
                    }
                )
        v8.FocusHold = if not a1.holdsInputBeforeTooltip or a1.tooltipModel ~= nil then
            nil
        else
            React.createElement(
                "Frame",
                {
                    Name = "SplitPaneEducationalTourFocusHold",
                    BackgroundTransparency = 1,
                    SelectionGroup = true,
                    ref = a1.setFocusSurfaceRef,
                    Size = UDim2.fromOffset(1, 1),
                    SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
                    SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
                    SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
                    SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
                },
                {
                    FocusTarget = React.createElement(
                        "TextButton",
                        {
                            Name = "FocusTarget",
                            BackgroundTransparency = 1,
                            AutoButtonColor = false,
                            Selectable = true,
                            Text = "",
                            ref = a1.setPrimaryActionRef,
                            Size = UDim2.fromScale(1, 1),
                            SelectionImageObject = Frame,
                        }
                    ),
                }
            )
        v8.Chrome = if v1 == nil
            or a1.supportOverlayTopInset == nil or a1.presentation.isCollapsedStepOne then
            nil
        else
            React.createElement(
                SplitPaneEducationalTourChrome,
                {
                    supportPaneRect = v1,
                    topInset = a1.supportOverlayTopInset,
                    onBottomPaneTooltipAnchorInstanceChanged = a1.setBottomPaneTooltipAnchorInstance,
                    onGamepadStepTwoTooltipAnchorInstanceChanged = a1.setGamepadStepTwoTooltipAnchorInstance,
                    onGamepadFinalTooltipAnchorInstanceChanged = a1.setGamepadFinalTooltipAnchorInstance,
                    onTopRightControlInstanceChanged = a1.setTopRightControlInstance,
                }
            )
        v3 = createPortal(createElement_3(Fragment, nil, v8), a1.overlayInstance)
    end

    v7.OverlayPortal = v3

    if v5 ~= nil and tooltipModel ~= nil then
        local stepIndex = tooltipModel.stepIndex
        v7[("Tooltip-%*"):format(stepIndex)] = v5
    end

    return React.createElement(React.Fragment, nil, v7)
end