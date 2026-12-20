-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.ExperiencesWideCarousel.ExperiencesWideCarousel
-- Decompile time: 37.28 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local IXPService = game:GetService("IXPService")
local RoactUtils = require(Parent.RoactUtils)
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local CollectionCarousel = require(Parent.CollectionViews).CollectionCarousel
local CollectionHeader = require(Parent.CollectionViews).CollectionHeader
local useDynamicSizeMargin = require(ProfilePlatform.Hooks.useDynamicSizeMargin)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local useProfileAnalyticsContext = require(ProfilePlatform.Contexts.useProfileAnalyticsContext)
local getDeepValue = require(ProfilePlatform.Utils.getDeepValue)
local NetworkingGames = require(ProfilePlatform.Networking.NetworkingGames)
local useSendItemImpressions = require(ProfilePlatform.Hooks.useSendItemImpressions)
local formatExperienceDetailsForImpressions = require(ProfilePlatform.Hooks.formatExperienceDetailsForImpressions)
local useProfileJsonComponent = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local Enums = require(ProfilePlatform.Common.Enums)

require(ProfilePlatform.Common.Types)

local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local RoactAnalyticsCommonGameEvents = require(Parent.RoactServiceTags).RoactAnalyticsCommonGameEvents
local useNavigation = require(Parent.Navigation).useNavigation
local OpenGameDetails = require(Parent.GameDetail).OpenGameDetails
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SetGameVotes = require(Parent.GameVotesRodux).GameVotes.SetGameVotes
local Url = require(Parent.Http).Url
local myRoduxNetworkingImpl = require(ProfilePlatform.Networking.myRoduxNetworkingImpl)
local GameTile = require(Parent.GameTile)
local GameTileView = GameTile.GameTileView
local GameTileViewConfig = GameTile.GameTileViewConfig
local GameStats = GameTile.GameStats
local formatExperienceThumbnail = GameTile.formatExperienceThumbnail
local useDesignTokens = (require(Parent.Style)).useDesignTokens
local useTextSizeOffset = require(Parent.UIBlox).Core.Style.useTextSizeOffset
local ContentType = require(Parent.UnifiedLogging).ContentType
local u139 = game:DefineFastFlag("ExperiencesOnProfileIxpEnabled", false)
local u145 = game:DefineFastString("ExperiencesOnProfileIxpLayer", "")
local u146 = {}

