-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.Components.DesktopGameJoinCard.DesktopGameJoinCard
-- Decompile time: 27.00 ms

local GameJoinCard = script:FindFirstAncestor("GameJoinCard")
local Parent = GameJoinCard.Parent
local React = require(Parent.React)
local useComposedRef = require(Parent.ReactUtils).useComposedRef
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local useScaledValue = Foundation.Hooks.useScaledValue
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local View = Foundation.View
local Text = Foundation.Text
local Image = Foundation.Image
local Icon = Foundation.Icon
local Button = Foundation.Button
local Skeleton = Foundation.Skeleton
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconSize = Foundation.Enums.IconSize
local InputSize = Foundation.Enums.InputSize
local Radius = Foundation.Enums.Radius
local getBuilderIconForCurrentPlatform = Foundation.Utility.getBuilderIconForCurrentPlatform
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local ControlState = Foundation.Enums.ControlState
local AnalyticsConstants = require(script.Parent.Parent.Parent.Analytics.AnalyticsConstants)
local viewEDPsourceValues = AnalyticsConstants.viewEDPsourceValues
local viewProfileSourceValues = AnalyticsConstants.viewProfileSourceValues
local SharedFlags = require(Parent.SharedFlags)
local FFlagBlockEDPClickthrough = SharedFlags.FFlagBlockEDPClickthrough
local FFlagJoinabilityCTARefactor = SharedFlags.FFlagJoinabilityCTARefactor
local FFlagCoplayHistoryGameJoinCard = SharedFlags.FFlagCoplayHistoryGameJoinCard
local FFlagJoinabilityCTAContextCopy = SharedFlags.FFlagJoinabilityCTAContextCopy
local FFlagDesktopGameJoinCardGamepadSupport = SharedFlags.FFlagDesktopGameJoinCardGamepadSupport
local FFlagConsoleOpenGameJoinCard = SharedFlags.FFlagConsoleOpenGameJoinCard
local FFlagGameJoinCardContent = SharedFlags.FFlagGameJoinCardContent
local FFlagLuaAppAddTestIdsForArrow = SharedFlags.FFlagLuaAppAddTestIdsForArrow
local FFlagSocialPlayIarcRatingLogo = SharedFlags.FFlagSocialPlayIarcRatingLogo
local FFlagExperienceGuidelinesRatingDisplayStore = require(Parent.DataHydration.FFlagExperienceGuidelinesRatingDisplayStore)
local useGetFullRatingIcon = if not FFlagSocialPlayIarcRatingLogo then
    nil
else
    if not FFlagExperienceGuidelinesRatingDisplayStore then
        nil
    else
        require(Parent.SocialCommon).Hooks.useGetFullRatingIcon
local appendIarcRatingIcon = require(Parent.SocialCommon).Components.appendIarcRatingIcon
local useGameJoinCardGamepadNavigation = nil
local assignPrimaryFocusRef = nil

if FFlagDesktopGameJoinCardGamepadSupport or FFlagConsoleOpenGameJoinCard then
    local useGameJoinCardGamepadNavigation_2 = require(GameJoinCard.Hooks.useGameJoinCardGamepadNavigation)
    useGameJoinCardGamepadNavigation = useGameJoinCardGamepadNavigation_2.useGameJoinCardGamepadNavigation
    assignPrimaryFocusRef = useGameJoinCardGamepadNavigation_2.assignPrimaryFocusRef
end

local AgeCheckUpsellCTA = require(script.Parent.Parent.AgeCheckUpsellCTA)
require(GameJoinCard.Components.Actions.Types)

local buildJoinCardActionsComponent = require(GameJoinCard.Components.Actions.buildJoinCardActionsComponent)
local ContextCopyTextKeys = require(GameJoinCard.Components.Actions.ContextCopyTextKeys)
local u130 = if not FFlagSocialPlayIarcRatingLogo then
    260
else
    if not FFlagExperienceGuidelinesRatingDisplayStore then 260 else 300

