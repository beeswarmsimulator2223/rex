-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Components.SquadLobby.SquadLobbyLuckyRecommendationModal
-- Decompile time: 17.81 ms

local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local FFlagSquadsEnableFoundationTestIds = require(Squads.Flags.FFlagSquadsEnableFoundationTestIds)
local dependencies = require(Squads.dependencies)
local React = dependencies.React
local Foundation = dependencies.Foundation
local LuauPolyfill = dependencies.LuauPolyfill
local useSelector = dependencies.Hooks.useSelector
local useDispatch = dependencies.Hooks.useDispatch
local useLocalization = dependencies.Hooks.useLocalization
local setTimeout = LuauPolyfill.setTimeout
local clearTimeout = LuauPolyfill.clearTimeout
local ButtonVariant = Foundation.Enums.ButtonVariant
local DialogSize = Foundation.Enums.DialogSize
local IconSize = Foundation.Enums.IconSize
local ProgressShape = Foundation.Enums.ProgressShape
local ProgressSize = Foundation.Enums.ProgressSize
local Button = Foundation.Button
local Dialog = Foundation.Dialog
local Icon = Foundation.Icon
local Image = Foundation.Image
local OverlayProvider = Foundation.OverlayProvider
local Progress = Foundation.Progress
local Text = Foundation.Text
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local ReactOtter = require(Parent.ReactOtter)
local getRbxthumbWithTypeSizeAndOptions = require(Parent.UserLib).Utils.getRbxthumbWithTypeSizeAndOptions
local Constants = require(Parent.UserLib).Utils.Constants
local CreateExperienceInvite = require(Squads.Thunks.CreateExperienceInvite)
local SquadExternalContractContext = require(Parent.SquadsCore.SquadExternalContractProvider).SquadExternalContractContext
local Enums = require(Parent.SquadsCore.Enums)
local SquadExperienceInviteSource = Enums.SquadExperienceInviteSource
local SquadLuckyRecommendationPhase = Enums.SquadLuckyRecommendationPhase
local Hooks = require(Parent.SquadsCore.Hooks)
local useLuckyRecommendation = Hooks.useLuckyRecommendation
local useLuckyRecommendationAnalytics = Hooks.useLuckyRecommendationAnalytics
local useIsExperienceInviteRetryBlocked = Hooks.useIsExperienceInviteRetryBlocked
local FFlagUseSignalsForSquadExperienceInvite = dependencies.SharedFlags.FFlagUseSignalsForSquadExperienceInvite
local GetSquadExperienceInviteStore = require(Parent.SquadsCore.Stores).GetSquadExperienceInviteStore
local useSignalState = require(Parent.SignalsReact).useSignalState
local EventNames = require(Parent.SquadsCore.EventNames)
local SQUAD_LOBBY_MODAL_DISPLAY_ORDER = (require(Squads.Common.Constants)).SQUAD_LOBBY_MODAL_DISPLAY_ORDER

