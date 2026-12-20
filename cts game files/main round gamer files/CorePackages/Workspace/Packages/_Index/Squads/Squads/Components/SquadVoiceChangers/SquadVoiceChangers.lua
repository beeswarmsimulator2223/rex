-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Components.SquadVoiceChangers.SquadVoiceChangers
-- Decompile time: 8.44 ms

local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local FFlagSquadsEnableFoundationTestIds = require(Squads.Flags.FFlagSquadsEnableFoundationTestIds)
local Foundation = require(Parent.Foundation)
local CrossExperienceVoice = require(Parent.CrossExperienceVoice)
local CrossExperienceVoiceManager = CrossExperienceVoice.CrossExperienceVoiceManager
local dependencies = require(Squads.dependencies)
local Cryo = dependencies.Cryo
local React = require(Parent.React)
local useParticipant = CrossExperienceVoice.Hooks.useParticipant
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local useNavigation = dependencies.useNavigation
local BuilderIcons = require(Parent.BuilderIcons)
local VoicePackButton = require(script.Parent.VoicePackButton)
local Enums = Foundation.Enums
local IconSize = Enums.IconSize
local InputSize = Enums.InputSize
local u42 = {enableTestingTheme = false}

function u42.closeCentralOverlayThunk() -- Line: 36
    return {type = "CloseCentralOverlay"}
end

