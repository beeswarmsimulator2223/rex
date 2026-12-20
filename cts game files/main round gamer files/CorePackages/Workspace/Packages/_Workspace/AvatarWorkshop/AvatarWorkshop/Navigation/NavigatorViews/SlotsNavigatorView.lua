-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Navigation.NavigatorViews.SlotsNavigatorView
-- Decompile time: 5.36 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local Localization = require(Parent.Localization)
local RoactNavigation = require(Parent.RoactNavigation)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)

require(AvatarWorkshop.Navigation.NavigationTypes)

local ItemSlotsLayout = require(AvatarWorkshop.Components.Layouts.ItemSlotsLayout)
local getActiveRoute = require(AvatarWorkshop.Navigation.getActiveRoute)
local getAvatarStateStore = require(AvatarWorkshop.Stores.Getters.getAvatarStateStore)
local getInventorySlots = require(AvatarWorkshop.Utils.getInventorySlots)
local ScreenTitles = require(AvatarWorkshop.Constants.ScreenTitles)
local useLocalization = Localization.Hooks.useLocalization
local useSignalState = SignalsReact.useSignalState

return function(a1)
    -- Line: 23
    -- upvalues: getActiveRoute (val), useSignalState (val), getAvatarStateStore (val), useLocalization (val)
    -- upvalues: ScreenTitles (val), getInventorySlots (val), React (val), ItemSlotsLayout (val), RoactNavigation (val)
    local key_2
    local v1 = getActiveRoute(a1.navigation)
    local v2 = useSignalState((useSignalState(getAvatarStateStore)).getAvatarState)
    local routes = a1.navigation.state.routes
    local v3 = useLocalization(ScreenTitles)
    local v4 = {}
    local u115 = {}
    local v5 = {}
    local v6 = nil
    local v7 = nil

    for i, j in routes, v6, v7 do
        for k, n in getInventorySlots(j.routeName, v2) do
            table.insert(
                v4,
                {
                    id = if k ~= 1 then ("%*_%*"):format(j.key, k) else j.key,
                    text = v3[j.routeName],
                    slotType = n.slotType,
                    content = n.content,
                }
            )

            u115[key_2] = j.routeName

            if j.key == v1.key then
                v5[key_2] = true
            end
        end
    end

    local useCallback = React.useCallback
    v7 = {a1.navigation, u115}
    local v8 = useCallback(
        function(a1_2) -- Line: 52; upvalues: u115 (val), a1 (val)
            if typeof(a1_2) ~= "string" then
                return
            end

            local v1 = u115[a1_2]

            if v1 then
                a1.navigation.navigate(v1)
            end
        end,
        v7
    )
    local key = a1.navigation.state.key

    return React.createElement(
        ItemSlotsLayout,
        {
            slots = v4,
            activeSlotIds = v5,
            onSlotActivated = v8,
            contentKey = v1.key,
            testId = if not key then "--avatar-workshop-slots" else ("--avatar-workshop-slots-%*"):format(key),
        },
        {Content = React.createElement(RoactNavigation.RobloxSwitchView, a1)}
    )
end