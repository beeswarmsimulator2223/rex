-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.SduiGameTile
-- Decompile time: 111.07 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local React = require(Parent.React)
local Responsive = require(Parent.Responsive)
local GetInputModeStore = Responsive.GetInputModeStore
local AppBlox = require(Parent.AppBlox)
local Foundation = require(Parent.Foundation)
local Cryo = require(Parent.Cryo)
local DiscoveryAnalytics = require(Parent.DiscoveryAnalytics)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local localizeStrings = require(Parent.Localization).localizeStrings
local useTokens = Foundation.Hooks.useTokens
local usePreferences = Foundation.Hooks.usePreferences
local gameTileOverflowMenuAction = DiscoveryAnalytics.Events.gameTileOverflowMenuAction
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiBuilder = SduiCoreSystem.SduiBuilder
local SduiErrors = SduiCoreSystem.SduiErrors
local getSduiComponentWrapper = SduiCoreSystem.getSduiComponentWrapper
local SduiSharedContent = require(Parent.SduiSharedContent)
local SduiPlayButton = SduiSharedContent.SduiPlayButton
local SduiTileOverflowMenu = SduiSharedContent.SduiTileOverflowMenu
local SduiParsers = SduiCoreSystem.SduiParsers
local SduiParseHelpers = SduiCoreSystem.SduiParseHelpers
local useUidRefString = SduiCoreSystem.useUidRefString
local findAnalyticsFieldInAncestors = SduiCoreSystem.findAnalyticsFieldInAncestors
local VideoEndReason = require(Parent.VideoUtils).AnalyticsEnums.VideoEndReason
local GameTile = require(Parent.GameTile)
local default = GameTile.HoverTileCoordinator.default
local ZoomAnimatedFrame = GameTile.ZoomAnimatedFrame
local getGameTileHiddenStore = GameTile.getGameTileHiddenStore
local useTriggerGameTileFeedbackCallbacks = require(Parent.GameCollections).useTriggerGameTileFeedbackCallbacks
local getOverflowMenuSignalStore = AppBlox.getOverflowMenuSignalStore
local SduiTile = require(ServerDrivenUi.Content.SduiTile)
local SduiGameVideoThumbnail = require(ServerDrivenUi.Content.SduiGameVideoThumbnail)
local TileHoverShadow = require(ServerDrivenUi.Content.TileHoverShadow)
local SduiGameTileFooter = require(ServerDrivenUi.Content.SduiGameTileFooter)
local SduiHoldToPlay = require(ServerDrivenUi.FocusNavigation.SduiHoldToPlay)
local SduiDefaultTileImage = require(ServerDrivenUi.Content.SduiDefaultTileImage)
local FFlagSduiTileDisableLegacyHover = require(ServerDrivenUi.Flags).FFlagSduiTileDisableLegacyHover
local FFlagEnableGameJoinEarlyAccess = require(Parent.SharedFlags).FFlagEnableGameJoinEarlyAccess
local FFlagLuaAppSduiGameTileFeedback = require(Parent.SharedFlags).FFlagLuaAppSduiGameTileFeedback
local FFlagLuaAppSduiGameTileInteractionFeedback = require(Parent.SharedFlags).FFlagLuaAppSduiGameTileInteractionFeedback
local FFlagSduiFixSearchTelemetry = require(Parent.SharedFlags).FFlagSduiFixSearchTelemetry
local u123 = game:DefineFastFlag("SduiGameTileDisableDefaultPlayButtonOnHover", false)
local FFlagSduiGameTileEnableHoverInVR = require(Parent.SharedFlags).FFlagSduiGameTileEnableHoverInVR
local FFlagSduiGameTileDirectAction = require(Parent.SharedFlags).FFlagSduiGameTileDirectAction
local FFlagLuaAppNotInterestedTileFeedbackButton = require(Parent.SharedFlags).FFlagLuaAppNotInterestedTileFeedbackButton
local FFlagSduiGameTileUseFooterComponentAsDefault = require(Parent.SharedFlags).FFlagSduiGameTileUseFooterComponentAsDefault
local FFlagLuaAppSduiGameTileFooterTrailingComponent = require(Parent.SharedFlags).FFlagLuaAppSduiGameTileFooterTrailingComponent
local FFlagSduiActiveFriendsFooterTreatment = require(Parent.SharedFlags).FFlagSduiActiveFriendsFooterTreatment
local FFlagLuaAppSduiGameTileLaunchData = require(Parent.SharedFlags).FFlagLuaAppSduiGameTileLaunchData
local FFlagLuaAppSduiTileHoverAndFocusThumbnailOverlay = require(Parent.SharedFlags).FFlagLuaAppSduiTileHoverAndFocusThumbnailOverlay
local u160 = nil

if FFlagLuaAppSduiGameTileFeedback then
    u160 = Signals.createSignal(false)
end

