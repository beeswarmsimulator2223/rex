-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.GameTileOverflowMenu
-- Decompile time: 25.17 ms

local UserInputService = game:GetService("UserInputService")
local GameTile = script:FindFirstAncestor("GameTile")
local Parent = GameTile.Parent
local AppBlox = require(Parent.AppBlox)
local CentralOverlay = require(Parent.CentralOverlay)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local Loggers = require(Parent.Loggers)
local React = require(Parent.React)
local Responsive = require(Parent.Responsive)
local RoactServiceTags = require(Parent.RoactServiceTags)
local RoactUtils = require(Parent.RoactUtils)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local SharedFlags = require(Parent.SharedFlags)
local DiscoveryAnalytics = require(Parent.DiscoveryAnalytics)
local Selectors = require(Parent.NavigationRodux).Selectors
local getOverflowMenuSignalStore = AppBlox.getOverflowMenuSignalStore
local OverflowMenu = AppBlox.OverflowMenu
local CloseCentralOverlay = CentralOverlay.Thunks.CloseCentralOverlay
local SetCentralOverlay = CentralOverlay.Actions.SetCentralOverlay
local useTokens = Foundation.Hooks.useTokens
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local AbuseVector = require(Parent.GenericAbuseReporting.AbuseVector)
local OpenDynamicAbuseReport = require(Parent.GenericAbuseReporting.OpenDynamicAbuseReport)
local useLocalization = Localization.Hooks.useLocalization
local flaggedMutedError = Loggers.flaggedMutedError
local useLastInput = Responsive.useLastInput
local RoactNetworking = RoactServiceTags.RoactNetworking
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local CentralOverlayType = RobloxAppEnums.CentralOverlayType
local useRoactService = RobloxAppHooks.useRoactService
local gameTileOverflowMenuAction = DiscoveryAnalytics.Events.gameTileOverflowMenuAction
local activateGameNotInterested = require(GameTile.activateGameNotInterested)
local useGameTileActions = require(GameTile.useGameTileActions)
local useGameTileOverflowMenuFocusNavigation = require(GameTile.useGameTileOverflowMenuFocusNavigation)
local TileOverflowMenuItems = require(GameTile.GameTileConstants).TileOverflowMenuItems
local FFlagUseNavigationSelectors = SharedFlags.FFlagUseNavigationSelectors
local FFlagSignalsNavP3fGameDetails = SharedFlags.FFlagSignalsNavP3fGameDetails
local useSignalState = require(Parent.SignalsReact).useSignalState
local GetLegacyNavigationStore = if not FFlagSignalsNavP3fGameDetails then
    nil
else
    require(Parent.NavigationRodux).GetLegacyNavigationStore
local FFlagLuaAppEnableReportExperience = SharedFlags.FFlagLuaAppEnableReportExperience
local FFlagAddThumbnailSelectorReport = SharedFlags.FFlagAddThumbnailSelectorReport
local FFlagLuaAppContinueSortInstantPlay = SharedFlags.FFlagLuaAppContinueSortInstantPlay
local FFlagLuaAppNotInterestedMobileSnackbar = SharedFlags.FFlagLuaAppNotInterestedMobileSnackbar
local FFlagLuaAppFixExplicitFeedbackConsoleTelemetry = SharedFlags.FFlagLuaAppFixExplicitFeedbackConsoleTelemetry
local FFlagLuaAppEnableNxMRoduxApportioning = SharedFlags.FFlagLuaAppEnableNxMRoduxApportioning
local FFlagLuaAppGameTileNotInterestedDirectAction = SharedFlags.FFlagLuaAppGameTileNotInterestedDirectAction

