-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.UserProfileHeader.SocialChipCountsRow.UserLists.MutualConnectionList
-- Decompile time: 13.20 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local Constants = require(ProfilePlatform.Common.Constants)
local React = require(Parent.React)
local UserList = require(Parent.UserList)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useNavigationProps = require(Parent.RobloxAppNavigation).useNavigationProps
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local RoactUtils = require(Parent.RoactUtils)
local InputUi = require(Parent.InputUi)
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local AppPage = require(Parent.RobloxAppEnums).AppPage
local Enums = require(ProfilePlatform.Common.Enums)
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local UserListViewAdaptor = UserList.Components.UserListViewAdaptor
local useScreenSize = RobloxAppHooks.useScreenSize
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local getSafeAreaSize = InputUi.getSafeAreaSize
local useProfileCardWidth = require(ProfilePlatform.Hooks.useProfileCardWidth)
local useProfileCardWidth_2 = require(Parent.ProfilePlatformCommon).Hooks.useProfileCardWidth
local useProfileFormFactor = require(ProfilePlatform.Hooks.useProfileFormFactor)
local FFlagProfilePlatformNewProfileHeader = require(Parent.SharedFlags).FFlagProfilePlatformNewProfileHeader
local FFlagSwitchProfileWidthHookToSocialCommon = require(Parent.SharedFlags).FFlagSwitchProfileWidthHookToSocialCommon
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local FFlagMutualConnectionsListPagination = require(Parent.SharedFlags).FFlagMutualConnectionsListPagination
local FFlagEnableSplitPane = require(Parent.SharedFlags).FFlagEnableSplitPane
local SplitPane = if not FFlagEnableSplitPane then nil else require(Parent.SplitPane)
local useSignalState = require(Parent.SignalsReact).useSignalState
local Display = require(Parent.Display)
local FFlagSocialTabsPageDockedPanelSafeArea = (require(Parent.SharedFlags)).FFlagSocialTabsPageDockedPanelSafeArea

