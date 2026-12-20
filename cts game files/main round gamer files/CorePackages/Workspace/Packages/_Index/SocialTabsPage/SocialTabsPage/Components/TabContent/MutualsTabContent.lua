-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialTabsPage.SocialTabsPage.Components.TabContent.MutualsTabContent
-- Decompile time: 4.44 ms

local SocialTabsPage = script:FindFirstAncestor("SocialTabsPage")
local Parent = SocialTabsPage.Parent
local React = require(Parent.React)
local Dash = require(Parent.Dash)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Loading = Foundation.Loading
local UserList = require(Parent.UserList)
local UserListLayoutAdaptor = UserList.UserListLayoutAdaptor
local LayoutMode = UserList.Enums.LayoutMode
local EntityType = UserList.Enums.EntityType
local RowDataProvider = require(SocialTabsPage.Components.RowDataProvider)
local useSocialTabsContext = require(SocialTabsPage.Contexts.useSocialTabsContext)
local useMutualsList = require(SocialTabsPage.Hooks.useMutualsList)
local useSortedEntitiesByPresence = require(SocialTabsPage.Hooks.useSortedEntitiesByPresence)
local useUserListCTAs = require(SocialTabsPage.Hooks.useUserListCTAs)
local useCTAActionHandlers = require(SocialTabsPage.Hooks.useCTAActionHandlers)
local SocialTabsCtaConfig = require(SocialTabsPage.Common.SocialTabsCtaConfig)
local FFlagUserListCtaIntegrationEnabled = (require(Parent.SharedFlags)).FFlagUserListCtaIntegrationEnabled

return function()
    -- Line: 24
    -- upvalues: useSocialTabsContext (val), useMutualsList (val), React (val), Dash (val), EntityType (val)
    -- upvalues: useSortedEntitiesByPresence (val), FFlagUserListCtaIntegrationEnabled (val), useUserListCTAs (val)
    -- upvalues: useCTAActionHandlers (val), RowDataProvider (val), View (val), Loading (val)
    -- upvalues: UserListLayoutAdaptor (val), LayoutMode (val), SocialTabsCtaConfig (val)
    local u5 = useMutualsList(useSocialTabsContext().profileId)
    local useMemo = React.useMemo
    local v1 = {u5.mutualFriends}
    local u11 = useMemo(
        function() -- Line: 30; upvalues: Dash (upval), u5 (val), EntityType (upval)
            return Dash.map(
                u5.mutualFriends,
                function(a1) -- Line: 31; upvalues: EntityType (upval)
                    return {id = a1.id, type = EntityType.User}
                end
            )
        end,
        v1
    )
    local v2 = {u11}
    local v3 = React.useMemo(
        function() -- Line: 36; upvalues: Dash (upval), u11 (val)
            return Dash.map(
                u11,
                function(a1) -- Line: 37
                    return a1.id
                end
            )
        end,
        v2
    )
    v1 = useSortedEntitiesByPresence(u11)
    v2 = nil

    if not FFlagUserListCtaIntegrationEnabled then
        local u25 = useUserListCTAs(v3)
        local u27 = useCTAActionHandlers()
        local v4 = {u25, u27}
        v2 = React.useCallback(
            function(a1, a2, a3)
                -- Line: 49
                -- upvalues: React (upval), RowDataProvider (upval), u25 (val), u27 (val)
                -- types: a3: number
                return React.createElement(
                    RowDataProvider,
                    {
                        createRow = a1,
                        entity = a2,
                        ctaResult = u25[a2.id],
                        actionHandlers = u27,
                    }
                )
            end,
            v4
        )
    end

    if u5.isLoading and #u11 == 0 then
        return React.createElement(
            View,
            {tag = "col align-x-center align-y-center size-full"},
            {LoadingIndicator = React.createElement(Loading)}
        )
    end

    return React.createElement(
        View,
        {tag = "col size-full padding-x-xlarge"},
        {
            MutualsList = React.createElement(
                UserListLayoutAdaptor,
                {
                    isScrollEnabled = true,
                    entities = v1,
                    layoutMode = LayoutMode.Vertical,
                    hasMore = u5.hasMore,
                    onLoadMore = if not u5.hasMore then nil else u5.loadMore,
                    renderRow = v2,
                    ctaConfig = if not FFlagUserListCtaIntegrationEnabled then nil else SocialTabsCtaConfig.Mutuals,
                    rowSelectionConfig = SocialTabsCtaConfig.RowSelection,
                }
            ),
        }
    )
end