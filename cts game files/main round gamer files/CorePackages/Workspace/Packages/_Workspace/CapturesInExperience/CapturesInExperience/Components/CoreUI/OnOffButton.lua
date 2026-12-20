-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Components.CoreUI.OnOffButton
-- Decompile time: 3.48 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local SegmentedControl = require(Parent.UIBlox).App.Control.SegmentedControl
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useLocalization = Localization.Hooks.useLocalization
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local Constants = require(Parent_2.Constants)
local EventNames = require(Parent_2.Analytics.EventNames)
local onToggleActivation = require(Parent_2.Utils.onToggleActivation)
local useAnalytics = require(Parent_2.Analytics.useAnalytics)

return function(a1)
    -- Line: 25
    -- upvalues: useAnalytics (val), useDispatch (val), useSelector (val), Constants (val), useLocalization (val)
    -- upvalues: React (val), onToggleActivation (val), EventNames (val), SegmentedControl (val)
    -- types: a1: table
    local u2 = useAnalytics()
    local u4 = useDispatch()
    local v1 = useSelector(function(a1) -- Line: 29; upvalues: Constants (upval)
        return a1[Constants.RoduxKey].IsCapturesCoreGuiEnabled
    end)
    local u10 = useSelector(function(a1) -- Line: 33; upvalues: Constants (upval)
        return a1[Constants.RoduxKey].IsActive
    end)
    local v2 = useLocalization({offText = "Feature.Captures.Control.Off", onText = "Feature.Captures.Control.On"})

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(a1.width, a1.height),
        },
        {
            Control = React.createElement(
                SegmentedControl,
                {
                    height = a1.height,
                    onTabActivated = React.useCallback(
                        function(a1)
                            -- Line: 42
                            -- upvalues: onToggleActivation (upval), u10 (val), u2 (val), u4 (val), EventNames (upval)
                            onToggleActivation(u10, a1, u2.fireEvent, u4, EventNames.CapturesActivatedInGameMenu, EventNames.CapturesDeactivatedInGameMenu)
                        end,
                        {u10}
                    ),
                    selectedTabIndex = if not u10 then 2 else 1,
                    tabs = {
                        {tabName = v2.onText, isDisabled = not v1},
                        {tabName = v2.offText, isDisabled = not v1},
                    },
                    width = UDim.new(0, a1.width),
                }
            ),
        }
    )
end