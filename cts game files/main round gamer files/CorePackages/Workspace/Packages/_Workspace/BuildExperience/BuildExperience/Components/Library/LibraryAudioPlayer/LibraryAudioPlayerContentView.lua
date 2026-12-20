-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Library.LibraryAudioPlayer.LibraryAudioPlayerContentView
-- Decompile time: 11.03 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local LibraryAudioScrubInput = require(script.Parent.LibraryAudioScrubInput)
local FFlagBuildExperienceLibraryAudioScrub = require(BuildExperience.Flags.FFlagBuildExperienceLibraryAudioScrub)
local Icon = Foundation.Icon
local IconButton = Foundation.IconButton
local Image = Foundation.Image
local Slider = Foundation.Slider
local Text = Foundation.Text
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local InputSize = Foundation.Enums.InputSize

local function formatTime(a1) -- Line: 38; types: a1: number
    local v1 = math.max(0, (math.floor(a1)))
    return (("%*:%*"):format(math.floor(v1 / 60), (string.format("%02d", v1 % 60))))
end

local function formatRemaining(a1) -- Line: 44; types: a1: number
    local v1 = math.ceil(a1 - 0.001)

    if v1 <= 0 then
        return (("%*:%*"):format(0, (string.format("%02d", 0))))
    end

    local v2 = math.max(0, (math.floor(v1)))

    return (("-%*"):format((("%*:%*"):format(math.floor(v2 / 60), (string.format("%02d", v2 % 60))))))
end

