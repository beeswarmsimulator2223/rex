-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceDetailsPrompt.InExperienceDetailsPrompt.Features.InExperienceDetailsPromptContainer
-- Decompile time: 16.87 ms

local ContextActionService = game:GetService("ContextActionService")
local Parent = script:FindFirstAncestor("InExperienceDetailsPrompt").Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local DataHydration = require(Parent.DataHydration)
local Game = DataHydration.Game
local VotesUtils = Game.VotesUtils
local EnumGameDetailErrorTypes = require(Parent.DiscoveryTypes).EnumGameDetailErrorTypes
local DiscoveryAnalytics = require(Parent.DiscoveryAnalytics)
local fireInExperienceDetailsPromptClosedEvent = DiscoveryAnalytics.Events.fireInExperienceDetailsPromptClosedEvent
local fireInExperienceDetailsPromptPlayButtonClickedEvent = DiscoveryAnalytics.Events.fireInExperienceDetailsPromptPlayButtonClickedEvent
local fireInExperienceDetailsPromptLoadedEvent = DiscoveryAnalytics.Events.fireInExperienceDetailsPromptLoadedEvent
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local InExperienceDetailsPrompt = require(script.Parent.InExperienceDetailsPrompt)
local FFlagLuaAppIedpOverlayAndNavigationFix = require(Parent.SharedFlags).FFlagLuaAppIedpOverlayAndNavigationFix
local FFlagLuaAppIedpFixPlayButton = require(Parent.SharedFlags).FFlagLuaAppIedpFixPlayButton
local u58 = if not FFlagLuaAppIedpOverlayAndNavigationFix then nil else "InExperienceDetailsPromptClose"

local function getGameDetailErrorType(a1, a2)
    -- Line: 43
    -- upvalues: DataHydration (val), EnumGameDetailErrorTypes (val)
    if a1 == DataHydration.DataStatus.Failed then
        return EnumGameDetailErrorTypes.NetworkError
    end

    if a2 and a2.isUnavailable == true then
        return EnumGameDetailErrorTypes.ExperienceUnavailable
    end

    return nil
end