return function(a1)
    -- Line: 75
    -- upvalues: useTokens (val), useDispatch (val), React (val), SquadExternalContractContext (val)
    -- upvalues: useLuckyRecommendation (val), useLuckyRecommendationAnalytics (val), useLocalization (val)
    -- upvalues: SquadLuckyRecommendationPhase (val), getRbxthumbWithTypeSizeAndOptions (val), Constants (val)
    -- upvalues: useSelector (val), FFlagUseSignalsForSquadExperienceInvite (val), useSignalState (val)
    -- upvalues: GetSquadExperienceInviteStore (val), useIsExperienceInviteRetryBlocked (val), EventNames (val)
    -- upvalues: CreateExperienceInvite (val), SquadExperienceInviteSource (val), setTimeout (val), clearTimeout (val)
    -- upvalues: ReactOtter (val), Text (val), FFlagSquadsEnableFoundationTestIds (val), View (val), Image (val)
    -- upvalues: Progress (val), ProgressShape (val), ProgressSize (val), OverlayProvider (val)
    -- upvalues: SQUAD_LOBBY_MODAL_DISPLAY_ORDER (val), Dialog (val), DialogSize (val), Button (val)
    -- upvalues: ButtonVariant (val), Icon (val), IconSize (val)
    -- types: a1: table
    local recommendation, u210, v1
    local v2 = useTokens()
    local u4 = useDispatch()
    local Size_300 = v2.Size.Size_300
    local u10 = React.useContext(SquadExternalContractContext)
    local v3 = useLuckyRecommendation()
    local state = v3.state
    local actions = v3.actions
    local u18 = useLuckyRecommendationAnalytics(a1.sessionId)
    local v4 = useLocalization({
        rollingTitle = "Feature.Squads.Label.LuckyRecommendationRolling",
        rollingSubtitle = "Feature.Squads.Description.LuckyRecommendationRolling",
        revealedTitle = "Feature.Squads.Label.LuckyRecommendationRevealed",
        revealedSubtitle = "Feature.Squads.Description.LuckyRecommendationRevealed",
        errorTitle = "CommonUI.Messages.Response.SomethingWentWrong",
        joinText = "Feature.Squads.Action.JoinWithParty",
        cancelText = "CommonUI.Controls.Action.Cancel",
        retryText = "Feature.Squads.Action.Retry",
    })
    local phase = state.phase
    local u26 = phase == SquadLuckyRecommendationPhase.Rolling
    local u38 = phase == SquadLuckyRecommendationPhase.Revealed

    if not u38 then
        u38 = phase == SquadLuckyRecommendationPhase.Errored
    end

    local universeId = if state.phase ~= SquadLuckyRecommendationPhase.Revealed then
        nil
    else
        state.recommendation

    if universeId then
        universeId = recommendation.universeId
    end

    local rootPlaceId = recommendation

    if rootPlaceId then
        rootPlaceId = recommendation.rootPlaceId
    end

    local v5 = if universeId == nil then
        nil
    else
        getRbxthumbWithTypeSizeAndOptions(tostring(universeId), Constants.RbxthumbTypes.GameIcon, 150, false)
    local u73 = useSelector(
        (React.useCallback(
            function(a1) -- Line: 115
                return a1.Squad
                    and a1.Squad.Squad
                        and a1.Squad.Squad.currentSquad
                            and a1.Squad.Squad.currentSquad.squadId
            end,
            {}
        ))
    )
    local v6 = React.useCallback(
        function(a1) -- Line: 123
            return a1.Squad
                and a1.Squad.Squad and a1.Squad.Squad.currentExperienceInvite
        end,
        {}
    )
    local v7 = if not FFlagUseSignalsForSquadExperienceInvite then
        useSelector(v6) ~= nil
    else
        useSignalState(GetSquadExperienceInviteStore(false).getHasCurrentExperienceInvite)
    local v8 = useIsExperienceInviteRetryBlocked(u73)
    local useCallback = React.useCallback
    local v9 = {u18, phase, a1.onClose}
    local v10 = useCallback(
        function() -- Line: 131; upvalues: u18 (val), EventNames (upval), phase (val), a1 (val)
            u18.fire(
                EventNames.LuckyRecommendationDismissed,
                {phaseAtDismiss = phase}
            )

            a1.onClose()
        end,
        v9
    )
    local useCallback_2 = React.useCallback
    local v11 = {actions.startRoll, u73, u18, phase}
    local v12 = useCallback_2(
        function() -- Line: 138; upvalues: u18 (val), EventNames (upval), phase (val), actions (val), u73 (val)
            u18.fire(
                EventNames.LuckyRecommendationRerolled,
                {phaseAtReroll = phase}
            )

            actions.startRoll(u73, false)
        end,
        v11
    )
    local v13 = {u4, rootPlaceId, u10, u18}
    v9 = React.useCallback(
        function()
            -- Line: 145
            -- upvalues: u18 (val), EventNames (upval), rootPlaceId (val), u4 (val), CreateExperienceInvite (upval)
            -- upvalues: u10 (val), SquadExperienceInviteSource (upval)
            local u2 = u18.getContext()
            u18.fire(
                EventNames.LuckyRecommendationJoinTapped,
                {rootPlaceId = rootPlaceId}
            )

            if rootPlaceId == nil then
                return
            end

            ;(u4((CreateExperienceInvite(tostring(rootPlaceId), u10, SquadExperienceInviteSource.LuckyRecommendation)))):andThen(function(a1)
                -- Line: 155
                -- upvalues: u18 (upval), EventNames (upval), u2 (val), rootPlaceId (upval)
                -- types: a1: string
                if a1 then
                    u18.fire(
                        EventNames.LuckyRecommendationExperienceInviteCreated,
                        {
                            pickRequestId = u2.pickRequestId,
                            revealType = u2.revealType,
                            rootPlaceId = rootPlaceId,
                            experienceInviteId = a1,
                        }
                    )
                end
            end)
        end,
        v13
    )
    local useLayoutEffect = React.useLayoutEffect
    local v14 = {actions.startRoll, u73}

    useLayoutEffect(
        function() -- Line: 167; upvalues: actions (val), u73 (val)
            actions.startRoll(u73, true)
        end,
        v14
    )

    local useEffect = React.useEffect
    v14 = {phase, actions.endRoll}

    useEffect(
        function()
            -- Line: 171
            -- upvalues: phase (val), SquadLuckyRecommendationPhase (upval), setTimeout (upval), actions (val)
            -- upvalues: clearTimeout (upval)
            if phase ~= SquadLuckyRecommendationPhase.Rolling then
                return
            end

            local u7 = setTimeout(actions.endRoll, 1000)

            return function() -- Line: 176; upvalues: clearTimeout (upval), u7 (val)
                clearTimeout(u7)
            end
        end,
        v14
    )

    local useEffect_2 = React.useEffect
    v14 = {actions.cancelFetch}

    useEffect_2(
        function() -- Line: 181; upvalues: actions (val)
            return function() -- Line: 182; upvalues: actions (upval)
                actions.cancelFetch()
            end
        end,
        v14
    )

    v14 = {phase, u18, state, universeId}
    React.useEffect(
        function()
            -- Line: 187
            -- upvalues: phase (val), SquadLuckyRecommendationPhase (upval), u18 (val), EventNames (upval)
            -- upvalues: universeId (val), state (val)
            if phase == SquadLuckyRecommendationPhase.Revealed then
                u18.fire(
                    EventNames.LuckyRecommendationRevealShown,
                    {universeId = universeId}
                )
                return
            end

            if phase == SquadLuckyRecommendationPhase.Errored then
                u18.fire(
                    EventNames.LuckyRecommendationErrorShown,
                    {errorType = state.error}
                )
            end
        end,
        v14
    )

    v11, u210 = ReactOtter.useAnimatedBinding(0)
    local v15 = {u26, u38, u210}

    React.useEffect(
        function() -- Line: 201; upvalues: u26 (val), u210 (val), ReactOtter (upval), u38 (val)
            if u26 then
                u210(
                    ReactOtter.ease(
                        100,
                        {
                            duration = 1,
                            startingValue = 0,
                            easingStyle = Enum.EasingStyle.Quad,
                        }
                    )
                )
                return
            end

            if u38 then
                u210(
                    ReactOtter.ease(
                        100,
                        {duration = 0}
                    )
                )
            end
        end,
        v15
    )

    v14 = if v1 then
        {
            title = v4.revealedTitle,
            subtitle = v4.revealedSubtitle,
            actionText = v4.joinText,
            onAction = v9,
            isActionDisabled = v7 or v8,
        }
    else
        if u38 then
            {title = v4.errorTitle, actionText = v4.retryText, onAction = v12}
        else
            {
                title = v4.rollingTitle,
                subtitle = v4.rollingSubtitle,
                actionText = v4.cancelText,
                onAction = v10,
            }
    local v16 = {
        Title = React.createElement(
            Text,
            {
                tag = "size-full-0 auto-y text-heading-small text-align-x-left content-emphasis",
                LayoutOrder = 1,
                Text = v14.title,
                testId = if not FFlagSquadsEnableFoundationTestIds then
                    nil
                else
                    "--social-squad-lucky-recommendation-dialog--title",
            }
        ),
    }

    if v14.subtitle ~= nil then
        v16.Subtitle = React.createElement(
            Text,
            {
                tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
                LayoutOrder = 2,
                Text = v14.subtitle,
                testId = if not FFlagSquadsEnableFoundationTestIds then
                    nil
                else
                    "--social-squad-lucky-recommendation-dialog--subtitle",
            }
        )
    end

    v15 = {
        Header = React.createElement(
            View,
            {tag = "col gap-small size-full-0 auto-y", LayoutOrder = 1},
            v16
        ),
    }

    if recommendation then
        v15.GameResult = React.createElement(
            View,
            {
                tag = "row align-y-center gap-medium size-full-0 auto-y padding-large stroke-standard stroke-position-inner stroke-default radius-medium bg-surface-200",
                LayoutOrder = 2,
            },
            {
                Thumbnail = if not v5 then
                    nil
                else
                    React.createElement(
                        Image,
                        {
                            tag = "radius-small",
                            LayoutOrder = 1,
                            Image = v5,
                            Size = UDim2.fromOffset(v2.Size.Size_1000, v2.Size.Size_1000),
                            testId = if not FFlagSquadsEnableFoundationTestIds then
                                nil
                            else
                                "--social-squad-lucky-recommendation-dialog--game-thumbnail",
                        }
                    ),
                GameInfo = React.createElement(
                    View,
                    {
                        tag = "col align-y-center fill",
                        LayoutOrder = 2,
                        Size = UDim2.new(1, 0, 0, v2.Size.Size_1000),
                    },
                    {
                        GameName = React.createElement(
                            Text,
                            {
                                tag = "size-full-0 auto-y text-title-medium text-no-wrap text-align-x-left text-truncate-end content-emphasis",
                                LayoutOrder = 1,
                                Text = recommendation.universeName,
                                testId = if not FFlagSquadsEnableFoundationTestIds then
                                    nil
                                else
                                    "--social-squad-lucky-recommendation-dialog--game-name",
                            }
                        ),
                    }
                ),
            }
        )
    end

    if not u38 then
        v15.ProgressBar = React.createElement(
            View,
            {
                tag = "row align-y-center size-full-0",
                LayoutOrder = 3,
                Size = UDim2.new(1, 0, 0, v2.Size.Size_500),
            },
            {
                Bar = React.createElement(
                    Progress,
                    {
                        shape = ProgressShape.Bar,
                        size = ProgressSize.Medium,
                        value = v11,
                        width = UDim.new(1, 0),
                        testId = if not FFlagSquadsEnableFoundationTestIds then
                            nil
                        else
                            "--social-squad-lucky-recommendation-dialog--progress",
                    }
                ),
            }
        )
    end

    local createElement_9 = React.createElement
    local v17 = {}
    local createElement_10 = React.createElement
    local Root = Dialog.Root
    local v18 = {onClose = v10, size = DialogSize.Small}
    v18.hasBackdrop = if a1.hasBackdrop == nil then true else a1.hasBackdrop
    v18.disablePortal = if a1.disablePortal == nil then false else a1.disablePortal
    v18.testId = if not FFlagSquadsEnableFoundationTestIds then
        nil
    else
        "--social-squad-lucky-recommendation-dialog"
    local v19 = {}
    local createElement_11 = React.createElement
    local v20 = {
        Main = React.createElement(
            View,
            {
                tag = "col size-full-0 auto-y",
                padding = {top = UDim.new(0, Size_300 + v2.Size.Size_200)},
            },
            {
                Body = React.createElement(
                    View,
                    {tag = "col gap-large size-full-0 auto-y padding-bottom-large", LayoutOrder = 1},
                    v15
                ),
                ActionButton = React.createElement(
                    Button,
                    {
                        LayoutOrder = 2,
                        onActivated = v14.onAction,
                        text = v14.actionText,
                        variant = ButtonVariant.Standard,
                        width = UDim.new(1, 0),
                        isDisabled = v14.isActionDisabled,
                        testId = if not FFlagSquadsEnableFoundationTestIds then
                            nil
                        else
                            "--social-squad-lucky-recommendation-dialog--action-button",
                    }
                ),
            }
        ),
    }
    v20.ResetButton = if not v1 then
        nil
    else
        React.createElement(
            View,
            {
                tag = "row align-x-center align-y-center auto-xy padding-small radius-circle clip bg-over-media-100",
                ZIndex = 2,
                onActivated = v12,
                Size = UDim2.fromOffset(v2.Size.Size_1000, v2.Size.Size_1000),
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.new(1, -v2.Size.Size_1000, 0, Size_300),
                testId = if not FFlagSquadsEnableFoundationTestIds then
                    nil
                else
                    "--social-squad-lucky-recommendation-dialog--reroll-button",
            },
            {
                Icon = React.createElement(
                    Icon,
                    {
                        name = "arrow-spin-clockwise",
                        size = IconSize.Small,
                        style = v2.Color.Content.Emphasis,
                    }
                ),
            }
        )
    v19.Content = createElement_11(
        View,
        {tag = "size-full-0 auto-y", LayoutOrder = 1},
        v20
    )
    v17.Dialog = createElement_10(Root, v18, v19)

    return (createElement_9(
        OverlayProvider,
        {DisplayOrder = SQUAD_LOBBY_MODAL_DISPLAY_ORDER},
        v17
    ))
end