-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Components.SquadLobby.SquadLobbyUserCard
-- Decompile time: 27.48 ms

local Squads = script:FindFirstAncestor("Squads")
local dependencies = require(Squads.dependencies)
local Parent = Squads.Parent
local CrossExperienceVoice = require(Parent.CrossExperienceVoice)
local UIBlox = require(Parent.UIBlox)
local UserProfiles = require(Parent.UserProfiles)
local getStandardSizeAvatarHeadShotRbxthumb = require(Parent.UserLib).Utils.getStandardSizeAvatarHeadShotRbxthumb
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local BuilderIcons = require(Parent.BuilderIcons)
local Hooks = require(Parent.SquadsCore.Hooks)
local Foundation = dependencies.Foundation
local React = dependencies.React
local SharedFlags = dependencies.SharedFlags
local useLocalization = dependencies.Hooks.useLocalization
local FFlagSquadsEnableFoundationTestIds = require(Squads.Flags.FFlagSquadsEnableFoundationTestIds)
local useGetPresenceByUserId = require(Parent.FriendsCommon).Hooks.useGetPresenceByUserId
local PresenceType = require(Parent.DataHydration).Presence.PresenceEnums.PresenceType
local useParticipant = CrossExperienceVoice.Hooks.useParticipant
local useIsVoiceConnected = CrossExperienceVoice.Hooks.useIsVoiceConnected
local useIsActiveParticipant = CrossExperienceVoice.Hooks.useIsActiveParticipant
local useAnimatedTransparency = CrossExperienceVoice.Hooks.useAnimatedTransparency
local useIsParticipantMuted = CrossExperienceVoice.Hooks.useIsParticipantMuted
local useIsVoiceConnecting = CrossExperienceVoice.Hooks.useIsVoiceConnecting
local useIsMicPermissionsError = CrossExperienceVoice.Hooks.useIsMicPermissionsError
local useIsParticipantInOtherAudioContext = CrossExperienceVoice.Hooks.useIsParticipantInOtherAudioContext
local useIsParticipantMutedLocally = CrossExperienceVoice.Hooks.useIsParticipantMutedLocally
local useTokens = Foundation.Hooks.useTokens
local useSquadUserDropdownMenuButtons = require(Squads.Hooks.useSquadUserDropdownMenuButtons)
local useIsLocalPlayerPartyVoiceEligible = Hooks.useIsLocalPlayerPartyVoiceEligible
local useIsUserPartyVoiceEligible = Hooks.useIsUserPartyVoiceEligible
local useIsCurrentSquadPartyVoiceEligible = Hooks.useIsCurrentSquadPartyVoiceEligible
local GetFFlagEnableCrossExpVoice = SharedFlags.GetFFlagEnableCrossExpVoice
local IconSize = Foundation.Enums.IconSize
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel

require(Squads.Common.ModelTypes)

local SquadUserPartyStatus = require(Squads.Enums.SquadUserPartyStatus)
local SquadLobbyUserOverflowMenuContainer = require(Squads.Components.SquadLobby.SquadLobbyUserOverflowMenu.SquadLobbyUserOverflowMenuContainer)
local u108 = game:DefineFastInt("PartyVoiceActivityIndicatorDebounceMs", 100)
local u114 = game:DefineFastInt("PartyVoiceActivityIndicatorAnimationMs", 100)
local FFlagEnablePartyVoiceChangersInLua = SharedFlags.FFlagEnablePartyVoiceChangersInLua
local FFlagEnableBlackbirdCheck = SharedFlags.FFlagEnableBlackbirdCheck
local FFlagSquadMemberJoinDialogAndOverflowMenu = require(Squads.Flags.FFlagSquadMemberJoinDialogAndOverflowMenu)
local useIsRobloxSubscriber = UserProfiles.Hooks.useIsRobloxSubscriber