return function(a1)
    -- Line: 103
    -- upvalues: useTokens (val), useScaledValue (val), u130 (val), useLocalization (val)
    -- upvalues: FFlagCoplayHistoryGameJoinCard (val), ContextCopyTextKeys (val), FFlagSocialPlayIarcRatingLogo (val)
    -- upvalues: useGetFullRatingIcon (val), React (val), getBuilderIconForCurrentPlatform (val)
    -- upvalues: viewEDPsourceValues (val), viewProfileSourceValues (val), ControlState (val)
    -- upvalues: FFlagConsoleOpenGameJoinCard (val), FFlagDesktopGameJoinCardGamepadSupport (val)
    -- upvalues: useGameJoinCardGamepadNavigation (ref), useComposedRef (val), FFlagJoinabilityCTARefactor (val)
    -- upvalues: FFlagGameJoinCardContent (val), Skeleton (val), Radius (val), assignPrimaryFocusRef (ref)
    -- upvalues: buildJoinCardActionsComponent (val), Button (val), FFlagLuaAppAddTestIdsForArrow (val)
    -- upvalues: FFlagJoinabilityCTAContextCopy (val), View (val), appendIarcRatingIcon (val), Image (val)
    -- upvalues: FFlagBlockEDPClickthrough (val), StateLayerAffordance (val), Text (val), Icon (val), IconSize (val)
    -- upvalues: AgeCheckUpsellCTA (val), ButtonVariant (val), InputSize (val), Foundation (val)
    -- types: a1: table
    local u80, v1, v2, v3, v4, v5, v6, v7, v8, v9
    local v10 = useTokens()
    local v11 = useScaledValue(u130)
    local v12 = useLocalization({
        isPlaying = "Feature.Friends.Text.IsPlaying",
        joinButton = "Feature.Profile.Action.JoinGame",
        chat = "Feature.Profile.Action.Chat",
        viewProfile = "Feature.Profile.Action.ViewProfile",
        playTogether = "Feature.GameJoin.Label.PlayTogether",
        playTogetherSoon = "Feature.GameJoin.Label.PlayTogetherSoon",
        differentServer = "Feature.GameJoin.Description.DifferentServer",
        played = "Feature.GameJoin.Label.Played",
    })
    local v13 = if not FFlagCoplayHistoryGameJoinCard then nil else useLocalization(ContextCopyTextKeys)
    local layoutOrder = a1.layoutOrder
    local playerName = a1.playerName
    local experienceName = a1.experienceName
    local v14 = nil
    local v15 = nil
    local Size_1500 = 0

    if FFlagSocialPlayIarcRatingLogo then
        if useGetFullRatingIcon ~= nil then
            local v16, v17 = useGetFullRatingIcon(if not a1.isOpen then nil else a1.universeId)
            v14 = v16
            v15 = v17
        end

        Size_1500 = if not a1.isConsole then
            v10.Size.Size_1300
        else
            v10.Size.Size_1500
    end

    local gameIconUrl = a1.gameIconUrl
    local isLoading = a1.isLoading
    local Size_1500_2 = if not a1.isConsole then
        v10.Size.Size_1000
    else
        v10.Size.Size_1500
    local v18 = React.useMemo(
        function() -- Line: 136; upvalues: getBuilderIconForCurrentPlatform (upval)
            return getBuilderIconForCurrentPlatform()
        end,
        {}
    )
    local v19 = {a1}
    local v20 = React.useCallback(
        function() -- Line: 140; upvalues: a1 (val), viewEDPsourceValues (upval)
            a1.onViewExperienceDetails(viewEDPsourceValues.Thumbnail)
        end,
        v19
    )
    local v21 = {a1}
    local v22 = React.useCallback(
        function() -- Line: 144; upvalues: a1 (val), viewEDPsourceValues (upval)
            a1.onViewExperienceDetails(viewEDPsourceValues.Title)
        end,
        v21
    )
    local v23 = {a1}
    v19 = React.useCallback(
        function() -- Line: 148; upvalues: a1 (val), viewProfileSourceValues (upval)
            if a1.onViewProfile then
                a1.onViewProfile(viewProfileSourceValues.ViewProfileButton)
            end
        end,
        v23
    )
    v21, u80 = React.useState(false)
    local v24 = React.useCallback(
        function(a1) -- Line: 155; upvalues: u80 (val), ControlState (upval)
            u80(a1 == ControlState.Hover)
        end,
        {}
    )
    local viewProfile_2 = if not v21 then v12.viewProfile else ("<u>%*</u>"):format(v12.viewProfile)
    local isConsole = FFlagConsoleOpenGameJoinCard and a1.isConsole
    local v25 = nil

    if FFlagDesktopGameJoinCardGamepadSupport or FFlagConsoleOpenGameJoinCard then
        v25 = useGameJoinCardGamepadNavigation(a1.onClose, a1.isOpen ~= false)
    end

    local primaryButtonFocusRef = if v25 == nil then
        nil
    else
        if not FFlagDesktopGameJoinCardGamepadSupport then
            nil
        else
            if a1.isConsole then nil else v25.primaryButtonFocusRef
    local rootRef = if v25 == nil then
        nil
    else
        if not (if not a1.isConsole then FFlagDesktopGameJoinCardGamepadSupport else isConsole) then
            nil
        else
            v25.rootRef
    local v26 = nil

    if FFlagDesktopGameJoinCardGamepadSupport or FFlagConsoleOpenGameJoinCard then
        v26 = useComposedRef(rootRef, a1.focusRootRef)
    end

    local v27 = a1.ageCheckRequired == true
    local v28 = {}
    local v29 = nil

    if FFlagJoinabilityCTARefactor or FFlagGameJoinCardContent and a1.content ~= nil then
        if not a1.areActionsLoading then
            local actions = primaryButtonFocusRef
                and assignPrimaryFocusRef(a1.actions, primaryButtonFocusRef)
                or a1.actions
            v2 = if not FFlagCoplayHistoryGameJoinCard then
                {
                    playTogether = v12.playTogether,
                    playTogetherSoon = v12.playTogetherSoon,
                    differentServer = v12.differentServer,
                }
            else
                v13
            local onClose_2 = a1.onClose
            local isCoplayInviteCard = if not FFlagCoplayHistoryGameJoinCard then
                nil
            else
                a1.isCoplayInviteCard
            local v30, v31 = buildJoinCardActionsComponent(
                actions,
                v2,
                onClose_2,
                function(a1, a2)
                    -- Line: 209
                    -- upvalues: React (upval), Button (upval), FFlagLuaAppAddTestIdsForArrow (upval)
                    return React.createElement(
                        Button,
                        {
                            tag = "align-x-center fill size-full-0",
                            ref = a1.focusRef,
                            text = a1.text,
                            onActivated = function() -- Line: 213; upvalues: a1 (val)
                                a1.onActivated()
                            end,
                            isLoading = a1.isLoading,
                            isDisabled = a1.isDisabled,
                            variant = a1.variant,
                            size = a1.inputSize,
                            width = a1.width,
                            LayoutOrder = a2,
                            testId = if not FFlagLuaAppAddTestIdsForArrow then
                                nil
                            else
                                ("--game-join-card-action-%*"):format(a1.id),
                        }
                    )
                end,
                isCoplayInviteCard
            )
            v28 = v30
            v29 = v31
        else
            v28.ActionsLoading = React.createElement(
                Skeleton,
                {
                    LayoutOrder = 1,
                    Size = UDim2.new(1, 0, 0, v10.Size.Size_600),
                    radius = Radius.Medium,
                }
            )
        end
    end

    if FFlagJoinabilityCTAContextCopy then
        v1 = not a1.isConsole
    else
        v1 = FFlagCoplayHistoryGameJoinCard

        if v1 then
            v1 = false

            if a1.isCoplayInviteCard == true then
                v1 = not a1.isConsole
            end
        end
    end

    local createElement_2 = React.createElement
    v2 = {tag = "col gap-medium padding-large radius-medium stroke-thin stroke-muted"}
    v2.Size = UDim2.fromOffset(v11, 0)
    v2.AutomaticSize = Enum.AutomaticSize.Y
    v2.LayoutOrder = layoutOrder
    local OverMedia_100 = if not FFlagSocialPlayIarcRatingLogo then
        v10.Color.OverMedia.OverMedia_300
    else
        v10.Color.OverMedia.OverMedia_100
    v2.backgroundStyle = OverMedia_100
    v2.ref = if rootRef == nil then a1.focusRootRef else v26
    v2.selectionGroup = if not isConsole then
        nil
    else
        {
            SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
            SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
            SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
            SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
        }
    local v32 = {}
    local createElement_3 = React.createElement
    local v33 = appendIarcRatingIcon
    local v34 = {}

    if isLoading then
        v4 = React.createElement(
            Skeleton,
            {
                LayoutOrder = 1,
                Size = UDim2.fromOffset(Size_1500_2, Size_1500_2),
                radius = Radius.Small,
            }
        )
    else
        local createElement_4 = React.createElement
        v5 = {
            LayoutOrder = 1,
            ClipsDescendants = true,
            Size = UDim2.fromOffset(Size_1500_2, Size_1500_2),
        }
        v6 = {
            Media = if not FFlagGameJoinCardContent then
                nil
            else
                if not a1.content then nil else a1.content.media,
        }
        local createElement_5 = React.createElement
        v8 = {
            tag = "radius-small",
            Image = gameIconUrl,
            Size = UDim2.fromScale(1, 1),
            ScaleType = Enum.ScaleType.Fit,
        }
        v8.onActivated = if FFlagBlockEDPClickthrough then
            nil
        else
            if not FFlagGameJoinCardContent then v20 else if a1.content == nil then v20 else nil
        v8.stateLayer = if FFlagBlockEDPClickthrough then
            nil
        else
            if not FFlagGameJoinCardContent then
                if not a1.onViewExperienceDetails then
                    nil
                else
                    {affordance = StateLayerAffordance.None}
            else
                if a1.content ~= nil or not a1.onViewExperienceDetails then
                    nil
                else
                    {affordance = StateLayerAffordance.None}
        v6.Thumbnail = createElement_5(Image, v8)
        v4 = createElement_4(View, v5, v6)
    end

    v34.GameIcon = v4
    local createElement_7 = React.createElement
    local v35 = View
    v5 = {tag = "col size-full-0 auto-y gap-xxsmall shrink align-x-left items-start", LayoutOrder = 2}
    v5.ZIndex = if not FFlagSocialPlayIarcRatingLogo then nil else 2
    v5.AutomaticSize = Enum.AutomaticSize.Y
    v6 = {}
    local createElement_8 = React.createElement
    v8 = {tag = "col size-full-0 auto-y shrink align-x-left items-start", LayoutOrder = 1}
    v8.AutomaticSize = Enum.AutomaticSize.Y
    local v36 = {}

    if isLoading then
        v9 = React.createElement(
            Skeleton,
            {
                LayoutOrder = 1,
                Size = UDim2.new(0.7, 0, 0, v10.Typography.BodyMedium.FontSize),
                radius = Radius.Small,
            }
        )
    else
        local createElement_9 = React.createElement
        local v37 = {
            PlayerName = React.createElement(
                Text,
                {
                    tag = "shrink auto-xy text-body-medium content-default text-no-wrap text-truncate-end text-align-x-left",
                    LayoutOrder = 1,
                    Text = playerName,
                }
            ),
        }
        local createElement_11 = React.createElement
        local v38 = {tag = "shrink-0 auto-xy text-body-medium content-default text-align-x-left", LayoutOrder = 2}
        local activityText = if not FFlagGameJoinCardContent then
            if not FFlagCoplayHistoryGameJoinCard then
                v12.isPlaying
            else
                if not a1.isCoplayInviteCard then v12.isPlaying else v12.played
        else
            if not a1.content then
                if not FFlagCoplayHistoryGameJoinCard then
                    v12.isPlaying
                else
                    if not a1.isCoplayInviteCard then v12.isPlaying else v12.played
            else
                a1.content.activityText
        v38.Text = activityText
        v37.IsPlaying = createElement_11(Text, v38)
        v9 = createElement_9(
            View,
            {
                tag = "row auto-y gap-xxsmall size-full-0 align-x-left align-y-center text-body-medium content-default text-align-x-left",
                LayoutOrder = 1,
            },
            v37
        )
    end

    v36.GameTitle = v9

    if isLoading then
        v9 = React.createElement(
            Skeleton,
            {
                LayoutOrder = 2,
                Size = UDim2.new(0.5, 0, 0, v10.Typography.TitleMedium.FontSize),
                radius = Radius.Small,
            }
        )
    else
        local createElement_13 = React.createElement
        local v39 = {
            tag = "size-full-0 auto-y",
            LayoutOrder = 2,
            onActivated = if FFlagBlockEDPClickthrough then
                nil
            else
                if not FFlagGameJoinCardContent then v22 else if a1.content == nil then v22 else nil,
        }
        v39.stateLayer = if FFlagBlockEDPClickthrough then
            nil
        else
            if not FFlagGameJoinCardContent or a1.content == nil then
                {affordance = StateLayerAffordance.None}
            else
                nil
        v9 = createElement_13(
            View,
            v39,
            {
                Label = React.createElement(
                    Text,
                    {
                        tag = "size-full-0 auto-y text-title-medium text-no-wrap text-align-x-left text-truncate-split content-emphasis",
                        Text = experienceName,
                        LayoutOrder = if not FFlagSocialPlayIarcRatingLogo then nil else 1,
                    }
                ),
            }
        )
    end

    v36.GameName = v9
    v6.GameInfo = createElement_8(View, v8, v36)

    if not a1.isConsole then
        v7 = nil
    elseif isLoading then
        v7 = React.createElement(
            Skeleton,
            {
                LayoutOrder = 2,
                Size = UDim2.new(0.6, 0, 0, v10.Typography.BodySmall.FontSize),
                radius = Radius.Small,
            }
        )
    else
        v7 = React.createElement(
            View,
            {
                LayoutOrder = 2,
                tag = "row align-x-left items-center gap-small size-full-0 auto-y",
                onActivated = a1.onPlatformProfilePressed,
                selection = if not a1.onPlatformProfilePressed then nil else {Selectable = true},
                stateLayer = if not a1.onPlatformProfilePressed then
                    nil
                else
                    {affordance = StateLayerAffordance.Background},
            },
            {
                PlatformLogo = React.createElement(
                    View,
                    {tag = "auto-xy shrink", LayoutOrder = 1},
                    {
                        LogoImage = React.createElement(
                            Icon,
                            {name = v18, size = IconSize.XSmall}
                        ),
                    }
                ),
                PlatformNameLabel = React.createElement(
                    Text,
                    {
                        tag = "fill shrink auto-y text-body-small content-default text-no-wrap text-truncate-end text-align-x-left",
                        LayoutOrder = 2,
                        Text = a1.consolePlatformLabel,
                    }
                ),
            }
        )
    end

    v6.PlatformName = v7
    v34.TextContainer = createElement_7(v35, v5, v6)
    v32.GameInfoRow = createElement_3(
        View,
        {tag = "row gap-small items-center size-full-0 auto-y align-x-left", LayoutOrder = 1},
        v33(v34, if not isLoading then v14 else nil, v15, Size_1500)
    )

    if not v1 or v29 == nil then
        v3 = nil
    else
        v3 = React.createElement(
            View,
            {tag = "col align-x-left items-start gap-xxsmall size-full-0 auto-y", LayoutOrder = 2},
            {
                CtaContextTitle = React.createElement(
                    Text,
                    {
                        tag = "auto-xy text-body-medium text-align-x-left content-emphasis",
                        LayoutOrder = 1,
                        Text = v29.title,
                    }
                ),
                CtaContextSubtitle = if v29.subtitle == nil then
                    nil
                else
                    React.createElement(
                        Text,
                        {
                            tag = "auto-xy text-label-small text-align-x-left content-muted",
                            LayoutOrder = 2,
                            Text = v29.subtitle,
                        }
                    ),
            }
        )
    end

    v32.CtaContext = v3

    if a1.isConsole then
        v3 = nil
    else
        local createElement_24 = React.createElement

        if FFlagJoinabilityCTARefactor then
            v33 = v28
        elseif not FFlagGameJoinCardContent or a1.content == nil then
            v33 = {}

            if not v27 then
                local createElement_26 = React.createElement
                v35 = {
                    tag = "align-x-center fill size-full-0",
                    LayoutOrder = 1,
                    ref = primaryButtonFocusRef,
                    text = v12.joinButton,
                    onActivated = a1.onJoin,
                    isLoading = isLoading,
                    variant = ButtonVariant.Emphasis,
                    size = InputSize.Medium,
                    width = UDim.new(1, 0),
                    testId = if not FFlagLuaAppAddTestIdsForArrow then nil else "--game-join-card-action-JoinExperience",
                }
                v34 = createElement_26(Button, v35)
            else
                local createElement_25 = React.createElement
                v35 = {LayoutOrder = 1}
                local onAgeCheckPressed = a1.onAgeCheckPressed
                    or function() -- Line: 431
                    end
                v35.onUnlockPressed = onAgeCheckPressed
                v35.focusRef = primaryButtonFocusRef
                v34 = createElement_25(AgeCheckUpsellCTA, v35)
            end

            v33.JoinButton = v34
            v33.ChatButton = if a1.onChat == nil then
                nil
            else
                React.createElement(
                    Button,
                    {
                        tag = "align-x-center fill size-full-0",
                        LayoutOrder = 2,
                        text = v12.chat,
                        onActivated = a1.onChat,
                        variant = ButtonVariant.Standard,
                        size = InputSize.Medium,
                        width = UDim.new(1, 0),
                    }
                )
            v33.ViewProfileButton = if a1.onViewProfile == nil then
                nil
            else
                React.createElement(
                    View,
                    {
                        tag = "row align-x-center align-y-center",
                        LayoutOrder = 3,
                        Size = UDim2.new(1, 0, 0, v10.Size.Size_600),
                        onActivated = v19,
                        onStateChanged = v24,
                        stateLayer = {affordance = StateLayerAffordance.None},
                        testId = if not FFlagLuaAppAddTestIdsForArrow then nil else "--game-join-card-action-ViewProfile",
                    },
                    {
                        Label = React.createElement(
                            Text,
                            {
                                RichText = true,
                                tag = "auto-xy text-title-medium text-align-x-center content-emphasis",
                                Text = viewProfile_2,
                            }
                        ),
                    }
                )
        else
            v33 = v28
        end

        v3 = createElement_24(
            View,
            {tag = "col gap-small size-full-0 auto-y", LayoutOrder = 3},
            v33
        )
    end

    v32.Actions = v3

    return React.createElement(
        Foundation.Popover.Root,
        {isOpen = a1.isOpen},
        {
            Anchor = React.createElement(
                Foundation.Popover.Anchor,
                {anchorRef = a1.anchorRef}
            ),
            Content = React.createElement(
                Foundation.Popover.Content,
                {
                    hasArrow = false,
                    align = Foundation.Enums.PopoverAlign.Center,
                    side = if not a1.isConsole then
                        Foundation.Enums.PopoverSide.Bottom
                    else
                        {
                            position = Foundation.Enums.PopoverSide.Bottom,
                            offset = v10.Padding.Small,
                        },
                    radius = Foundation.Enums.Radius.Medium,
                    backgroundStyle = v10.Color.None,
                    onPressedOutside = a1.onClose,
                },
                {GameJoinCard = createElement_2(View, v2, v32)}
            ),
        }
    )
end