-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Components.SquadLobby.SquadLobbyVoiceChatMenu
-- Decompile time: 16.54 ms

local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local CrossExperienceVoice = require(Parent.CrossExperienceVoice)
local UIBlox = require(Parent.UIBlox)
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local dependencies = require(Squads.dependencies)
local Foundation = dependencies.Foundation
local React = dependencies.React
local GameSettings = (UserSettings()).GameSettings
local EngineFeature = game:GetEngineFeature("PartyVoiceVolume")
local Cryo = require(Parent.Cryo)
local Flags = Squads.Flags
local SharedFlags = require(Parent.SharedFlags)
local ContextualSlider = UIBlox.App.Slider.ContextualSlider
local CrossExperienceVoiceManager = CrossExperienceVoice.CrossExperienceVoiceManager
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Images = UIBlox.App.ImageSet.Images
local useEnableAudioFocusToggle = CrossExperienceVoice.Hooks.useEnableAudioFocusToggle
local useIsVoiceFocused = CrossExperienceVoice.Hooks.useIsVoiceFocused
local useTokens = Foundation.Hooks.useTokens
local useLocalization = dependencies.Hooks.useLocalization
local SquadExternalContractContext = require(Parent.SquadsCore.SquadExternalContractProvider).SquadExternalContractContext
local useCurrentSquadParentChannelId = require(Parent.SquadsCore.Hooks).useCurrentSquadParentChannelId
local FFlagSquadVoiceMenuFoundationRefactor = require(Flags.FFlagSquadVoiceMenuFoundationRefactor)
local FFlagSquadsEnableFoundationTestIds = require(Flags.FFlagSquadsEnableFoundationTestIds)
local FFlagEnablePartyVoiceChangersInLua = SharedFlags.FFlagEnablePartyVoiceChangersInLua
local useGetPresenceByUserId = require(Parent.FriendsCommon).Hooks.useGetPresenceByUserId
local PresenceType = (require(Parent.DataHydration)).Presence.PresenceEnums.PresenceType
local u82 = Images["component_assets/circle_24_stroke_1"]
local u83 = Images["component_assets/circle_16"]
local u84 = {forceEnableAudioFocusToggle = false, forceShowVoiceChangerSection = false}

function u84.openSquadVoiceChangers() -- Line: 59
end

local function u86(a1)
    -- Line: 70
    -- upvalues: useTokens (val), React (val), Foundation (val), FFlagSquadVoiceMenuFoundationRefactor (val)
    -- upvalues: FFlagSquadsEnableFoundationTestIds (val), ContextualSlider (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local createElement = React.createElement
    local View = Foundation.View

    if not FFlagSquadVoiceMenuFoundationRefactor then
        v1 = {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y}
        v1.padding = {
            top = UDim.new(0, v2.Padding.Small),
            bottom = UDim.new(0, v2.Padding.Small),
        }
        v1.layout = {
            FillDirection = Enum.FillDirection.Vertical,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, v2.Gap.Small),
        }
        v1.LayoutOrder = a1.LayoutOrder
        v1.testId = a1.testId
    else
        v1 = {
            tag = "size-full-0 auto-y padding-y-small col gap-small",
            LayoutOrder = a1.LayoutOrder,
            testId = a1.testId,
        }
    end

    local v3 = {}
    local createElement_2 = React.createElement
    local Text = Foundation.Text
    local v4 = if not FFlagSquadVoiceMenuFoundationRefactor then
        {
            TextWrapped = false,
            LayoutOrder = 1,
            AutomaticSize = Enum.AutomaticSize.XY,
            fontStyle = v2.Typography.LabelMedium,
            textStyle = v2.Color.Content.Emphasis,
            TextTruncate = Enum.TextTruncate.AtEnd,
            TextXAlignment = Enum.TextXAlignment.Left,
            Text = a1.labelText,
        }
    else
        {
            tag = "auto-xy text-truncate-end text-no-wrap text-align-x-left text-label-medium content-emphasis",
            LayoutOrder = 1,
            Text = a1.labelText,
        }
    v4.testId = if not FFlagSquadsEnableFoundationTestIds then nil else ("%*--label"):format(a1.testId)
    v3.Label = createElement_2(Text, v4)
    v3.SliderWrapper = React.createElement(
        Foundation.View,
        if not FFlagSquadVoiceMenuFoundationRefactor then
            {
                LayoutOrder = 2,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
            }
        else
            {tag = "size-full-0 auto-y", LayoutOrder = 2},
        {
            Slider = React.createElement(
                ContextualSlider,
                {
                    stepInterval = 0.1,
                    min = 0,
                    max = 1,
                    width = UDim.new(1, 0),
                    value = a1.sliderValue,
                    onValueChanged = a1.onValueChanged,
                }
            ),
        }
    )

    return createElement(View, v1, v3)
