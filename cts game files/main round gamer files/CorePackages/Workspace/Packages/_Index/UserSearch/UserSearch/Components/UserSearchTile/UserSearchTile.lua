-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserSearch.UserSearch.Components.UserSearchTile.UserSearchTile
-- Decompile time: 29.24 ms

local HttpService = game:GetService("HttpService")
local UserSearch = script:FindFirstAncestor("UserSearch")
local Parent = UserSearch.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local UIBlox = require(Parent.UIBlox)
local OpenTypeSupport = UIBlox.Utility.OpenTypeSupport
local PlayerTile = UIBlox.App.Tile.PlayerTile
local useStyle = UIBlox.Core.Style.useStyle
local getDeepValue = require(Parent.LuaSocialLibrariesDeps).SocialLibraries.config({}).Dictionary.getDeepValue
local AppUserLayers = require(Parent.ExperimentLayers).AppUserLayers
local useUserExperiment = require(Parent.RoactAppExperiment).useUserExperiment
local useLastInputMode = require(Parent.FocusNavigationUtils).useLastInputMode
local getStandardSizeAvatarHeadShotRbxthumb = require(Parent.UserLib).Utils.getStandardSizeAvatarHeadShotRbxthumb
local getRbxthumbWithTypeSizeAndOptions = require(Parent.UserLib).Utils.getRbxthumbWithTypeSizeAndOptions
local Constants = require(Parent.UserLib).Utils.Constants
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useContextualInfo = require(script.Parent.useContextualInfo)
local useSearchTileButtons = require(script.Parent.useSearchTileButtons)
local useProfileNames = require(script.Parent.useProfileNames)
local Responsive = require(Parent.Responsive)
local SignalsReact = require(Parent.SignalsReact)
local ProfileInsightsStore = require(Parent.DataHydration.ProfileInsights).ProfileInsightsStore
local EventNames = require(UserSearch.Analytics.EventNames)

require(UserSearch.Common.LocalTypes)

local RoundCTAButton = require(UserSearch.Components.RoundCTAButton)
local Constants_2 = require(UserSearch.Common.Constants)

require(Parent.GraphQLServer)

local useGetPresenceByUserId = require(Parent.FriendsCommon).Hooks.useGetPresenceByUserId
local GetFFlagLuaAppEnableOpenTypeSupport = require(Parent.SharedFlags).GetFFlagLuaAppEnableOpenTypeSupport
local FFlagBlendedSerpUserPresenceInLineEnabled = require(Parent.SharedFlags).FFlagBlendedSerpUserPresenceInLineEnabled
local FFlagUserSearchAddFocusActionsSupport = require(Parent.SharedFlags).FFlagUserSearchAddFocusActionsSupport
local FFlagLuaAppSearchPeopleUnifiedSchemaFields = require(Parent.SharedFlags).FFlagLuaAppSearchPeopleUnifiedSchemaFields
local FFlagUserSearchPresenceStoreMigration = require(UserSearch.Flags.FFlagUserSearchPresenceStoreMigration)
local FFlagUserSearchUseProfileFrameThumbnail = require(UserSearch.Flags.FFlagUserSearchUseProfileFrameThumbnail)
local FFlagSduiUserSearchTile = require(Parent.SharedFlags).FFlagSduiUserSearchTile
local FFlagPlayerSearchEnableOnlineFrequentsForAll = require(Parent.SharedFlags).FFlagPlayerSearchEnableOnlineFrequentsForAll
local FFlagUserSearchUsePreviousUsernameMatch = require(Parent.SharedFlags).FFlagUserSearchUsePreviousUsernameMatch
local FFlagUserSearchClassmatesInsight = require(Parent.SharedFlags).FFlagUserSearchClassmatesInsight
local FFlagSocialPlayIarcRatingLogo = require(Parent.SharedFlags).FFlagSocialPlayIarcRatingLogo
local useSearchTileJoinCard = if not FFlagSocialPlayIarcRatingLogo then
    nil
