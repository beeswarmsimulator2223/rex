-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Components.CoreUI.CapturesPage
-- Decompile time: 3.28 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local useEffectOnce = RoactUtils.Hooks.useEffectOnce
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local CaptureConfigCTAs = require(Parent_2.Components.CoreUI.CaptureConfigCTAs)
local CapturesGallery = require(Parent_2.Components.CapturesGallery.CapturesGallery)
local Constants = require(Parent_2.Constants)
local EventNames = require(Parent_2.Analytics.EventNames)
local useAnalytics = require(Parent_2.Analytics.useAnalytics)

return function(a1)
    -- Line: 22
    -- upvalues: React (val), useAnalytics (val), useSelector (val), Constants (val), useEffectOnce (val)
    -- upvalues: EventNames (val), CaptureConfigCTAs (val), CapturesGallery (val)
    -- types: a1: table
    local v1 = React.useCallback(
        function() -- Line: 23; upvalues: a1 (val)
            a1.closeSettingsMenu()
        end,
        {}
    )
    local u7 = useAnalytics()
    local v2, u12 = React.useState(0)
    local v3 = useSelector(function(a1) -- Line: 30; upvalues: Constants (upval)
        return a1[Constants.RoduxKey].IsMenuOpen
    end)

    useEffectOnce(
        function() -- Line: 34; upvalues: u7 (val), EventNames (upval)
            u7.fireEvent(EventNames.CapturesPageOpenedInGameMenu)
        end,
        v3
    )

    return React.createElement(
        "Frame",
        {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Visible = v3},
        {
            Layout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Top,
                    Padding = UDim.new(0, 12),
                }
            ),
            CaptureConfigCTAs = React.createElement(
                CaptureConfigCTAs,
                {
                    LayoutOrder = 1,
                    closeSettingsMenu = v1,
                    onAbsoluteSizeChanged = React.useCallback(
                        function(a1) -- Line: 38; upvalues: u12 (val); types: a1: userdata
                            u12(a1.Y)
                        end,
                        {}
                    ),
                }
            ),
            CapturesGallery = React.createElement(
                CapturesGallery,
                {LayoutOrder = 2, Size = UDim2.new(1, 0, 1, -v2 - 12)}
            ),
        }
    )
end