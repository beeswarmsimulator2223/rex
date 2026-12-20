-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.ViewMore.ViewMore
-- Decompile time: 4.84 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Constants = require(ProfilePlatform.Common.Constants)
local EventNames = require(ProfilePlatform.Analytics.EventNames)
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local useDynamicSizeMargin = require(ProfilePlatform.Hooks.useDynamicSizeMargin)
local useProfileAnalyticsContext = require(ProfilePlatform.Contexts.useProfileAnalyticsContext)
local Button = Foundation.Button
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 23
    -- upvalues: useProfileAnalyticsContext (val), useDynamicSizeMargin (val), useTokens (val), React (val)
    -- upvalues: useLocalization (val), TextKeys (val), EventNames (val), View (val), Button (val), Constants (val)
    -- types: a1: table
    local u2 = useProfileAnalyticsContext()
    local v1, v2 = useDynamicSizeMargin()
    local v3 = useTokens()
    local v4, u12 = React.useState(false)
    local v5, u17 = React.useState(false)

    return React.createElement(
        View,
        {tag = "size-full-0 auto-y col", LayoutOrder = a1.layoutOrder},
        {
            ViewMoreFrame = if not v5 then
                React.createElement(
                    View,
                    {
                        tag = "size-full-0 auto-y",
                        LayoutOrder = 1,
                        padding = {
                            top = UDim.new(0, v3.Padding.Medium),
                            left = UDim.new(0, v1),
                            right = UDim.new(0, v1),
                        },
                        onAbsoluteSizeChanged = v2,
                    },
                    {
                        ViewMore = React.createElement(
                            Button,
                            {
                                text = (useLocalization({viewMoreLabel = TextKeys.ViewMore})).viewMoreLabel,
                                onActivated = React.useCallback(
                                    function() -- Line: 33; upvalues: u2 (val), EventNames (upval), u12 (val)
                                        u2.fireAnalyticsEvent(EventNames.ViewMoreButton)
                                        u12(true)
                                    end,
                                    {u2}
                                ),
                                isDisabled = v4,
                                width = UDim.new(1, 0),
                            }
                        ),
                    }
                )
            else
                nil,
            Sections = if not v4 then
                nil
            else
                React.createElement(
                    View,
                    {
                        tag = "size-full-0 auto-y",
                        LayoutOrder = 2,
                        layout = {
                            FillDirection = Enum.FillDirection.Vertical,
                            Padding = UDim.new(0, Constants.PAGE_PADDING),
                            SortOrder = Enum.SortOrder.LayoutOrder,
                        },
                        Visible = v5,
                        onAbsoluteSizeChanged = React.useCallback(
                            function(a1) -- Line: 39; upvalues: u17 (val); types: a1: userdata
                                if 0 < a1.AbsoluteSize.Y then
                                    u17(true)
                                end
                            end,
                            {}
                        ),
                    },
                    a1.children
                ),
        }
    )
end