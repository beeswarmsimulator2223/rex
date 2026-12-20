-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Navigation.NavigatorViews.WorkshopNavigatorView
-- Decompile time: 12.40 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local Foundation = require(Parent.Foundation)
local RoactNavigation = require(Parent.RoactNavigation)
local React = require(Parent.React)

require(AvatarWorkshop.Navigation.NavigationTypes)

local WorkshopWindowContext = require(AvatarWorkshop.Contexts.WorkshopWindowContext)
local HorizontalLayout = require(AvatarWorkshop.Components.HorizontalLayout)
local VerticalLayout = require(AvatarWorkshop.Components.VerticalLayout)
local TopBar = require(AvatarWorkshop.Components.TopBar)
local CurrentAvatarPreview = require(AvatarWorkshop.Components.AvatarPreview.CurrentAvatarPreview)
local SaveAvatarFlow = require(AvatarWorkshop.Components.SaveAvatarFlow.SaveAvatarFlow)
local WorkshopToastHost = require(AvatarWorkshop.Components.WorkshopToastHost.WorkshopToastHost)
local ScreenTitles = require(AvatarWorkshop.Constants.ScreenTitles)
local AvatarCompatibilityState = require(AvatarWorkshop.Enums.AvatarCompatibilityState)
local useAvatarCompatibility = require(AvatarWorkshop.Hooks.useAvatarCompatibility)
local FFlagAvatarWorkshopCompatibilityWarnings = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopCompatibilityWarnings)
local getActiveLeafRoute = require(AvatarWorkshop.Navigation.getActiveLeafRoute)
local getActiveRoute = require(AvatarWorkshop.Navigation.getActiveRoute)
local FFlagAvatarWorkshopPreviewCategoryFocus = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopPreviewCategoryFocus)
local useWorkshopSessionCounters = require(AvatarWorkshop.Telemetry.useWorkshopSessionCounters)
local FFlagAvatarWorkshopTelemetry = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopTelemetry)
local FFlagAlignSideSheetWindowCloseRight = (require(Parent.SharedFlags)).FFlagAlignSideSheetWindowCloseRight
local FFlagAvatarWorkshopAlignCloseRight_2 = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopAlignCloseRight)
local u94 = FFlagAlignSideSheetWindowCloseRight or FFlagAvatarWorkshopAlignCloseRight_2

local function WorkshopLayout(a1)
    -- Line: 41
    -- upvalues: React (val), WorkshopWindowContext (val), FFlagAvatarWorkshopCompatibilityWarnings (val)
    -- upvalues: useAvatarCompatibility (val), getActiveRoute (val), FFlagAvatarWorkshopPreviewCategoryFocus (val)
    -- upvalues: getActiveLeafRoute (val), u94 (val), TopBar (val), ScreenTitles (val), RoactNavigation (val)
    -- upvalues: AvatarCompatibilityState (val), VerticalLayout (val), CurrentAvatarPreview (val), Foundation (val)
    -- upvalues: HorizontalLayout (val)
    local v1 = React.useContext(WorkshopWindowContext)
    local v2 = if not FFlagAvatarWorkshopCompatibilityWarnings then nil else useAvatarCompatibility()
    local navigation = a1.navigation
    local v3 = getActiveRoute(navigation)
    local routeName_2 = v3.routeName
    local routeName = navigation.state.routes[1].routeName
    local v4 = nil

    if FFlagAvatarWorkshopPreviewCategoryFocus then
        local params = getActiveLeafRoute(navigation.state).params
        v4 = {pageData = if not params then nil else params.pageData}
    end

    local v5 = u94 and not v1.verticalLayout and routeName_2 == routeName
    local v6 = React.createElement(
        TopBar,
        {
            titleKey = ScreenTitles[routeName_2],
            onClose = v1.onClose,
            onBack = if routeName_2 ~= routeName then
                function() -- Line: 66; upvalues: navigation (val), routeName (val)
                    navigation.navigate(routeName)
                end
            else
                nil,
            hideClose = if not u94 then nil else v5,
        }
    )
    local v7 = React.createElement(RoactNavigation.RobloxSwitchView, a1)
    local v8 = a1.descriptors[v3.key]
    local options = if not v8 then nil else v8.options
    local actionBar = if not options then nil else options.actionBar
    local v9 = FFlagAvatarWorkshopCompatibilityWarnings

    if v9 then
        v9 = false

        if v2 ~= nil then
            v9 = v2.state == AvatarCompatibilityState.PresetAvatars
        end
    end

    local v10 = if not actionBar then nil else if v9 then nil else React.createElement(actionBar)

    if v1.verticalLayout then
        return React.createElement(
            VerticalLayout,
            {
                headerSlot = v6,
                topItemSlot = React.createElement(CurrentAvatarPreview, v4),
                bottomItemSlot = React.createElement(
                    Foundation.View,
                    {tag = "size-full-full padding-top-xlarge"},
                    {Content = v7}
                ),
                footerSlot = if not v10 then
                    nil
                else
                    React.createElement(
                        Foundation.View,
                        {
                            tag = "size-full-0 auto-y padding-top-medium padding-x-xlarge padding-bottom-large",
                        },
                        {ActionBar = v10}
                    ),
            }
        )
    end

    return React.createElement(
        HorizontalLayout,
        {
            headerSlot = v6,
            onClose = if not v5 then nil else v1.onClose,
            leftItemSlot = React.createElement(
                Foundation.View,
                {tag = "size-full-full"},
                {Content = v7}
            ),
            rightItemSlot = React.createElement(
                Foundation.View,
                {tag = "col size-full-full"},
                {
                    Preview = React.createElement(
                        Foundation.View,
                        {tag = "fill size-full-0", LayoutOrder = 1},
                        {AvatarPreview = React.createElement(CurrentAvatarPreview, v4)}
                    ),
                    ActionBar = if not v10 then
                        nil
                    else
                        React.createElement(
                            Foundation.View,
                            {tag = "size-full-0 auto-y padding-medium", LayoutOrder = 2},
                            {ActionBar = v10}
                        ),
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 130
    -- upvalues: FFlagAvatarWorkshopTelemetry (val), useWorkshopSessionCounters (val), getActiveRoute (val), React (val)
    -- upvalues: Foundation (val), WorkshopLayout (val), SaveAvatarFlow (val), WorkshopToastHost (val)
    if FFlagAvatarWorkshopTelemetry then
        useWorkshopSessionCounters(getActiveRoute(a1.navigation).routeName)
    end

    return React.createElement(
        Foundation.View,
        {tag = "size-full-full"},
        {
            Layout = React.createElement(WorkshopLayout, a1),
            SaveAvatarFlow = React.createElement(SaveAvatarFlow),
            Toast = React.createElement(WorkshopToastHost),
        }
    )
end