return function(a1)
    -- Line: 49
    -- upvalues: Foundation (val), FFlagBuildExperienceLibraryAudioScrub (val), React (val), Slider (val)
    -- upvalues: InputSize (val), View (val), Image (val), Icon (val), IconName (val), IconSize (val), Text (val)
    -- upvalues: LibraryAudioScrubInput (val), formatTime (val), IconButton (val), ButtonVariant (val)
    -- types: a1: table
    local v1 = Foundation.Hooks.useTokens()
    local v2 = Foundation.Hooks.useScaledValue(168)
    local v3 = a1.isCompact == true
    local progress = a1.elapsed:map(function(a1_2) -- Line: 53; upvalues: a1 (val); types: a1_2: number
        if a1.duration <= 0 then
            return 0
        end

        return (math.clamp(a1_2 / a1.duration, 0, 1))
    end)

    if FFlagBuildExperienceLibraryAudioScrub and a1.progress ~= nil then
        progress = a1.progress
    end

    local createElement = React.createElement
    local v4 = {
        LayoutOrder = 1,
        testId = "Library.AudioPlayer.Timeline.Slider",
        value = progress,
        onValueChanged = a1.onSeek,
        onDragStarted = a1.onSeekStarted,
        onDragEnded = a1.onSeekEnded,
    }
    local v5 = true

    if a1.onSeek ~= nil then
        v5 = a1.duration <= 0
    end

    v4.isDisabled = v5
    v4.size = InputSize.XSmall
    v4.knobVisibility = Foundation.Enums.Visibility.Always
    v4.variant = Foundation.Enums.SliderVariant.Emphasis
    local v6 = createElement(Slider, v4)
    local createElement_2 = React.createElement
    v5 = {testId = "Library.AudioPlayer"}
    v5.LayoutOrder = a1.LayoutOrder
    v5.tag = {
        ["col align-x-center size-full-0 auto-y"] = true,
        ["gap-small"] = v3,
        ["gap-xxlarge"] = not v3,
    }
    local v7 = {}
    local createElement_3 = React.createElement
    local v8 = {}
    local createElement_4 = React.createElement
    local v9 = {
        LayoutOrder = 1,
        testId = "Library.AudioPlayer.Artwork",
        tag = "align-x-center align-y-center radius-large clip bg-shift-200",
    }
    local v10 = if not v3 then
        UDim2.fromOffset(v2, v2)
    else
        UDim2.fromOffset(v1.Size.Size_1600, v1.Size.Size_1600)
    v9.Size = v10
    v10 = {}
    local v11 = if a1.thumbnail == nil or a1.thumbnail == "" then
        React.createElement(
            Icon,
            {
                name = IconName.MusicNote,
                size = IconSize.XLarge,
                style = v1.Color.Content.Emphasis,
            }
        )
    else
        React.createElement(
            Image,
            {tag = "size-full", Image = a1.thumbnail, ScaleType = Enum.ScaleType.Fit}
        )
    v10.Media = v11
    v8.Artwork = createElement_4(View, v9, v10)
    local createElement_7 = React.createElement
    v10 = {
        Title = React.createElement(
            Text,
            {
                LayoutOrder = 1,
                Text = a1.title,
                tag = {
                    ["size-full-0 auto-y text-heading-small content-emphasis"] = true,
                    ["text-align-x-left text-truncate-end"] = v3,
                    ["text-wrap text-align-x-center"] = not v3,
                },
            }
        ),
    }
    local createElement_9 = React.createElement
    local v12 = {LayoutOrder = 2, Text = a1.artist}
    local v13 = {
        ["size-full-0 auto-y text-body-large text-truncate-end content-default"] = true,
        ["text-align-x-left"] = v3,
        ["text-align-x-center"] = not v3,
    }
    v12.tag = v13
    v10.Artist = createElement_9(Text, v12)
    v8.Info = createElement_7(
        View,
        {
            LayoutOrder = 2,
            tag = {["col auto-y"] = true, fill = v3, ["align-x-center size-full-0"] = not v3},
        },
        v10
    )
    v7.Song = createElement_3(
        View,
        {
            LayoutOrder = 1,
            tag = {
                ["gap-medium"] = true,
                ["row align-y-center size-full-0 auto-y"] = v3,
                ["col align-x-center auto-xy"] = not v3,
            },
        },
        v8
    )
    local createElement_10 = React.createElement
    v8 = {}
    local createElement_11 = React.createElement
    v10 = {}

    if not FFlagBuildExperienceLibraryAudioScrub or not a1.scrubWithPointer then
        v11 = v6
    else
        local createElement_12 = React.createElement
        v12 = {LayoutOrder = 1}
        v13 = true

        if a1.onSeek ~= nil then
            v13 = a1.duration <= 0
        end

        v12.isDisabled = v13
        v12.onScrubStarted = a1.onSeekStarted
        v12.onScrub = a1.onSeek
        v12.onScrubEnded = a1.onSeekEnded
        v11 = createElement_12(LibraryAudioScrubInput, v12, v6)
    end

    v10.Slider = v11
    v10.Times = React.createElement(
        View,
        {LayoutOrder = 2, tag = "row size-full-0 auto-y"},
        {
            Elapsed = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = "fill auto-y text-caption-large text-align-x-left content-default",
                    Text = a1.elapsed:map(formatTime),
                }
            ),
            Remaining = React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    tag = "auto-xy text-caption-large content-default",
                    Text = a1.elapsed:map(function(a1_2) -- Line: 173; upvalues: a1 (val); types: a1_2: number
                        local v1 = math.ceil(a1.duration - a1_2 - 0.001)

                        if v1 <= 0 then
                            return (("%*:%*"):format(0, (string.format("%02d", 0))))
                        end

                        local v2 = math.max(0, (math.floor(v1)))

                        return (("-%*"):format((("%*:%*"):format(math.floor(v2 / 60), (string.format("%02d", v2 % 60))))))
                    end),
                }
            ),
        }
    )
    v8.Timeline = createElement_11(
        View,
        {
            LayoutOrder = 1,
            tag = "col gap-xsmall size-full-0 auto-y",
            testId = "Library.AudioPlayer.Timeline",
        },
        v10
    )
    local createElement_16 = React.createElement
    v10 = {}
    local createElement_17 = React.createElement
    v12 = {LayoutOrder = 1, isCircular = true, testId = "Library.AudioPlayer.Playback"}
    local PauseLarge = if not a1.isPlaying then IconName.PlayLarge else IconName.PauseLarge
    v12.icon = PauseLarge
    v12.onActivated = a1.onTogglePlayback
    v12.size = InputSize.Large
    v12.variant = ButtonVariant.Emphasis
    v10.Playback = createElement_17(IconButton, v12)
    v8.PlayerControls = createElement_16(
        View,
        {LayoutOrder = 2, tag = "row align-x-center align-y-center auto-xy"},
        v10
    )
    v7.Controls = createElement_10(
        View,
        {
            LayoutOrder = 2,
            tag = {
                ["col align-x-center size-full-0 auto-y"] = true,
                ["gap-small"] = v3,
                ["gap-medium"] = not v3,
            },
        },
        v8
    )

    return createElement_2(View, v5, v7)
end