return function(a1)
    -- Line: 43
    -- upvalues: Cryo (val), u42 (val), useNavigation (val), useLocalUserId (val), useParticipant (val), React (val)
    -- upvalues: VoicePackButton (val), CrossExperienceVoiceManager (val), Foundation (val)
    -- upvalues: FFlagSquadsEnableFoundationTestIds (val), BuilderIcons (val), IconSize (val), Enums (val)
    -- upvalues: InputSize (val)
    local v1
    local u6 = Cryo.Dictionary.join(u42, a1)
    local v2 = useNavigation()
    local u13 = tonumber((useLocalUserId())) or -1
    local v3 = useParticipant(u13)
    local selectedVoicePack = if not v3 then nil else v3.selectedVoicePack
    local isVoiceChangerActive = if not v3 then nil else v3.isVoiceChangerActive
    local isVoiceChangerHearMyselfActive = if not v3 then nil else v3.isVoiceChangerHearMyselfActive
    local v4 = v2.getScreenProps("wideMode", false)
    local v5 = "bg-surface-0"
    local v6 = "bg-surface-0"

    if u6.enableTestingTheme then
        v5 = "bg-system-alert"
        v6 = "bg-system-warning"
    end

    local v7 = {}
    local u41 = {
        {name = "None"},
        {name = "Basic"},
        {name = "Chipmunk"},
        {name = "Robot"},
        {name = "HighPitchRobot"},
        {name = "Monster"},
        {name = "Dreamy"},
        {name = "Powerful"},
        {name = "Ghost"},
    }
    local v8 = #u41
    local v9 = v8 + (if not u6.fillListWithExtraVoicePacks then 0 else 25)

    local function makeButton(a1, a2)
        -- Line: 79
        -- upvalues: u41 (val), u6 (val), React (upval), VoicePackButton (upval), isVoiceChangerActive (val)
        -- upvalues: selectedVoicePack (val), CrossExperienceVoiceManager (upval), u13 (val)
        local name
        local v1 = u41[a1] or {name = "Voicepack " .. a1}

        if not u6.fillListWithExtraVoicePacks then
            name = v1.name
        else
            name = v1.name

            if not name then
                name = "Voicepack " .. a1
            end
        end

        local createElement = React.createElement
        local v2 = VoicePackButton
        local v3 = {LayoutOrder = a2, voicePackName = name, isVoiceChangerActive = isVoiceChangerActive}
        v3.isSelected = if not selectedVoicePack then false else name == selectedVoicePack

        function v3.onActivated()
            -- Line: 90
            -- upvalues: CrossExperienceVoiceManager (upval), name (val), isVoiceChangerActive (upval), u13 (upval)
            local v1
            CrossExperienceVoiceManager.default:setVoicePack(name)

            if name == "None" and isVoiceChangerActive then
                v1 = u13
                CrossExperienceVoiceManager.default:disableVoiceChanger(v1)

                return
            end

            if name ~= "None" and not isVoiceChangerActive then
                v1 = u13
                CrossExperienceVoiceManager.default:enableVoiceChanger(v1)
            end
        end

        return createElement(v2, v3)
    end

    for i = 1, v9 do
        v1 = "VoicePackButton_" .. i
        v7[v1] = (makeButton(i, i))
    end

    local v10 = if not v4 then
        React.createElement(
            Foundation.View,
            {tag = "size-full-0 auto-y", LayoutOrder = 1},
            {
                Title = React.createElement(
                    Foundation.Text,
                    {
                        Text = "Choose voice pack",
                        LayoutOrder = 1,
                        tag = "position-center-left anchor-center-left text-align-x-left text-align-y-center size-full-0 auto-xy text-heading-small radius-medium "
                            .. v6,
                        testId = if not FFlagSquadsEnableFoundationTestIds then
                            nil
                        else
                            "--social-squad-voice-changers--title",
                    }
                ),
                CloseButton = React.createElement(
                    Foundation.View,
                    {
                        tag = "position-center-right anchor-center-right auto-xy radius-circle bg-action-subtle padding-xsmall",
                        LayoutOrder = 2,
                        ZIndex = 2,
                        onActivated = u6.closeSquadVoiceChangers,
                        testId = if not FFlagSquadsEnableFoundationTestIds then
                            nil
                        else
                            "--social-squad-voice-changers--close-button",
                    },
                    {
                        Icon = React.createElement(
                            Foundation.Icon,
                            {
                                tag = "position-center-center anchor-center-center auto-xy",
                                name = BuilderIcons.Icon.X,
                                size = IconSize.Large,
                            }
                        ),
                    }
                ),
            }
        )
    else
        React.createElement(
            Foundation.View,
            {tag = "size-full-0 auto-y", LayoutOrder = 1},
            {
                Title = React.createElement(
                    Foundation.Text,
                    {
                        Text = "Choose voice pack",
                        LayoutOrder = 1,
                        tag = "position-center-center anchor-center-center text-align-x-center text-align-y-center size-full-0 auto-xy text-heading-small radius-medium "
                            .. v6,
                        testId = if not FFlagSquadsEnableFoundationTestIds then
                            nil
                        else
                            "--social-squad-voice-changers--title",
                    }
                ),
                CloseButton = React.createElement(
                    Foundation.View,
                    {
                        tag = "position-center-left anchor-center-left auto-xy radius-circle bg-action-subtle padding-xsmall",
                        ZIndex = 2,
                        onActivated = u6.closeSquadVoiceChangers,
                        testId = if not FFlagSquadsEnableFoundationTestIds then
                            nil
                        else
                            "--social-squad-voice-changers--close-button",
                    },
                    {
                        Icon = React.createElement(
                            Foundation.Icon,
                            {
                                tag = "position-center-center anchor-center-center auto-xy",
                                name = BuilderIcons.Icon.ArrowLargeLeft,
                                size = IconSize.Large,
                            }
                        ),
                    }
                ),
                DoneButton = React.createElement(
                    Foundation.Text,
                    {
                        Text = "Done",
                        tag = "position-center-right anchor-center-right text-align-x-center text-align-y-center size-2200-0 auto-y text-label-large radius-medium padding-small text-wrap bg-action-subtle",
                        LayoutOrder = 2,
                        onActivated = u6.closeSquadVoiceChangers,
                        testId = if not FFlagSquadsEnableFoundationTestIds then
                            nil
                        else
                            "--social-squad-voice-changers--done-button",
                    }
                ),
            }
        )
    local createElement_10 = React.createElement
    local View_5 = Foundation.View
    v1 = {}
    v1.tag = "size-full-full col align-x-center align-y-top gap-large padding-large radius-medium stroke-emphasis "
        .. v5
    v1.testId = if not FFlagSquadsEnableFoundationTestIds then nil else "--social-squad-voice-changers"
    local v11 = {TopBar = v10}
    v11.Divider = React.createElement(
        Foundation.Divider,
        {LayoutOrder = 2, variant = Enums.DividerVariant.Default}
    )
    v11.HearMyselfBar = React.createElement(
        Foundation.View,
        {
            LayoutOrder = 3,
            tag = {
                ["size-full-0 auto-y row align-x-left align-y-center padding-left-xxlarge padding-right-xxlarge"] = true,
                ["bg-system-warning"] = u6.enableTestingTheme,
            },
        },
        {
            HearMyselfLabel = React.createElement(
                Foundation.Text,
                {
                    Text = "Hear myself",
                    tag = "text-align-x-left text-align-y-center size-0-0 auto-xy fill text-label-medium padding-left-large radius-medium text-wrap bg-action-subtle",
                    LayoutOrder = 1,
                    testId = if not FFlagSquadsEnableFoundationTestIds then
                        nil
                    else
                        "--social-squad-voice-changers--hear-myself-label",
                }
            ),
            HearMyselfToggleHolder = React.createElement(
                Foundation.View,
                {
                    tag = "row align-x-center align-y-center size-0-0 auto-xy padding-right-large",
                    LayoutOrder = 2,
                },
                {
                    HearMyselfToggle = React.createElement(
                        Foundation.Toggle,
                        {
                            label = "",
                            size = InputSize.Medium,
                            onActivated = function(a1)
                                -- Line: 202
                                -- upvalues: isVoiceChangerHearMyselfActive (val), CrossExperienceVoiceManager (upval)
                                -- upvalues: u13 (val)
                                -- types: a1: boolean
                                if isVoiceChangerHearMyselfActive then
                                    CrossExperienceVoiceManager.default:disableHearMyself(u13)
                                    return
                                end

                                CrossExperienceVoiceManager.default:enableHearMyself(u13)
                            end,
                            isChecked = isVoiceChangerHearMyselfActive,
                            testId = if not FFlagSquadsEnableFoundationTestIds then
                                nil
                            else
                                "--social-squad-voice-changers--hear-myself-toggle",
                        }
                    ),
                }
            ),
        }
    )
    v11.ButtonsView = React.createElement(
        Foundation.View,
        {
            LayoutOrder = 4,
            tag = "fill padding-left-medium padding-right-medium padding-bottom-medium radius-medium size-full-full auto-y col align-x-center align-y-top "
                .. v6,
        },
        {
            ButtonsScroller = React.createElement(
                Foundation.ScrollView,
                {
                    tag = "size-full-0 fill bg-action-subtle",
                    BorderSizePixel = 0,
                    scroll = {
                        AutomaticCanvasSize = Enum.AutomaticSize.Y,
                        CanvasSize = UDim2.new(),
                    },
                },
                {
                    Buttons = React.createElement(
                        Foundation.View,
                        {tag = "size-full-0 auto-y col align-x-center align-y-top padding-medium fill"},
                        v7
                    ),
                }
            ),
        }
    )
    v11.BottomDoneButton = if v4 then
        nil
    else
        React.createElement(
            Foundation.Text,
            {
                Text = "Done",
                tag = "position-center-center anchor-center-center text-align-x-center text-align-y-center size-full-0 auto-y text-label-large radius-medium padding-small text-wrap bg-action-subtle",
                LayoutOrder = 5,
                onActivated = u6.closeSquadVoiceChangers,
                testId = if not FFlagSquadsEnableFoundationTestIds then
                    nil
                else
                    "--social-squad-voice-changers--done-button",
            }
        )

    return createElement_10(View_5, v1, v11)
end