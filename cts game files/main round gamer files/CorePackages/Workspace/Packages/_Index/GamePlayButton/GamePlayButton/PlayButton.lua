-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GamePlayButton.GamePlayButton.PlayButton
-- Decompile time: 20.20 ms

local GamePlayButton = script:FindFirstAncestor("GamePlayButton")
local Parent = GamePlayButton.Parent
local IXPService = game:GetService("IXPService")
local tutils = require(Parent.tutils)
local React = require(Parent.React)
local Responsive = require(Parent.Responsive)
local useBreakpointXOrSmaller = Responsive.useBreakpointXOrSmaller
local useRoactService = (require(Parent.RobloxAppHooks)).useRoactService
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local MenuDirection = require(Parent.UIBlox).App.Menu.MenuDirection
local useTokens = require(Parent.Foundation).Hooks.useTokens
local GamesProductInfoReducer = (require(Parent.GameProductInfoRodux)).GamesProductInfoReducer
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local useOnPlayButtonCallback = require(script.Parent.useOnPlayButtonCallback)
local useOnPlaySquadButtonCallback = require(script.Parent.useOnPlaySquadButtonCallback)
local usePlayButtonState = require(script.Parent.usePlayButtonState)
local useEarlyAccessCaption = require(script.Parent.EarlyAccess.useEarlyAccessCaption)
local LegacyPlayButton = require(script.Parent.LegacyPlayButton)
local PlayButtonGroupView = require(script.Parent.PlayButtonGroupView)
local PlayButtonStates = require(script.Parent.PlayButtonStates)
local AppUserLayers = require(Parent.ExperimentLayers).AppUserLayers
local useUserExperiment = require(Parent.RoactAppExperiment).useUserExperiment
local GetFFlagIsSquadEnabled = require(Parent.SharedFlags).GetFFlagIsSquadEnabled
local FFlagLuaAppUnifyPlayButtonAllSurfacesIxp = require(Parent.SharedFlags).FFlagLuaAppUnifyPlayButtonAllSurfacesIxp
local u112 = game:DefineFastFlag("LuaAppFixPlayButtonDefaultLaunchSource", false)
local u118 = game:DefineFastFlag("LuaAppHidePlayButtonOptionalTextForDualButtons", false)
local FFlagLuaAppUnifiedPlayButtonSquadMenuDirection = require(Parent.SharedFlags).FFlagLuaAppUnifiedPlayButtonSquadMenuDirection
local FFlagLuaAppPlayButtonLoadingDurationTelemetry = require(Parent.SharedFlags).FFlagLuaAppPlayButtonLoadingDurationTelemetry
local FFlagLuaAppUpdatePlayButtonText = require(Parent.SharedFlags).FFlagLuaAppUpdatePlayButtonText
local FFlagEnableGameJoinEarlyAccess = require(Parent.SharedFlags).FFlagEnableGameJoinEarlyAccess
local FFlagLuaAppLogExposurePlayButtonUX = require(Parent.SharedFlags).FFlagLuaAppLogExposurePlayButtonUX
local FFlagLuaAppPlayButtonLaunchOnReleaseAfterUnmountForce = require(Parent.SharedFlags).FFlagLuaAppPlayButtonLaunchOnReleaseAfterUnmountForce
local FFlagLuaAppLaunchWhenLoadingEdp = require(Parent.SharedFlags).FFlagLuaAppLaunchWhenLoadingEdp
local FFlagLuaAppLaunchWhenLoadingForce = require(Parent.SharedFlags).FFlagLuaAppLaunchWhenLoadingForce
local FFlagLuaAppMobileEdpPlayButtonPartialUnificationIXP = require(Parent.SharedFlags).FFlagLuaAppMobileEdpPlayButtonPartialUnificationIXP
local FIntLuaAppPlayButtonSecondaryButtonGap = require(Parent.SharedFlags).FIntLuaAppPlayButtonSecondaryButtonGap
local FFlagLuaAppPlayButtonPrivatePT = require(Parent.SharedFlags).FFlagLuaAppPlayButtonPrivatePT
local FFlagLuaAppPlayButtonShowedMaturityRating = require(Parent.SharedFlags).FFlagLuaAppPlayButtonShowedMaturityRating
local FStringR20UniverseId = require(GamePlayButton.Flags.FStringR20UniverseId)
local usePlayOnReleaseAfterUnmount = require(script.Parent.usePlayOnReleaseAfterUnmount)

