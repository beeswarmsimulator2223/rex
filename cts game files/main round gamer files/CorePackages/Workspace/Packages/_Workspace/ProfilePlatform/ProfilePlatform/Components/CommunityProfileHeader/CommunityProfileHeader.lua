-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.CommunityProfileHeader.CommunityProfileHeader
-- Decompile time: 10.74 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local HorizontalPageMargin = require(Parent.UIBlox).App.Container.HorizontalPageMargin
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local abbreviateCount = require(Parent.Localization).abbreviateCount
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local AppPage = require(Parent.RobloxAppEnums).AppPage
local Enums = require(ProfilePlatform.Common.Enums)
local Image = Foundation.Image
local Text = Foundation.Text
local View = Foundation.View
local SocialCountsItem = require(ProfilePlatform.Components.UserProfileHeader.SocialCountsItem)
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local FFlagEnablePressingCommunityOwnerInPeekView = require(ProfilePlatform.Flags.FFlagEnablePressingCommunityOwnerInPeekView)
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands

return function(a1)
    -- Line: 40
    -- upvalues: useDispatch (val), useLocalization (val), TextKeys (val), React (val)
    -- upvalues: FFlagEnablePressingCommunityOwnerInPeekView (val), AppPage (val), Enums (val)
    -- upvalues: FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateDown (val)
    -- upvalues: HorizontalPageMargin (val), View (val), Image (val), Text (val), SocialCountsItem (val)
    -- upvalues: abbreviateCount (val)
    -- types: a1: table
    local u2 = useDispatch()
    local u15 = useLocalization({
        byOwner = {TextKeys.ByOwner, ownerName = a1.ownerName},
        members = TextKeys.Members,
        followers = TextKeys.Followers,
        follower = TextKeys.Follower,
    })
    local useMemo = React.useMemo
    local v1 = {u15, a1.membersCount, a1.hasSocialModules}
    local v2 = useMemo(
        function() -- Line: 50; upvalues: a1 (val), u15 (val)
            if a1.hasSocialModules then
                return u15.members
            end

            if a1.membersCount == 1 then
                return u15.follower
            end

            return u15.followers
        end,
        v1
    )
    local v3 = if not FFlagEnablePressingCommunityOwnerInPeekView then
        nil
    else
        function()
            -- Line: 62
            -- upvalues: a1 (val), AppPage (upval), Enums (upval), FFlagSignalsNavP3Dispatch (upval)
            -- upvalues: NavigationCommands (upval), u2 (val), NavigateDown (upval)
            if a1.ownerUserId then
                local v1 = {
                    name = AppPage.ProfilePlatform,
                    detail = a1.ownerUserId,
                    extraProps = {profileType = Enums.ProfileTypes.User},
                }

                if FFlagSignalsNavP3Dispatch then
                    NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                    return
                end

                u2(NavigateDown(v1))
            end
        end
    local createElement = React.createElement
    local v4 = {
        backgroundTransparency = 1,
        useAutomaticSizing = true,
        layoutOrder = a1.layoutOrder,
        size = UDim2.new(1, 0, 0, 0),
    }
    local v5 = {}
    local createElement_2 = React.createElement
    local v6 = {}
    local createElement_3 = React.createElement
    local v7 = {
        CommunityThumbnail = React.createElement(
            Image,
            {
                LayoutOrder = 1,
                tag = "radius-medium self-center",
                Image = a1.thumbnail,
                Size = UDim2.new(0, 80, 0, 80),
            }
        ),
    }
    local createElement_5 = React.createElement
    local v8 = {
        LayoutOrder = 2,
        tag = "fill col size-full-0 auto-y align-y-center gap-small",
        Size = UDim2.new(1, 0, 0, 80),
    }
    local v9 = {
        CommunityName = if not a1.name then
            nil
        else
            React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = "content-emphasis auto-xy text-heading-small text-wrap text-align-x-left",
                    Text = a1.name,
                }
            ),
    }
    v9.OwnerName = if not a1.ownerName then
        nil
    else
        React.createElement(
            Text,
            {
                LayoutOrder = 2,
                tag = "content-default auto-xy text-body-medium text-wrap text-align-x-left",
                Text = u15.byOwner,
                onActivated = if not FFlagEnablePressingCommunityOwnerInPeekView then nil else v3,
            }
        )
    v7.Names = createElement_5(View, v8, v9)
    v6.HeaderInformation = createElement_3(
        View,
        {LayoutOrder = 1, tag = "row gap-medium size-full-0 auto-xy"},
        v7
    )
    v6.Counts = React.createElement(
        View,
        {LayoutOrder = 2, tag = "size-full-0 auto-xy"},
        {
            MembersCount = React.createElement(
                SocialCountsItem,
                {
                    layoutOrder = 1,
                    text = v2,
                    count = abbreviateCount(a1.membersCount),
                    onActivated = function() -- Line: 132
                    end,
                }
            ),
        }
    )
    v5.Container = createElement_2(
        View,
        {LayoutOrder = 1, tag = "col size-full-0 auto-xy gap-xsmall"},
        v6
    )

    return createElement(HorizontalPageMargin, v4, v5)
end