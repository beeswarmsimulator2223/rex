-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Components.CoreUI.VoiceChatIndicator
-- Decompile time: 4.29 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local default = require(Parent.VoiceChatCore).CoreVoiceManager.default
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local ControlState = Foundation.Enums.ControlState
local Icon = Foundation.Icon
local Popover = Foundation.Popover
local PopoverAlign = Foundation.Enums.PopoverAlign
local Text = Foundation.Text
local View = Foundation.View
local useLocalization = Localization.Hooks.useLocalization
local useScaledValue = Foundation.Hooks.useScaledValue
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useTokens = Foundation.Hooks.useTokens
local CaptureTriggerType = require(Parent_2.Enums.CaptureTriggerType)
local Constants = require(Parent_2.Constants)

return function(a1)
    -- Line: 33
    -- upvalues: useLocalization (val), useScaledValue (val), useTokens (val), React (val), useSelector (val)
    -- upvalues: Constants (val), ControlState (val), default (val), CaptureTriggerType (val), View (val), Popover (val)
    -- upvalues: Icon (val), Foundation (val), PopoverAlign (val), Text (val)
    -- types: a1: table
    local v1 = useLocalization({
        voiceChatMutedLabel = "Feature.Captures.Label.VideoCaptureVoiceChatMutedTooltip",
        voiceChatMutedTitle = "Feature.Captures.Title.VideoCaptureVoiceChatMutedTooltip",
    })
    local v2 = useScaledValue(320)
    local v3 = useTokens()
    local u12, u13 = React.useState(false)
    local v4 = useSelector(function(a1) -- Line: 43; upvalues: Constants (upval)
        return a1[Constants.RoduxKey].IsVideoCaptureActive.triggerType
    end)
    local v5 = {u12}
    local v6 = React.useCallback(
        function(a1) -- Line: 47; upvalues: ControlState (upval), u13 (val), u12 (val)
            if a1 == ControlState.Pressed then
                u13(not u12)
            end
        end,
        v5
    )
    local v7 = React.useCallback(
        function() -- Line: 53; upvalues: u13 (val)
            u13(false)
        end,
        {}
    )

    if default:UserVoiceEnabled() and default:IsInitialized() then
        if v4 ~= CaptureTriggerType.UserCapture and v4 ~= CaptureTriggerType.DeveloperCapture then
            return nil
        end

        if game:GetEngineFeature("ReenableMomentsVoice") then
            return nil
        end

        return React.createElement(
            View,
            {
                tag = "anchor-center-center clip position-center-center radius-circle size-700-700",
                LayoutOrder = a1.layoutOrder,
                onStateChanged = v6,
            },
            {
                Popover = React.createElement(
                    Popover.Root,
                    {isOpen = u12},
                    {
                        Anchor = React.createElement(
                            Popover.Anchor,
                            {
                                AnchorPoint = Vector2.new(0.5, 0.5),
                                Position = UDim2.fromScale(0.5, 0.5),
                            },
                            {
                                DeafenIcon = React.createElement(
                                    Icon,
                                    {
                                        name = "icons/controls/headphoneDeafen_small",
                                        size = Foundation.Enums.IconSize.Small,
                                        style = v3.Color.Content.Emphasis,
                                    }
                                ),
                            }
                        ),
                        Content = React.createElement(
                            Popover.Content,
                            {
                                hasArrow = false,
                                align = PopoverAlign.Center,
                                onPressedOutside = v7,
                                side = {
                                    offset = v3.Size.Size_500,
                                    position = a1.popoverSide,
                                },
                            },
                            {
                                Tooltip = React.createElement(
                                    View,
                                    {
                                        tag = "auto-xy col gap-xsmall padding-y-small padding-x-medium",
                                        sizeConstraint = {MaxSize = Vector2.new(v2, (1 / 0))},
                                    },
                                    {
                                        Title = React.createElement(
                                            Text,
                                            {
                                                tag = "size-full-0 auto-y text-truncate-end text-align-x-left text-title-small",
                                                Text = v1.voiceChatMutedTitle,
                                            }
                                        ),
                                        Subtitle = React.createElement(
                                            Text,
                                            {
                                                tag = "size-full-0 auto-y text-wrap text-align-x-left text-body-small",
                                                Text = v1.voiceChatMutedLabel,
                                            }
                                        ),
                                    }
                                ),
                            }
                        ),
                    }
                ),
            }
        )
    end

    return nil
end