-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Components.ChipFilterGroup.ChipFilterGroup
-- Decompile time: 5.31 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local Parent = FriendsLanding.Parent
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local dependencyArray = require(Parent.RoactUtils).Hooks.dependencyArray
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Chip = Foundation.Chip
local filterStates = require(FriendsLanding.Friends.filterStates)
local FriendsLandingContext = require(FriendsLanding.FriendsLandingContext)
local FFlagDisableFriendsLandingFilterChipsWithNoFriends = require(FriendsLanding.Flags.FFlagDisableFriendsLandingFilterChipsWithNoFriends)
local FFlagTrustedFriendStarEnabled = (require(Parent.SharedFlags)).FFlagTrustedFriendStarEnabled
local u38 = {filterStates.All, filterStates.Online, filterStates.Trusted}
local u42 = {
    [filterStates.All] = "all",
    [filterStates.Online] = "online",
    [filterStates.Trusted] = "trusted",
}
local u49 = {"allFriendsChip", "onlineFriendsChip", "trustedFriendsChip"}

function ChipFilterGroup(a1)
    -- Line: 37
    -- upvalues: React (val), FriendsLandingContext (val), useLocalization (val), u38 (val), u49 (val), Chip (val)
    -- upvalues: FFlagTrustedFriendStarEnabled (val), u42 (val), filterStates (val), Foundation (val)
    -- upvalues: FFlagDisableFriendsLandingFilterChipsWithNoFriends (val), dependencyArray (val)
    -- types: a1: table
    local filter = React.useContext(FriendsLandingContext.Context).filter
    local u9 = useLocalization({
        all = "Feature.Friends.Label.All",
        online = "Common.Presence.Label.Online",
        trusted = "Feature.Friends.TrustedConnection.Label.Trusted",
    })
    local useMemo = React.useMemo
    local onActivated = a1.onActivated
    local isDisabled = if not FFlagDisableFriendsLandingFilterChipsWithNoFriends then nil else a1.isDisabled
    local v1 = useMemo(
        function()
            -- Line: 46
            -- upvalues: u38 (upval), u49 (upval), React (upval), Chip (upval), FFlagTrustedFriendStarEnabled (upval)
            -- upvalues: u42 (upval), u9 (val), filterStates (upval), Foundation (upval), a1 (val), filter (val)
            -- upvalues: FFlagDisableFriendsLandingFilterChipsWithNoFriends (upval)
            local createElement, v1, v2
            local v3 = {}

            for i, v in ipairs(u38) do
                v1 = u49[i]
                createElement = React.createElement
                v2 = {id = v}
                v2.testId = if not FFlagTrustedFriendStarEnabled then
                    nil
                else
                    ("--social-friends-landing-chip-filter-%*"):format(u42[v])
                v2.text = u9[u42[v]]
                v2.leading = if not FFlagTrustedFriendStarEnabled then
                    nil
                else
                    if v ~= filterStates.Trusted then
                        nil
                    else
                        Foundation.Enums.IconName.CircleStar
                v2.LayoutOrder = i

                function v2.onActivated() -- Line: 60; upvalues: a1 (upval), v (val)
                    a1.onActivated(v)
                end

                v2.isChecked = filter == v
                v2.isDisabled = if not FFlagDisableFriendsLandingFilterChipsWithNoFriends then
                    nil
                else
                    a1.isDisabled
                v3[v1] = (createElement(Chip, v2))
            end

            return v3
        end,
        dependencyArray(u9, filter, onActivated, isDisabled)
    )

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, 32),
            LayoutOrder = a1.layoutOrder,
        },
        {
            Layout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 8),
                }
            ),
            allFriendsChip = v1.allFriendsChip,
            onlineFriendsChip = v1.onlineFriendsChip,
            trustedFriendsChip = v1.trustedFriendsChip,
        }
    )
end

return ChipFilterGroup