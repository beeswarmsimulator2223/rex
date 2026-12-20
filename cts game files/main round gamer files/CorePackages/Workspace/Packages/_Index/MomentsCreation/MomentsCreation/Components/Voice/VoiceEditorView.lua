-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.Voice.VoiceEditorView
-- Decompile time: 12.41 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local Button = Foundation.Button
local Icon = Foundation.Icon
local Text = Foundation.Text
local TextArea = Foundation.TextArea
local View = Foundation.View
local InputSize = Foundation.Enums.InputSize
local InputVariant = Foundation.Enums.InputVariant
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local useDeviceInsets = MomentsCommon.Hooks.useDeviceInsets
local useTokens = Foundation.Hooks.useTokens
local AudioWaveformOverlay = require(MomentsCreation.Components.Voice.AudioWaveformOverlay)
local VideoTimeline = require(MomentsCreation.Components.VideoTimeline)
local VoiceActionBar = require(MomentsCreation.Components.Voice.VoiceActionBar)

require(MomentsCreation.Types.CreationFlowTypes)

local GetFFlagMomentsTTSStartTimePositioning = require(MomentsCreation.Flags.GetFFlagMomentsTTSStartTimePositioning)
local Medium = if not require(MomentsCreation.Flags.FFlagMomentsTTSCompactActionBar) then
    InputSize.Large
else
    InputSize.Medium