local function chunkList(a1, a2) -- Line: 67; types: a1: table, a2: number
    local v1
    local v2 = {}
    local v3 = 1
    local v4, v5 = a1, a2

    while v3 <= #v4 do
        v1 = {}

        for i = v3, (math.min(v3 + v5 - 1, #v4)) do
            table.insert(v1, v4[i])
        end

        table.insert(v2, v1)

        v3 = v3 + v5
    end

    return v2
end

local function formatVotePercent(a1, a2) -- Line: 81; types: a1: number?, a2: number?
    local v1 = math.max(0, a1 or 0)
    local v2 = v1 + math.max(0, a2 or 0)

    if v2 == 0 then
        return nil
    end

    return (tostring((math.floor(v1 / v2 * 100 + 0.5)))) .. "%"
end

local function getGameVotes(a1, a2) -- Line: 95; upvalues: Url (val); types: a2: string
    return a1(string.format("%sv1/games/%s/votes", Url.GAME_URL, a2), "GET")
end

return React.memo(function(a1)
    -- Line: 104
    -- upvalues: useDynamicSizeMargin (val), useDesignTokens (val), useTextSizeOffset (val), useLocalization (val)
    -- upvalues: TextKeys (val), React (val), useDispatch (val), useProfileWrapperContext (val)
    -- upvalues: useProfileAnalyticsContext (val), ProfilePlatform (val), useRoactService (val)
    -- upvalues: RoactAnalyticsCommonGameEvents (val), useNavigation (val), useSelector (val), getDeepValue (val)
    -- upvalues: useProfileJsonComponent (val), Enums (val), u146 (val), chunkList (val), NetworkingGames (val)
    -- upvalues: myRoduxNetworkingImpl (val), Url (val), SetGameVotes (val), formatExperienceDetailsForImpressions (val)
    -- upvalues: useSendItemImpressions (val), ContentType (val), formatExperienceThumbnail (val), GameStats (val)
    -- upvalues: GameTileView (val), GameTileViewConfig (val), AppPage (val), OpenGameDetails (val), u139 (val)
    -- upvalues: IXPService (val), u145 (val), CollectionHeader (val), CollectionCarousel (val)
    -- types: a1: table
    local u2, u3 = useDynamicSizeMargin()
    local u5 = useDesignTokens()
    local u7 = useTextSizeOffset()
    local v1 = useLocalization({title = TextKeys.Experiences})
    local u16, u17 = React.useState(0)
    local v2, u22 = React.useState(0)
    local u26, u27 = React.useState(0)
    local u29 = useDispatch()
    local v3 = useProfileWrapperContext()
    local profileId = v3

    if profileId then
        profileId = v3.profileId
    end

    local u35 = useProfileAnalyticsContext()
    local EventNames = require(ProfilePlatform.Analytics.EventNames)
    local u43 = useRoactService(RoactAnalyticsCommonGameEvents)
    local u45 = useNavigation()
    local u48 = useSelector(function(a1) -- Line: 123; upvalues: getDeepValue (upval)
        return getDeepValue(a1, "GameVotes") or {}
    end)
    local v4 = useProfileJsonComponent(Enums.Components.Experiences) or {}
    local experiences = v4.experiences

    if not experiences then
        experiences = {}
    end

    local v5 = {experiences}
    local u64 = React.useMemo(
        function() -- Line: 129; upvalues: experiences (val)
            local v1 = {}

            for i, v in ipairs(experiences) do
                if v.universeId ~= nil then
                    table.insert(v1, (tostring(v.universeId)))
                end
            end

            return v1
        end,
        v5
    )
    local v6 = {u64}

    React.useEffect(
        function() -- Line: 139; upvalues: u64 (val)
            if #u64 == 0 then end
        end,
        v6
    )

    local u73 = useSelector(function(a1) -- Line: 145; upvalues: getDeepValue (upval)
        return getDeepValue(a1, "ProfilePlatform.Games.byGameId") or {}
    end)
    local u77 = React.useRef({key = "", at = 0})
    local v7 = {u64, u73, u48}

    React.useEffect(
        function()
            -- Line: 154
            -- upvalues: u64 (val), u77 (val), u146 (upval), u73 (val), chunkList (upval), u29 (val)
            -- upvalues: NetworkingGames (upval), u48 (val), myRoduxNetworkingImpl (upval), Url (upval)
            -- upvalues: SetGameVotes (upval)
            if #u64 == 0 then
                return
            end

            local v1 = os.clock()
            local v2 = table.concat(u64, ",")
            local current = u77.current

            if v2 == current.key and v1 - current.at < 2 then
                return
            end

            u77.current = {key = v2, at = v1}
            local v3 = {}

            for i, j in u64 do
                if not u146[j] and u73[j] == nil then
                    table.insert(v3, j)
                end
            end

            for k, n in chunkList(v3, 10) do
                (u29((NetworkingGames.GetExperiencesDetails.API(n)))):catch(function()
                    -- Line: 179
                    -- upvalues: n (val), u146 (upval)
                    for i, j in n do
                        u146[j] = true
                    end
                end)
            end

            for m = 1, (math.min(6, #u64)) do
                local u55 = u64[m]

                if u48[u55] == nil then
                    ((myRoduxNetworkingImpl(string.format("%sv1/games/%s/votes", Url.GAME_URL, u55), "GET")):andThen(function(a1)
                        -- Line: 192
                        -- upvalues: u29 (upval), SetGameVotes (upval), u55 (val)
                        local responseBody = a1.responseBody

                        if responseBody ~= nil
                            and responseBody.upVotes ~= nil
                            and responseBody.downVotes ~= nil then
                            local v1 = u29
                            local upVotes = if not (responseBody.upVotes < 0) then
                                responseBody.upVotes
                            else
                                0
                            local downVotes = if not (responseBody.downVotes < 0) then
                                responseBody.downVotes
                            else
                                0

                            v1(SetGameVotes(u55, upVotes, downVotes))
                        end
                    end)):catch(function() -- Line: 204
                    end)
                end
            end
        end,
        v7
    )

    v7 = {u64, u73}
    local u97 = React.useMemo(
        function() -- Line: 209; upvalues: u64 (val), u73 (val)
            local v1
            local v2 = {}

            for i, j in u64 do
                v1 = u73[j]

                if v1 then
                    table.insert(v2, v1)
                end
            end

            return v2
        end,
        v7
    )
    local v8 = {u97}
    local u111 = useSendItemImpressions(
        React.useMemo(
            function() -- Line: 221; upvalues: formatExperienceDetailsForImpressions (upval), u97 (val)
                return formatExperienceDetailsForImpressions(u97)
            end,
            v8
        ),
        2,
        ContentType.Game,
        1,
        "ExperiencesWideCarousel"
    )
    local v9 = {u35, profileId}
    local u125 = React.useCallback(
        function(a1, a2, a3, a4, a5, a6, a7)
            -- Line: 236
            -- upvalues: u35 (val), EventNames (val), profileId (val)
            -- types: a1: string, a2: number, a3: number?, a4: string?, a5: number?, a6: number?, a7: number?
            u35.fireAnalyticsEvent(
                EventNames.ExperienceOpened,
                {
                    row = 1,
                    section = "Experiences",
                    layoutType = "Wide",
                    profileUserId = profileId,
                    experienceId = a1,
                    position = a2,
                    ccu = a3 or 0,
                    votePercentage = a4,
                    upVotes = a5 or 0,
                    downVotes = a6 or 0,
                    visits = a7 or 0,
                }
            )
        end,
        v9
    )
    local useCallback_2 = React.useCallback
    local v10 = {u125, u16, u2, u29, u45, u43, a1.layoutOrder, u97, u48}
    local v11 = useCallback_2(
        function(a1_2, a2, a3)
            -- Line: 265
            -- upvalues: formatExperienceThumbnail (upval), React (upval), GameStats (upval), u48 (val)
            -- upvalues: GameTileView (upval), GameTileViewConfig (upval), u125 (val), u97 (val), u43 (val)
            -- upvalues: AppPage (upval), a1 (val), u29 (val), OpenGameDetails (upval), u45 (val)
            -- types: a2: number
            local v1 = formatExperienceThumbnail(nil, a1_2.rootPlaceId)
            local createElement = React.createElement
            local v2 = {isGridTile = true, gameTileLayoutType = "Wide"}
            local v3 = {playerCount = a1_2.playing or 0}
            v3.totalUpVotes = u48[a1_2.experienceId] and u48[a1_2.experienceId].upVotes
                or 0
            v3.totalDownVotes = u48[a1_2.experienceId] and u48[a1_2.experienceId].downVotes
                or 0
            v2.stats = v3
            local v4 = createElement(GameStats, v2)

            return (React.createElement(
                "Frame",
                {BackgroundTransparency = 1, Size = a3, LayoutOrder = a2},
                {
                    Tile = React.createElement(
                        GameTileView,
                        {
                            isHovered = false,
                            hidePlayButton = true,
                            isContained = false,
                            Size = UDim2.fromScale(1, 1),
                            image = v1,
                            title = a1_2.name,
                            imageAspectRatio = GameTileViewConfig.getImageAspectRatio("Wide"),
                            footerMetadata = v4,
                            onActivated = function()
                                -- Line: 295
                                -- upvalues: u48 (upval), a1_2 (val), u125 (upval), a2 (val), u97 (upval), u43 (upval)
                                -- upvalues: AppPage (upval), a1 (upval), u29 (upval), OpenGameDetails (upval)
                                -- upvalues: u45 (upval)
                                local v1
                                local v2 = u48[a1_2.experienceId]

                                if not v2 then
                                    v1 = nil
                                else
                                    local upVotes = v2.upVotes
                                    local downVotes = v2.downVotes
                                    local v3 = math.max(0, upVotes or 0)
                                    local v4 = v3 + math.max(0, downVotes or 0)
                                    v1 = (if v4 ~= 0 then
                                        (tostring((math.floor(v3 / v4 * 100 + 0.5)))) .. "%"
                                    else
                                        nil)
                                        or nil
                                end

                                u125(a1_2.experienceId, a2, a1_2.playing, v1, v2 and v2.upVotes or 0, v2 and v2.downVotes or 0, 0)

                                local v5 = #u97
                                u43.reportOpenGameDetailFromProfile(a1_2.rootPlaceId, a2, v5, a1_2.experienceId, AppPage.ProfilePlatform, a1.layoutOrder, 1, nil)

                                u29(
                                    OpenGameDetails(
                                        a1_2.experienceId,
                                        u45,
                                        {mountAsFullView = false, showBackButton = true}
                                    )
                                )
                            end,
                        }
                    ),
                }
            )), "EXP_Tile"
        end,
        v10
    )
    local v12 = {u5, u7, u26}
    v9 = React.useCallback(
        function(a1)
            -- Line: 347
            -- upvalues: u26 (val), u27 (val), GameTileViewConfig (upval), u5 (val), u7 (val)
            -- types: a1: number
            if u26 ~= a1 then
                u27(a1)
            end

            return (GameTileViewConfig.getTileHeight(u5, a1, "Wide", false, false, false, u7, nil, nil, nil, nil, nil))
        end,
        v12
    )
    local u177 = React.useCallback(
        function(a1, a2) -- Line: 369; types: a1: number, a2: number
            return (math.max(1, ((math.max(0, a1 - a2 * 2)) - 12) / 2))
        end,
        {}
    )
    local v13 = {u16, u2, u97, u177}

    React.useEffect(
        function() -- Line: 374; upvalues: u16 (val), u177 (val), u2 (val), u97 (val), u22 (val)
            if u16 <= 0 then
                return
            end

            local v1 = u177(u16, u2)
            local v2 = 0

            if #u97 > 2 then
                v2 = math.clamp(60 / (v1 + 12), 0, 0.5)
            end

            u22(v2)
        end,
        v13
    )

    v13 = {u97, u111}
    React.useEffect(
        function() -- Line: 389; upvalues: u97 (val), u111 (val)
            local v1 = #u97

            if v1 > 0 then
                v1 = {}

                for i = 1, (math.min(2, #u97)) do
                    table.insert(v1, i)
                end

                u111(v1)
            end
        end,
        v13
    )

    v13 = {u97}
    React.useEffect(
        function() -- Line: 401; upvalues: u97 (val), u139 (upval), IXPService (upval), u145 (upval)
            if #u97 > 0 and u139 then
                IXPService:LogFlagLinkedUserLayerExposure(u145)
            end
        end,
        v13
    )

    if #u97 == 0 then
        return nil
    end

    local createElement = React.createElement
    v13 = {
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        LayoutOrder = a1.layoutOrder,
    }

    v13[React.Change.AbsoluteSize] = function(a1) -- Line: 417; upvalues: u3 (val), u17 (val)
        u3(a1)
        u17(a1.AbsoluteSize.X)
    end

    local v14 = {
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 16),
            }
        ),
    }
    v14.Header = React.createElement(
        "Frame",
        {
            LayoutOrder = 1,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
        },
        {
            UIPadding = React.createElement(
                "UIPadding",
                {PaddingLeft = UDim.new(0, u2), PaddingRight = UDim.new(0, u2)}
            ),
            Content = React.createElement(
                CollectionHeader,
                {LayoutOrder = 1, hideButton = true, title = v1.title}
            ),
        }
    )
    local createElement_6 = React.createElement
    local v15 = {
        LayoutOrder = 2,
        numColumns = 2,
        columnGap = 12,
        items = u97,
        renderItem = v11,
        getItemHeight = v9,
    }
    v15.fractionalItemAmount = #u97 > 2 and v2 or 0
    v15.sideMargin = u2
    v14.CollectionCarousel = createElement_6(CollectionCarousel, v15)

    return createElement("Frame", v13, v14)
end)