end

local function u87(a1)
    -- Line: 154
    -- upvalues: useTokens (val), React (val), Foundation (val), FFlagSquadVoiceMenuFoundationRefactor (val)
    -- upvalues: ImageSetLabel (val), FFlagSquadsEnableFoundationTestIds (val), u82 (val), u83 (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local Color3 = v2.Color.Content.Emphasis.Color3
    local Transparency = v2.Color.Content.Emphasis.Transparency
    local createElement = React.createElement
    local View = Foundation.View

    if not FFlagSquadVoiceMenuFoundationRefactor then
        v1 = {
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            padding = Vector2.new(v2.Padding.Large, v2.Padding.XSmall),
        }
        v1.layout = {
            FillDirection = Enum.FillDirection.Horizontal,
            SortOrder = Enum.SortOrder.LayoutOrder,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, v2.Gap.Large),
        }
        v1.LayoutOrder = a1.LayoutOrder
        v1.onActivated = a1.onActivated
        v1.testId = a1.testId
    else
        v1 = {
            tag = "size-full-0 auto-y padding-x-large padding-y-xsmall row align-x-left align-y-center gap-large",
            LayoutOrder = a1.LayoutOrder,
            onActivated = a1.onActivated,
            testId = a1.testId,
        }
    end

    local v3 = {}
    local createElement_2 = React.createElement
    local v4 = {
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        Size = UDim2.fromOffset(24, 24),
        Image = a1.icon,
        ImageColor3 = Color3,
        ImageTransparency = Transparency,
    }
    v3.Icon = createElement_2(ImageSetLabel, v4)
    local createElement_3 = React.createElement
    local Text = Foundation.Text

    if not FFlagSquadVoiceMenuFoundationRefactor then
        v4 = {TextWrapped = false, LayoutOrder = 2, AutomaticSize = Enum.AutomaticSize.XY}
        v4.flexItem = {FlexMode = Enum.UIFlexMode.Fill}
        v4.fontStyle = v2.Typography.LabelMedium
        v4.textStyle = v2.Color.Content.Emphasis
        v4.TextTruncate = Enum.TextTruncate.AtEnd
        v4.TextXAlignment = Enum.TextXAlignment.Left
        v4.Text = a1.labelText
    else
        v4 = {
            tag = "auto-xy fill text-truncate-end text-no-wrap text-align-x-left text-label-medium content-emphasis",
            LayoutOrder = 2,
            Text = a1.labelText,
        }
    end

    v4.testId = if not FFlagSquadsEnableFoundationTestIds then nil else ("%*--label"):format(a1.testId)
    v3.Label = createElement_3(Text, v4)
    local createElement_4 = React.createElement
    local View_2 = Foundation.View

    if not FFlagSquadVoiceMenuFoundationRefactor then
        v4 = {
            LayoutOrder = 3,
            Size = UDim2.new(0, 0, 0, 40),
            AutomaticSize = Enum.AutomaticSize.X,
        }
        v4.layout = {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Right,
            VerticalAlignment = Enum.VerticalAlignment.Center,
        }
    else
        v4 = {
            tag = "auto-x row align-x-right align-y-center",
            LayoutOrder = 3,
            Size = UDim2.new(0, 0, 0, 40),
        }
    end

    local v5 = {}
    local createElement_5 = React.createElement
    local v6 = {
        BackgroundTransparency = 1,
        Image = u82,
        Size = UDim2.new(0, 24, 0, 24),
        ImageColor3 = Color3,
        ImageTransparency = Transparency,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
    }
    local v7 = {}
    local isSelected = a1.isSelected
        and React.createElement(
            ImageSetLabel,
            {
                BackgroundTransparency = 1,
                Image = u83,
                Size = UDim2.new(0, 16, 0, 16),
                ImageColor3 = Color3,
                ImageTransparency = Transparency,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, 0, 0.5, 0),
            }
        )
    v7.SelectedIcon = isSelected
    v5.DefaultIcon = createElement_5(ImageSetLabel, v6, v7)
    v3.RadioButtonContainer = createElement_4(View_2, v4, v5)

    return createElement(View, v1, v3)