else
    require(script.Parent.useSearchTileJoinCard)
local RODUX_KEY = Constants_2.RODUX_KEY
local PresenceHelpers = require(UserSearch.Utils.PresenceHelpers)
local UserTileEventHandlers = (require(Parent.UserTile)).UserTileEventHandlers

local function v1(a1, a2)
    -- Line: 92
    -- upvalues: getStandardSizeAvatarHeadShotRbxthumb (val), FFlagUserSearchUseProfileFrameThumbnail (val)
    -- upvalues: getRbxthumbWithTypeSizeAndOptions (val), Constants (val)
    -- types: a2: boolean?
    if a2 then
        return getStandardSizeAvatarHeadShotRbxthumb(tostring(a1), FFlagUserSearchUseProfileFrameThumbnail)
    end

    return getRbxthumbWithTypeSizeAndOptions(tostring(a1), Constants.RbxthumbTypes.Avatar, 720)
end

return function(a1)
    -- Line: 100
    -- upvalues: FFlagUserSearchAddFocusActionsSupport (val), React (val), useStyle (val), FFlagSduiUserSearchTile (val)
    -- upvalues: FFlagPlayerSearchEnableOnlineFrequentsForAll (val), ProfileInsightsStore (val)
    -- upvalues: FFlagUserSearchClassmatesInsight (val), SignalsReact (val), useUserExperiment (val)
    -- upvalues: AppUserLayers (val), useLastInputMode (val), FFlagUserSearchPresenceStoreMigration (val)
    -- upvalues: useGetPresenceByUserId (val), useSelector (val), getDeepValue (val), RODUX_KEY (val)
    -- upvalues: useContextualInfo (val), FFlagUserSearchUsePreviousUsernameMatch (val), Responsive (val), Cryo (val)
    -- upvalues: FFlagLuaAppSearchPeopleUnifiedSchemaFields (val), HttpService (val), EventNames (val)
    -- upvalues: FFlagSocialPlayIarcRatingLogo (val), useSearchTileJoinCard (val), useSearchTileButtons (val)
    -- upvalues: useProfileNames (val), PresenceHelpers (val), PlayerTile (val)
    -- upvalues: FFlagBlendedSerpUserPresenceInLineEnabled (val), getStandardSizeAvatarHeadShotRbxthumb (val)
    -- upvalues: FFlagUserSearchUseProfileFrameThumbnail (val), getRbxthumbWithTypeSizeAndOptions (val), Constants (val)
    -- upvalues: GetFFlagLuaAppEnableOpenTypeSupport (val), OpenTypeSupport (val), UserTileEventHandlers (val)
    -- upvalues: RoundCTAButton (val)
    -- types: a1: table
    local profileInsight, v1
    local v2 = if not FFlagUserSearchAddFocusActionsSupport then nil else React.useRef(nil)
    local u12 = React.useRef(false)
    local u13 = u12
    local v3 = React.useCallback(
        function(a1) -- Line: 106; upvalues: u12 (val); types: a1: boolean
            u12.current = a1
        end,
        {}
    )
    local user = a1.user
    local u23 = useStyle()

    if not FFlagSduiUserSearchTile then
        profileInsight = a1.profileInsight
    else
        local useMemo = React.useMemo
        v1 = {user.id}
        profileInsight = SignalsReact.useSignalState(
            (useMemo(
                function()
                    -- Line: 114
                    -- upvalues: FFlagPlayerSearchEnableOnlineFrequentsForAll (upval), ProfileInsightsStore (upval)
                    -- upvalues: user (val), FFlagUserSearchClassmatesInsight (upval)
                    local v1
                    local GetProfileInsight = ProfileInsightsStore.get().GetProfileInsight
                    local id = user.id
                    local v2 = {
                        rankingStrategy = if not FFlagPlayerSearchEnableOnlineFrequentsForAll then nil else "profile_info_boost",
                    }
                    v2.count = if not FFlagUserSearchClassmatesInsight then nil else if not v1 then nil else 3

                    return GetProfileInsight(id, v2)
                end,
                v1
            )).data
        )
    end

    local enablePresenceIndicator = a1.enablePresenceIndicator and not a1.shouldUseCompactTiles
    local Size_250 = u23.Tokens.Size.Size_250
    v1 = useUserExperiment(
        {AppUserLayers.OmniSearchResultsPageUXExposureLayer},
        function(a1) -- Line: 131; upvalues: AppUserLayers (upval)
            local v1 = a1[AppUserLayers.OmniSearchResultsPageUXExposureLayer] or {}
            return v1.userPresenceIndicator == "showPresenceInLine"
        end,
        false
    )
    local v4 = useLastInputMode()
    local v5 = if not FFlagUserSearchPresenceStoreMigration then
        useSelector(function(a1) -- Line: 145; upvalues: getDeepValue (upval), RODUX_KEY (upval), user (val)
            return getDeepValue(a1, string.format("%s.Presence.byUserId.%s", RODUX_KEY, user.id))
                or {}
        end)
    else
        useGetPresenceByUserId((tostring(user.id)))
    local u102, u103 = useContextualInfo({
        userId = user.id,
        previousUsernames = if not FFlagUserSearchUsePreviousUsernameMatch then user.previousUsernames else nil,
        isPreviousUsernameMatch = if not FFlagUserSearchUsePreviousUsernameMatch then nil else user.isPreviousUsernameMatch,
        searchKeyword = a1.searchParameters.searchKeyword,
        profileInsight = profileInsight,
        shouldUseCompactTiles = a1.shouldUseCompactTiles,
        userPresence = v5,
    })
    local v6 = if not FFlagUserSearchAddFocusActionsSupport then
        nil
    else
        Responsive.usePreferredInput() == Responsive.Input.Directional

    local function u114(a1_2, a2)
        -- Line: 164
        -- upvalues: a1 (val), Cryo (upval), user (val), u103 (val), FFlagLuaAppSearchPeopleUnifiedSchemaFields (upval)
        -- upvalues: HttpService (upval)
        -- types: a1_2: string
        if a1.fireAnalyticsEvent then
            a1.fireAnalyticsEvent(
                a1_2,
                Cryo.Dictionary.join(
                    {
                        playerId = user.id,
                        tilePos = a1.index,
                        contextualInfoType = u103,
                        hasEmphasis = a1.hasEmphasis,
                        rowInSort = a1.rowInSort,
                        positionInRow = if not FFlagLuaAppSearchPeopleUnifiedSchemaFields then nil else a1.positionInRow,
                        feedRowNumber = if not FFlagLuaAppSearchPeopleUnifiedSchemaFields then nil else a1.feedRowNumber,
                        interactionUuid = if not FFlagLuaAppSearchPeopleUnifiedSchemaFields then
                            nil
                        else
                            HttpService:GenerateGUID(false),
                    },
                    a2 or {}
                )
            )
        end
    end

    local function v7()
        -- Line: 184
        -- upvalues: u13 (ref), a1 (val), user (val), u103 (val), u102 (val), u114 (val), EventNames (upval)
        if u13.current then
            u13.current = false
            return
        end

        a1.luaAppNavigation.navigateToUserInfo({
            userId = user.id,
            index = a1.index,
            hasEmphasis = a1.hasEmphasis,
            contextualInfoType = u103,
            contextualInfoDisplay = u102,
        })

        u114(EventNames.PlayerTileClick)
    end

    local v8 = nil

    if FFlagSocialPlayIarcRatingLogo then
        v8 = useSearchTileJoinCard({userId = user.id, userPresence = v5, subpage = a1.subpage})
    end

    local v9 = {
        userId = user.id,
        index = a1.index,
        contextualInfoType = u103,
        shouldUseCompactTiles = a1.shouldUseCompactTiles,
        userPresence = v5,
        subpage = a1.subpage,
        shouldAddFocusEventName = if not FFlagUserSearchAddFocusActionsSupport then nil else v6,
        onPlayActivated = if not v8 then nil else v8.onPlayActivated,
    }
    local v10 = useSearchTileButtons(v9, u114)

    if not u102 then
        v9 = nil
    else
        v9 = {text = u102.text, fontStyle = u23.Font.CaptionBody}
        v9.icon = if not a1.shouldUseCompactTiles then u102.icon else nil
        v9.horizontalAlignment = if not a1.shouldUseCompactTiles then
            nil
        else
            Enum.HorizontalAlignment.Center
        v9.textXAlignment = if not a1.shouldUseCompactTiles then
            nil
        else
            Enum.TextXAlignment.Center

        if not v9 then
            v9 = nil
        end
    end

    local v11 = useProfileNames({userId = user.id})

    local function v12(a1, a2) -- Line: 235; upvalues: PresenceHelpers (upval), u23 (val)
        if a2 and a2.combinedName then
            if a1 and PresenceHelpers.isUserOnline(a1.userPresenceType) then
                local Color = u23.Theme.OnlineStatus.Color
                return ("<font color=\"rgb(%*,%*,%*)\">● </font>"):format(math.round(Color.R * 255), math.round(Color.G * 255), (math.round(Color.B * 255)))
                    .. a2.combinedName
            end

            return a2.combinedName
        end

        return ""
    end

    local createElement = React.createElement
    local v13 = {BackgroundTransparency = 1}
    local v14 = if not FFlagSduiUserSearchTile then
        UDim2.fromScale(1, 0)
    else
        UDim2.fromScale(1, 1)
    v13.Size = v14
    v14 = {}
    local createElement_2 = React.createElement
    local v15 = {BackgroundTransparency = 1, ZIndex = 1}
    local v16 = if not FFlagSduiUserSearchTile then
        UDim2.fromScale(1, 0)
    else
        UDim2.fromScale(1, 1)
    v15.Size = v16
    v16 = {}
    local createElement_3 = React.createElement
    local v17 = {Selectable = true, ref = if not v8 then nil else v8.anchorRef}
    v17.buttonRef = if not FFlagUserSearchAddFocusActionsSupport then nil else v2
    v17.tileSize = a1.size
    v17.title = if enablePresenceIndicator then
        v12(v5, v11)
    else
        if v1 then
            v12(v5, v11)
        else
            if not FFlagBlendedSerpUserPresenceInLineEnabled then
                v11 and v11.combinedName
            else
                v12(v5, v11)
    v17.subtitle = v11 and v11.username
    local id_2 = user.id
    v17.thumbnail = if not a1.shouldUseCompactTiles then
        getRbxthumbWithTypeSizeAndOptions(tostring(id_2), Constants.RbxthumbTypes.Avatar, 720)
    else
        getStandardSizeAvatarHeadShotRbxthumb(tostring(id_2), FFlagUserSearchUseProfileFrameThumbnail)
    v17.onActivated = v7
    v17.buttons = if not FFlagUserSearchAddFocusActionsSupport then
        if a1.shouldUseCompactTiles then nil else if v4 ~= "Focus" then v10 else nil
    else
        if v6 then nil else if not a1.shouldUseCompactTiles then v10 else nil
    v17.relevancyInfo = v9
    v17.horizontalAlignment = if not a1.shouldUseCompactTiles then
        nil
    else
        Enum.HorizontalAlignment.Center
    v17.isCircular = a1.shouldUseCompactTiles
    v17.thumbnailFrameSize = if not a1.shouldUseCompactTiles then
        nil
    else
        UDim2.new(1, -Size_250, 1, -Size_250)
    v17.openTypeFeatures = if not GetFFlagLuaAppEnableOpenTypeSupport() then
        nil
    else
        OpenTypeSupport:getUserNameStylisticAlternative()
    v16.Tile = createElement_3(PlayerTile, v17)
    v16.GameJoinCardPopover = if not v8 then nil else v8.popover
    v16.UserTileEventHandlers = if not FFlagUserSearchAddFocusActionsSupport or not v6 then
        nil
    else
        React.createElement(
            UserTileEventHandlers,
            {
                disableRegularActionOnHoldIntent = true,
                buttons = v10,
                onTileActivated = v7,
                tileRef = v2,
                setDisabledForHold = v3,
            }
        )
    v14.UserTile = createElement_2("Frame", v15, v16)
    v14.UserTileRoundCTAButton = if not a1.shouldUseCompactTiles
        or not v10 or not (#v10 > 0) then
        nil
    else
        if not FFlagUserSearchAddFocusActionsSupport then
            if not FFlagSduiUserSearchTile then
                React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        ZIndex = 2,
                        Size = UDim2.fromOffset(u23.Tokens.Size.Size_900, u23.Tokens.Size.Size_900),
                        AnchorPoint = Vector2.new(1, 1),
                        Position = UDim2.fromOffset(a1.size.X.Offset - u23.Tokens.Size.Size_250, a1.size.X.Offset - u23.Tokens.Size.Size_250),
                    },
                    {
                        RoundCTAButton = React.createElement(
                            RoundCTAButton,
                            {searchTileButtonProps = v10[1], playerTileSize = a1.size}
                        ),
                    }
                )
            else
                React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        ZIndex = 2,
                        Size = UDim2.fromScale(1, 1),
                        SizeConstraint = Enum.SizeConstraint.RelativeXX,
                    },
                    {
                        RoundCTAButton = React.createElement(
                            "Frame",
                            {
                                BackgroundTransparency = 1,
                                Size = UDim2.fromOffset(u23.Tokens.Size.Size_900, u23.Tokens.Size.Size_900),
                                AnchorPoint = Vector2.new(1, 1),
                                Position = UDim2.new(1, -u23.Tokens.Size.Size_250, 1, -u23.Tokens.Size.Size_250),
                            },
                            {
                                RoundCTAButton = React.createElement(
                                    RoundCTAButton,
                                    {
                                        searchTileButtonProps = v10[1],
                                        playerTileSize = a1.size,
                                    }
                                ),
                            }
                        ),
                    }
                )
        else
            if v6 then
                nil
            else
                if not FFlagSduiUserSearchTile then
                    React.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            ZIndex = 2,
                            Size = UDim2.fromOffset(u23.Tokens.Size.Size_900, u23.Tokens.Size.Size_900),
                            AnchorPoint = Vector2.new(1, 1),
                            Position = UDim2.fromOffset(a1.size.X.Offset - u23.Tokens.Size.Size_250, a1.size.X.Offset - u23.Tokens.Size.Size_250),
                        },
                        {
                            RoundCTAButton = React.createElement(
                                RoundCTAButton,
                                {searchTileButtonProps = v10[1], playerTileSize = a1.size}
                            ),
                        }
                    )
                else
                    React.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            ZIndex = 2,
                            Size = UDim2.fromScale(1, 1),
                            SizeConstraint = Enum.SizeConstraint.RelativeXX,
                        },
                        {
                            RoundCTAButton = React.createElement(
                                "Frame",
                                {
                                    BackgroundTransparency = 1,
                                    Size = UDim2.fromOffset(u23.Tokens.Size.Size_900, u23.Tokens.Size.Size_900),
                                    AnchorPoint = Vector2.new(1, 1),
                                    Position = UDim2.new(1, -u23.Tokens.Size.Size_250, 1, -u23.Tokens.Size.Size_250),
                                },
                                {
                                    RoundCTAButton = React.createElement(
                                        RoundCTAButton,
                                        {
                                            searchTileButtonProps = v10[1],
                                            playerTileSize = a1.size,
                                        }
                                    ),
                                }
                            ),
                        }
                    )

    return (createElement("Frame", v13, v14))
end