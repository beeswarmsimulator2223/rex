-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.Components.GameInviteContent
-- Decompile time: 30.31 ms

local GameInvite = script:FindFirstAncestor("GameInvite")
local Components = GameInvite.Components
local Context = GameInvite.Context
local Parent = GameInvite.Parent
local FriendsMenu = require(Parent.FriendsMenu)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local NotificationsCommon = require(Parent.NotificationsCommon)
local DeviceInfo = NotificationsCommon.DeviceInfo
local RoactUtils = require(Parent.RoactUtils)
local FriendsMenuFriendsList = FriendsMenu.FriendsMenuFriendsList
local InviteFriendContext = FriendsMenu.InviteFriendContext
local FriendsMenuContextWrapper = FriendsMenu.FriendsMenuContextWrapper
local FriendsMenuSearch = FriendsMenu.FriendsMenuSearch
local FriendMenuType = FriendsMenu.FriendMenuType
local GameInviteAnalyticsManager = require(GameInvite.analytics.GameInviteAnalyticsManager)
local GameInviteTitle = require(Components.GameInviteTitle)
local GameInviteRewardsBanner = require(Components.GameInviteRewardsBanner)
local GameInviteCustomText = require(Components.GameInviteCustomText)
local GameInviteFriendsListContainer = require(Components.GameInviteFriendsList.GameInviteFriendsListContainer)
local FriendsAllowedToggleContainer = require(Components.FriendsAllowedToggle.FriendsAllowedToggleContainer)
local GameInviteConstants = require(GameInvite.GameInviteConstants)
local GameInviteModalLayoutContext = require(Context.GameInviteModalLayoutContext)
local GameDetailsContext = require(Context.GameDetailsContext)
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local GetFFlagEnableCommonFriendsMenu = require(Parent.SharedFlags).GetFFlagEnableCommonFriendsMenu
local GetFFlagEnableGameInviteRewardsBanner = require(Parent.SharedFlags).GetFFlagEnableGameInviteRewardsBanner
local u81 = (require(Parent.Loggers)).Logger:new(script.Name)
local GetRewardMetadata = require(GameInvite.Requests.GetRewardMetadata)
local FFlagGameInviteInExpUserListRenderer = require(GameInvite.Flags.FFlagGameInviteInExpUserListRenderer)
local FFlagGameInviteHidePresenceOnLegacyList = require(Parent.SharedFlags).FFlagGameInviteHidePresenceOnLegacyList
local isPioneerEnabledLegacyInviteFriendsList = require(GameInvite.utils.isPioneerEnabledLegacyInviteFriendsList)
local FFlagGameInviteLegacyListJoin = require(Parent.SharedFlags).FFlagGameInviteLegacyListJoin
local shouldShowJoinCta = require(GameInvite.utils.shouldShowJoinCta)
local getOwnedVipServerId = require(GameInvite.utils.getOwnedVipServerId)
local InGamePrivateServersInvitesExperimentation = require(Parent.SocialExperiments).InGamePrivateServersInvitesExperimentation
local GameInviteLegacyJoinButton = if not FFlagGameInviteLegacyListJoin then
    nil
else
    require(Components.GameInviteLegacyJoinButton)
local useGameInviteJoinCard = require(Components.GameInviteFriendsList.useGameInviteJoinCard)

require(Components.GameInviteFriendsList.joinFriendFromExperience)

local GameInvitePresenceHiddenFriendsList = if not FFlagGameInviteHidePresenceOnLegacyList then
    nil
else
    require(Components.GameInvitePresenceHiddenFriendsList)
local SidePadding = GameInviteConstants.Layout.SidePadding
local TitleHeight = GameInviteConstants.Layout.TitleHeight

local function GameInviteLegacyJoinCardPortal(a1)
    -- Line: 70
    -- upvalues: Foundation (val), ReactRoblox (val), React (val)
    -- types: a1: table
    local v1 = Foundation.Hooks.useOverlay()
    local joinCard = a1.joinCard
    local cardComponent = joinCard.cardComponent

    if v1 ~= nil and cardComponent ~= nil then
        return ReactRoblox.createPortal(
            {
                GameInviteLegacyJoinCard = React.createElement(
                    cardComponent,
                    {
                        userId = joinCard.userId,
                        onJoin = a1.onJoin,
                        onClose = joinCard.close,
                    }
                ),
            },
            v1
        )
    end

    return nil
