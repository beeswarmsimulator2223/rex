-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.NavigationBar
-- Decompile time: 4.63 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local ChevronLargeUp = BuilderIcons.Icon.ChevronLargeUp
local ChevronLargeDown = BuilderIcons.Icon.ChevronLargeDown
local IconButton = Foundation.IconButton
local View = Foundation.View
local useDeviceInsets = MomentsCommon.Hooks.useDeviceInsets
local useFormFactor = MomentsCommon.Hooks.useFormFactor
local usePreferredInput = require(Moments.Hooks.usePreferredInput)
local useTokens = Foundation.Hooks.useTokens
local FFlagLuaSupportMicroGamepadPreferredInput = require(Parent.SharedFlags).FFlagLuaSupportMicroGamepadPreferredInput
local FFlagLuaAppAddTestIdsForArrow = (require(Parent.SharedFlags)).FFlagLuaAppAddTestIdsForArrow
local FormFactor = MomentsCommon.Enums.FormFactor

return function(a1)
    -- Line: 42
    -- upvalues: useDeviceInsets (val), useFormFactor (val), usePreferredInput (val), useTokens (val), Moments (val)
    -- upvalues: Parent (val), FormFactor (val), FFlagLuaSupportMicroGamepadPreferredInput (val), React (val)
    -- upvalues: View (val), IconButton (val), ChevronLargeUp (val), Foundation (val)
    -- upvalues: FFlagLuaAppAddTestIdsForArrow (val), ChevronLargeDown (val)
    -- types: a1: table
    local v1 = useDeviceInsets()
    local v2 = useFormFactor()
    local v3 = usePreferredInput()
    local v4 = useTokens()
    local FFlagMomentsAlignFeedNavArrowsWithHeader = require(Moments.Flags.FFlagMomentsAlignFeedNavArrowsWithHeader)
    local v5 = nil

    if FFlagMomentsAlignFeedNavArrowsWithHeader then
        v5 = require(Parent.AppComposition).useCompositionLayout()
    end

    if v2 == FormFactor.MobileLandscape then
        return nil
    end

    local v6 = true

    if v3 ~= Enum.PreferredInput.Gamepad then
        v6 = FFlagLuaSupportMicroGamepadPreferredInput and v3 == Enum.PreferredInput.MicroGamepad
    end

    if v3 ~= Enum.PreferredInput.KeyboardAndMouse and not v6 then
        return nil
    end

    if not a1.active then
        return nil
    end

    local v7 = math.max(v1.right, v4.Padding.XLarge)

    if FFlagMomentsAlignFeedNavArrowsWithHeader then
        v7 = require(script.Parent.resolveFeedRightChromeInset)(v1, if v5 == nil then nil else v5.margin, v4.Padding.XLarge)
    end

    return React.createElement(
        View,
        {tag = "size-full", padding = {right = UDim.new(0, v7)}, ZIndex = a1.zIndex},
        {
            NavControls = React.createElement(
                View,
                {
                    tag = "col align-x-center align-y-center position-center-right anchor-center-right auto-xy radius-circle clip bg-over-media-0",
                },
                {
                    PreviousButton = React.createElement(
                        IconButton,
                        {
                            isCircular = true,
                            LayoutOrder = 1,
                            icon = ChevronLargeUp,
                            isDisabled = a1.currentIndex == 1,
                            onActivated = a1.onScrollToPrevious,
                            size = Foundation.Enums.IconSize.Medium,
                            testId = if not FFlagLuaAppAddTestIdsForArrow then nil else "--moments-feed-nav-previous",
                        }
                    ),
                    NextButton = React.createElement(
                        IconButton,
                        {
                            isCircular = true,
                            LayoutOrder = 2,
                            icon = ChevronLargeDown,
                            isDisabled = a1.currentIndex == a1.numItems,
                            onActivated = a1.onScrollToNext,
                            size = Foundation.Enums.IconSize.Medium,
                            testId = if not FFlagLuaAppAddTestIdsForArrow then nil else "--moments-feed-nav-next",
                        }
                    ),
                }
            ),
        }
    )
end