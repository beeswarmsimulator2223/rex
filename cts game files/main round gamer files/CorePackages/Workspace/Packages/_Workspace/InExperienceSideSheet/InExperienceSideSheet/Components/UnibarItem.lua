-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Components.UnibarItem
-- Decompile time: 4.20 ms

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local View = Foundation.View
local IconHost = require(script.Parent.IconHost)
local AnalyticsConstants = require(InExperienceSideSheet.Analytics.AnalyticsConstants)
local SidesheetAnalytics = require(InExperienceSideSheet.Analytics.SidesheetAnalytics)
local closePeoplePageOpenedWithSideSheet = require(InExperienceSideSheet.Utils.closePeoplePageOpenedWithSideSheet)
local toggleSideSheet = require(InExperienceSideSheet.Utils.toggleSideSheet)
local FFlagSideSheetOpenPeoplePage = (require(InExperienceSideSheet.Flags)).FFlagSideSheetOpenPeoplePage

return React.memo(function(a1)
    -- Line: 31
    -- upvalues: React (val), FFlagSideSheetOpenPeoplePage (val), closePeoplePageOpenedWithSideSheet (val)
    -- upvalues: toggleSideSheet (val), SidesheetAnalytics (val), AnalyticsConstants (val), View (val), IconHost (val)
    -- types: a1: table
    local useCallback = React.useCallback
    local v1 = {a1.onActivated}
    local v2 = useCallback(
        function()
            -- Line: 32
            -- upvalues: a1 (val), FFlagSideSheetOpenPeoplePage (upval), closePeoplePageOpenedWithSideSheet (upval)
            -- upvalues: toggleSideSheet (upval), SidesheetAnalytics (upval), AnalyticsConstants (upval)
            a1.onActivated()

            if FFlagSideSheetOpenPeoplePage then
                closePeoplePageOpenedWithSideSheet()
            end

            toggleSideSheet(false)
            SidesheetAnalytics.logSidesheetClosed(AnalyticsConstants.Source.ItemSelected)
        end,
        v1
    )
    local v3 = React.useRef(nil)
    local createElement = React.createElement
    local v4 = {tag = "auto-xy", LayoutOrder = a1.layoutOrder}
    local v5 = {
        IconHost = React.createElement(
            IconHost,
            {icon = a1.icon, notification = a1.notification}
        ),
    }
    local createElement_3 = React.createElement
    local v6 = {tag = "size-full radius-circle", ZIndex = 10, onActivated = v2}
    v6.selection = if not a1.disableGamepadDirections then
        nil
    else
        {NextSelectionLeft = if not a1.disableGamepadDirections.left then nil else v3}
    v6.ref = v3
    v5.ActivationOverlay = createElement_3(View, v6)

    return createElement(View, v4, v5)
end)