return (React.memo(function(a1)
    -- Line: 138
    -- upvalues: useTokens (val), usePreferences (val), FFlagSduiTileDisableLegacyHover (val), React (val)
    -- upvalues: useUidRefString (val), FFlagLuaAppSduiGameTileLaunchData (val), FFlagLuaAppSduiGameTileFeedback (val)
    -- upvalues: u160 (ref), getGameTileHiddenStore (val), Signals (val), SignalsReact (val)
    -- upvalues: FFlagLuaAppNotInterestedTileFeedbackButton (val), FFlagLuaAppSduiGameTileInteractionFeedback (val)
    -- upvalues: useTriggerGameTileFeedbackCallbacks (val), SduiErrors (val), GetInputModeStore (val)
    -- upvalues: SduiParseHelpers (val), VideoEndReason (val), SduiParsers (val), SduiActionType (val)
    -- upvalues: getOverflowMenuSignalStore (val), default (val), FFlagSduiGameTileEnableHoverInVR (val)
    -- upvalues: Responsive (val), gameTileOverflowMenuAction (val), u123 (val), SduiBuilder (val)
    -- upvalues: FFlagSduiFixSearchTelemetry (val), findAnalyticsFieldInAncestors (val), SduiPlayButton (val)
    -- upvalues: FFlagEnableGameJoinEarlyAccess (val), localizeStrings (val), DiscoveryAnalytics (val)
    -- upvalues: SduiHoldToPlay (val), SduiGameTileFooter (val), FFlagSduiGameTileUseFooterComponentAsDefault (val)
    -- upvalues: FFlagSduiActiveFriendsFooterTreatment (val), FFlagLuaAppSduiGameTileFooterTrailingComponent (val)
    -- upvalues: SduiTileOverflowMenu (val), FFlagSduiGameTileDirectAction (val), SduiDefaultTileImage (val)
    -- upvalues: SduiGameVideoThumbnail (val), getSduiComponentWrapper (val), SduiTile (val), Cryo (val)
    -- upvalues: FFlagLuaAppSduiTileHoverAndFocusThumbnailOverlay (val), ZoomAnimatedFrame (val), TileHoverShadow (val)
    local v1, v2, v3, v4, v5, v6, v7
    local v8 = useTokens()
    local v9 = usePreferences()
    local enableLegacyHoverState = not FFlagSduiTileDisableLegacyHover and a1.enableLegacyHoverState
    local videoPlaybackContext = a1.sduiContext.videoPlaybackContext
    local u14 = React.useRef(nil)
    local current = useUidRefString().current
    local universeId = a1.universeId
    local placeId = a1.placeId
    local placeIdOverride = nil
    local u38 = nil
    local u54 = nil

    if FFlagLuaAppSduiGameTileLaunchData then
        placeIdOverride = if a1.placeIdOverride == "" then nil else a1.placeIdOverride
        local launchDataOverride = if a1.launchDataOverride == "" then nil else a1.launchDataOverride
        v1 = {launchDataOverride}
        u38 = React.useMemo(
            function() -- Line: 157; upvalues: launchDataOverride (val)
                if launchDataOverride then
                    return {launchData = launchDataOverride}
                end

                return nil
            end,
            v1
        )
        v1 = {placeId, universeId, placeIdOverride, u38}
        u54 = React.useMemo(
            function() -- Line: 160; upvalues: placeIdOverride (ref), u38 (ref), placeId (val), universeId (val)
                if not placeIdOverride and not u38 then
                    return nil
                end

                return {
                    placeId = placeId,
                    universeId = universeId,
                    placeIdOverride = placeIdOverride,
                    experienceJoinData = u38,
                }
            end,
            v1
        )
    end

    local u58 = React.useRef(nil)
    local useCallback = React.useCallback
    v1 = {a1.setGuiObject}
    local v10 = useCallback(
        function(a1_2) -- Line: 174; upvalues: u58 (val), a1 (val); types: a1_2: userdata?
            u58.current = a1_2

            if a1.setGuiObject then
                a1.setGuiObject(a1_2)
            end
        end,
        v1
    )
    local u82 = nil
    local u98 = nil
    local v11 = nil
    local triggerFeedback = nil

    if FFlagLuaAppSduiGameTileFeedback then
        local v12 = false

        if a1.overflowMenuComponent ~= nil then
            v12 = false

            if a1.collectionId ~= nil then
                v12 = false

                if a1.collectionId ~= "" then
                    v12 = a1.hiddenStateComponent ~= nil
                end
            end
        end

        u82 = v12
        local useMemo_3 = React.useMemo
        v2 = {u82, a1.collectionId, universeId}
        u98 = SignalsReact.useSignalState(
            (useMemo_3(
                function()
                    -- Line: 191
                    -- upvalues: u82 (ref), u160 (upval), getGameTileHiddenStore (upval), a1 (val), Signals (upval)
                    -- upvalues: universeId (val)
                    if not u82 then
                        return u160
                    end

                    local getHiddenGames = (getGameTileHiddenStore(a1.collectionId)).getHiddenGames

                    return Signals.createComputed(function(a1)
                        -- Line: 197
                        -- upvalues: getHiddenGames (val), universeId (upval)
                        return (getHiddenGames(a1))[universeId] == true
                    end)
                end,
                v2
            ))
        )

        if FFlagLuaAppNotInterestedTileFeedbackButton then
            local useMemo_4 = React.useMemo
            local v13 = {u82, a1.collectionId, universeId}
            v11 = SignalsReact.useSignalState(
                (useMemo_4(
                    function()
                        -- Line: 205
                        -- upvalues: u82 (ref), u160 (upval), getGameTileHiddenStore (upval), a1 (val), Signals (upval)
                        -- upvalues: universeId (val)
                        if not u82 then
                            return u160
                        end

                        local getFeedbackOpeners = (getGameTileHiddenStore(a1.collectionId)).getFeedbackOpeners

                        return Signals.createComputed(function(a1)
                            -- Line: 211
                            -- upvalues: getFeedbackOpeners (val), universeId (upval)
                            return (getFeedbackOpeners(a1))[tostring(universeId)] ~= nil
                        end)
                    end,
                    v13
                ))
            )
        end

        triggerFeedback = a1.sduiContext.dependencies.triggerFeedback
    end

    local u120 = React.useRef(false)
    local v14 = React.useCallback(
        function(a1) -- Line: 223; upvalues: u120 (val); types: a1: boolean
            u120.current = a1
        end,
        {}
    )
    v2 = nil
    local u135 = nil

    if FFlagLuaAppSduiGameTileInteractionFeedback then
        local v15
        v3, v15 = useTriggerGameTileFeedbackCallbacks(triggerFeedback)
        v2 = v3
        u135 = v15
    end

    local useCallback_3 = React.useCallback
    local v16 = {}
    local onActivated = a1.onActivated
    local sduiContext = a1.sduiContext
    local analyticsContext = a1.analyticsContext
    local componentConfig = a1.componentConfig
    v16[1] = onActivated
    v16[2] = sduiContext
    v16[3] = analyticsContext
    v16[4] = placeId
    v16[5] = universeId
    v16[6] = componentConfig
    v16[7] = videoPlaybackContext
    v16[8] = if not FFlagLuaAppSduiGameTileInteractionFeedback then nil else u135
    v16[9] = if not FFlagLuaAppSduiGameTileLaunchData then nil else u54
    v3 = useCallback_3(
        function()
            -- Line: 231
            -- upvalues: a1 (val), SduiErrors (upval), GetInputModeStore (upval), SduiParseHelpers (upval), u120 (val)
            -- upvalues: videoPlaybackContext (val), VideoEndReason (upval), universeId (val), SduiParsers (upval)
            -- upvalues: SduiActionType (upval), FFlagLuaAppSduiGameTileLaunchData (upval), u54 (ref), placeId (val)
            -- upvalues: FFlagLuaAppSduiGameTileInteractionFeedback (upval), u135 (ref)
            a1.sduiContext.dependencies.logger.reportCounter(
                SduiErrors.SduiCounterName.GameTileActivated,
                {name = GetInputModeStore(false).getLastInputType(false)},
                true
            )

            local function logFailure(a1_2)
                -- Line: 236
                -- upvalues: SduiParseHelpers (upval), a1 (upval), SduiErrors (upval), GetInputModeStore (upval)
                local v1 = SduiParseHelpers.stringifyValue(a1.componentConfig)
                a1.sduiContext.dependencies.logger.reportError(
                    SduiErrors.SduiErrorType.FailedToExecuteAction,
                    {
                        componentType = "GameTile",
                        message = ("Error executing GameTile.onActivated error: '%*' config: %*"):format(if not a1_2 then "" else SduiParseHelpers.stringifyValue(a1_2), v1),
                        name = GetInputModeStore(false).getLastInputType(false),
                    },
                    a1.sduiContext.appPage
                )
            end

            local success, err = pcall(function()
                -- Line: 246
                -- upvalues: u120 (upval), videoPlaybackContext (upval), VideoEndReason (upval), universeId (upval)
                -- upvalues: a1 (upval), SduiParsers (upval), SduiActionType (upval)
                -- upvalues: FFlagLuaAppSduiGameTileLaunchData (upval), u54 (upval), placeId (upval), SduiErrors (upval)
                -- upvalues: GetInputModeStore (upval), logFailure (val)
                if u120.current then
                    a1.sduiContext.dependencies.logger.reportCounter(
                        SduiErrors.SduiCounterName.GameTileActivatedWhenDisabled,
                        {name = GetInputModeStore(false).getLastInputType(false)}
                    )
                    return
                end

                if videoPlaybackContext then
                    local v1 = universeId
                    videoPlaybackContext.videoPlaybackCoordinator:reset(VideoEndReason.TileClicked, nil, v1, nil)
                end

                if a1.onActivated then
                    a1.onActivated()
                    return
                end

                local safeParseCallback = SduiParsers.safeParseCallback
                local v2 = {actionType = SduiActionType.OpenGameDetails}
                v2.actionParams = if not FFlagLuaAppSduiGameTileLaunchData or not u54 then
                    {placeId = placeId, universeId = universeId}
                else
                    u54
                local v3 = safeParseCallback(v2, a1.sduiContext, a1.analyticsContext)

                if not v3 then
                    logFailure("Callback is nil after parsing")
                    return
                end

                a1.sduiContext.dependencies.logger.reportCounter(
                    SduiErrors.SduiCounterName.GameTileActivatedExecuteCallback,
                    {name = GetInputModeStore(false).getLastInputType(false)},
                    true
                )

                v3()
            end)

            if not success then
                logFailure(err)
            end

            if FFlagLuaAppSduiGameTileInteractionFeedback and u135 then
                u135()
            end
        end,
        v16
    )
    local u205, u206 = React.useState(false)
    local u210, u211 = React.useState(false)
    local useCallback_4 = React.useCallback
    local v17 = {a1.setCustomConditionState}
    local v18 = useCallback_4(
        function() -- Line: 316; upvalues: u206 (val), a1 (val)
            u206(true)

            if a1.setCustomConditionState then
                a1.setCustomConditionState("selected", true)
            end
        end,
        v17
    )
    local useCallback_5 = React.useCallback
    local v19 = {a1.setCustomConditionState}
    local u225 = useCallback_5(
        function() -- Line: 323; upvalues: u206 (val), a1 (val)
            u206(false)

            if a1.setCustomConditionState then
                a1.setCustomConditionState("selected", false)
            end
        end,
        v19
    )

    if FFlagLuaAppSduiGameTileFeedback then
        local v20 = {u98, current, u225}
        React.useEffect(
            function()
                -- Line: 331
                -- upvalues: u98 (ref), getOverflowMenuSignalStore (upval), current (val), u225 (val)
                if u98 then
                    getOverflowMenuSignalStore().closeMenu(current)
                    u225()
                end
            end,
            v20
        )
    end

    local u252 = React.useRef(0)

    if u210 == false then
        u252.current = 0
    end

    local default_2 = default.default
    local v21 = {current}
    local u265 = React.useCallback(
        function()
            -- Line: 356
            -- upvalues: u252 (val), current (val), FFlagSduiGameTileEnableHoverInVR (upval), GetInputModeStore (upval)
            -- upvalues: Responsive (upval), default_2 (val)
            if u252.current == 0 and current then
                if if not FFlagSduiGameTileEnableHoverInVR then
                    (GetInputModeStore(false).getLastInputType(false))
                        == Responsive.Input.Pointer
                else
                    (GetInputModeStore(false).getPreferredInputType(false))
                        == Responsive.Input.Pointer then
                    default_2:requestHover(current)
                end
            end

            u252.current = u252.current + 1
        end,
        v21
    )
    local v22 = {current}
    local u271 = React.useCallback(
        function() -- Line: 371; upvalues: u252 (val), current (val), default_2 (val)
            u252.current = u252.current - 1

            if u252.current < 0 then
                u252.current = 0
            end

            if u252.current == 0 and current then
                default_2:cancelHover(current)
            end
        end,
        v22
    )
    local useEffect_2 = React.useEffect
    local v23 = {current, a1.setCustomConditionState}

    useEffect_2(
        function()
            -- Line: 381
            -- upvalues: current (val), u210 (val), default_2 (val), u211 (val), a1 (val), u252 (val)
            local u0 = current
            local u1 = u210
            local u9 = default_2.changed:connect(function(a1_2)
                -- Line: 385
                -- upvalues: current (upval), u211 (upval), a1 (upval), u1 (ref)
                local v1 = a1_2 == current
                u211(v1)

                if a1.setCustomConditionState and v1 ~= u1 then
                    a1.setCustomConditionState("hovered", v1)
                end

                u1 = v1
            end)

            return function() -- Line: 394; upvalues: default_2 (upval), u0 (val), u252 (upval), u9 (ref)
                default_2:cancelHover(u0)

                u252.current = 0

                if u9 ~= nil then
                    u9:disconnect()
                end
            end
        end,
        v23
    )

    local u300 = nil
    v22 = nil

    if FFlagLuaAppSduiGameTileFeedback then
        local useCallback_8 = React.useCallback
        v4 = {universeId, a1.collectionId, a1.sduiContext.appPage}
        u300 = useCallback_8(
            function(a1_2)
                -- Line: 407
                -- upvalues: gameTileOverflowMenuAction (upval), universeId (val), a1 (val)
                -- types: a1_2: boolean
                gameTileOverflowMenuAction(
                    {
                        universeId = universeId,
                        sortId = a1.collectionId,
                        actionType = if not a1_2 then "GameTileOverflowMenuOpened" else "GameTileOverflowMenuClosed",
                    },
                    a1.sduiContext.appPage
                )
            end,
            v4
        )
        local useCallback_9 = React.useCallback
        v4 = {
            triggerFeedback,
            current,
            a1.sduiContext.appPage,
            a1.collectionId,
            u300,
            universeId,
        }
        v22 = useCallback_9(
            function()
                -- Line: 418
                -- upvalues: getOverflowMenuSignalStore (upval), triggerFeedback (ref), current (val), a1 (val)
                -- upvalues: universeId (val), u300 (ref)
                local v1 = getOverflowMenuSignalStore()

                if triggerFeedback and not v1.getIsMenuOpen(current) then
                    triggerFeedback(
                        "TileLongPress",
                        "Press",
                        a1.sduiContext.appPage or "Unknown",
                        {universeId = universeId, sortId = a1.collectionId}
                    )
                end

                v1.openMenu(current)
                u300(false)
            end,
            v4
        )
    end

    v4 = {u210}
    local u326 = React.useCallback(
        function() -- Line: 441; upvalues: u210 (val), default_2 (val)
            if u210 then
                default_2:reset()
            end
        end,
        v4
    )
    local useMemo_5 = React.useMemo
    local v24 = {}
    local enableLegacyHoverState_2 = a1.enableLegacyHoverState
    local ctaButtonComponent = a1.ctaButtonComponent
    local analyticsContext_2 = a1.analyticsContext
    local sduiContext_2 = a1.sduiContext
    local enableUiBloxButton = a1.enableUiBloxButton
    local openGameDetailsOnPurchaseRequired = a1.openGameDetailsOnPurchaseRequired
    local disableDefaultPlayButtonOnHover = if not u123 then nil else a1.disableDefaultPlayButtonOnHover
    v24[1] = u210
    v24[2] = enableLegacyHoverState_2
    v24[3] = universeId
    v24[4] = placeId
    v24[5] = ctaButtonComponent
    v24[6] = analyticsContext_2
    v24[7] = sduiContext_2
    v24[8] = u326
    v24[9] = enableUiBloxButton
    v24[10] = openGameDetailsOnPurchaseRequired
    v24[11] = disableDefaultPlayButtonOnHover
    v24[12] = if not FFlagLuaAppSduiGameTileLaunchData then nil else placeIdOverride
    v24[13] = if not FFlagLuaAppSduiGameTileLaunchData then nil else u38
    v24[14] = if not FFlagLuaAppSduiGameTileLaunchData then nil else u54
    local u452 = useMemo_5(
        function()
            -- Line: 448
            -- upvalues: a1 (val), u210 (val), u123 (upval), SduiBuilder (upval), universeId (val), placeId (val)
            -- upvalues: FFlagSduiFixSearchTelemetry (upval), findAnalyticsFieldInAncestors (upval)
            -- upvalues: FFlagSduiTileDisableLegacyHover (upval), React (upval), SduiPlayButton (upval)
            -- upvalues: FFlagLuaAppSduiGameTileLaunchData (upval), placeIdOverride (ref), u38 (ref), u54 (ref)
            -- upvalues: FFlagEnableGameJoinEarlyAccess (upval), u326 (val), localizeStrings (upval)
            local v1

            if a1.ctaButtonComponent then
                return a1.ctaButtonComponent
            end

            if not u210 then
                return nil
            end

            if u123 and a1.disableDefaultPlayButtonOnHover then
                return nil
            end

            local buildAnalyticsContext = SduiBuilder.buildAnalyticsContext
            local analyticsContext = a1.analyticsContext
            local v2 = {
                universeId = universeId,
                placeId = placeId,
                eventContext = if not FFlagSduiFixSearchTelemetry then
                    "ExperienceTile"
                else
                    findAnalyticsFieldInAncestors("eventContext", a1.analyticsContext, "ExperienceTile"),
                referralSource = a1.sduiContext.appPage,
            }
            local v3 = buildAnalyticsContext(
                {},
                analyticsContext,
                v2
            )

            if not FFlagSduiTileDisableLegacyHover and a1.enableLegacyHoverState then
                local createElement = React.createElement
                v1 = SduiPlayButton
                v2 = {
                    buttonSize = "Medium",
                    fillBehavior = "Fill",
                    isPlayableWhenLoading = true,
                    preferSecondaryPlayButton = true,
                    universeId = universeId,
                }
                v2.placeId = if not FFlagLuaAppSduiGameTileLaunchData then
                    placeId
                else
                    if not placeIdOverride then placeId else placeIdOverride
                v2.rootPlaceId = if not FFlagLuaAppSduiGameTileLaunchData then
                    nil
                else
                    if not placeIdOverride then nil else placeId
                v2.experienceJoinData = if not FFlagLuaAppSduiGameTileLaunchData then nil else u38
                v2.openGameDetailsActionParams = if not FFlagLuaAppSduiGameTileLaunchData then nil else u54
                v2.sduiContext = a1.sduiContext
                v2.analyticsContext = v3
                v2.enableEarlyAccessState = if not FFlagEnableGameJoinEarlyAccess then nil else false
                v2.onActivatedEffect = u326
                v2.enableUiBloxButton = if a1.enableUiBloxButton == nil then
                    true
                else
                    a1.enableUiBloxButton
                v2.openGameDetailsOnPurchaseRequired = if a1.openGameDetailsOnPurchaseRequired == nil then
                    true
                else
                    a1.openGameDetailsOnPurchaseRequired

                return createElement(v1, v2)
            end

            v1 = localizeStrings(
                a1.sduiContext.dependencies.localization,
                {Join = "Common.VisitGame.Label.Play"}
            )
            local createElement_2 = React.createElement
            local v4 = SduiPlayButton
            local v5 = {
                hidePlayableIcon = true,
                height = 40,
                buttonSize = "Medium",
                hideOptionalText = true,
                isPlayableWhenLoading = true,
                preferSecondaryPlayButton = true,
                universeId = universeId,
            }
            v5.placeId = if not FFlagLuaAppSduiGameTileLaunchData then
                placeId
            else
                if not placeIdOverride then placeId else placeIdOverride
            v5.rootPlaceId = if not FFlagLuaAppSduiGameTileLaunchData then
                nil
            else
                if not placeIdOverride then nil else placeId
            v5.experienceJoinData = if not FFlagLuaAppSduiGameTileLaunchData then nil else u38
            v5.openGameDetailsActionParams = if not FFlagLuaAppSduiGameTileLaunchData then nil else u54
            v5.sduiContext = a1.sduiContext
            v5.playableText = v1.Join
            v5.width = UDim.new(0, 60)
            v5.analyticsContext = v3
            v5.enableEarlyAccessState = if not FFlagEnableGameJoinEarlyAccess then nil else false
            v5.onActivatedEffect = u326
            v5.enableUiBloxButton = if a1.enableUiBloxButton == nil then
                true
            else
                a1.enableUiBloxButton
            v5.openGameDetailsOnPurchaseRequired = if a1.openGameDetailsOnPurchaseRequired == nil then
                true
            else
                a1.openGameDetailsOnPurchaseRequired

            return createElement_2(v4, v5)
        end,
        v24
    )

    if not FFlagSduiTileDisableLegacyHover then
        local useCallback_11 = React.useCallback
        v5 = {u452, u265, u271, a1.enableLegacyHoverState}
        v4 = useCallback_11(
            function(a1_2, a2, a3)
                -- Line: 551
                -- upvalues: a1 (val), React (upval), u265 (val), u271 (val), u14 (val), u452 (val)
                -- types: a1_2: number, a2: userdata, a3: number
                if a1.enableLegacyHoverState then
                    return React.createElement(
                        "Frame",
                        {
                            AutomaticSize = Enum.AutomaticSize.Y,
                            Position = UDim2.new(0, -a1_2, 0, -a1_2),
                            Size = UDim2.new(1, a1_2 * 2, 0, 0),
                            BackgroundColor3 = a2,
                            BorderSizePixel = 0,
                            BackgroundTransparency = 0,
                            [React.Event.MouseEnter] = u265,
                            [React.Event.MouseLeave] = u271,
                            ["ref"] = u14,
                        },
                        {
                            UIListLayout = React.createElement(
                                "UIListLayout",
                                {
                                    FillDirection = Enum.FillDirection.Horizontal,
                                    HorizontalFlex = Enum.UIFlexAlignment.Fill,
                                }
                            ),
                            UIPadding = React.createElement(
                                "UIPadding",
                                {
                                    PaddingLeft = UDim.new(0, a1_2),
                                    PaddingRight = UDim.new(0, a1_2),
                                    PaddingBottom = UDim.new(0, a1_2),
                                    PaddingTop = UDim.new(0, a1_2 * 2),
                                }
                            ),
                            UICorner = React.createElement(
                                "UICorner",
                                {CornerRadius = UDim.new(0, a3)}
                            ),
                            ctaButtonComponent = u452,
                        }
                    )
                end

                return nil
            end,
            v5
        )
    else
        v4 = nil
    end

    v24 = nil

    if u205 then
        if a1.focusNavActionsComponent then
            v24 = React.cloneElement(
                a1.focusNavActionsComponent,
                {extraLocalProps = {guiObject = u58.current}}
            )
        elseif not a1.disableHoldToPlay then
            v5 = SduiBuilder.buildAnalyticsContext(
                {},
                a1.analyticsContext,
                {
                    eventContext = DiscoveryAnalytics.Constants.Context.HoldToPlayLauncher,
                    referralSource = a1.sduiContext.appPage,
                }
            )
            v24 = React.createElement(
                SduiHoldToPlay,
                {
                    sduiContext = a1.sduiContext,
                    analyticsContext = v5,
                    universeId = universeId,
                    placeId = a1.placeId,
                    placeIdOverride = if not FFlagLuaAppSduiGameTileLaunchData then nil else placeIdOverride,
                    experienceJoinData = if not FFlagLuaAppSduiGameTileLaunchData then nil else u38,
                    guiObject = u58.current,
                    setDisabledForHold = v14,
                }
            )
        end
    end

    local useMemo_6 = React.useMemo
    local v25 = {}
    local ageRatingText = a1.ageRatingText
    local disableDefaultFooterLogic = a1.disableDefaultFooterLogic
    local footerComponent = a1.footerComponent
    local useFooterComponentAsDefault = if not FFlagSduiGameTileUseFooterComponentAsDefault then
        nil
    else
        a1.useFooterComponentAsDefault
    local sduiContext_3 = a1.sduiContext
    local analyticsContext_4 = a1.analyticsContext
    local ratingText = a1.ratingText
    local playerCount = a1.playerCount
    local metadataFontStyle = a1.metadataFontStyle
    local activeFriendsFooterComponent = if not FFlagSduiActiveFriendsFooterTreatment then
        nil
    else
        a1.activeFriendsFooterComponent
    v25[1] = u210
    v25[2] = u205
    v25[3] = universeId
    v25[4] = placeId
    v25[5] = ageRatingText
    v25[6] = disableDefaultFooterLogic
    v25[7] = footerComponent
    v25[8] = useFooterComponentAsDefault
    v25[9] = sduiContext_3
    v25[10] = analyticsContext_4
    v25[11] = ratingText
    v25[12] = playerCount
    v25[13] = metadataFontStyle
    v25[14] = activeFriendsFooterComponent
    local u667 = useMemo_6(
        function()
            -- Line: 614
            -- upvalues: a1 (val), React (upval), SduiGameTileFooter (upval), u210 (val), u205 (val)
            -- upvalues: FFlagSduiGameTileUseFooterComponentAsDefault (upval), universeId (val), placeId (val)
            -- upvalues: FFlagSduiActiveFriendsFooterTreatment (upval)
            if a1.disableDefaultFooterLogic then
                return a1.footerComponent
            end

            return React.createElement(
                SduiGameTileFooter,
                {
                    isHovered = u210,
                    isSelected = u205,
                    ageRatingText = a1.ageRatingText,
                    footerComponent = a1.footerComponent,
                    useFooterComponentAsDefault = if not FFlagSduiGameTileUseFooterComponentAsDefault then
                        nil
                    else
                        a1.useFooterComponentAsDefault,
                    sduiContext = a1.sduiContext,
                    universeId = universeId,
                    placeId = placeId,
                    analyticsContext = a1.analyticsContext,
                    ratingText = a1.ratingText,
                    playerCount = a1.playerCount,
                    metadataFontStyle = a1.metadataFontStyle,
                    activeFriendsFooterComponent = if not FFlagSduiActiveFriendsFooterTreatment then
                        nil
                    else
                        a1.activeFriendsFooterComponent,
                }
            )
        end,
        v25
    )
    local v26 = nil

    if FFlagLuaAppSduiGameTileFooterTrailingComponent then
        local useMemo_7 = React.useMemo
        v6 = {a1.footerTrailingComponent, u667}
        v26 = useMemo_7(
            function() -- Line: 658; upvalues: a1 (val), u667 (val), React (upval)
                if not a1.footerTrailingComponent then
                    return u667
                end

                return React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        AutomaticSize = Enum.AutomaticSize.Y,
                        Size = UDim2.fromScale(1, 0),
                    },
                    {
                        UIListLayout = React.createElement(
                            "UIListLayout",
                            {
                                FillDirection = Enum.FillDirection.Vertical,
                                SortOrder = Enum.SortOrder.Name,
                                HorizontalFlex = Enum.UIFlexAlignment.Fill,
                            }
                        ),
                        ["1_Footer"] = u667,
                        ["2_FooterTrailing"] = a1.footerTrailingComponent,
                    }
                )
            end,
            v6
        )
    end

    v25 = nil

    if FFlagLuaAppSduiGameTileFeedback and u82 and a1.overflowMenuComponent and not u98 then
        v25 = React.createElement(
            SduiTileOverflowMenu,
            {
                debugName = "SduiGameTile.OverflowMenu",
                zIndex = 5,
                componentConfig = a1.overflowMenuComponent,
                directActionComponentConfig = if not FFlagSduiGameTileDirectAction then nil else a1.directActionComponent,
                isHovered = u210,
                isSelected = u205,
                menuKey = current,
                onMenuOpenChanged = u300,
                parentRef = u58,
                sduiContext = a1.sduiContext,
            }
        )
    end

    local v27 = nil

    if a1.videoPlayer and (if not FFlagLuaAppSduiGameTileFeedback then true else not u98) then
        local cornerRadius = a1.cornerRadius or v8.Radius.Medium
        local imageComponent = a1.imageComponent

        if not a1.imageComponent and a1.image ~= nil then
            imageComponent = React.createElement(
                SduiDefaultTileImage,
                {
                    image = a1.image,
                    thumbnailBackgroundStyle = a1.thumbnailBackgroundStyle,
                    isContained = a1.isContained,
                    cardCornerRadius = cornerRadius,
                }
            )
        end

        v27 = React.createElement(
            SduiGameVideoThumbnail,
            {
                sduiContext = a1.sduiContext,
                analyticsContext = a1.analyticsContext,
                videoPlayer = a1.videoPlayer,
                imageComponent = imageComponent,
                universeId = universeId,
                placeId = placeId,
                cornerRadius = cornerRadius,
                isHovered = u210,
                isSelected = u205,
                playbackCandidateRef = u58,
            }
        )
    end

    if not FFlagLuaAppSduiGameTileFeedback or not u98 or not a1.hiddenStateComponent then
        local createElement_7 = React.createElement
        local join = Cryo.Dictionary.join
        v7 = {
            testId = "--sdui-game-tile",
            ctaButtonComponent = u452,
            onMouseEnter = u265,
            onMouseLeave = u271,
            onSelectionGained = v18,
            onSelectionLost = u225,
        }
        v7.onGuiStateChanged = if not FFlagLuaAppSduiGameTileInteractionFeedback then nil else v2
        v7.renderLegacyHoverState = if not FFlagSduiTileDisableLegacyHover then v4 else nil
        v7.isHovered = u210
        v7.isSelected = if not FFlagLuaAppSduiTileHoverAndFocusThumbnailOverlay then nil else u205
        v7.imageComponent = if not v27 then a1.imageComponent else v27
        v7.setGuiObject = v10
        v7.onActivated = v3
        v7.onTouchLongPress = if not FFlagLuaAppSduiGameTileFeedback then
            nil
        else
            if not v25 then nil else v22
        v7.thumbnailOverflowMenuComponent = if not FFlagLuaAppSduiGameTileFeedback then nil else v25
        v7.focusNavActionsComponent = v24
        v7.footerComponent = if not FFlagLuaAppSduiGameTileFooterTrailingComponent then u667 else v26
        v6 = createElement_7(SduiTile, join(a1, v7))
    else
        local v28 = React.createElement(
            getSduiComponentWrapper(a1.hiddenStateComponent),
            {
                debugName = "SduiGameTile.HiddenState",
                componentConfig = a1.hiddenStateComponent,
                extraLocalProps = {
                    parentRef = u58,
                    canGiveFeedback = if not FFlagLuaAppNotInterestedTileFeedbackButton then nil else v11,
                },
                sduiContext = a1.sduiContext,
            }
        )
        v6 = React.createElement(
            SduiTile,
            {
                isDisabled = true,
                isHovered = false,
                selectable = false,
                testId = "--sdui-game-tile",
                anchorPoint = a1.anchorPoint,
                automaticSize = a1.automaticSize,
                backgroundColor3 = a1.backgroundColor3,
                backgroundStyle = a1.backgroundStyle,
                containmentPadding = a1.containmentPadding,
                cornerRadius = a1.cornerRadius,
                imageAspectRatio = a1.imageAspectRatio,
                imageComponent = v28,
                isContained = a1.isContained,
                layoutOrder = a1.layoutOrder,
                onMouseEnter = u265,
                onMouseLeave = u271,
                position = a1.position,
                sduiContext = a1.sduiContext,
                selectionOrder = a1.selectionOrder,
                setGuiObject = v10,
                size = a1.size,
                zIndex = a1.zIndex,
            }
        )
    end

    if not enableLegacyHoverState then
        return v6
    end

    local XSmall = v8.Gap.XSmall
    local createElement_8 = React.createElement
    local v29 = {
        isZoomEnabled = u210 and (if not FFlagLuaAppSduiGameTileFeedback then true else not u98),
        expansionOffsetX = XSmall * 2,
        expansionOffsetTop = XSmall,
        expansionOffsetBottom = XSmall,
        reducedMotion = v9.reducedMotion,
    }
    v7 = {}
    v7.HoverShadow = if not u210
        or not (if not FFlagLuaAppSduiGameTileFeedback then true else not u98) or not u14 then
        nil
    else
        React.createElement(
            TileHoverShadow,
            {
                contentRef = u14,
                hoverPadding = a1.containmentPadding,
                containmentPadding = a1.containmentPadding,
            }
        )
    v7.Tile = v6

    return (createElement_8(ZoomAnimatedFrame, v29, v7))
end))