return function(a1)
    -- Line: 45
    -- upvalues: useDispatch (val), useNavigationProps (val), useScreenSize (val), useSelector (val)
    -- upvalues: getSafeAreaSize (val), FFlagProfilePlatformNewProfileHeader (val), useProfileFormFactor (val)
    -- upvalues: Enums (val), FFlagSwitchProfileWidthHookToSocialCommon (val), useProfileCardWidth_2 (val)
    -- upvalues: useProfileCardWidth (val), Constants (val), FFlagEnableSplitPane (val), SplitPane (val)
    -- upvalues: useSignalState (val), FFlagSocialTabsPageDockedPanelSafeArea (val), Display (val)
    -- upvalues: FFlagMutualConnectionsListPagination (val), React (val), useLocalization (val), TextKeys (val)
    -- upvalues: UserListViewAdaptor (val), AppPage (val), FFlagSignalsNavP3Dispatch (val), NavigationCommands (val)
    -- upvalues: NavigateDown (val)
    local v1, v2
    local u2 = useDispatch()
    local v3 = useNavigationProps(function(a1, a2) -- Line: 47
        return {mutualFriendIds = a2.mutualFriendIds}
    end)
    local v4 = getSafeAreaSize(
        useScreenSize(),
        (useSelector(function(a1) -- Line: 55
            return a1.GlobalGuiInset
        end))
    )
    local v5 = if not FFlagProfilePlatformNewProfileHeader then
        false
    else
        useProfileFormFactor().formFactor == Enums.ProfileFormFactor.Wide
    local v6 = if not FFlagProfilePlatformNewProfileHeader then
        math.min(v4.X.Offset, Constants.MAXIMUM_CONTAINER_WIDTH)
    else
        if not FFlagSwitchProfileWidthHookToSocialCommon then
            useProfileCardWidth(v5)
        else
            useProfileCardWidth_2()
    local v7 = v6 / v4.X.Offset
    local v8 = false

    if FFlagEnableSplitPane then
        v1 = useSignalState(SplitPane.SplitPaneStore.getStore().getSupportPaneModeIfActive)
        v2 = false

        if v1 ~= nil then
            v2 = SplitPane.SplitPaneVariant.getProfileSplitPaneEligibility(v1) ~= nil
        end

        v8 = v2
    end

    local v9 = v7

    if FFlagEnableSplitPane and v8 then
        v9 = 1
    end

    v1 = if not FFlagSocialTabsPageDockedPanelSafeArea then
        nil
    else
        useSignalState(Display.GetDisplayStore().getDeviceSafePadding)
    v2 = {}
    local v10 = if not FFlagSocialTabsPageDockedPanelSafeArea then
        UDim2.fromScale(1, 0)
    else
        UDim2.new(1, v1.right, 0, -v1.top)
    v2.position = v10
    v10 = if not FFlagSocialTabsPageDockedPanelSafeArea then
        UDim2.fromScale(v9, 1)
    else
        UDim2.new(if not v8 then 0 else 1, if not v8 then v6 else v1.right, 1, v1.top + v1.bottom)
    v2.size = v10
    v2.anchorPoint = Vector2.new(1, 0)
    local mutualFriendIds = v3.mutualFriendIds
    local v11 = if not FFlagMutualConnectionsListPagination then nil else mutualFriendIds
    local v12 = nil
    local v13 = nil

    if FFlagMutualConnectionsListPagination then
        local u161, u162 = React.useState(25)
        local v14 = {mutualFriendIds}

        React.useEffect(
            function() -- Line: 109; upvalues: u162 (val)
                u162(25)
            end,
            v14
        )

        v14 = {mutualFriendIds}
        v13 = React.useCallback(
            function() -- Line: 113; upvalues: u162 (val), mutualFriendIds (val)
                u162(function(a1) -- Line: 114; upvalues: mutualFriendIds (upval); types: a1: number
                    return (math.min(a1 + 25, #mutualFriendIds))
                end)
            end,
            v14
        )
        v14 = {mutualFriendIds, u161}
        v11 = React.useMemo(
            function() -- Line: 119; upvalues: u161 (val), mutualFriendIds (val)
                if not (u161 < #mutualFriendIds) then
                    return mutualFriendIds
                end

                local v1 = {}

                for i = 1, u161 do
                    table.insert(v1, mutualFriendIds[i])
                end

                return v1
            end,
            v14
        )
        v12 = u161 < #mutualFriendIds
    end

    local v15 = useLocalization({
        mutualConnections = {TextKeys.MutualConnectionsTitle, numConnections = #mutualFriendIds},
        mutualConnection = TextKeys.MutualConnectionTitle,
    })

    if #mutualFriendIds == 0 then
        return nil
    end

    return React.createElement(
        UserListViewAdaptor,
        {
            users = if not FFlagMutualConnectionsListPagination then mutualFriendIds else v11,
            title = if #mutualFriendIds ~= 1 then v15.mutualConnections else v15.mutualConnection,
            wideModePeekViewLayout = v2,
            onUserSelected = function(a1)
                -- Line: 151
                -- upvalues: AppPage (upval), Enums (upval), FFlagSignalsNavP3Dispatch (upval)
                -- upvalues: NavigationCommands (upval), u2 (val), NavigateDown (upval)
                local v1 = {
                    name = AppPage.ProfilePlatform,
                    detail = a1,
                    extraProps = {
                        profileType = Enums.ProfileTypes.User,
                        source = Enums.Sources.MutualConnectionsList,
                    },
                }

                if FFlagSignalsNavP3Dispatch then
                    NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                    return
                end

                u2(NavigateDown(v1))
            end,
            hasMore = if not FFlagMutualConnectionsListPagination then nil else v12,
            onLoadMore = if not FFlagMutualConnectionsListPagination then nil else v13,
        }
    )
end