return React.memo(function(a1)
    -- Line: 91
    -- upvalues: FFlagLuaAppGameTileNotInterestedDirectAction (val), useTokens (val), useLastInput (val)
    -- upvalues: getOverflowMenuSignalStore (val), React (val), FFlagLuaAppEnableNxMRoduxApportioning (val)
    -- upvalues: gameTileOverflowMenuAction (val), FFlagLuaAppFixExplicitFeedbackConsoleTelemetry (val)
    -- upvalues: useGameTileOverflowMenuFocusNavigation (val), useGameTileActions (val)
    -- upvalues: FFlagSignalsNavP3fGameDetails (val), useSignalState (val), GetLegacyNavigationStore (val)
    -- upvalues: useSelector (val), FFlagUseNavigationSelectors (val), Selectors (val), UserInputService (val)
    -- upvalues: OverflowMenu (val), Responsive (val), IconSize (val), useDispatch (val), useRoactService (val)
    -- upvalues: RoactNetworking (val), useLocalization (val), FFlagLuaAppContinueSortInstantPlay (val)
    -- upvalues: FFlagLuaAppEnableReportExperience (val), FFlagLuaAppNotInterestedMobileSnackbar (val)
    -- upvalues: TileOverflowMenuItems (val), activateGameNotInterested (val), SetCentralOverlay (val)
    -- upvalues: CentralOverlayType (val), flaggedMutedError (val), OpenDynamicAbuseReport (val), AbuseVector (val)
    -- upvalues: CloseCentralOverlay (val), FFlagAddThumbnailSelectorReport (val), IconName (val)
    -- types: a1: table
    local u327, u402, v1, v2, v3, v4, v5

    if FFlagLuaAppGameTileNotInterestedDirectAction then
        local v6 = useTokens()
        v4 = useLastInput()
        local menuKey = a1.menuKey
        local v7 = Vector2.new(1, 0)
        local v8 = UDim2.new(1, -v6.Padding.Medium, 0, v6.Padding.Medium)
        local u21 = getOverflowMenuSignalStore()
        local u23 = a1.collectionId or ""
        v5 = {}

        for k, n in a1.availableMenuItems do
            table.insert(v5, k)
        end

        local u39 = table.concat(v5, ",")
        local useCallback = React.useCallback
        v2 = {a1.onMenuOpenChanged, u39}
        local v9 = useCallback(
            function(a1_2) -- Line: 106; upvalues: a1 (val), u39 (val); types: a1_2: boolean
                if a1.onMenuOpenChanged then
                    a1.onMenuOpenChanged(a1_2, u39)
                end
            end,
            v2
        )
        local useCallback_2 = React.useCallback
        local v10 = {}
        local appPage = a1.appPage
        local universeId = a1.universeId
        local contentType = if not FFlagLuaAppEnableNxMRoduxApportioning then nil else a1.contentType
        v10[1] = appPage
        v10[2] = universeId
        v10[3] = u23
        v10[4] = u39
        v10[5] = contentType
        v1 = useCallback_2(
            function(a1_2)
                -- Line: 113
                -- upvalues: a1 (val), u23 (val), u39 (val), FFlagLuaAppEnableNxMRoduxApportioning (upval)
                -- upvalues: gameTileOverflowMenuAction (upval)
                -- types: a1_2: string
                local v1 = {
                    actionType = "GameTileOverflowMenuItemActivated",
                    universeId = a1.universeId,
                    sortId = u23,
                    menuItem = a1_2,
                    availableMenuItems = u39,
                    contentType = if not FFlagLuaAppEnableNxMRoduxApportioning then nil else a1.contentType,
                }
                gameTileOverflowMenuAction(v1, a1.appPage)
            end,
            v10
        )
        v2 = nil

        if not FFlagLuaAppFixExplicitFeedbackConsoleTelemetry then
            v2 = useGameTileOverflowMenuFocusNavigation(menuKey, a1.isSelected, a1.parentRef)
        end

        v10 = useGameTileActions(a1, v1)

        if FFlagLuaAppFixExplicitFeedbackConsoleTelemetry then
            v2 = useGameTileOverflowMenuFocusNavigation(menuKey, a1.isSelected, a1.parentRef, v9)
        end

        local u109 = if not FFlagSignalsNavP3fGameDetails then
            useSelector(function(a1) -- Line: 150; upvalues: FFlagUseNavigationSelectors (upval), Selectors (upval)
                if FFlagUseNavigationSelectors then
                    return Selectors.selectCurrentRoactNavigationRoute(a1).key or ""
                end

                return a1.Navigation.currentRoute.key or ""
            end)
        else
            useSignalState(GetLegacyNavigationStore(false).getCurrentRouteKey)
        local u114 = React.useRef(u109)
        local useEffect = React.useEffect
        v3 = {u109, menuKey, u21.closeMenu}

        useEffect(
            function() -- Line: 159; upvalues: u109 (ref), u114 (val), u21 (val), menuKey (val)
                if u109 ~= u114.current then
                    u21.closeMenu(menuKey)
                end
            end,
            v3
        )

        local useEffect_2 = React.useEffect
        v3 = {a1.menuOpen, a1.isHovered, menuKey, u21.closeMenu}

        useEffect_2(
            function() -- Line: 165; upvalues: a1 (val), UserInputService (upval), u21 (val), menuKey (val)
                local u9 = nil

                if a1.menuOpen then
                    u9 = UserInputService.InputBegan:Connect(function(a1_2, a2)
                        -- Line: 169
                        -- upvalues: a1 (upval), u21 (upval), menuKey (upval)
                        -- types: a1_2: userdata, a2: boolean
                        if a1_2.UserInputType == Enum.UserInputType.MouseButton1
                            and not a1.isHovered then
                            u21.closeMenu(menuKey)
                        end
                    end)
                end

                return function() -- Line: 178; upvalues: u9 (ref)
                    if u9 then
                        u9:Disconnect()
                    end
                end
            end,
            v3
        )

        return (React.createElement(
            OverflowMenu,
            {
                anchorPoint = v7,
                anchorPosition = v8,
                menuItems = v10,
                hasOverflowButton = v4 == Responsive.Input.Pointer,
                shouldShowAnchor = a1.isHovered,
                buttonIconBackgroundStyle = v6.Color.OverMedia.OverMedia_0,
                menuKey = menuKey,
                setFocusRef = v2,
                onMenuOpenChanged = v9,
                buttonIconSize = IconSize.Small,
            }
        ))
    end

    local u198 = useDispatch()
    v4 = useTokens()
    local v11 = useLastInput()
    local u205 = useRoactService(RoactNetworking)
    local u226 = useLocalization({
        notInterested = "Feature.GameDetails.Action.NotInterested",
        whyThisAd = "Feature.GameDetails.Action.WhyThisAd",
        reportAd = "Feature.GameDetails.Action.ReportAd",
        dialogTitle = "Feature.GameDetails.Label.ProvideFeedbackTitle",
        dialogText = "Feature.GameDetails.Message.HelpImproveExperience",
        checkboxListTitle = "Feature.GameDetails.Message.HidingExperienceQuestion",
        tooRepetitive = "Feature.GameDetails.Label.TooRepetitive",
        dontLikeGame = "Feature.GameDetails.Label.DontLikeGame",
        dontLikeImage = "Feature.GameDetails.Label.DontLikeImage",
        inappropriateContent = "Feature.GameDetails.Label.InappropriateContent",
        somethingElse = "Feature.GameDetails.Label.SomethingElse",
        gameDetails = if not FFlagLuaAppContinueSortInstantPlay then nil else "Feature.GameDetails.Action.GameDetails",
        reportExperience = if not FFlagLuaAppEnableReportExperience then nil else "Feature.GameDetails.Action.Report",
        suggestLessOften = if not FFlagLuaAppNotInterestedMobileSnackbar then nil else "Feature.GameDetails.Message.SuggestLessOften",
    })
    local u231 = a1.collectionId or ""
    local menuKey_2 = a1.menuKey
    v5 = Vector2.new(1, 0)
    local v12 = UDim2.new(1, -v4.Padding.Medium, 0, v4.Padding.Medium)
    local u250 = getOverflowMenuSignalStore()
    v1 = nil

    if not FFlagLuaAppFixExplicitFeedbackConsoleTelemetry then
        v1 = useGameTileOverflowMenuFocusNavigation(menuKey_2, a1.isSelected, a1.parentRef)
    end

    v2 = {}

    for i, j in a1.availableMenuItems do
        table.insert(v2, i)
    end

    local u275 = table.concat(v2, ",")
    local useCallback_3 = React.useCallback
    local v13 = {a1.onMenuOpenChanged, u275}
    local v14 = useCallback_3(
        function(a1_2) -- Line: 239; upvalues: a1 (val), u275 (val); types: a1_2: boolean
            if a1.onMenuOpenChanged then
                a1.onMenuOpenChanged(a1_2, u275)
            end
        end,
        v13
    )
    local useCallback_4 = React.useCallback
    local v15 = {}
    local appPage_2 = a1.appPage
    local universeId_2 = a1.universeId
    local contentType_2 = if not FFlagLuaAppEnableNxMRoduxApportioning then nil else a1.contentType
    v15[1] = appPage_2
    v15[2] = universeId_2
    v15[3] = u231
    v15[4] = u275
    v15[5] = contentType_2
    local u304 = useCallback_4(
        function(a1_2)
            -- Line: 246
            -- upvalues: a1 (val), u231 (val), u275 (val), FFlagLuaAppEnableNxMRoduxApportioning (upval)
            -- upvalues: gameTileOverflowMenuAction (upval)
            -- types: a1_2: string
            local v1 = {
                actionType = "GameTileOverflowMenuItemActivated",
                universeId = a1.universeId,
                sortId = u231,
                menuItem = a1_2,
                availableMenuItems = u275,
                contentType = if not FFlagLuaAppEnableNxMRoduxApportioning then nil else a1.contentType,
            }
            gameTileOverflowMenuAction(v1, a1.appPage)
        end,
        v15
    )

    if FFlagLuaAppFixExplicitFeedbackConsoleTelemetry then
        v1 = useGameTileOverflowMenuFocusNavigation(menuKey_2, a1.isSelected, a1.parentRef, v14)
    end

    if not FFlagLuaAppContinueSortInstantPlay then
        u327 = nil
    else
        local useCallback_5 = React.useCallback
        v3 = {a1.onGameDetailsActivated, u304}
        u327 = useCallback_5(
            function() -- Line: 273; upvalues: a1 (val), u304 (val), TileOverflowMenuItems (upval)
                if a1.onGameDetailsActivated then
                    a1.onGameDetailsActivated()
                end

                u304(TileOverflowMenuItems.GameDetails)
            end,
            v3
        )
    end

    local useCallback_6 = React.useCallback
    local v16 = {
        u231,
        u198,
        u226,
        u205,
        u304,
        a1.appPage,
        a1.isSponsored,
        a1.placeId,
        a1.setGameHidden,
        a1.universeId,
    }
    local u359 = useCallback_6(
        function()
            -- Line: 283
            -- upvalues: activateGameNotInterested (upval), a1 (val), u231 (val), u198 (val), u226 (val), u205 (val)
            -- upvalues: u304 (val), TileOverflowMenuItems (upval)
            if activateGameNotInterested({
                appPage = a1.appPage,
                collectionId = u231,
                dispatch = u198,
                isSponsored = a1.isSponsored,
                localizedStrings = u226,
                networking = u205,
                placeId = a1.placeId,
                setGameHidden = a1.setGameHidden,
                universeId = a1.universeId,
            }) then
                u304(TileOverflowMenuItems.NotInterested)
            end
        end,
        v16
    )
    local useCallback_7 = React.useCallback
    local v17 = {}
    local universeId_3 = a1.universeId
    local payerName = a1.payerName
    local sponsoredUserCohort = a1.sponsoredUserCohort
    local contentType_3 = if not FFlagLuaAppEnableNxMRoduxApportioning then nil else a1.contentType
    v17[1] = u198
    v17[2] = universeId_3
    v17[3] = payerName
    v17[4] = sponsoredUserCohort
    v17[5] = contentType_3
    v17[6] = u304
    local u381 = useCallback_7(
        function()
            -- Line: 315
            -- upvalues: u198 (val), SetCentralOverlay (upval), CentralOverlayType (upval), a1 (val)
            -- upvalues: FFlagLuaAppEnableNxMRoduxApportioning (upval), u304 (val), TileOverflowMenuItems (upval)
            local WhyThisAdModal = CentralOverlayType.WhyThisAdModal
            local v1 = {
                universeId = a1.universeId,
                payerName = a1.payerName,
                sponsoredUserCohort = a1.sponsoredUserCohort,
                contentType = if not FFlagLuaAppEnableNxMRoduxApportioning then nil else a1.contentType,
            }

            u198(SetCentralOverlay(WhyThisAdModal, v1))
            u304(TileOverflowMenuItems.WhyThisAd)
        end,
        v17
    )
    local useCallback_8 = React.useCallback
    local v18 = {u198, a1.adId, u304}
    local u391 = useCallback_8(
        function()
            -- Line: 336
            -- upvalues: a1 (val), flaggedMutedError (upval), u198 (val), OpenDynamicAbuseReport (upval)
            -- upvalues: AbuseVector (upval), CloseCentralOverlay (upval), u304 (val), TileOverflowMenuItems (upval)
            if not a1.adId then
                flaggedMutedError("ReportSponsoredAdError", "Report ad clicked without valid target ad id")
                return
            end

            u198(
                OpenDynamicAbuseReport({
                    abuseVector = AbuseVector.AdV2,
                    targetId = a1.adId,
                    onClose = function() -- Line: 345; upvalues: u198 (upval), CloseCentralOverlay (upval)
                        u198(CloseCentralOverlay())
                    end,
                })
            )

            u304(TileOverflowMenuItems.ReportAd)
        end,
        v18
    )

    if not FFlagLuaAppEnableReportExperience then
        u402 = nil
    else
        local useCallback_9 = React.useCallback
        local v19 = {u198, a1.placeId, a1.universeId, u304}
        u402 = useCallback_9(
            function()
                -- Line: 361
                -- upvalues: a1 (val), flaggedMutedError (upval), u198 (val), OpenDynamicAbuseReport (upval)
                -- upvalues: AbuseVector (upval), FFlagAddThumbnailSelectorReport (upval), CloseCentralOverlay (upval)
                -- upvalues: u304 (val), TileOverflowMenuItems (upval)
                if not a1.placeId then
                    flaggedMutedError("ReportExperienceError", "Report experience clicked without valid target place id")
                    return
                end

                local v1 = u198
                local v2 = {
                    abuseVector = AbuseVector.GameTile,
                    targetId = a1.placeId,
                    custom = if not FFlagAddThumbnailSelectorReport then nil else {universeId = a1.universeId},
                    onClose = function() -- Line: 378; upvalues: u198 (upval), CloseCentralOverlay (upval)
                        u198(CloseCentralOverlay())
                    end,
                }

                v1(OpenDynamicAbuseReport(v2))
                u304(TileOverflowMenuItems.ReportExperience)
            end,
            v19
        )
    end

    v18 = React.useMemo(
        function()
            -- Line: 395
            -- upvalues: FFlagLuaAppContinueSortInstantPlay (upval), a1 (val), TileOverflowMenuItems (upval), u226 (val)
            -- upvalues: u327 (val), u359 (val), u381 (val), IconName (upval), u391 (val)
            -- upvalues: FFlagLuaAppEnableReportExperience (upval), u402 (val)
            local v1 = {}

            if FFlagLuaAppContinueSortInstantPlay
                and a1.availableMenuItems[TileOverflowMenuItems.GameDetails] then
                table.insert(
                    v1,
                    {
                        icon = "icons/actions/info",
                        id = TileOverflowMenuItems.GameDetails,
                        text = u226.gameDetails,
                        onActivated = u327,
                    }
                )
            end

            if a1.availableMenuItems[TileOverflowMenuItems.NotInterested] then
                table.insert(
                    v1,
                    {
                        icon = "icons/actions/block",
                        id = TileOverflowMenuItems.NotInterested,
                        text = u226.notInterested,
                        onActivated = u359,
                    }
                )
            end

            if a1.availableMenuItems[TileOverflowMenuItems.WhyThisAd] then
                table.insert(
                    v1,
                    {
                        icon = "icons/actions/info",
                        id = TileOverflowMenuItems.WhyThisAd,
                        text = u226.whyThisAd,
                        onActivated = u381,
                    }
                )
            end

            if a1.availableMenuItems[TileOverflowMenuItems.ReportAd] then
                table.insert(
                    v1,
                    {
                        icon = IconName.Flag,
                        id = TileOverflowMenuItems.ReportAd,
                        text = u226.reportAd,
                        onActivated = u391,
                    }
                )
            end

            if FFlagLuaAppEnableReportExperience
                and a1.availableMenuItems[TileOverflowMenuItems.ReportExperience] then
                table.insert(
                    v1,
                    {
                        icon = IconName.Flag,
                        id = TileOverflowMenuItems.ReportExperience,
                        text = u226.reportExperience,
                        onActivated = u402,
                    }
                )
            end

            return v1
        end,
        {
            if not FFlagLuaAppContinueSortInstantPlay then nil else u327,
            u359,
            u226,
            u381,
            FFlagLuaAppEnableReportExperience and u391 or nil,
            FFlagLuaAppEnableReportExperience and u402 or nil,
            a1.isSponsored,
            a1.availableMenuItems,
        }
    )
    local u493 = if not FFlagSignalsNavP3fGameDetails then
        useSelector(function(a1) -- Line: 464; upvalues: FFlagUseNavigationSelectors (upval), Selectors (upval)
            if FFlagUseNavigationSelectors then
                return Selectors.selectCurrentRoactNavigationRoute(a1).key or ""
            end

            return a1.Navigation.currentRoute.key or ""
        end)
    else
        useSignalState(GetLegacyNavigationStore(false).getCurrentRouteKey)
    local u498 = React.useRef(u493)
    local v20 = {u493, menuKey_2}

    React.useEffect(
        function() -- Line: 473; upvalues: u493 (ref), u498 (val), u250 (val), menuKey_2 (val)
            if u493 ~= u498.current then
                u250.closeMenu(menuKey_2)
            end
        end,
        v20
    )

    local useEffect_4 = React.useEffect
    v20 = {a1.menuOpen, a1.isHovered, menuKey_2}

    useEffect_4(
        function() -- Line: 479; upvalues: a1 (val), UserInputService (upval), u250 (val), menuKey_2 (val)
            local u9 = nil

            if a1.menuOpen then
                u9 = UserInputService.InputBegan:Connect(function(a1_2, a2)
                    -- Line: 482
                    -- upvalues: a1 (upval), u250 (upval), menuKey_2 (upval)
                    -- types: a1_2: userdata, a2: boolean
                    if a1_2.UserInputType == Enum.UserInputType.MouseButton1
                        and not a1.isHovered then
                        u250.closeMenu(menuKey_2)
                    end
                end)
            end

            return function() -- Line: 490; upvalues: u9 (ref)
                if u9 then
                    u9:Disconnect()
                end
            end
        end,
        v20
    )

    return (React.createElement(
        OverflowMenu,
        {
            anchorPoint = v5,
            anchorPosition = v12,
            menuItems = v18,
            hasOverflowButton = v11 == Responsive.Input.Pointer,
            shouldShowAnchor = a1.isHovered,
            buttonIconBackgroundStyle = v4.Color.OverMedia.OverMedia_0,
            menuKey = menuKey_2,
            setFocusRef = v1,
            onMenuOpenChanged = v14,
            buttonIconSize = IconSize.Small,
        }
    ))
end)