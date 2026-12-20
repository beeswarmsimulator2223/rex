-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Components.SquadVoiceChangers.VoicePackButton
-- Decompile time: 3.31 ms

local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local FFlagSquadsEnableFoundationTestIds = require(Squads.Flags.FFlagSquadsEnableFoundationTestIds)
local Foundation = require(Parent.Foundation)
local dependencies = require(Squads.dependencies)
local React = dependencies.React
local Cryo = dependencies.Cryo
local useTokens = Foundation.Hooks.useTokens
local u20 = {voicePackName = "", LayoutOrder = 1, isSelected = false, isVoiceChangerActive = false}

function u20.onActivated() -- Line: 31
end

local function getVoicePackSlug(a1) -- Line: 35; types: a1: string
    return string.lower((string.gsub(a1, "%s+", "-")))
end

return function(a1)
    -- Line: 39
    -- upvalues: Cryo (val), u20 (val), FFlagSquadsEnableFoundationTestIds (val), useTokens (val), React (val)
    -- upvalues: Foundation (val)
    local v1 = Cryo.Dictionary.join(u20, a1)
    local testId = if not FFlagSquadsEnableFoundationTestIds then
        nil
    else
        v1.testId
            or ("--social-squad-voice-changers--voice-pack-%*"):format((string.lower((string.gsub(v1.voicePackName, "%s+", "-")))))
    local Size = useTokens().Size
    local Size_1000 = Size.Size_1000
    local Size_600 = Size.Size_600
    local Size_400 = Size.Size_400
    local createElement = React.createElement
    local View = Foundation.View
    local v2 = {
        tag = "size-full-0 auto-y radius-medium row align-x-left align-y-center gap-large padding-x-large padding-y-xsmall",
        LayoutOrder = v1.LayoutOrder,
        onActivated = v1.onActivated,
        testId = testId,
    }
    local v3 = {
        Label = React.createElement(
            Foundation.Text,
            {
                tag = "auto-xy fill text-align-x-left text-label-medium content-emphasis text-truncate-end text-no-wrap",
                LayoutOrder = 1,
                Text = v1.voicePackName,
                testId = if not testId then nil else ("%*--label"):format(testId),
            }
        ),
    }
    local createElement_3 = React.createElement
    local View_2 = Foundation.View
    local v4 = {
        tag = "auto-x row align-x-right align-y-center",
        LayoutOrder = 2,
        Size = UDim2.new(0, 0, 0, Size_1000),
    }
    local v5 = {}
    local createElement_4 = React.createElement
    local Image = Foundation.Image
    local v6 = {
        tag = "bg-action-subtle content-emphasis anchor-center-center position-center-center",
        Image = "component_assets/circle_24_stroke_1",
        Size = UDim2.new(0, Size_600, 0, Size_600),
    }
    v6.testId = if not testId then nil else ("%*--radio"):format(testId)
    local v7 = {}
    local isSelected = v1.isSelected
        and React.createElement(
            Foundation.Image,
            {
                tag = "bg-action-subtle content-emphasis anchor-center-center position-center-center",
                Image = "component_assets/circle_16",
                Size = UDim2.new(0, Size_400, 0, Size_400),
                testId = if not testId then nil else ("%*--radio-selected"):format(testId),
            }
        )
    v7.SelectedIcon = isSelected
    v5.DefaultIcon = createElement_4(Image, v6, v7)
    v3.RadioButtonContainer = createElement_3(View_2, v4, v5)

    return createElement(View, v2, v3)
end