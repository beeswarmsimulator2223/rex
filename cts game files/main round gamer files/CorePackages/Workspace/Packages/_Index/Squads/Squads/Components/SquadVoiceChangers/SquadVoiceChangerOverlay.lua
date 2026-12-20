-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Components.SquadVoiceChangers.SquadVoiceChangerOverlay
-- Decompile time: 2.45 ms

local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local FFlagSquadsEnableFoundationTestIds = require(Squads.Flags.FFlagSquadsEnableFoundationTestIds)
local dependencies = require(Squads.dependencies)
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Cryo = require(Parent.Cryo)
local useNavigation = dependencies.useNavigation
local SquadVoiceChangers = require(script.Parent.SquadVoiceChangers)
local u28 = {fillListWithExtraVoicePacks = false, enableTestingTheme = false}

function SquadVoiceChangerOverlay(a1)
    -- Line: 27
    -- upvalues: Cryo (val), u28 (val), useNavigation (val), React (val), Foundation (val)
    -- upvalues: FFlagSquadsEnableFoundationTestIds (val), SquadVoiceChangers (val)
    -- types: a1: table
    local v1 = Cryo.Dictionary.join(u28, a1)
    local u8 = useNavigation()
    local v2 = {u8}
    local v3 = React.useCallback(
        function() -- Line: 31; upvalues: u8 (val)
            if u8 and u8.pop then
                u8.pop()
            end
        end,
        v2
    )
    local v4 = u8.getScreenProps("wideMode", false)
    local createElement = React.createElement
    local Fragment = React.Fragment
    local v5 = {
        AbsorbInput = React.createElement(
            Foundation.View,
            {
                AutoButtonColor = false,
                BorderSizePixel = 0,
                ZIndex = 1,
                tag = {
                    ["size-full anchor-center-center position-center-center"] = true,
                    ["bg-action-subtle"] = not v1.enableTestingTheme,
                    ["bg-action-soft-emphasis"] = v1.enableTestingTheme,
                },
                stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None},
                onActivated = v3,
                testId = if not FFlagSquadsEnableFoundationTestIds then
                    nil
                else
                    "--social-squad-voice-changer-overlay--backdrop",
            }
        ),
    }
    local createElement_3 = React.createElement
    local View_2 = Foundation.View
    local v6 = {
        BorderSizePixel = 0,
        Selectable = true,
        ZIndex = 2,
        tag = {
            ["bg-action-subtle no-clip"] = true,
            ["anchor-center-center position-center-center"] = v4,
            ["anchor-bottom-center position-bottom-center"] = not v4,
        },
    }
    local v7 = if not v4 then UDim2.new(1, 0, 0.9, 0) else UDim2.new(0.75, 0, 0.9, 0)
    v6.Size = v7

    function v6.onActivated() -- Line: 67
    end

    v6.testId = if not FFlagSquadsEnableFoundationTestIds then nil else "--social-squad-voice-changer-overlay"
    v5.OverlayContainer = createElement_3(
        View_2,
        v6,
        {
            SquadVoiceChangers = React.createElement(
                SquadVoiceChangers,
                {
                    closeSquadVoiceChangers = v3,
                    fillListWithExtraVoicePacks = v1.fillListWithExtraVoicePacks,
                    enableTestingTheme = v1.enableTestingTheme,
                }
            ),
        }
    )

    return createElement(Fragment, nil, v5)
end

return SquadVoiceChangerOverlay