-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCreationFlow.MomentsCreationFlow.Components.EditCTABar
-- Decompile time: 6.63 ms

local MomentsCreationFlow = script:FindFirstAncestor("MomentsCreationFlow")
local Parent = MomentsCreationFlow.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local Icon = Foundation.Icon
local Text = Foundation.Text
local View = Foundation.View
local TextUppercaseALowercaseA = BuilderIcons.Icon.TextUppercaseALowercaseA
local ThreeBarsVerticalTrianglesHorizontal = BuilderIcons.Icon.ThreeBarsVerticalTrianglesHorizontal
local MusicNote = BuilderIcons.Icon.MusicNote
local GradientBackdrop = MomentsCommon.GradientBackdrop
local CreationFlowStateUpdated = require(MomentsCreationFlow.Actions.CreationFlowStateUpdated)
local useDeviceInsets = MomentsCommon.Hooks.useDeviceInsets
local useDispatch = MomentsCommon.Hooks.useDispatch
local useTokens = Foundation.Hooks.useTokens
local CreationFlowContext = require(MomentsCreationFlow.Context.CreationFlowContext)
local CreationFlowState = require(MomentsCreationFlow.Enums.CreationFlowState)
local CreationFlowLocalization = require(MomentsCreationFlow.Enums.CreationFlowLocalization)
local EventNames = require(MomentsCreationFlow.Analytics.EventNames)

