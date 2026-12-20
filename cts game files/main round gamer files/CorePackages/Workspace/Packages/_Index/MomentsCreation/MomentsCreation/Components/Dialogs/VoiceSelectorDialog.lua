-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.Dialogs.VoiceSelectorDialog
-- Decompile time: 7.94 ms

local v1
local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local Foundation = require(Parent.Foundation)
local InputHandlers = require(Parent.InputHandlers)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local Icon = Foundation.Icon
local IconButton = Foundation.IconButton
local Loading = Foundation.Loading
local Sheet = Foundation.Sheet
local Text = Foundation.Text
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local DialogSize = Foundation.Enums.DialogSize
local IconSize = Foundation.Enums.IconSize
local InputSize = Foundation.Enums.InputSize
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local useLastInputMode = FocusNavigationUtils.useLastInputMode
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useDefaultFocusBehavior = ReactFocusNavigation.useDefaultFocusBehavior
local useLocalization = Localization.Hooks.useLocalization

require(MomentsCreation.Components.Voice.voiceCatalog)

local Speaker = BuilderIcons.Icon.Speaker
local PlaySmall = BuilderIcons.Icon.PlaySmall
local u63 = {0.9}
local u65 = {}
u65[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u65[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack

local function VoiceRow(a1)
    -- Line: 79
    -- upvalues: React (val), View (val), Loading (val), IconSize (val), IconButton (val), PlaySmall (val)
    -- upvalues: ButtonVariant (val), InputSize (val), Icon (val), Speaker (val), Text (val)
    -- types: a1: table
    local id = a1.voice.id
    local onAudition = a1.onAudition
    local v1 = nil

    if onAudition ~= nil then
        v1 = if not a1.isAuditioning then
            React.createElement(
                IconButton,
                {
                    isCircular = true,
                    LayoutOrder = 2,
                    icon = PlaySmall,
                    variant = ButtonVariant.Standard,
                    size = InputSize.Small,
                    onActivated = function() -- Line: 103; upvalues: onAudition (val), id (val)
                        onAudition(id)
                    end,
                    testId = ("voice-audition-%*"):format(id),
                }
            )
        else
            React.createElement(
                View,
                {tag = "align-x-center align-y-center size-800-800", LayoutOrder = 2},
                {
                    Spinner = React.createElement(
                        Loading,
                        {
                            size = IconSize.Small,
                            testId = ("voice-audition-loading-%*"):format(id),
                        }
                    ),
                }
            )
    end

    return React.createElement(
        View,
        {
            tag = "row align-y-center gap-medium size-full-0 auto-y padding-y-small radius-medium",
            ref = a1.focusRef,
            onActivated = function() -- Line: 114; upvalues: a1 (val), id (val)
                a1.onSelect(id)
            end,
            testId = ("voice-row-%*"):format(id),
            LayoutOrder = a1.LayoutOrder,
        },
        {
            Info = React.createElement(
                View,
                {tag = "row align-y-center fill gap-medium auto-y", LayoutOrder = 1},
                {
                    IconTile = React.createElement(
                        View,
                        {
                            tag = "align-x-center align-y-center size-1000-1000 radius-medium bg-surface-300",
                            LayoutOrder = 1,
                        },
                        {
                            VoiceIcon = React.createElement(
                                Icon,
                                {name = Speaker, size = IconSize.Medium}
                            ),
                        }
                    ),
                    Name = React.createElement(
                        Text,
                        {
                            tag = "fill auto-y text-title-medium text-align-x-left content-emphasis",
                            LayoutOrder = 2,
                            Text = a1.voice.name,
                        }
                    ),
                }
            ),
            Play = v1,
        }
    )
end

return function(a1)
    -- Line: 144
    -- upvalues: useLocalization (val), React (val), FocusNavigationEventNameEnum (val), InputHandlers (val)
    -- upvalues: useFocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val), u65 (val), useDefaultFocusBehavior (val)
    -- upvalues: useLastInputMode (val), Signals (val), SignalsReact (val), VoiceRow (val), Sheet (val)
    -- upvalues: DialogSize (val), u63 (val), Text (val), View (val)
    -- types: a1: table
    local v1, v2
    local onSelect = a1.onSelect
    local onAudition = a1.onAudition
    local onClose = a1.onClose
    local v3 = useLocalization({title = "Feature.Moments.Label.ChooseVoice"})
    local v4 = {onClose}
    v4, v2 = useDefaultFocusBehavior(
        (useFocusRoot({
            isAutoFocusRoot = true,
            shouldRestoreFocus = false,
            surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
            eventMap = u65,
            eventHandlers = React.useMemo(
                function()
                    -- Line: 153
                    -- upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), onClose (val)
                    local v1 = {}
                    v1[FocusNavigationEventNameEnum.NavigateBack] = {
                        handler = InputHandlers.onRelease(function(a1) -- Line: 156; upvalues: onClose (upval)
                            onClose()
                            a1:cancel()
                        end),
                    }

                    return v1
                end,
                v4
            ),
        }))
    )
    local v5 = useLastInputMode() ~= "Focus"
    local v6 = React.useMemo(
        function() -- Line: 175; upvalues: Signals (upval)
            return (Signals.createSignal(nil))
        end,
        {}
    )
    local v7 = SignalsReact.useSignalState(a1.getAuditioningVoiceId or v6)
    local v8 = {}
    local v9 = nil
    local v10 = nil

    for i, j in a1.voices, v9, v10 do
        v1 = ("Voice_%*"):format(j.id)
        v8[v1] = (React.createElement(
            VoiceRow,
            {
                voice = j,
                onSelect = onSelect,
                onAudition = onAudition,
                isAuditioning = v7 == j.id,
                focusRef = if j.id ~= v11.selectedVoiceId then nil else v4,
                LayoutOrder = i,
            }
        ))
    end

    return React.createElement(
        Sheet.Root,
        {ref = v2, size = DialogSize.Medium, snapPoints = u63, onClose = onClose},
        {
            Header = React.createElement(
                Sheet.Header,
                {hasCloseAffordance = v5},
                {
                    Title = React.createElement(
                        Text,
                        {
                            tag = "fill auto-y text-heading-small text-align-x-left content-emphasis",
                            LayoutOrder = 1,
                            Text = v3.title,
                        }
                    ),
                }
            ),
            Content = React.createElement(
                Sheet.Content,
                {},
                {
                    List = React.createElement(
                        View,
                        {tag = "col gap-xsmall size-full-0 auto-y"},
                        v8
                    ),
                }
            ),
        }
    )
end