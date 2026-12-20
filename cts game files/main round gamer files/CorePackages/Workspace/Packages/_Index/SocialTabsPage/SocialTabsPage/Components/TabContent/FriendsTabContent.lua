-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialTabsPage.SocialTabsPage.Components.TabContent.FriendsTabContent
-- Decompile time: 6.41 ms

local SocialTabsPage = script:FindFirstAncestor("SocialTabsPage")
local Parent = SocialTabsPage.Parent
local React = require(Parent.React)
local Dash = require(Parent.Dash)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Loading = Foundation.Loading
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local UserList = require(Parent.UserList)
local UserListLayoutAdaptor = UserList.UserListLayoutAdaptor
local LayoutMode = UserList.Enums.LayoutMode
local EntityType = UserList.Enums.EntityType
local SocialTabsEmptyState = require(SocialTabsPage.Components.SocialTabsEmptyState)
local RowDataProvider = require(SocialTabsPage.Components.RowDataProvider)
local useSocialTabsContext = require(SocialTabsPage.Contexts.useSocialTabsContext)
local useFriendsList = require(SocialTabsPage.Hooks.useFriendsList)
local useUserListCTAs = require(SocialTabsPage.Hooks.useUserListCTAs)
local useCTAActionHandlers = require(SocialTabsPage.Hooks.useCTAActionHandlers)
local SocialTabsCtaConfig = require(SocialTabsPage.Common.SocialTabsCtaConfig)
local TextKeys = require(SocialTabsPage.Common.TextKeys)
local FFlagUserListCtaIntegrationEnabled = (require(Parent.SharedFlags)).FFlagUserListCtaIntegrationEnabled

return function()
    -- Line: 26
    -- upvalues: useSocialTabsContext (val), useFriendsList (val), useLocalization (val), TextKeys (val), React (val)
    -- upvalues: Dash (val), EntityType (val), FFlagUserListCtaIntegrationEnabled (val), useUserListCTAs (val)
    -- upvalues: useCTAActionHandlers (val), RowDataProvider (val), View (val), Loading (val)
    -- upvalues: SocialTabsEmptyState (val), UserListLayoutAdaptor (val), LayoutMode (val), SocialTabsCtaConfig (val)
    local v1 = useSocialTabsContext()
    local profileId = v1.profileId
    local title = v1.title
    local v2 = useFriendsList({targetUserId = profileId})
    local friends = v2.friends
    local loading = v2.loading
    local hasMore = v2.hasMore
    local fetchMore = v2.fetchMore
    local v3 = useLocalization({emptyText = {TextKeys.NoFriendsYet, name = title or ""}})
    local v4 = {friends}
    local u23 = React.useMemo(
        function() -- Line: 46; upvalues: Dash (upval), friends (val), EntityType (upval)
            return Dash.map(
                friends,
                function(a1) -- Line: 47; upvalues: EntityType (upval)
                    return {id = tostring(a1.id), type = EntityType.User}
                end
            )
        end,
        v4
    )
    local v5 = {u23}
    local v6 = React.useMemo(
        function() -- Line: 52; upvalues: Dash (upval), u23 (val)
            return Dash.map(
                u23,
                function(a1) -- Line: 53
                    return a1.id
                end
            )
        end,
        v5
    )
    v4 = nil

    if not FFlagUserListCtaIntegrationEnabled then
        local u34 = useUserListCTAs(v6)
        local u36 = useCTAActionHandlers()
        local v7 = {u34, u36}
        v4 = React.useCallback(
            function(a1, a2, a3)
                -- Line: 63
                -- upvalues: React (upval), RowDataProvider (upval), u34 (val), u36 (val)
                -- types: a3: number
                return React.createElement(
                    RowDataProvider,
                    {
                        createRow = a1,
                        entity = a2,
                        ctaResult = u34[a2.id],
                        actionHandlers = u36,
                    }
                )
            end,
            v7
        )
    end

    if loading and #u23 == 0 then
        return React.createElement(
            View,
            {tag = "col align-x-center align-y-center size-full"},
            {LoadingIndicator = React.createElement(Loading)}
        )
    end

    if not loading and #u23 == 0 then
        return (React.createElement(
            SocialTabsEmptyState,
            {text = v3.emptyText}
        ))
    end

    return React.createElement(
        View,
        {tag = "col size-full padding-x-xlarge"},
        {
            FriendsList = React.createElement(
                UserListLayoutAdaptor,
                {
                    isScrollEnabled = true,
                    entities = u23,
                    layoutMode = LayoutMode.Vertical,
                    hasMore = hasMore,
                    onLoadMore = if not hasMore then nil else fetchMore,
                    renderRow = v4,
                    ctaConfig = if not FFlagUserListCtaIntegrationEnabled then nil else SocialTabsCtaConfig.Friends,
                    rowSelectionConfig = SocialTabsCtaConfig.RowSelection,
                }
            ),
        }
    )
end