-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialProof.SocialProof.Containers.UserLists.FriendsOwnedUserList
-- Decompile time: 6.13 ms

local SocialProof = script:FindFirstAncestor("SocialProof")
local Parent = SocialProof.Parent
local React = require(Parent.React)
local useEntityConnectionsPagination = require(SocialProof.Hooks.useEntityConnectionsPagination)
local UserListViewAdaptor = require(Parent.UserList).Components.UserListViewAdaptor
local FFlagUserListUseSheet = require(Parent.SharedFlags).FFlagUserListUseSheet
local UserListSheet = require(script.Parent.UserListSheet)
local Enums = require(SocialProof.Common.Enums)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useNavigationProps = require(Parent.RobloxAppNavigation).useNavigationProps
local AppPage = require(Parent.RobloxAppEnums).AppPage
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local NavigateBack = require(Parent.NavigationRodux).Thunks.NavigateBack
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local Constants = require(SocialProof.Common.Constants)
local u75 = {}
u75.position = UDim2.fromScale(0.6, 0)
u75.size = UDim2.fromScale(0.4, 1)
u75.anchorPoint = Vector2.new(0, 0)
local u88 = {}
u88.position = UDim2.fromScale(0.5, 0)
u88.size = UDim2.new(0, 640, 1, 0)
u88.anchorPoint = Vector2.new(0.5, 0)

return function(a1)
    -- Line: 38
    -- upvalues: useDispatch (val), useNavigationProps (val), useEntityConnectionsPagination (val), Enums (val)
    -- upvalues: React (val), u88 (val), u75 (val), AppPage (val), Constants (val), FFlagUserListUseSheet (val)
    -- upvalues: FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateBack (val), NavigateDown (val)
    -- upvalues: useLocalization (val), UserListSheet (val), UserListViewAdaptor (val)
    local u2 = useDispatch()
    local u5 = useNavigationProps(function(a1, a2) -- Line: 40
        return {entityId = a2.entityId, entityType = a2.entityType, source = a2.source}
    end)
    local u13 = useEntityConnectionsPagination({
        entityId = u5.entityId,
        entityType = u5.entityType,
        connectionType = Enums.ConnectionType.Friend,
    })
    local useMemo = React.useMemo
    local v1 = {u5.source}
    local v2 = useMemo(
        function() -- Line: 56; upvalues: u5 (val), u88 (upval), u75 (upval)
            if u5.source == "profile" then
                return u88
            end

            return u75
        end,
        v1
    )
    local useCallback = React.useCallback
    local v3 = {u13.hasMore, u13.isLoading, u13.fetchPage}
    local v4 = useCallback(
        function() -- Line: 65; upvalues: u13 (val)
            if u13.hasMore and not u13.isLoading then
                u13.fetchPage()
            end
        end,
        v3
    )
    local v5 = {u2}
    v1 = React.useCallback(
        function(a1)
            -- Line: 72
            -- upvalues: AppPage (upval), Constants (upval), FFlagUserListUseSheet (upval)
            -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), u2 (val), NavigateBack (upval)
            -- upvalues: NavigateDown (upval)
            -- types: a1: string
            local v1 = {
                name = AppPage.ProfilePlatform,
                detail = a1,
                extraProps = {
                    profileType = Constants.PROFILE_TYPE,
                    source = Constants.ITEM_DETAILS_PAGE_SOURCE,
                },
            }

            if not FFlagUserListUseSheet then
                if FFlagSignalsNavP3Dispatch then
                    NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                    return
                end

                u2(NavigateDown(v1))

                return
            end

            if FFlagSignalsNavP3Dispatch then
                NavigationCommands.back(true)
                NavigationCommands.down(NavigationCommands.fromLegacyPage(v1), true)

                return
            end

            u2(NavigateBack(true))
            u2(NavigateDown(v1, true))
        end,
        v5
    )
    v3 = useLocalization({
        singleConnectionOwns = "Feature.Friends.Label.FriendOwns",
        connectionsOwn = {"Feature.Friends.Label.FriendsOwn", numberOfConnections = u13.totalConnections},
    })
    local singleConnectionOwns = if u13.totalConnections ~= 1 then
        v3.connectionsOwn
    else
        v3.singleConnectionOwns

    if u13.totalConnections == 0 then
        return nil
    end

    if FFlagUserListUseSheet then
        return React.createElement(
            UserListSheet,
            {
                users = u13.userIds,
                title = singleConnectionOwns,
                onLoadMore = v4,
                onUserSelected = v1,
                hasMore = u13.hasMore,
            }
        )
    end

    return React.createElement(
        UserListViewAdaptor,
        {
            users = u13.userIds,
            title = singleConnectionOwns,
            totalCount = u13.totalConnections,
            onLoadMore = v4,
            onUserSelected = v1,
            hasMore = u13.hasMore,
            wideModePeekViewLayout = v2,
        }
    )
end