end

local function u145(a1)
    -- Line: 86
    -- upvalues: NotificationsCommon (val), React (val), GameInviteModalLayoutContext (val), GameDetailsContext (val)
    -- upvalues: GetFFlagEnableGameInviteRewardsBanner (val), GetRewardMetadata (val), u81 (val)
    -- upvalues: InGamePrivateServersInvitesExperimentation (val), getOwnedVipServerId (val)
    -- upvalues: FFlagGameInviteLegacyListJoin (val), isPioneerEnabledLegacyInviteFriendsList (val)
    -- upvalues: useGameInviteJoinCard (val), GameInviteLegacyJoinButton (val), useSelector (val), DeviceInfo (val)
    -- upvalues: TitleHeight (val), GameInviteConstants (val), FriendMenuType (val), shouldShowJoinCta (val)
    -- upvalues: GameInviteTitle (val), FriendsAllowedToggleContainer (val), SidePadding (val), FriendsMenuSearch (val)
    -- upvalues: GameInviteAnalyticsManager (val), GameInviteCustomText (val), GameInviteRewardsBanner (val)
    -- upvalues: FFlagGameInviteInExpUserListRenderer (val), GameInviteFriendsListContainer (val)
    -- upvalues: FFlagGameInviteHidePresenceOnLegacyList (val), GameInvitePresenceHiddenFriendsList (val)
    -- upvalues: FriendsMenuFriendsList (val), GameInviteLegacyJoinCardPortal (val)
    -- types: a1: table
    local v1, v2, v3
    local isGameInviteJoinForPioneerEnabled = NotificationsCommon.isGameInviteJoinForPioneerEnabled
    local v4 = React.useContext(GameInviteModalLayoutContext)
    local v5 = React.useContext(GameDetailsContext)
    local v6, u15 = React.useState(nil)

    if GetFFlagEnableGameInviteRewardsBanner() then
        React.useEffect(
            function() -- Line: 92; upvalues: GetRewardMetadata (upval), u15 (val), u81 (upval)
                if 0 < game.GameId then
                    ((GetRewardMetadata()):andThen(function(a1) -- Line: 94; upvalues: u15 (upval)
                        if a1.responseBody
                            and a1.responseBody.name
                            and a1.responseBody.description then
                            u15(a1.responseBody)
                        end
                    end)):catch(function(a1) -- Line: 98; upvalues: u81 (upval)
                        u81:error((("Error fetching reward metadata: %*"):format(a1)))
                    end)
                end
            end,
            {}
        )
    end

    local v7, u27 = React.useState(nil)
    React.useEffect(
        function()
            -- Line: 106
            -- upvalues: InGamePrivateServersInvitesExperimentation (upval), getOwnedVipServerId (upval), u27 (val)
            if not InGamePrivateServersInvitesExperimentation.isOwnershipCheckEnabled then
                return
            end

            local u2 = true
            ;(getOwnedVipServerId()):andThen(function(a1)
                -- Line: 112
                -- upvalues: u2 (ref), u27 (upval), InGamePrivateServersInvitesExperimentation (upval)
                -- types: a1: number?
                if u2 and a1 ~= nil then
                    u27(a1)
                    InGamePrivateServersInvitesExperimentation.logExposure()
                end
            end)

            return function() -- Line: 118; upvalues: u2 (ref)
                u2 = false
            end
        end,
        {}
    )

    local v8, v9 = React.useState(0)
    local v10 = FFlagGameInviteLegacyListJoin
        and not isGameInviteJoinForPioneerEnabled and isPioneerEnabledLegacyInviteFriendsList()
    local v11 = nil
    local v12 = nil
    local v13 = nil

    if v10 then
        local u50 = tostring(game.GameId)
        local JobId = game.JobId
        v1 = useGameInviteJoinCard(u50, JobId)
        local open = v1.open
        local join = v1.join
        v11 = v1
        v2 = {join, u50}
        v12 = React.useCallback(
            function(a1) -- Line: 141; upvalues: u50 (val), join (val)
                if a1.universeId == u50 then
                    join(a1)
                end
            end,
            v2
        )
        v2 = {open, u50, JobId}
        v13 = React.useCallback(
            function(a1, a2)
                -- Line: 147
                -- upvalues: React (upval), GameInviteLegacyJoinButton (upval), u50 (val), JobId (val), open (val)
                -- types: a2: number
                return React.createElement(
                    GameInviteLegacyJoinButton,
                    {
                        userId = a1.id,
                        universeId = u50,
                        jobId = JobId,
                        layoutOrder = a2,
                        onJoin = open,
                    }
                )
            end,
            v2
        )
    end

    local v14 = useSelector(function(a1) -- Line: 158
        return a1.TopBar
    end)
    local v15 = DeviceInfo.isConsole()
    v1 = v4.modalMode == "compact"
    local promptMessage = v5.promptMessage
    local v16 = promptMessage and #promptMessage > 0
    local v17 = TitleHeight + 12
    local v18 = not v1 and not v15

    if v18 then
        v17 = v17 + 48
    end

    if v16 then
        v17 = v17 + 48
    end

    if v8 > 0 then
        v17 = v17 + (v8 + 12)
    end

    v2 = TitleHeight

    if (if v5.isCoreScript then
            false
        else
            if not v14 then false else not not v14.statusBarHeight)
        and v14 then
        v17 = v17 + v14.statusBarHeight
        v2 = v2 + v14.statusBarHeight
    end

    local v19 = {
        layoutOrder = if not InGamePrivateServersInvitesExperimentation.isInTreatment() then 3 else 4,
        size = UDim2.new(1, 0, 1, -v17),
        parentComponentName = GameInviteConstants.ParentComponentName,
        menuType = FriendMenuType.SingleSelect,
        gameDetailsData = v5,
        disableSelectionParentManagement = a1.disableSelectionParentManagement,
    }
    v19.renderJoinButton = if not v13 then nil else if not shouldShowJoinCta(v5) then nil else v13
    local createElement = React.createElement
    local v20 = {BorderSizePixel = 0, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)}
    local v21 = {
        UIPadding = React.createElement(
            "UIPadding",
            {PaddingBottom = UDim.new(0, 8), PaddingTop = UDim.new(0, 8)}
        ),
    }
    v21.UIListLayout = React.createElement(
        "UIListLayout",
        {
            FillDirection = Enum.FillDirection.Vertical,
            Padding = UDim.new(0, 12),
            SortOrder = Enum.SortOrder.LayoutOrder,
            VerticalAlignment = Enum.VerticalAlignment.Top,
        }
    )
    v21.TitleContainer = React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            LayoutOrder = 0,
            Size = UDim2.new(1, 0, 0, v2),
        },
        {
            GameInviteTitle = React.createElement(
                GameInviteTitle,
                {
                    layoutOrder = 0,
                    size = UDim2.new(1, 0, 0, TitleHeight),
                    hideCloseButton = a1.hideCloseButton,
                }
            ),
        }
    )
    v21.FriendsAllowedToggle = if not InGamePrivateServersInvitesExperimentation.isInTreatment()
        or v7 == nil then
        nil
    else
        React.createElement(
            FriendsAllowedToggleContainer,
            {layoutOrder = 1, vipServerId = v7, onHeightChanged = v9}
        )

    if not v18 then
        v3 = nil
    else
        local createElement_7 = React.createElement
        v3 = createElement_7(
            "Frame",
            {
                BorderSizePixel = 0,
                BackgroundTransparency = 1,
                LayoutOrder = if not InGamePrivateServersInvitesExperimentation.isInTreatment() then 1 else 2,
                Size = UDim2.new(1, 0, 0, 36),
            },
            {
                UIPadding = React.createElement(
                    "UIPadding",
                    {
                        PaddingLeft = UDim.new(0, SidePadding),
                        PaddingRight = UDim.new(0, SidePadding),
                    }
                ),
                UIListLayout = React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Vertical,
                        Padding = UDim.new(0, 12),
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        VerticalAlignment = Enum.VerticalAlignment.Top,
                    }
                ),
                FriendsMenuSearch = React.createElement(
                    FriendsMenuSearch,
                    {
                        layoutOrder = 1,
                        focusElement = false,
                        size = UDim2.new(1, 0, 0, 36),
                        onFocus = function() -- Line: 260; upvalues: GameInviteAnalyticsManager (upval)
                            GameInviteAnalyticsManager:onSearchFocused()
                        end,
                    }
                ),
            }
        )
            or nil
    end

    v21.SearchBox = v3

    if not v16 then
        v3 = nil
    else
        local createElement_11 = React.createElement
        v3 = createElement_11(
            GameInviteCustomText,
            {
                layoutOrder = if not InGamePrivateServersInvitesExperimentation.isInTreatment() then 2 else 3,
                size = UDim2.new(1, 0, 0, 36),
                promptMessage = promptMessage,
            }
        )
            or nil
    end

    v21.CustomTextContainer = v3

    if not GetFFlagEnableGameInviteRewardsBanner() or v6 == nil then
        v3 = nil
    else
        local createElement_12 = React.createElement
        v3 = createElement_12(
            GameInviteRewardsBanner,
            {
                layoutOrder = if not InGamePrivateServersInvitesExperimentation.isInTreatment() then 2 else 3,
                rewardMetadata = v6,
            }
        )
            or nil
    end

    v21.RewardsBanner = v3
    v3 = if FFlagGameInviteInExpUserListRenderer then
        if v5.trigger ~= GameInviteConstants.Triggers.GameMenu then
            if not FFlagGameInviteHidePresenceOnLegacyList then
                React.createElement(FriendsMenuFriendsList, v19)
            else
                if not isPioneerEnabledLegacyInviteFriendsList() then
                    React.createElement(FriendsMenuFriendsList, v19)
                else
                    React.createElement(GameInvitePresenceHiddenFriendsList, v19)
        else
            React.createElement(
                GameInviteFriendsListContainer,
                {
                    layoutOrder = if not InGamePrivateServersInvitesExperimentation.isInTreatment() then 3 else 4,
                    size = UDim2.new(1, 0, 1, -v17),
                }
            )
    else
        if not isGameInviteJoinForPioneerEnabled
            or v5.trigger ~= GameInviteConstants.Triggers.GameMenu then
            if not FFlagGameInviteHidePresenceOnLegacyList then
                React.createElement(FriendsMenuFriendsList, v19)
            else
                if not isPioneerEnabledLegacyInviteFriendsList() then
                    React.createElement(FriendsMenuFriendsList, v19)
                else
                    React.createElement(GameInvitePresenceHiddenFriendsList, v19)
        else
            React.createElement(
                GameInviteFriendsListContainer,
                {
                    layoutOrder = if not InGamePrivateServersInvitesExperimentation.isInTreatment() then 3 else 4,
                    size = UDim2.new(1, 0, 1, -v17),
                }
            )
    v21.FriendsList = v3
    v21.LegacyJoinCard = if not v11 or not v12 then
        nil
    else
        React.createElement(
            GameInviteLegacyJoinCardPortal,
            {joinCard = v11, onJoin = v12}
        )

    return createElement("Frame", v20, v21)
end

return function(a1)
    -- Line: 296
    -- upvalues: GetFFlagEnableCommonFriendsMenu (val), React (val), InviteFriendContext (val)
    -- upvalues: FriendsMenuContextWrapper (val), u145 (val)
    -- types: a1: table
    local v1 = if not GetFFlagEnableCommonFriendsMenu() then
        {
            inviteSingleFriend = function() -- Line: 299
            end,
            getMaxRecipientRowNum = function() -- Line: 299
            end,
        }
    else
        React.useContext(InviteFriendContext)

    if GetFFlagEnableCommonFriendsMenu() then
        return (React.createElement(
            FriendsMenuContextWrapper,
            {
                inviteSingleFriend = v1.inviteSingleFriend,
                inviteMultiFriends = function() -- Line: 303
                end,
                isLoadingCustomParams = a1.isLoadingCustomParams,
            },
            {GameInviteContent = React.createElement(u145, a1)}
        ))
    end

    return (React.createElement(u145, a1))
end