local function u176() -- Line: 62
end

return React.memo(function(a1)
    -- Line: 161
    -- upvalues: React (val), useRoactService (val), RoactNetworking (val), useSelector (val)
    -- upvalues: GamesProductInfoReducer (val), tutils (val), FFlagLuaAppPlayButtonLoadingDurationTelemetry (val)
    -- upvalues: useBreakpointXOrSmaller (val), Responsive (val), usePlayButtonState (val)
    -- upvalues: FFlagEnableGameJoinEarlyAccess (val), PlayButtonStates (val), useEarlyAccessCaption (val)
    -- upvalues: FFlagLuaAppLaunchWhenLoadingForce (val), FFlagLuaAppLaunchWhenLoadingEdp (val)
    -- upvalues: useOnPlayButtonCallback (val), u112 (val), FFlagLuaAppPlayButtonShowedMaturityRating (val)
    -- upvalues: FFlagLuaAppUnifiedPlayButtonSquadMenuDirection (val), MenuDirection (val)
    -- upvalues: useOnPlaySquadButtonCallback (val), FFlagLuaAppPlayButtonLaunchOnReleaseAfterUnmountForce (val)
    -- upvalues: usePlayOnReleaseAfterUnmount (val), useLocalization (val), FFlagLuaAppUpdatePlayButtonText (val)
    -- upvalues: FFlagLuaAppPlayButtonPrivatePT (val), FFlagLuaAppUnifyPlayButtonAllSurfacesIxp (val)
    -- upvalues: useUserExperiment (val), AppUserLayers (val), FFlagLuaAppLogExposurePlayButtonUX (val)
    -- upvalues: IXPService (val), useTokens (val), FFlagLuaAppMobileEdpPlayButtonPartialUnificationIXP (val)
    -- upvalues: FIntLuaAppPlayButtonSecondaryButtonGap (val), LegacyPlayButton (val), GetFFlagIsSquadEnabled (val)
    -- upvalues: u176 (val), FStringR20UniverseId (val), u118 (val), PlayButtonGroupView (val)
    -- types: a1: table
    local squadButtonMenuDirection, v1, v2, v3, v4, v5
    local u4 = React.useRef(false)

    React.useEffect(
        function() -- Line: 163; upvalues: u4 (val)
            u4.current = true
            return function() -- Line: 165; upvalues: u4 (upval)
                u4.current = false
            end
        end,
        {}
    )

    local v6 = useRoactService(RoactNetworking)
    local v7 = useSelector(
        function(a1_2) -- Line: 171; upvalues: a1 (val), GamesProductInfoReducer (upval)
            if a1.universeId then
                return a1_2[GamesProductInfoReducer.key][a1.universeId]
            end

            return nil
        end,
        tutils.shallowEqual
    )
    local v8 = if not FFlagLuaAppPlayButtonLoadingDurationTelemetry then
        nil
    else
        a1.eventContext or "PlayButton"
    local v9 = useBreakpointXOrSmaller(Responsive.Keys.Small)
    local v10 = usePlayButtonState(v6, a1.universeId, a1.fetchDelayInSeconds, a1.isPlayableWhenLoading, if not FFlagLuaAppPlayButtonLoadingDurationTelemetry then nil else true, if not FFlagLuaAppPlayButtonLoadingDurationTelemetry then nil else v8, if not FFlagEnableGameJoinEarlyAccess then nil else a1.enableEarlyAccessState)
    local playButtonState = v10.playButtonState
    local secondaryPlayButtonState = v10.secondaryPlayButtonState

    if secondaryPlayButtonState ~= nil then
        v5 = playButtonState == PlayButtonStates.UnplayableOther
        v1 = secondaryPlayButtonState == PlayButtonStates.UnplayableOther

        if a1.preferSecondaryPlayButton == true then
            playButtonState = secondaryPlayButtonState
            secondaryPlayButtonState = nil
        elseif not v9 then
            if v9 and v1 then
                secondaryPlayButtonState = nil
            end
        elseif v5 then
            playButtonState = secondaryPlayButtonState
            secondaryPlayButtonState = nil
        elseif v9 and v1 then
            secondaryPlayButtonState = nil
        end
    end

    v5 = nil
    v1 = nil

    if FFlagEnableGameJoinEarlyAccess then
        local earlyAccess = v10.earlyAccess
        v5 = useEarlyAccessCaption(earlyAccess)
        v1 = if not earlyAccess then false else earlyAccess.isPendingUnlock == true
    end

    local v11 = FFlagLuaAppLaunchWhenLoadingForce
        or FFlagLuaAppLaunchWhenLoadingEdp and a1.launchWhenLoading == true
    local u199 = useOnPlayButtonCallback(a1.universeId, a1.referralSource, if not FFlagLuaAppPlayButtonLoadingDurationTelemetry then a1.eventContext or "PlayButton" else v8, nil, a1.launchSource or (if not u112 then "LuaGameCard" else "UnknownLaunchSource"), a1.experienceJoinData, a1.placeId, if FFlagLuaAppLaunchWhenLoadingEdp then a1.launchWhenLoading else if not FFlagLuaAppLaunchWhenLoadingForce then nil else a1.launchWhenLoading, if not FFlagLuaAppPlayButtonShowedMaturityRating then nil else a1.hasShownCompleteIarcRating)
    local u228 = useOnPlaySquadButtonCallback(if not FFlagLuaAppUnifiedPlayButtonSquadMenuDirection then MenuDirection.Up else if a1.squadButtonMenuDirection == nil then MenuDirection.Up else a1.squadButtonMenuDirection, playButtonState, a1.referralSource, a1.universeId)
    local u232 = FFlagLuaAppPlayButtonLaunchOnReleaseAfterUnmountForce

    if not u232 then
        u232 = a1.launchOnReleaseAfterUnmount == true
    end

    local useCallback = React.useCallback
    local v12 = {
        u199,
        a1.onPurchaseRequiredCallback,
        a1.reportExperienceLaunched,
        a1.onActivated,
        u232,
    }
    local u269 = useCallback(
        function(a1_2)
            -- Line: 247
            -- upvalues: u232 (val), u4 (val), a1 (val), PlayButtonStates (upval), u199 (val)
            -- types: a1_2: string?
            if a1_2 == nil then
                return
            end

            if not u232 and not u4.current then
                return
            end

            if a1.onActivated then
                a1.onActivated()
            end

            if not a1.onPurchaseRequiredCallback then
                u199(a1_2, a1.reportExperienceLaunched)
                return
            end

            if a1_2 ~= PlayButtonStates.PaidAccess and a1_2 ~= PlayButtonStates.FiatPaidAccess then
                u199(a1_2, a1.reportExperienceLaunched)
                return
            end

            a1.onPurchaseRequiredCallback()
        end,
        v12
    )
    local v13 = {u269, playButtonState}
    local v14 = React.useCallback(
        function() -- Line: 281; upvalues: u269 (val), playButtonState (ref)
            u269(playButtonState)
        end,
        v13
    )
    v13 = {u269, secondaryPlayButtonState}
    local v15 = React.useCallback(
        function() -- Line: 285; upvalues: u269 (val), secondaryPlayButtonState (ref)
            u269(secondaryPlayButtonState)
        end,
        v13
    )
    local v16 = usePlayOnReleaseAfterUnmount(v14)
    local playButtonRef = if not u232 then nil else if not v16 then nil else v16.playButtonRef
    local loadingCaptureRef = if not u232 then nil else if not v16 then nil else v16.loadingCaptureRef
    local onActivated = if not u232 then v14 else v16.onActivated
    local useCallback_4 = React.useCallback
    local v17 = {u228, a1.onActivated}
    local v18 = useCallback_4(
        function(a1_2) -- Line: 301; upvalues: u4 (val), a1 (val), u228 (val)
            if not u4.current then
                return
            end

            if a1.onActivated then
                a1.onActivated()
            end

            u228(a1_2)
        end,
        v17
    )
    local useEffect_2 = React.useEffect
    local v19 = {a1.onRegisterActivation, onActivated}

    useEffect_2(
        function() -- Line: 311; upvalues: a1 (val), onActivated (val)
            local onRegisterActivation = a1.onRegisterActivation

            if onRegisterActivation == nil then
                return
            end

            return onRegisterActivation(onActivated)
        end,
        v19
    )

    local v20 = useLocalization({
        join = "Feature.ExperienceDetails.PlayButtonText.ActionNeeded",
        playDemo = "Feature.ExperienceDetails.PlayButtonText.PlayDemo",
        unlock = "Feature.ExperienceDetails.PlayButtonText.Unlock",
        joinWithParty = "Feature.Squads.Action.JoinWithParty",
        unavailable = "Feature.ExperienceDetails.PlayButtonText.Unavailable",
        waitingForParty = "Feature.Squads.Action.WaitingForParty",
        play = if not FFlagLuaAppUpdatePlayButtonText then nil else "Feature.ExperienceDetails.PlayButtonText.Play",
        playtest = if not FFlagLuaAppPlayButtonPrivatePT then nil else "Feature.ExperienceDetails.PlayButtonText.Playtest",
        earlyAccess = if not FFlagEnableGameJoinEarlyAccess then nil else "Feature.VirtualEvents.Label.EarlyAccess",
    })
    v17 = nil
    v19 = nil
    local v21 = nil

    if FFlagLuaAppUnifyPlayButtonAllSurfacesIxp then
        v2, v3, v4 = useUserExperiment(
            {AppUserLayers.PlayButtonUXExposureLayer},
            function(a1) -- Line: 335; upvalues: AppUserLayers (upval)
                local v1 = a1[AppUserLayers.PlayButtonUXExposureLayer] or {}
                return v1.HasJoinTextButton, v1.HasIconPlayButton, v1.HasPlayButtonLoadingSkeleton
            end,
            true
        )
        v17 = v2
        v19 = v3
        v21 = v4
    end

    if FFlagLuaAppLogExposurePlayButtonUX then
        React.useEffect(
            function() -- Line: 344; upvalues: IXPService (upval), AppUserLayers (upval)
                IXPService:LogUserLayerExposure(AppUserLayers.PlayButtonUXExposureLayer)
            end,
            {}
        )
    end

    v2 = useTokens()

    if FFlagLuaAppMobileEdpPlayButtonPartialUnificationIXP and a1.shouldUseModuleLegacyPlayButtonView then
        local price = v7 and v7.price or 0
        local localizedFiatPrice = v7 and v7.localizedFiatPrice or ""

        if secondaryPlayButtonState == nil then
            return (React.createElement(
                LegacyPlayButton,
                {
                    Size = UDim2.new(a1.width or UDim.new(1, 0), UDim.new(1, 0)),
                    LayoutOrder = a1.LayoutOrder,
                    playButtonState = playButtonState,
                    price = price,
                    localizedFiatPrice = localizedFiatPrice,
                    onPlayButtonActivated = onActivated,
                    onPlaySquadButtonActivated = if not GetFFlagIsSquadEnabled() then nil else v18,
                    testId = a1.testId,
                }
            ))
        end

        local v22 = UDim2.new(0.5, -FIntLuaAppPlayButtonSecondaryButtonGap / 2, 1, 0)

        return (React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.new(a1.width or UDim.new(1, 0), UDim.new(1, 0)),
                LayoutOrder = a1.LayoutOrder,
                Position = a1.Position,
            },
            {
                Layout = React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Horizontal,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDim.new(0, FIntLuaAppPlayButtonSecondaryButtonGap),
                    }
                ),
                PlayButton = React.createElement(
                    LegacyPlayButton,
                    {
                        LayoutOrder = 1,
                        Size = v22,
                        playButtonState = playButtonState,
                        price = price,
                        localizedFiatPrice = localizedFiatPrice,
                        onPlayButtonActivated = onActivated,
                        onPlaySquadButtonActivated = if not GetFFlagIsSquadEnabled() then nil else v18,
                        testId = a1.testId,
                    }
                ),
                SecondaryPlayButton = React.createElement(
                    LegacyPlayButton,
                    {
                        LayoutOrder = 2,
                        Size = v22,
                        playButtonState = secondaryPlayButtonState,
                        price = price,
                        localizedFiatPrice = localizedFiatPrice,
                        onPlayButtonActivated = v15 or u176,
                        onPlaySquadButtonActivated = if not GetFFlagIsSquadEnabled() then nil else v18,
                        testId = if not a1.testId then nil else ("%*--secondary"):format(a1.testId),
                    }
                ),
            }
        ))
    end

    v3 = nil

    if FFlagEnableGameJoinEarlyAccess then
        v4 = false

        if a1.enableEarlyAccessPlusTooltip == true then
            v4 = v9

            if v4 then
                v4 = false

                if FStringR20UniverseId ~= "" then
                    v4 = (tostring(a1.universeId)) == FStringR20UniverseId
                end
            end
        end

        v3 = v4
    end

    local hideOptionalText = a1.hideOptionalText

    if u118 and v9 and secondaryPlayButtonState ~= nil then
        hideOptionalText = true
    end

    return (React.createElement(
        PlayButtonGroupView,
        {
            playButtonState = playButtonState,
            secondaryPlayButtonState = secondaryPlayButtonState,
            showEarlyAccessTooltip = if not FFlagEnableGameJoinEarlyAccess then nil else v3,
            earlyAccessCaption = if not FFlagEnableGameJoinEarlyAccess then nil else v5,
            earlyAccessPending = if not FFlagEnableGameJoinEarlyAccess then nil else v1,
            gameProductInfo = v7,
            localized = v20,
            tokens = v2,
            hasJoinTextPlayableButtonIxp = v17,
            hasIconPlayButtonIxp = v19,
            hasPlayButtonLoadingSkeletonIxp = v21,
            onPlayButtonActivated = onActivated,
            onSecondaryPlayButtonActivated = v15,
            onPlaySquadButtonActivated = v18,
            playButtonCaptureRef = playButtonRef,
            loadingCaptureRef = loadingCaptureRef,
            shouldLaunchWhenLoading = v11,
            shouldLaunchOnReleaseAfterUnmount = u232,
            squadButtonMenuDirection = squadButtonMenuDirection,
            playableText = a1.playableText,
            fiatText = a1.fiatText,
            hidePlayableIcon = a1.hidePlayableIcon,
            hideOptionalText = hideOptionalText,
            buttonSize = a1.buttonSize,
            width = a1.width,
            expandWidthForSecondaryPlayButton = a1.expandWidthForSecondaryPlayButton,
            fillBehavior = a1.fillBehavior,
            useUIBloxButton = a1.useUIBloxButton,
            hideIfUnplayable = a1.hideIfUnplayable,
            hideIfLoading = a1.hideIfLoading,
            LayoutOrder = a1.LayoutOrder,
            Position = a1.Position,
            tag = a1.tag,
            testId = a1.testId,
        }
    ))
end)