end

return function(a1)
    -- Line: 261
    -- upvalues: Cryo (val), u84 (val), useTokens (val), useLocalUserId (val), useIsVoiceFocused (val)
    -- upvalues: useEnableAudioFocusToggle (val), React (val), SquadExternalContractContext (val)
    -- upvalues: useGetPresenceByUserId (val), PresenceType (val), useCurrentSquadParentChannelId (val)
    -- upvalues: CrossExperienceVoiceManager (val), EngineFeature (val), GameSettings (val), useLocalization (val)
    -- upvalues: Foundation (val), FFlagSquadVoiceMenuFoundationRefactor (val), FFlagSquadsEnableFoundationTestIds (val)
    -- upvalues: u86 (val), u87 (val), Images (val), FFlagEnablePartyVoiceChangersInLua (val)
    -- types: a1: table
    local v1, v2
    local u6 = Cryo.Dictionary.join(u84, a1)
    local v3 = useTokens()
    local v4 = useLocalUserId()
    local u12 = useIsVoiceFocused()
    local v5 = useEnableAudioFocusToggle()
    local v6 = React.useContext(SquadExternalContractContext)
    local u23 = useGetPresenceByUserId((tostring(v4)))
    local v7 = {u23}
    local u29 = React.useMemo(
        function() -- Line: 271; upvalues: u23 (val), PresenceType (upval)
            return u23 and u23.userPresenceType == PresenceType.InGame
        end,
        v7
    )
    local v8 = {u23, u29}
    local v9 = React.useMemo(
        function() -- Line: 275; upvalues: u23 (val), u29 (val)
            if u23 and u29 then
                return u23.lastLocation
            end

            return nil
        end,
        v8
    )
    v8 = v6.useParentChannelTitleSelector((useCurrentSquadParentChannelId()) or "")
    local u46 = React.useCallback(
        function() -- Line: 283; upvalues: CrossExperienceVoiceManager (upval)
            CrossExperienceVoiceManager.default:toggleAudioFocus()
        end,
        {}
    )
    local v10 = EngineFeature
    local v11 = u29 or not v10
    local v12 = v10 and v11
    local forceEnableAudioFocusToggle = u29 and (v5 or u6.forceEnableAudioFocusToggle)
    local v13, u68 = React.useState(if not EngineFeature then 0 else GameSettings.PartyVoiceVolume)
    local v14, u74 = React.useState(GameSettings.MasterVolume)
    local v15 = useLocalization({
        volumeLabelText = "Feature.Squads.Label.Volume",
        partyVolumeLabelText = "Feature.Squads.Label.PartyVolume",
        experienceLabelText = "Feature.Squads.Label.Experience",
        voiceChatsLabelText = "Feature.Squads.Label.VoiceChats",
        partyLabelText = "Feature.Squads.Label.Party",
    })
    local partyLabelText = if not v12 then v15.partyVolumeLabelText else v15.partyLabelText
    local experienceLabelText = if not v10 then v15.volumeLabelText else v15.experienceLabelText
    local v16 = {u12, u46}
    local v17 = React.useCallback(
        function() -- Line: 311; upvalues: u12 (val), u46 (val)
            if not u12 then
                u46()
            end
        end,
        v16
    )
    local v18 = {u12, u46}
    local v19 = React.useCallback(
        function() -- Line: 317; upvalues: u12 (val), u46 (val)
            if u12 then
                u46()
            end
        end,
        v18
    )
    local useCallback_4 = React.useCallback
    local v20 = {u6.openSquadVoiceChangers}
    v16 = useCallback_4(
        function() -- Line: 324; upvalues: u6 (val)
            if u6.openSquadVoiceChangers then
                u6.openSquadVoiceChangers()
            end
        end,
        v20
    )
    local createElement = React.createElement
    local View = Foundation.View

    if not FFlagSquadVoiceMenuFoundationRefactor then
        v20 = {
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            padding = Vector2.new(0, v3.Padding.Small),
            cornerRadius = UDim.new(0, v3.Radius.Medium),
            backgroundStyle = v3.Color.Surface.Surface_300,
        }
        v20.layout = {
            FillDirection = Enum.FillDirection.Vertical,
            SortOrder = Enum.SortOrder.LayoutOrder,
        }
        v20.testId = if not FFlagSquadsEnableFoundationTestIds then nil else "--social-squad-voice-chat-menu"
    else
        v20 = {
            tag = "size-full-0 auto-y padding-y-small radius-medium bg-surface-300 col",
            testId = if not FFlagSquadsEnableFoundationTestIds then nil else "--social-squad-voice-chat-menu",
        }
    end

    local v21 = {}
    local createElement_2 = React.createElement
    local View_2 = Foundation.View

    if not FFlagSquadVoiceMenuFoundationRefactor then
        v1 = {
            LayoutOrder = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            padding = Vector2.new(v3.Padding.Large, 0),
        }
        v1.layout = {
            FillDirection = Enum.FillDirection.Vertical,
            SortOrder = Enum.SortOrder.LayoutOrder,
        }
    else
        v1 = {tag = "size-full-0 auto-y padding-x-large col", LayoutOrder = 1}
    end

    local v22 = {}
    local v23 = v12

    if v23 then
        local createElement_3 = React.createElement
        local Text = Foundation.Text
        v2 = if not FFlagSquadVoiceMenuFoundationRefactor then
            {
                TextWrapped = false,
                LayoutOrder = 1,
                AutomaticSize = Enum.AutomaticSize.XY,
                fontStyle = v3.Typography.TitleSmall,
                textStyle = v3.Color.Content.Muted,
                TextTruncate = Enum.TextTruncate.AtEnd,
                TextXAlignment = Enum.TextXAlignment.Left,
                padding = Vector2.new(0, v3.Padding.XSmall),
                Text = v15.volumeLabelText,
            }
        else
            {
                tag = "auto-xy text-truncate-end text-no-wrap text-align-x-left padding-y-xsmall text-title-small content-muted",
                LayoutOrder = 1,
                Text = v15.volumeLabelText,
            }
        v2.testId = if not FFlagSquadsEnableFoundationTestIds then
            nil
        else
            "--social-squad-voice-chat-menu--volume-label"
        v23 = createElement_3(Text, v2)
    end

    v22.VolumeLabel = v23
    v22.PartySliderGroup = v10
        and React.createElement(
            u86,
            {
                LayoutOrder = 2,
                labelText = partyLabelText,
                sliderValue = v13,
                testId = if not FFlagSquadsEnableFoundationTestIds then
                    nil
                else
                    "--social-squad-voice-chat-menu--party-volume",
                onValueChanged = function(a1) -- Line: 400; upvalues: GameSettings (upval), u68 (val); types: a1: number
                    GameSettings.PartyVoiceVolume = a1
                    u68(a1)
                end,
            }
        )
    v22.ExperienceSliderGroup = v11
        and React.createElement(
            u86,
            {
                LayoutOrder = 3,
                labelText = experienceLabelText,
                sliderValue = v14,
                testId = if not FFlagSquadsEnableFoundationTestIds then
                    nil
                else
                    "--social-squad-voice-chat-menu--experience-volume",
                onValueChanged = function(a1) -- Line: 410; upvalues: GameSettings (upval), u74 (val); types: a1: number
                    GameSettings.MasterVolume = a1
                    u74(a1)
                end,
            }
        )
    v21.VolumeSection = createElement_2(View_2, v1, v22)
    local v24 = forceEnableAudioFocusToggle

    if v24 then
        v24 = React.createElement(
            Foundation.View,
            if not FFlagSquadVoiceMenuFoundationRefactor then
                {
                    LayoutOrder = 2,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    padding = Vector2.new(0, v3.Padding.Small),
                }
            else
                {tag = "size-full-0 auto-y padding-y-small", LayoutOrder = 2},
            {
                Divider = React.createElement(
                    Foundation.View,
                    {
                        Size = UDim2.new(1, 0, 0, 1),
                        backgroundStyle = v3.Color.Stroke.Default,
                    }
                ),
            }
        )
    end

    v21.Divider = v24
    v24 = forceEnableAudioFocusToggle

    if v24 then
        local createElement_8 = React.createElement
        local View_5 = Foundation.View

        if not FFlagSquadVoiceMenuFoundationRefactor then
            v1 = {
                LayoutOrder = 3,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
            }
            v1.layout = {
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        else
            v1 = {tag = "size-full-0 auto-y col", LayoutOrder = 3}
        end

        v22 = {}
        local createElement_9 = React.createElement
        local Text_2 = Foundation.Text
        v2 = if not FFlagSquadVoiceMenuFoundationRefactor then
            {
                TextWrapped = false,
                LayoutOrder = 1,
                AutomaticSize = Enum.AutomaticSize.XY,
                fontStyle = v3.Typography.TitleSmall,
                textStyle = v3.Color.Content.Muted,
                TextTruncate = Enum.TextTruncate.AtEnd,
                TextXAlignment = Enum.TextXAlignment.Left,
                padding = Vector2.new(v3.Padding.Large, v3.Padding.XSmall),
                Text = v15.voiceChatsLabelText,
            }
        else
            {
                tag = "auto-xy text-truncate-end text-no-wrap text-align-x-left padding-x-large padding-y-xsmall text-title-small content-muted",
                LayoutOrder = 1,
                Text = v15.voiceChatsLabelText,
            }
        v2.testId = if not FFlagSquadsEnableFoundationTestIds then
            nil
        else
            "--social-squad-voice-chat-menu--voice-chats-label"
        v22.VoiceChatLabel = createElement_9(Text_2, v2)
        v22.PartySelector = React.createElement(
            u87,
            {
                LayoutOrder = 2,
                icon = Images["icons/menu/platformChatOff"],
                labelText = v8 or "",
                isSelected = u12,
                onActivated = v17,
                testId = if not FFlagSquadsEnableFoundationTestIds then
                    nil
                else
                    "--social-squad-voice-chat-menu--party-voice-selector",
            }
        )
        v22.ExperienceSelector = React.createElement(
            u87,
            {
                LayoutOrder = 3,
                icon = Images["icons/menu/publicChatOff"],
                labelText = v9 or "",
                isSelected = not u12,
                onActivated = v19,
                testId = if not FFlagSquadsEnableFoundationTestIds then
                    nil
                else
                    "--social-squad-voice-chat-menu--experience-voice-selector",
            }
        )
        v24 = createElement_8(View_5, v1, v22)
    end

    v21.VoiceChatSection = v24
    v21.VoiceChangerSection = if FFlagEnablePartyVoiceChangersInLua then
        React.createElement(
            Foundation.View,
            {tag = "size-full-0 auto-y col", LayoutOrder = 4},
            {
                VoiceChangerSectionLabel = React.createElement(
                    Foundation.Text,
                    {
                        tag = "auto-xy text-truncate-end text-no-wrap text-align-x-left padding-x-large padding-y-xsmall text-title-small content-muted",
                        LayoutOrder = 1,
                        Text = "Voice changers",
                        testId = if not FFlagSquadsEnableFoundationTestIds then
                            nil
                        else
                            "--social-squad-voice-chat-menu--voice-changers-label",
                    }
                ),
                OpenVoiceChangerModal = React.createElement(
                    Foundation.View,
                    {
                        tag = "size-full-0 auto-y row align-x-left align-y-center gap-large padding-x-large padding-y-xsmall",
                        LayoutOrder = 2,
                        onActivated = v16,
                        testId = if not FFlagSquadsEnableFoundationTestIds then
                            nil
                        else
                            "--social-squad-voice-chat-menu--choose-voice-pack-button",
                    },
                    {
                        ChooseVoicePackLabel = React.createElement(
                            Foundation.Text,
                            {
                                tag = "auto-xy text-truncate-end text-no-wrap text-align-x-left fill text-label-medium content-emphasis",
                                LayoutOrder = 1,
                                Text = "Choose voice pack",
                                Size = UDim2.new(1, 0, 0, 40),
                                testId = if not FFlagSquadsEnableFoundationTestIds then
                                    nil
                                else
                                    "--social-squad-voice-chat-menu--choose-voice-pack-button--label",
                            }
                        ),
                        OpenIcon = React.createElement(
                            Foundation.Icon,
                            {LayoutOrder = 2, name = "chevron-large-right"}
                        ),
                    }
                ),
            }
        )
    else
        if not u6.forceShowVoiceChangerSection then
            nil
        else
            React.createElement(
                Foundation.View,
                {tag = "size-full-0 auto-y col", LayoutOrder = 4},
                {
                    VoiceChangerSectionLabel = React.createElement(
                        Foundation.Text,
                        {
                            tag = "auto-xy text-truncate-end text-no-wrap text-align-x-left padding-x-large padding-y-xsmall text-title-small content-muted",
                            LayoutOrder = 1,
                            Text = "Voice changers",
                            testId = if not FFlagSquadsEnableFoundationTestIds then
                                nil
                            else
                                "--social-squad-voice-chat-menu--voice-changers-label",
                        }
                    ),
                    OpenVoiceChangerModal = React.createElement(
                        Foundation.View,
                        {
                            tag = "size-full-0 auto-y row align-x-left align-y-center gap-large padding-x-large padding-y-xsmall",
                            LayoutOrder = 2,
                            onActivated = v16,
                            testId = if not FFlagSquadsEnableFoundationTestIds then
                                nil
                            else
                                "--social-squad-voice-chat-menu--choose-voice-pack-button",
                        },
                        {
                            ChooseVoicePackLabel = React.createElement(
                                Foundation.Text,
                                {
                                    tag = "auto-xy text-truncate-end text-no-wrap text-align-x-left fill text-label-medium content-emphasis",
                                    LayoutOrder = 1,
                                    Text = "Choose voice pack",
                                    Size = UDim2.new(1, 0, 0, 40),
                                    testId = if not FFlagSquadsEnableFoundationTestIds then
                                        nil
                                    else
                                        "--social-squad-voice-chat-menu--choose-voice-pack-button--label",
                                }
                            ),
                            OpenIcon = React.createElement(
                                Foundation.Icon,
                                {LayoutOrder = 2, name = "chevron-large-right"}
                            ),
                        }
                    ),
                }
            )

    return createElement(View, v20, v21)
end