return function(a1)
    -- Line: 81
    -- upvalues: useLocalization (val), useTokens (val), useAnimatedTransparency (val), u114 (val)
    -- upvalues: useIsRobloxSubscriber (val), FFlagEnableBlackbirdCheck (val), UserProfiles (val)
    -- upvalues: getStandardSizeAvatarHeadShotRbxthumb (val), useGetPresenceByUserId (val), PresenceType (val)
    -- upvalues: useLocalUserId (val), GetFFlagEnableCrossExpVoice (val), useIsVoiceConnected (val)
    -- upvalues: useIsMicPermissionsError (val), useParticipant (val), useIsVoiceConnecting (val)
    -- upvalues: useIsActiveParticipant (val), useIsLocalPlayerPartyVoiceEligible (val)
    -- upvalues: useIsUserPartyVoiceEligible (val), useIsCurrentSquadPartyVoiceEligible (val)
    -- upvalues: useIsParticipantMutedLocally (val), useIsParticipantMuted (val)
    -- upvalues: useIsParticipantInOtherAudioContext (val), FFlagEnablePartyVoiceChangersInLua (val), React (val)
    -- upvalues: CrossExperienceVoice (val), u108 (val), SquadUserPartyStatus (val), Foundation (val), IconSize (val)
    -- upvalues: FFlagSquadsEnableFoundationTestIds (val), BuilderIcons (val), useSquadUserDropdownMenuButtons (val)
    -- upvalues: FFlagSquadMemberJoinDialogAndOverflowMenu (val), StateLayerAffordance (val), ImageSetLabel (val)
    -- upvalues: SquadLobbyUserOverflowMenuContainer (val)
    -- types: a1: table
    local inExperiencePresenceText
    local u3 = useLocalization({
        connectingText = "Feature.Squads.Label.Connecting",
        inExperiencePresenceText = "Common.Presence.Label.InExperience",
        invitedText = "Feature.Squads.Description.Invited",
        noResponseText = "Feature.Squads.Description.NoResponse",
        onlinePresenceText = "Common.Presence.Label.Online",
    })
    local u5 = useTokens()
    local v1, u11 = useAnimatedTransparency(1, u114, Enum.EasingStyle.Cubic)
    local u21 = useIsRobloxSubscriber(if not FFlagEnableBlackbirdCheck then nil else tostring(a1.user.userId))
    local v2 = UserProfiles.Hooks.useUserProfilesFetch({
        userIds = {(tostring(a1.user.userId))},
        query = UserProfiles.Queries.userProfilesCombinedNameByUserIds,
    })
    local u45 = ""

    if v2.data then
        u45 = UserProfiles.Selectors.getCombinedNameFromId(v2.data, a1.user.userId)
    end

    local v3 = getStandardSizeAvatarHeadShotRbxthumb((tostring(a1.user.userId)))
    local u58 = ("--social-squad-lobby-user-card-%*"):format(a1.user.userId)
    local v4 = useGetPresenceByUserId((tostring(a1.user.userId)))
    local u70 = v4

    if u70 then
        u70 = v4.userPresenceType == PresenceType.InGame
    end

    if not u70 then
        inExperiencePresenceText = u3.onlinePresenceText
    else
        local lastLocation = v4 and v4.lastLocation
        inExperiencePresenceText = if not lastLocation then
            u3.inExperiencePresenceText
        else
            if lastLocation == "" then u3.inExperiencePresenceText else lastLocation
    end

    local isConnecting = a1.isConnecting
    local v5 = tonumber((useLocalUserId())) or 0
    local v6 = v5 == a1.user.userId
    local u135 = false
    local u225 = false
    local u233 = false
    local u176 = false
    local u130 = false
    local u167 = false
    local isVoiceChangerActive = false

    if GetFFlagEnableCrossExpVoice() then
        local v7 = useIsVoiceConnected()
        local v8 = useIsMicPermissionsError()
        local v9 = useParticipant(a1.user.userId)
        u130 = useIsVoiceConnecting() and v6
        u135 = useIsActiveParticipant(a1.user.userId)
        local v10 = useIsLocalPlayerPartyVoiceEligible()
        local v11 = useIsUserPartyVoiceEligible(a1.user.userId)
        local v12 = useIsCurrentSquadPartyVoiceEligible() == true
        local v13 = useIsParticipantMutedLocally(a1.user.userId) == true
        u167 = v11 and v12 and not v6 and v13
        u176 = useIsParticipantMuted(a1.user.userId) and not u167
        local v14 = useIsParticipantInOtherAudioContext(v5, a1.user.userId) == true
        u225 = v12 and v10 and v11 and (not v7 or not v9 or v14 or v8)
        u233 = v12 and v10 and not v11
        isVoiceChangerActive = if not FFlagEnablePartyVoiceChangersInLua then
            false
        else
            if not v9 then false else v9.isVoiceChangerActive
    end

    local u259 = React.useMemo(
        function() -- Line: 174; upvalues: CrossExperienceVoice (upval), u11 (val), u108 (upval)
            return CrossExperienceVoice.Utils.debounce(
                function(a1) -- Line: 175; upvalues: u11 (upval); types: a1: number
                    u11(a1)
                end,
                u108
            )
        end,
        {}
    )
    local v15 = {u135}

    React.useEffect(
        function() -- Line: 180; upvalues: GetFFlagEnableCrossExpVoice (upval), u135 (ref), u259 (val), u11 (val)
            if GetFFlagEnableCrossExpVoice() then
                if u135 then
                    u259.cancel()
                    u11(0)

                    return
                end

                u259.call(1)
            end
        end,
        v15
    )

    local useMemo_2 = React.useMemo
    v15 = {
        a1.user and a1.user.partyStatus,
        inExperiencePresenceText,
        isConnecting,
        u130,
        u3.noResponse,
        u3.invitedText,
        u3.connectingText,
    }
    local u342 = useMemo_2(
        function()
            -- Line: 192
            -- upvalues: a1 (val), SquadUserPartyStatus (upval), u3 (val), isConnecting (val), u130 (ref)
            -- upvalues: inExperiencePresenceText (ref)
            if a1.user.partyStatus == SquadUserPartyStatus.NoResponse then
                return u3.noResponseText
            end

            if a1.user.partyStatus == SquadUserPartyStatus.Invited then
                return u3.invitedText
            end

            if not isConnecting and not u130 then
                return inExperiencePresenceText
            end

            return u3.connectingText
        end,
        v15
    )
    local useMemo_3 = React.useMemo
    local v16 = {a1.user and a1.user.partyStatus, isConnecting, u130, u70, u58}
    local u409 = useMemo_3(
        function()
            -- Line: 214
            -- upvalues: a1 (val), SquadUserPartyStatus (upval), React (upval), Foundation (upval), IconSize (upval)
            -- upvalues: u5 (val), FFlagSquadsEnableFoundationTestIds (upval), u58 (val), isConnecting (val), u130 (ref)
            -- upvalues: u70 (val)
            if a1.user.partyStatus == SquadUserPartyStatus.Invited then
                return React.createElement(
                    Foundation.View,
                    {tag = "auto-xy"},
                    {
                        LoadingIcon = React.createElement(
                            Foundation.Loading,
                            {
                                LayoutOrder = 1,
                                size = IconSize.Small,
                                Padding = u5.Padding.XSmall,
                                testId = if not FFlagSquadsEnableFoundationTestIds then
                                    nil
                                else
                                    ("%*--loading"):format(u58),
                            }
                        ),
                    }
                )
            end

            if a1.user.partyStatus == SquadUserPartyStatus.NoResponse then
                return nil
            end

            if not isConnecting and not u130 then
                if u70 then
                    return React.createElement(
                        Foundation.Icon,
                        {
                            LayoutOrder = 1,
                            name = "icons/common/play",
                            size = IconSize.Small,
                            style = u5.Color.Content.Emphasis,
                            testId = if not FFlagSquadsEnableFoundationTestIds then
                                nil
                            else
                                ("%*--in-game-icon"):format(u58),
                        }
                    )
                end

                return nil
            end

            return React.createElement(
                Foundation.View,
                {tag = "auto-xy"},
                {
                    LoadingIcon = React.createElement(
                        Foundation.Loading,
                        {
                            LayoutOrder = 1,
                            size = IconSize.Small,
                            Padding = u5.Padding.XSmall,
                            testId = if not FFlagSquadsEnableFoundationTestIds then nil else ("%*--loading"):format(u58),
                        }
                    ),
                }
            )
        end,
        v16
    )
    local useMemo_4 = React.useMemo
    local v17 = {}
    local v18 = u45
    local v19 = u176
    local v20 = u167
    local isBlocked = a1.isBlocked
    local v21 = u225
    local v22 = u233
    v17[1] = v18
    v17[2] = v19
    v17[3] = v20
    v17[4] = isBlocked
    v17[5] = u5
    v17[6] = v21
    v17[7] = v22
    v17[8] = if not FFlagEnablePartyVoiceChangersInLua then nil else isVoiceChangerActive
    v17[9] = if not FFlagEnableBlackbirdCheck then nil else u21
    v17[10] = u58
    v15 = useMemo_4(
        function()
            -- Line: 249
            -- upvalues: u45 (ref), React (upval), u5 (val), a1 (val), Foundation (upval), IconSize (upval)
            -- upvalues: FFlagSquadsEnableFoundationTestIds (upval), u58 (val), u167 (ref), u176 (ref), u225 (ref)
            -- upvalues: u233 (ref), FFlagEnablePartyVoiceChangersInLua (upval), isVoiceChangerActive (ref)
            -- upvalues: BuilderIcons (upval), FFlagEnableBlackbirdCheck (upval), u21 (val)
            local v1

            if u45 == "" then
                return nil
            end

            local createElement = React.createElement
            local v2 = {
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                AutomaticSize = Enum.AutomaticSize.Y,
                Size = UDim2.fromScale(1, 0),
            }
            local v3 = {}
            local createElement_2 = React.createElement
            local v4 = {
                FillDirection = Enum.FillDirection.Horizontal,
                Padding = UDim.new(0, u5.Gap.XSmall + 2),
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Center,
            }
            v3.UIListLayout = createElement_2("UIListLayout", v4)
            v3.BlockedIcon = if not a1.isBlocked then
                nil
            else
                React.createElement(
                    Foundation.Icon,
                    {
                        LayoutOrder = 1,
                        name = "icons/status/unavailable_small",
                        size = IconSize.Small,
                        style = u5.Color.Extended.Red.Red_800,
                        testId = if not FFlagSquadsEnableFoundationTestIds then nil else ("%*--blocked-icon"):format(u58),
                    }
                )
            v3.MutedLocallyIcon = if not u167 then
                nil
            else
                React.createElement(
                    Foundation.Icon,
                    {
                        LayoutOrder = 2,
                        name = "icons/controls/voice/microphone_off_small_dark",
                        size = IconSize.Small,
                        style = u5.Color.Extended.Red.Red_800,
                        testId = if not FFlagSquadsEnableFoundationTestIds then
                            nil
                        else
                            ("%*--muted-locally-icon"):format(u58),
                    }
                )
            v3.MutedIcon = if not u176 then
                nil
            else
                React.createElement(
                    Foundation.Icon,
                    {
                        LayoutOrder = 3,
                        name = "icons/controls/microphoneMute_small",
                        size = IconSize.Small,
                        style = u5.Color.Content.Emphasis,
                        testId = if not FFlagSquadsEnableFoundationTestIds then nil else ("%*--muted-icon"):format(u58),
                    }
                )
            v3.NotVoiceParticipantIcon = if not u225 then
                nil
            else
                React.createElement(
                    Foundation.Icon,
                    {
                        LayoutOrder = 4,
                        name = "icons/controls/headphoneDeafen_small",
                        size = IconSize.Small,
                        style = u5.Color.Content.Emphasis,
                        testId = if not FFlagSquadsEnableFoundationTestIds then
                            nil
                        else
                            ("%*--not-voice-participant-icon"):format(u58),
                    }
                )
            v3.NotEligibleVoiceParticipant = if not u233 then
                nil
            else
                React.createElement(
                    Foundation.Icon,
                    {
                        LayoutOrder = 5,
                        name = "icons/controls/headphoneDeafen_small",
                        size = IconSize.Small,
                        style = u5.Color.System.Warning,
                        testId = if not FFlagSquadsEnableFoundationTestIds then
                            nil
                        else
                            ("%*--not-eligible-voice-participant-icon"):format(u58),
                    }
                )
            v3.VoiceChangerActiveIcon = if not FFlagEnablePartyVoiceChangersInLua
                or not isVoiceChangerActive then
                nil
            else
                React.createElement(
                    Foundation.Icon,
                    {
                        LayoutOrder = 6,
                        size = IconSize.Small,
                        name = BuilderIcons.Icon.DiamondSimplified,
                        style = u5.Color.Content.Emphasis,
                        testId = if not FFlagSquadsEnableFoundationTestIds then
                            nil
                        else
                            ("%*--voice-changer-icon"):format(u58),
                    }
                )
            v3.NameTextLabel = if FFlagEnableBlackbirdCheck then
                nil
            else
                React.createElement(
                    Foundation.Text,
                    {
                        TextWrapped = false,
                        AutomaticSize = Enum.AutomaticSize.Y,
                        backgroundStyle = u5.Color.None,
                        colorstyle = u5.Color.Content.Emphasis,
                        fontStyle = u5.Typography.TitleMedium,
                        LayoutOrder = if not FFlagEnablePartyVoiceChangersInLua then 6 else 7,
                        Text = u45,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextYAlignment = Enum.TextYAlignment.Center,
                        TextTruncate = Enum.TextTruncate.AtEnd,
                        testId = if not FFlagSquadsEnableFoundationTestIds then nil else ("%*--name"):format(u58),
                    },
                    {
                        UIFlexItem = React.createElement(
                            "UIFlexItem",
                            {FlexMode = Enum.UIFlexMode.Fill}
                        ),
                    }
                )

            if not FFlagEnableBlackbirdCheck then
                v1 = nil
            else
                local createElement_11 = React.createElement
                v4 = {
                    BackgroundTransparency = 1,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Size = UDim2.fromScale(0, 0),
                }
                v4.LayoutOrder = if not FFlagEnablePartyVoiceChangersInLua then 6 else 7
                local v5 = {
                    Layout = React.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Horizontal,
                            Padding = UDim.new(0, u5.Gap.XSmall),
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                        }
                    ),
                }
                v5.FlexFill = React.createElement(
                    "UIFlexItem",
                    {FlexMode = Enum.UIFlexMode.Fill}
                )
                v5.NameText = React.createElement(
                    Foundation.Text,
                    {
                        LayoutOrder = 1,
                        TextWrapped = false,
                        AutomaticSize = Enum.AutomaticSize.XY,
                        backgroundStyle = u5.Color.None,
                        colorstyle = u5.Color.Content.Emphasis,
                        fontStyle = u5.Typography.TitleMedium,
                        Text = u45,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextYAlignment = Enum.TextYAlignment.Center,
                        TextTruncate = Enum.TextTruncate.AtEnd,
                        testId = if not FFlagSquadsEnableFoundationTestIds then nil else ("%*--name"):format(u58),
                    },
                    {
                        UIFlexItem = React.createElement(
                            "UIFlexItem",
                            {FlexMode = Enum.UIFlexMode.Shrink}
                        ),
                    }
                )
                v5.SubscriptionBadge = if not u21 then
                    nil
                else
                    React.createElement(
                        Foundation.Icon,
                        {
                            LayoutOrder = 2,
                            size = IconSize.Small,
                            name = Foundation.Enums.IconName.RobloxPlus,
                            style = u5.Color.Content.Emphasis,
                            testId = if not FFlagSquadsEnableFoundationTestIds then
                                nil
                            else
                                ("%*--subscription-badge"):format(u58),
                        }
                    )
                v1 = createElement_11("Frame", v4, v5)
            end

            v3.NameAndBadge = v1

            return (createElement("Frame", v2, v3))
        end,
        v17
    )
    local useMemo_5 = React.useMemo
    v18 = {
        isConnecting,
        u130,
        u70,
        u3.connectingText,
        inExperiencePresenceText,
        u5,
        u409,
        u342,
        u58,
    }
    v16 = useMemo_5(
        function()
            -- Line: 401
            -- upvalues: React (upval), u5 (val), u409 (val), Foundation (upval), u342 (val)
            -- upvalues: FFlagSquadsEnableFoundationTestIds (upval), u58 (val)
            return React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 2,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Size = UDim2.fromScale(1, 0),
                },
                {
                    UIListLayout = React.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Horizontal,
                            Padding = UDim.new(0, u5.Gap.XSmall),
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                        }
                    ),
                    PresenceIcon = u409,
                    PresenceTextLabel = React.createElement(
                        Foundation.Text,
                        {
                            LayoutOrder = 2,
                            TextWrapped = false,
                            AutomaticSize = Enum.AutomaticSize.Y,
                            backgroundStyle = u5.Color.None,
                            colorstyle = u5.Color.Content.Default,
                            fontStyle = u5.Typography.BodyMedium,
                            Text = u342,
                            TextXAlignment = Enum.TextXAlignment.Left,
                            TextYAlignment = Enum.TextYAlignment.Center,
                            TextTruncate = Enum.TextTruncate.AtEnd,
                            testId = if not FFlagSquadsEnableFoundationTestIds then nil else ("%*--presence"):format(u58),
                        },
                        {
                            UIFlexItem = React.createElement(
                                "UIFlexItem",
                                {FlexMode = Enum.UIFlexMode.Fill}
                            ),
                        }
                    ),
                }
            )
        end,
        v18
    )
    v17 = useSquadUserDropdownMenuButtons(a1.user.userId, a1.isInExperience)
    v18 = #v17 < 1
    v19 = not v6 and not v18
    local u588 = false

    if FFlagSquadMemberJoinDialogAndOverflowMenu then
        v19 = not v6
        u588 = table.find(v17, "JoinButton") ~= nil
    end

    local openSquadVoiceAbuseReport = a1.openSquadVoiceAbuseReport
    local v23 = isConnecting

    if not v23 then
        v23 = u130

        if not v23 then
            v23 = true

            if a1.user.partyStatus ~= SquadUserPartyStatus.Invited then
                v23 = a1.user.partyStatus == SquadUserPartyStatus.NoResponse
            end
        end
    end

    local useCallback = React.useCallback
    local v24 = {a1.onActivated, a1.user.userId, u588}
    v21 = useCallback(
        function() -- Line: 462; upvalues: FFlagSquadMemberJoinDialogAndOverflowMenu (upval), u588 (ref), a1 (val)
            if FFlagSquadMemberJoinDialogAndOverflowMenu and not u588 then
                return
            end

            if a1.onActivated then
                a1.onActivated((tostring(a1.user.userId)))
            end
        end,
        v24
    )
    local createElement = React.createElement
    local View = Foundation.View
    local v25 = {
        LayoutOrder = a1.layoutOrder,
        Size = a1.size,
        backgroundStyle = u5.Color.Surface.Surface_200,
        cornerRadius = UDim.new(0, u5.Radius.Medium),
        isDisabled = v23,
    }
    v25.onActivated = if not a1.onActivated then nil else if not v19 then nil else v21
    v25.stateLayer = if not FFlagSquadMemberJoinDialogAndOverflowMenu or u588 then
        nil
    else
        {affordance = StateLayerAffordance.None}
    v25.testId = if not FFlagSquadsEnableFoundationTestIds then nil else u58
    local v26 = {
        AvatarImage = React.createElement(
            ImageSetLabel,
            {
                ZIndex = 0,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromOffset(96, 96),
                BackgroundColor3 = u5.Color.Shift.Shift_300.Color3,
                BackgroundTransparency = u5.Color.Shift.Shift_300.Transparency,
                Image = v3,
            },
            {
                UICorner = React.createElement(
                    "UICorner",
                    {CornerRadius = UDim.new(1, 0)}
                ),
            }
        ),
    }
    v26.GradientFrame = React.createElement(
        "Frame",
        {
            ZIndex = 1,
            Size = UDim2.fromScale(1, 0.5),
            Position = UDim2.fromScale(0, 1),
            AnchorPoint = Vector2.new(0, 1),
            BackgroundColor3 = u5.Color.Surface.Surface_100.Color3,
            BackgroundTransparency = u5.Color.Surface.Surface_100.Transparency,
        },
        {
            UICorner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, u5.Radius.Medium)}
            ),
            UIGradient = React.createElement(
                "UIGradient",
                {
                    Rotation = 90,
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 1),
                        (NumberSequenceKeypoint.new(1, 0)),
                    }),
                },
                {}
            ),
        }
    )
    v26.InactiveOverlay = if isConnecting
        or u225 or u130 or a1.user.partyStatus == SquadUserPartyStatus.Invited then
        React.createElement(
            Foundation.View,
            {
                tag = "size-full radius-medium",
                backgroundStyle = {
                    Transparency = 0.25,
                    Color3 = u5.Color.Surface.Surface_100.Color3,
                },
            },
            {}
        )
    else
        if a1.user.partyStatus ~= SquadUserPartyStatus.NoResponse then
            nil
        else
            React.createElement(
                Foundation.View,
                {
                    tag = "size-full radius-medium",
                    backgroundStyle = {
                        Transparency = 0.25,
                        Color3 = u5.Color.Surface.Surface_100.Color3,
                    },
                },
                {}
            )
    v26.TextContainer = React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            ZIndex = 2,
            AutomaticSize = Enum.AutomaticSize.Y,
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.fromScale(0, 1),
            Size = UDim2.fromScale(1, 0),
        },
        {
            UIListLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Bottom,
                }
            ),
            UIPadding = React.createElement(
                "UIPadding",
                {
                    PaddingBottom = UDim.new(0, u5.Padding.Medium),
                    PaddingLeft = UDim.new(0, u5.Padding.Medium),
                    PaddingRight = UDim.new(0, u5.Padding.Medium),
                    PaddingTop = UDim.new(0, u5.Padding.Medium),
                }
            ),
            Name = v15,
            Presence = if a1.isBlocked then nil else v16,
        }
    )
    v26.OverflowMenu = if not FFlagSquadMemberJoinDialogAndOverflowMenu
        or v6 or v23 or not openSquadVoiceAbuseReport then
        nil
    else
        React.createElement(
            SquadLobbyUserOverflowMenuContainer,
            {
                userId = tostring(a1.user.userId),
                isInExperience = a1.isInExperience,
                openSquadVoiceAbuseReport = openSquadVoiceAbuseReport,
            }
        )
    v26.ActiveBorder = React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            ZIndex = 4,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            Size = UDim2.new(1, -8, 1, -8),
        },
        {
            UICorner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, u5.Radius.Medium - 4)}
            ),
            UIStroke = React.createElement(
                "UIStroke",
                {
                    Thickness = 4,
                    Color = u5.Color.Extended.Green.Green_800.Color3,
                    Transparency = v1,
                }
            ),
        }
    )
    v26.DefaultBorder = React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            ZIndex = 3,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            Size = UDim2.new(1, -2, 1, -2),
        },
        {
            UICorner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, u5.Radius.Medium - 1)}
            ),
            UIStroke = React.createElement(
                "UIStroke",
                {
                    Thickness = 1,
                    Color = u5.Color.Stroke.Default.Color3,
                    Transparency = v1:map(function(a1) -- Line: 599; upvalues: u5 (val)
                        if a1 < 0.9 then
                            return 1
                        end

                        return u5.Color.Stroke.Default.Transparency
                    end),
                }
            ),
        }
    )

    return (createElement(View, v25, v26))
end