return function(a1)
    -- Line: 40
    -- upvalues: useDeviceInsets (val), useTokens (val), React (val), CreationFlowContext (val), useDispatch (val)
    -- upvalues: CreationFlowStateUpdated (val), CreationFlowState (val), EventNames (val), View (val)
    -- upvalues: GradientBackdrop (val), Icon (val), ThreeBarsVerticalTrianglesHorizontal (val), Foundation (val)
    -- upvalues: Text (val), CreationFlowLocalization (val), MusicNote (val), TextUppercaseALowercaseA (val)
    -- types: a1: table
    local v1
    local v2 = useDeviceInsets()
    local v3 = useTokens()
    local u8 = React.useContext(CreationFlowContext)
    local u10 = useDispatch()
    local v4, u18 = React.useBinding(UDim2.fromScale(1, 0))
    local v5 = React.useCallback(
        function(a1) -- Line: 48; upvalues: u18 (val); types: a1: userdata
            u18(UDim2.new(0, 1.5 * a1.AbsoluteSize.X, 1, 0))
        end,
        {}
    )
    local v6 = React.useCallback(function()
        -- Line: 52
        -- upvalues: u10 (val), CreationFlowStateUpdated (upval), CreationFlowState (upval), u8 (val)
        -- upvalues: EventNames (upval)
        u10(CreationFlowStateUpdated(CreationFlowState.Trimming))
        u8.fireEvent(EventNames.EditingFlowTrimButtonPressed)
    end)
    local v7 = React.useCallback(function()
        -- Line: 57
        -- upvalues: u10 (val), CreationFlowStateUpdated (upval), CreationFlowState (upval), u8 (val)
        -- upvalues: EventNames (upval)
        u10(CreationFlowStateUpdated(CreationFlowState.Music))
        u8.fireEvent(EventNames.EditingFlowMusicButtonPressed)
    end)
    local v8 = React.useCallback(function()
        -- Line: 62
        -- upvalues: u10 (val), CreationFlowStateUpdated (upval), CreationFlowState (upval), u8 (val)
        -- upvalues: EventNames (upval)
        u10(CreationFlowStateUpdated(CreationFlowState.TextOverlay))
        u8.fireEvent(EventNames.EditingFlowTextOverlayButtonPressed)
    end)
    local createElement = React.createElement
    local v9 = {tag = "auto-x anchor-center-right position-center-right size-0-full", ZIndex = a1.zIndex}
    local v10 = {
        GradientBackdrop = React.createElement(
            GradientBackdrop,
            {rotation = 180, color3 = v3.Color.Common.Scrim.Color3, size = v4}
        ),
    }
    local createElement_3 = React.createElement
    local v11 = {
        Padding = React.createElement(
            "UIPadding",
            {
                PaddingLeft = UDim.new(0, v3.Padding.Large),
                PaddingRight = UDim.new(0, v2.right + v3.Padding.Large),
            }
        ),
    }

    if a1.captureType ~= Enum.CaptureType.Video then
        v1 = nil
    else
        v1 = React.createElement(
            View,
            {
                LayoutOrder = 1,
                tag = "align-x-right align-y-center auto-xy row gap-medium padding-xsmall radius-medium",
                onActivated = v6,
            },
            {
                Icon = React.createElement(
                    Icon,
                    {
                        LayoutOrder = 2,
                        name = ThreeBarsVerticalTrianglesHorizontal,
                        size = Foundation.Enums.IconSize.Large,
                    }
                ),
                Text = if not a1.showText then
                    nil
                else
                    React.createElement(
                        Text,
                        {
                            LayoutOrder = 1,
                            tag = "auto-xy text-label-medium content-emphasis",
                            Text = u8.getLocalization(CreationFlowLocalization.EditingCtaTrimming),
                        }
                    ),
            }
        )
    end

    v11.TrimCTAButton = v1

    if a1.captureType == Enum.CaptureType.Video then
        v1 = React.createElement(
            View,
            {
                LayoutOrder = 2,
                tag = "align-x-right align-y-center auto-xy row gap-medium padding-xsmall radius-medium",
                onActivated = v7,
            },
            {
                Icon = React.createElement(
                    Icon,
                    {
                        LayoutOrder = 2,
                        name = MusicNote,
                        size = Foundation.Enums.IconSize.Large,
                    }
                ),
                Text = if not a1.showText then
                    nil
                else
                    React.createElement(
                        Text,
                        {
                            LayoutOrder = 1,
                            tag = "auto-xy text-label-medium content-emphasis",
                            Text = u8.getLocalization(CreationFlowLocalization.EditingCtaMusic),
                        }
                    ),
            }
        )
    elseif a1.captureType ~= Enum.CaptureType.Screenshot then
        v1 = nil
    else
        v1 = React.createElement(
            View,
            {
                LayoutOrder = 2,
                tag = "align-x-right align-y-center auto-xy row gap-medium padding-xsmall radius-medium",
                onActivated = v7,
            },
            {
                Icon = React.createElement(
                    Icon,
                    {
                        LayoutOrder = 2,
                        name = MusicNote,
                        size = Foundation.Enums.IconSize.Large,
                    }
                ),
                Text = if not a1.showText then
                    nil
                else
                    React.createElement(
                        Text,
                        {
                            LayoutOrder = 1,
                            tag = "auto-xy text-label-medium content-emphasis",
                            Text = u8.getLocalization(CreationFlowLocalization.EditingCtaMusic),
                        }
                    ),
            }
        )
    end

    v11.MusicCTAButton = v1

    if a1.captureType ~= Enum.CaptureType.Video then
        v1 = nil
    else
        v1 = React.createElement(
            View,
            {
                LayoutOrder = 3,
                tag = "align-x-right align-y-center auto-xy row gap-medium padding-xsmall radius-medium",
                onActivated = v8,
            },
            {
                Icon = React.createElement(
                    Icon,
                    {
                        LayoutOrder = 2,
                        name = TextUppercaseALowercaseA,
                        size = Foundation.Enums.IconSize.Large,
                    }
                ),
                Text = if not a1.showText then
                    nil
                else
                    React.createElement(
                        Text,
                        {
                            LayoutOrder = 1,
                            tag = "auto-xy text-label-medium content-emphasis",
                            Text = u8.getLocalization(CreationFlowLocalization.EditingCtaTextOverlay),
                        }
                    ),
            }
        )
    end

    v11.TextOverlayCTAButton = v1
    v10.EditCTABar = createElement_3(
        View,
        {
            tag = "align-x-right align-y-center anchor-center-right auto-x col gap-small position-center-right size-0-full",
            onAbsoluteSizeChanged = v5,
        },
        v11
    )

    return createElement(View, v9, v10)
end