-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserSearch.UserSearch.Components.UserSearchTile.useSearchTileJoinCard
-- Decompile time: 5.76 ms

local UserSearch = script:FindFirstAncestor("UserSearch")
local Parent = UserSearch.Parent
local React = require(Parent.React)
local GameJoinCard = require(Parent.GameJoinCard)
local Navigation = require(Parent.Navigation)
local Enums = require(Parent.FriendsNetworking).Enums
local PlayerContextualMenu = require(Parent.PlayerContextualMenu)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local RoactUtils = require(Parent.RoactUtils)
local SharedFlags = require(Parent.SharedFlags)
local SocialCommon = require(Parent.SocialCommon)
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local FFlagSocialPlayIarcRatingLogo = SharedFlags.FFlagSocialPlayIarcRatingLogo

require(UserSearch.Common.LocalTypes)

local PresenceHelpers = require(UserSearch.Utils.PresenceHelpers)
local toJoinCardPresence = require(UserSearch.Utils.toJoinCardPresence)
local AppPage = RobloxAppEnums.AppPage
local Contexts = SocialLuaAnalytics.Analytics.Enums.Contexts
local DesktopGameJoinCardContainer = GameJoinCard.DesktopGameJoinCardContainer
local GameJoinCardTTI = GameJoinCard.Telemetry.GameJoinCardTTI
local JoinCardSurface = GameJoinCard.JoinCardSurface
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useJoinCardSurface = GameJoinCard.useJoinCardSurface
local useNavigation = Navigation.useNavigation
local usePlayerNameWithPlatform = GameJoinCard.usePlayerNameWithPlatform

local function SearchTileDesktopJoinCardPopover(a1)
    -- Line: 54
    -- upvalues: FFlagSocialPlayIarcRatingLogo (val), usePlayerNameWithPlatform (val), React (val)
    -- upvalues: DesktopGameJoinCardContainer (val)
    -- types: a1: table
    local v1 = ""
    local v2 = ""
    local platformProfileId = nil

    if FFlagSocialPlayIarcRatingLogo then
        local v3 = usePlayerNameWithPlatform(a1.userId)
        v1 = v3.combinedName or ""
        v2 = v3.platformName or ""
        platformProfileId = v3.platformProfileId
    end

    return React.createElement(
        DesktopGameJoinCardContainer,
        {
            layoutOrder = 1,
            isOpen = true,
            playerName = v1,
            platformName = v2,
            platformProfileId = platformProfileId,
            universeId = a1.presence.universeId,
            experienceName = a1.presence.lastLocation,
            userId = a1.userId,
            presence = a1.presence,
            anchorRef = a1.anchorRef,
            onClose = a1.onClose,
            showGamepadJoinFocus = a1.isConsole,
            isConsole = a1.isConsole,
            joinSource = a1.joinSource,
        }
    )
end

return function(a1)
    -- Line: 83
    -- upvalues: useNavigation (val), useDispatch (val), useJoinCardSurface (val), React (val), PresenceHelpers (val)
    -- upvalues: toJoinCardPresence (val), Contexts (val), JoinCardSurface (val), GameJoinCardTTI (val), AppPage (val)
    -- upvalues: PlayerContextualMenu (val), SocialCommon (val), Enums (val), SearchTileDesktopJoinCardPopover (val)
    -- types: a1: table
    local userId = a1.userId
    local subpage = a1.subpage
    local u4 = useNavigation()
    local u6 = useDispatch()
    local u8 = useJoinCardSurface()
    local v1 = React.useRef(nil)
    local v2, u17 = React.useState(false)
    local u21 = PresenceHelpers.isUserInGame(a1.userPresence)
    local useMemo = React.useMemo
    local v3 = {a1.userPresence, u21, userId}
    local u29 = useMemo(
        function() -- Line: 93; upvalues: a1 (val), u21 (val), toJoinCardPresence (upval), userId (val)
            if a1.userPresence ~= nil and u21 then
                return (toJoinCardPresence(a1.userPresence, userId))
            end

            return nil
        end,
        v3
    )
    local v4 = {u21}

    React.useEffect(
        function() -- Line: 98; upvalues: u21 (val), u17 (val)
            if not u21 then
                u17(false)
            end
        end,
        v4
    )

    v4 = {userId}
    React.useEffect(
        function() -- Line: 104; upvalues: u17 (val)
            u17(false)
        end,
        v4
    )

    v4 = {subpage}
    local u47 = React.useMemo(
        function() -- Line: 108; upvalues: Contexts (upval), subpage (val)
            return {surface = Contexts.PlayerSearch, subpage = subpage}
        end,
        v4
    )
    v3 = React.useCallback(
        function() -- Line: 112; upvalues: u17 (val)
            u17(false)
        end,
        {}
    )
    local useCallback_2 = React.useCallback
    local v5 = {u8.surface, u4, u6, userId, u47, u29}
    v4 = useCallback_2(
        function()
            -- Line: 116
            -- upvalues: u29 (val), u8 (val), JoinCardSurface (upval), GameJoinCardTTI (upval), u4 (val)
            -- upvalues: AppPage (upval), userId (val), u47 (val), u6 (val), PlayerContextualMenu (upval)
            -- upvalues: SocialCommon (upval), Enums (upval), u17 (val)
            if u29 == nil then
                return
            end

            local surface = u8.surface

            if surface == JoinCardSurface.MobileSheet then
                GameJoinCardTTI.trackMobileCardClickStart()

                u4.navigate(
                    AppPage.GameJoinCard,
                    {userId = userId, presence = u29, joinSource = u47}
                )

                return
            end

            if surface == JoinCardSurface.ConsoleMenu then
                u6(
                    PlayerContextualMenu.openPlayerContextualMenu({
                        subjectUserId = userId,
                        subjectPresence = SocialCommon.Utils.toSubjectPresence(u29),
                        robloxFriendshipStatus = Enum.FriendStatus.Friend,
                        friendshipOriginSourceType = Enums.FriendshipOriginSourceType.PlayerSearch.rawValue(),
                    })
                )
                return
            end

            u17(function(a1) -- Line: 139; types: a1: boolean
                return not a1
            end)
        end,
        v5
    )
    local v6 = nil

    if v2 and u29 ~= nil and u8.surface == JoinCardSurface.DesktopPopover then
        v6 = React.createElement(
            SearchTileDesktopJoinCardPopover,
            {
                userId = userId,
                presence = u29,
                anchorRef = v1,
                onClose = v3,
                isConsole = u8.isConsoleCard,
                joinSource = u47,
            }
        )
    end

    return {onPlayActivated = v4, anchorRef = v1, popover = v6}
end