return function(a1)
    -- Line: 106
    -- upvalues: useDeviceInsets (val), useTokens (val), React (val), View (val), VideoTimeline (val)
    -- upvalues: GetFFlagMomentsTTSStartTimePositioning (val), AudioWaveformOverlay (val), TextArea (val)
    -- upvalues: InputSize (val), InputVariant (val), StateLayerAffordance (val), Text (val), Icon (val)
    -- upvalues: BuilderIcons (val), Foundation (val), VoiceActionBar (val), Button (val), Medium (val)
    -- types: a1: table
    local v1
    local v2 = useDeviceInsets()
    local v3 = useTokens()
    local isGenerating = a1.isGenerating
    local isInputInvalid = a1.isInputInvalid
    local createElement = React.createElement
    local v4 = {
        tag = "col align-x-center align-y-top gap-xlarge size-full-0 auto-y",
        LayoutOrder = a1.layoutOrder,
    }
    v4.padding = {
        top = UDim.new(0, v3.Padding.XLarge),
        bottom = UDim.new(0, (math.max(v2.bottom, v3.Padding.XLarge))),
        left = UDim.new(0, (math.max(v2.left, v3.Padding.XLarge))),
        right = UDim.new(0, (math.max(v2.right, v3.Padding.XLarge))),
    }
    local v5 = {}
    local createElement_2 = React.createElement
    local v6 = {
        interactive = true,
        layoutOrder = 1,
        playback = a1.playback,
        capture = a1.capture,
        dragOnly = GetFFlagMomentsTTSStartTimePositioning,
        onSeek = a1.onTimelineSeek,
        playheadPosition = a1.playheadPosition,
    }
    v5.Timeline = createElement_2(
        VideoTimeline,
        v6,
        {
            AudioWaveform = if not a1.showAudioWaveform then
                nil
            else
                React.createElement(
                    AudioWaveformOverlay,
                    {
                        audioDuration = a1.audioDuration,
                        videoDuration = a1.videoDuration,
                        startTime = a1.startTime,
                        dragDetectorRef = a1.waveformDragDetectorRef,
                        isSelected = a1.waveformSelected,
                        samples = a1.waveformSamples,
                    }
                ),
        }
    )
    local createElement_4 = React.createElement
    local v7 = {}
    local createElement_5 = React.createElement
    local v8 = {
        LayoutOrder = 1,
        tag = {
            ["col size-full-0 auto-y"] = a1.showVoiceSelector,
            ["size-full-0 auto-y"] = not a1.showVoiceSelector,
        },
    }
    local v9 = {}
    local Color3 = if not isInputInvalid then
        v3.Color.Stroke.Emphasis.Color3
    else
        v3.Color.System.Alert.Color3
    v9.Color = Color3
    v9.Transparency = if not isInputInvalid then v3.Color.Stroke.Emphasis.Transparency else 0
    v9.Thickness = v3.Stroke.Standard
    v8.stroke = v9
    v8.cornerRadius = UDim.new(0, v3.Radius.Medium)
    v8.onAbsoluteSizeChanged = a1.onComposerResize
    v8.ref = a1.composerContainerRef
    v7.InputContainer = createElement_5(
        View,
        v8,
        {
            Composer = React.createElement(
                TextArea,
                {
                    LayoutOrder = 1,
                    label = "",
                    text = a1.text,
                    width = UDim.new(1, 0),
                    placeholder = a1.placeholderText,
                    numLines = a1.numLines,
                    size = InputSize.Medium,
                    variant = InputVariant.Utility,
                    onChanged = a1.onTextChanged,
                    onFocusLost = a1.onTextBoxFocusLost,
                    isDisabled = isGenerating,
                    textBoxRef = a1.textBoxRef,
                }
            ),
            VoicePill = if not a1.showVoiceSelector then
                nil
            else
                React.createElement(
                    View,
                    {
                        LayoutOrder = 2,
                        tag = "auto-xy",
                        padding = {
                            top = UDim.new(0, v3.Padding.Small),
                            bottom = UDim.new(0, v3.Padding.Small),
                            left = UDim.new(0, v3.Padding.Small),
                            right = UDim.new(0, v3.Padding.Small),
                        },
                    },
                    {
                        Pill = React.createElement(
                            View,
                            {
                                tag = "row align-y-center gap-small auto-xy radius-circle bg-surface-300",
                                ref = a1.voiceSelectorButtonRef,
                                onActivated = a1.onOpenVoiceSelector,
                                stateLayer = {affordance = StateLayerAffordance.Background},
                                padding = {
                                    top = UDim.new(0, v3.Padding.Small),
                                    bottom = UDim.new(0, v3.Padding.Small),
                                    left = UDim.new(0, v3.Padding.Medium),
                                    right = UDim.new(0, v3.Padding.Medium),
                                },
                            },
                            {
                                Label = React.createElement(
                                    Text,
                                    {
                                        LayoutOrder = 1,
                                        tag = "auto-xy text-label-small content-emphasis",
                                        Text = a1.selectedVoiceName or "",
                                    }
                                ),
                                Chevron = React.createElement(
                                    Icon,
                                    {
                                        LayoutOrder = 2,
                                        name = BuilderIcons.Icon.ChevronSmallDown,
                                        size = Foundation.Enums.IconSize.Small,
                                        style = v3.Color.Content.Default,
                                    }
                                ),
                            }
                        ),
                    }
                ),
        }
    )
    local createElement_11 = React.createElement
    v8 = {
        LayoutOrder = 2,
        tag = "row flex-x-between align-y-center size-full-0 auto-y",
        padding = {top = UDim.new(0, v3.Gap.Small)},
    }
    v7.HelperRow = createElement_11(
        View,
        v8,
        {
            HelperText = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = {
                        ["auto-xy text-caption-small content-alert"] = isInputInvalid,
                        ["auto-xy text-caption-small content-default"] = not isInputInvalid,
                    },
                    Text = a1.helperText,
                }
            ),
            CharCount = React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    tag = {
                        ["auto-xy text-caption-small content-alert"] = a1.isOverLimit,
                        ["auto-xy text-caption-small content-default"] = not a1.isOverLimit,
                    },
                    Text = ("%* / %*"):format(a1.charCount, a1.maxChars),
                }
            ),
        }
    )
    v5.ComposerSection = createElement_4(
        View,
        {LayoutOrder = 2, tag = "col size-full-0 auto-y"},
        v7
    )

    if a1.showDelete then
        local createElement_14 = React.createElement
        v6 = {
            layoutOrder = 3,
            onDelete = a1.onDelete,
            primaryRef = a1.createButtonRef,
            deleteRef = a1.deleteButtonRef,
        }
        v6.primaryText = if not a1.showSave then
            if not isGenerating then a1.createText else ""
        else
            a1.saveText
        local onSave = if not a1.showSave then a1.onCreateVoiceover else a1.onSave
        v6.primaryOnActivated = onSave
        v6.primaryIsDisabled = if not a1.showSave then
            not a1.canGenerate and not isGenerating
        else
            false
        v6.primaryIsLoading = not a1.showSave and isGenerating
        local Standard = if a1.showSave then
            Foundation.Enums.ButtonVariant.Emphasis
        else
            if a1.canGenerate then
                Foundation.Enums.ButtonVariant.Emphasis
            else
                if not isGenerating then
                    Foundation.Enums.ButtonVariant.Standard
                else
                    Foundation.Enums.ButtonVariant.Emphasis
        v6.primaryVariant = Standard
        v1 = createElement_14(VoiceActionBar, v6)
    elseif not a1.showSave then
        local createElement_16 = React.createElement
        v6 = {
            BackgroundTransparency = 1,
            LayoutOrder = 3,
            AutomaticSize = Enum.AutomaticSize.Y,
            Size = UDim2.new(1, 0, 0, 0),
            ref = a1.createButtonRef,
        }
        v7 = {}
        local createElement_17 = React.createElement
        v8 = {fillBehavior = Foundation.Enums.FillBehavior.Fill}
        v8.isDisabled = not a1.canGenerate and not isGenerating
        v8.isLoading = isGenerating
        v8.onActivated = a1.onCreateVoiceover
        v8.size = Medium
        v8.text = if not isGenerating then a1.createText else ""
        local Standard_2 = if a1.canGenerate then
            Foundation.Enums.ButtonVariant.Emphasis
        else
            if not isGenerating then
                Foundation.Enums.ButtonVariant.Standard
            else
                Foundation.Enums.ButtonVariant.Emphasis
        v8.variant = Standard_2
        v8.width = UDim.new(1, 0)
        v7.Button = createElement_17(Button, v8)
        v1 = createElement_16("Frame", v6, v7)
    else
        v1 = React.createElement(
            Button,
            {
                LayoutOrder = 3,
                fillBehavior = Foundation.Enums.FillBehavior.Fill,
                onActivated = a1.onSave,
                size = Medium,
                text = a1.saveText,
                variant = Foundation.Enums.ButtonVariant.Emphasis,
                width = UDim.new(1, 0),
            }
        )
    end

    v5.ActionButton = v1

    return createElement(View, v4, v5)
end