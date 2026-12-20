-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleReactView.PeopleReactView.Components.List.LazyPersonRow
-- Decompile time: 2.73 ms

local PeopleReactView = script:FindFirstAncestor("PeopleReactView")
local Parent = PeopleReactView.Parent
local React = require(Parent.React)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local useDeviceOrientation = (require(Parent.RobloxAppHooks)).useDeviceOrientation
local View = (require(Parent.Foundation)).View
local FFlagPeopleListButtonOverflow = require(PeopleReactView.Flags.FFlagPeopleListButtonOverflow)

require(PeopleReactView.Stores.GetScrollingFrameStore)

local PersonRow = require(PeopleReactView.Components.List.PersonRow)
local PeoplePageLayoutContext = require(PeopleReactView.PeoplePageLayoutContext)
local LazyScrollingComponent = require(PeopleReactView.Components.Common.LazyScrollingComponent)
local getPersonRowPlaceholderTag = require(PeopleReactView.Utils.getPersonRowPlaceholderTag)
local FFlagDeferPeoplePageContentsBesideSideSheet = (require(Parent.SharedFlags)).FFlagDeferPeoplePageContentsBesideSideSheet
local u51 = React.memo(function(a1)
    -- Line: 31
    -- upvalues: React (val), View (val), FFlagDeferPeoplePageContentsBesideSideSheet (val)
    -- upvalues: getPersonRowPlaceholderTag (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            tag = if not FFlagDeferPeoplePageContentsBesideSideSheet then
                {
                    ["bg-surface-200 radius-medium"] = true,
                    ["size-full-2600"] = a1.isPortrait,
                    ["size-full-1500"] = not a1.isPortrait,
                }
            else
                getPersonRowPlaceholderTag(a1.isPortrait),
        }
    )
end)

return React.memo(function(a1)
    -- Line: 51
    -- upvalues: useDeviceOrientation (val), RobloxAppEnums (val), React (val), PeoplePageLayoutContext (val)
    -- upvalues: FFlagPeopleListButtonOverflow (val), PersonRow (val), u51 (val), LazyScrollingComponent (val)
    -- types: a1: table
    local v1 = useDeviceOrientation() == RobloxAppEnums.DeviceOrientationMode.Portrait
    local v2 = React.useContext(PeoplePageLayoutContext)
    local isCompact = v1 or FFlagPeopleListButtonOverflow and v2.isCompact
    local v3 = React.createElement(
        PersonRow,
        {person = a1.person, layoutOrder = a1.layoutOrder}
    )
    local v4 = React.createElement(
        u51,
        {isPortrait = isCompact}
    )

    if a1.scrollingFrameStore then
        return React.createElement(
            LazyScrollingComponent,
            {
                scrollingFrameAbsolutePositionY = a1.scrollingFrameStore.getAbsolutePositionY,
                scrollingFrameAbsoluteSizeY = a1.scrollingFrameStore.getAbsoluteSizeY,
                scrollingFrameCanvasPositionY = a1.scrollingFrameStore.getCanvasPositionY,
                placeholder = v4,
                placeholderLayoutOrder = a1.layoutOrder,
            },
            {PersonRow = v3}
        )
    end

    return v3
end)