return function(a1)
    -- Line: 58
    -- upvalues: Game (val), SignalsReact (val), DataHydration (val), EnumGameDetailErrorTypes (val), useFocusRoot (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), React (val), fireInExperienceDetailsPromptClosedEvent (val)
    -- upvalues: fireInExperienceDetailsPromptPlayButtonClickedEvent (val), FFlagLuaAppIedpOverlayAndNavigationFix (val)
    -- upvalues: u58 (val), DiscoveryEventErrorLogger (val), ContextActionService (val)
    -- upvalues: fireInExperienceDetailsPromptLoadedEvent (val), InExperienceDetailsPrompt (val), VotesUtils (val)
    -- upvalues: FFlagLuaAppIedpFixPlayButton (val)
    -- types: a1: table
    local v1 = Game.getGameInfoStore(false)
    local v2 = Game.getAgeRecommendationStore(false)
    local v3 = Game.getPlayabilityStore(false)
    local v4 = Game.getVotesStore(false)
    local v5 = v1.getAndFetchGameInfo(a1.universeId)
    local v6 = v2.getAndFetchAgeRecommendation(a1.universeId)
    local v7 = v3.getAndFetchPlayability(a1.universeId)
    local v8 = v4.getAndFetchVote(a1.universeId)
    local v9 = SignalsReact.useSignalState(v5.data)
    local v10 = SignalsReact.useSignalState(v6.data)
    local u40 = SignalsReact.useSignalState(v7.data)
    local v11 = SignalsReact.useSignalState(v8.data)
    local u48 = SignalsReact.useSignalState(v5.status)
    local u52 = SignalsReact.useSignalState(v7.status)
    local u57 = if not v9 or not v9.rootPlaceId then nil else tonumber(v9.rootPlaceId)
    local NetworkError = if u48 ~= DataHydration.DataStatus.Failed then
        if not v9 then
            nil
        else
            if v9.isUnavailable ~= true then nil else EnumGameDetailErrorTypes.ExperienceUnavailable
    else
        EnumGameDetailErrorTypes.NetworkError
    local v12 = useFocusRoot({
        isIsolated = true,
        isAutoFocusRoot = true,
        surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
    })
    local useCallback = React.useCallback
    local v13 = {
        a1.onClose,
        u57,
        a1.universeId,
        u48,
        u52,
        u40,
        NetworkError,
        a1.onJoin,
    }
    local v14 = useCallback(
        function()
            -- Line: 88
            -- upvalues: a1 (val), u57 (val), fireInExperienceDetailsPromptClosedEvent (upval), u48 (val)
            -- upvalues: DataHydration (upval), u52 (val), u40 (val), NetworkError (val)
            -- upvalues: fireInExperienceDetailsPromptPlayButtonClickedEvent (upval)
            if a1.onJoin then
                a1.onJoin(u57)
            end

            if u57 then
                local v1 = fireInExperienceDetailsPromptClosedEvent
                local v2 = {
                    targetUniverseId = a1.universeId,
                    targetRootPlaceId = u57,
                    closeReason = Enum.PromptExperienceDetailsResult.TeleportAttempted.Name,
                }
                local v3 = false

                if u48 ~= DataHydration.DataStatus.NotReady then
                    v3 = u52 ~= DataHydration.DataStatus.NotReady
                end

                v2.isFullyLoaded = v3
                v2.isPlayable = u40 and u40.isPlayable
                v2.playabilityStatus = u40 and u40.playabilityStatus
                v2.gameInfoErrorType = NetworkError

                v1(v2)
            end

            fireInExperienceDetailsPromptPlayButtonClickedEvent({
                targetUniverseId = a1.universeId,
                targetRootPlaceId = u57,
                playabilityRetrievalStatus = u52,
            })
        end,
        v13
    )
    local isPlayable = u40

    if isPlayable then
        isPlayable = u40.isPlayable
    end

    local playabilityStatus = u40

    if playabilityStatus then
        playabilityStatus = u40.playabilityStatus
    end

    local useCallback_2 = React.useCallback
    local v15 = {
        a1.onClose,
        a1.universeId,
        u57,
        NetworkError,
        isPlayable,
        playabilityStatus,
        u48,
        u52,
    }
    local v16 = useCallback_2(
        function()
            -- Line: 130
            -- upvalues: a1 (val), fireInExperienceDetailsPromptClosedEvent (upval), u57 (val), NetworkError (val)
            -- upvalues: isPlayable (val), playabilityStatus (val), u48 (val), DataHydration (upval), u52 (val)
            a1.onClose()

            local v1 = fireInExperienceDetailsPromptClosedEvent
            local v2 = {
                targetUniverseId = a1.universeId,
                targetRootPlaceId = u57,
                gameInfoErrorType = NetworkError,
                closeReason = Enum.PromptExperienceDetailsResult.PromptClosed.Name,
                isPlayable = isPlayable,
                playabilityStatus = playabilityStatus,
            }
            local v3 = false

            if u48 ~= DataHydration.DataStatus.NotReady then
                v3 = u52 ~= DataHydration.DataStatus.NotReady
            end

            v2.isFullyLoaded = v3
            v1(v2)
        end,
        v15
    )
    local u144 = nil

    if FFlagLuaAppIedpOverlayAndNavigationFix then
        u144 = React.useRef(nil)
        local useEffect = React.useEffect
        local v17 = {a1.universeId}

        useEffect(
            function()
                -- Line: 159
                -- upvalues: u58 (upval), u144 (ref), DiscoveryEventErrorLogger (upval), a1 (val)
                -- upvalues: ContextActionService (upval)
                local v1 = ContextActionService
                local v2 = u58
                local ButtonB = Enum.KeyCode.ButtonB
                local Escape = Enum.KeyCode.Escape
                local ButtonStart = Enum.KeyCode.ButtonStart

                v1:BindCoreAction(
                    v2,
                    function(a1_2, a2)
                        -- Line: 160
                        -- upvalues: u58 (upval), u144 (upval), DiscoveryEventErrorLogger (upval), a1 (upval)
                        if a1_2 == u58 and a2 == Enum.UserInputState.Begin then
                            if not u144.current or not u144.current.close then
                                DiscoveryEventErrorLogger.reportError(
                                    "InExperienceDetailsPromptCloseError",
                                    "SheetRef containing close function is not defined",
                                    {sheetRef = u144, universeId = a1.universeId}
                                )
                            else
                                u144.current.close()
                            end
                        end

                        return Enum.ContextActionResult.Pass
                    end,
                    false,
                    ButtonB,
                    Escape,
                    ButtonStart
                )

                return function() -- Line: 185; upvalues: ContextActionService (upval), u58 (upval)
                    ContextActionService:UnbindCoreAction(u58)
                end
            end,
            v17
        )
    end

    local u154 = React.useRef(false)
    local useEffect_2 = React.useEffect
    local v18 = {a1.universeId, u48, u52, u57, isPlayable, playabilityStatus, NetworkError}

    useEffect_2(
        function()
            -- Line: 193
            -- upvalues: u154 (val), u48 (val), DataHydration (upval), u52 (val)
            -- upvalues: fireInExperienceDetailsPromptLoadedEvent (upval), a1 (val), u57 (val), isPlayable (val)
            -- upvalues: playabilityStatus (val), NetworkError (val)
            if not u154.current
                and u48 ~= DataHydration.DataStatus.NotReady
                and u52 ~= DataHydration.DataStatus.NotReady then
                fireInExperienceDetailsPromptLoadedEvent({
                    targetUniverseId = a1.universeId,
                    gameInfoRetrievalStatus = u48,
                    playabilityRetrievalStatus = u52,
                    targetRootPlaceId = u57,
                    isPlayable = isPlayable,
                    playabilityStatus = playabilityStatus,
                    gameInfoErrorType = NetworkError,
                })

                u154.current = true
            end
        end,
        v18
    )

    return (React.createElement(
        InExperienceDetailsPrompt,
        {
            name = v9 and v9.name,
            imageUri = v9 and ("rbxthumb://type=GameIcon&id=%*&w=150&h=150"):format(a1.universeId),
            creator = v9 and v9.creator,
            ageRecommendation = v10,
            rating = v11 and VotesUtils.getRatingDisplayText(v11),
            playability = u40,
            errorType = NetworkError,
            rootPlaceId = if not FFlagLuaAppIedpFixPlayButton then nil else u57,
            onJoin = v14,
            onClose = v16,
            focusRootRef = v12,
            sheetRef = if not FFlagLuaAppIedpOverlayAndNavigationFix then nil else u144,
            playabilityRetrievalStatus = u52,
        }
    ))
end