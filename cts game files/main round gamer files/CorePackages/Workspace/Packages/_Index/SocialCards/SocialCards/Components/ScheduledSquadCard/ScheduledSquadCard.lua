-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCards.SocialCards.Components.ScheduledSquadCard.ScheduledSquadCard
-- Decompile time: 10.68 ms

local LocalizationService = game:GetService("LocalizationService")
local Parent = script:FindFirstAncestor("SocialCards").Parent
local Cryo = require(Parent.Cryo)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local SquadExternalContractProvider = require(Parent.SquadsCore.SquadExternalContractProvider)

require(Parent.SquadsCore.Types)

local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useNavigation = require(Parent.Navigation).useNavigation
local UserProfileStore = require(Parent.UserProfiles).Stores.UserProfileStore
local AvatarGroup = Foundation.AvatarGroup
local AvatarGroupType = Foundation.Enums.AvatarGroupType
local InputSize = Foundation.Enums.InputSize
local useTokens = Foundation.Hooks.useTokens
local ScheduledSquadActionEnum = require(Parent.Squads.Enums).ScheduledSquadActionEnum
local ScheduledSquadActionSourceEnum = require(Parent.Squads.Enums).ScheduledSquadActionSourceEnum
local ScheduledSquadsMoreInfoSheet = require(Parent.Squads.Components).ScheduledSquadsMoreInfoSheet
local SquadButtonSourceEnum = require(Parent.Squads.Enums).SquadButtonSourceEnum
local SquadComponentAccessWrapper = require(Parent.Squads.Components).SquadComponentAccessWrapper
local SquadJoinButton = require(Parent.Squads.Components).SquadJoinButton
local GetScheduledSquadsStore = require(Parent.SquadsCore.Stores).GetScheduledSquadsStore
local SquadExternalContractContext = SquadExternalContractProvider.SquadExternalContractContext
local EventNames = require(Parent.SquadsCore.EventNames)
local useCurrentSquadId = require(Parent.SquadsCore.Hooks).useCurrentSquadId
local useScheduledSquad = require(Parent.SquadsCore.Hooks).useScheduledSquad
local u104 = game:DefineFastInt("ScheduledSquadJustStartedThreshold", 300)

return function(a1)
    -- Line: 40
    -- upvalues: useTokens (val), useNavigation (val), React (val), SquadExternalContractContext (val)
    -- upvalues: useCurrentSquadId (val), useScheduledSquad (val), u104 (val), Cryo (val), GetScheduledSquadsStore (val)
    -- upvalues: UserProfileStore (val), useLocalization (val), LocalizationService (val), EventNames (val)
    -- upvalues: ScheduledSquadActionEnum (val), ScheduledSquadActionSourceEnum (val), Foundation (val)
    -- upvalues: AvatarGroup (val), InputSize (val), AvatarGroupType (val), SquadComponentAccessWrapper (val)
    -- upvalues: SquadJoinButton (val), SquadButtonSourceEnum (val), ScheduledSquadsMoreInfoSheet (val)
    local v1 = useTokens()
    local u4 = useNavigation()
    local u8 = React.useContext(SquadExternalContractContext)
    local u10 = useCurrentSquadId()
    local u13 = a1.startTime == nil
    local v2, u18 = React.useState(false)
    local v3, u23 = React.useState(true)
    local v4, u28 = React.useState(true)
    local v5, u33 = React.useState("")
    local u37 = useScheduledSquad(a1.scheduledGroupUpId)
    local useMemo = React.useMemo
    local v6 = {a1.startTime}
    local u44 = useMemo(
        function() -- Line: 59; upvalues: a1 (val)
            if a1.startTime then
                return (DateTime.fromIsoDate(a1.startTime))
            end

            return nil
        end,
        v6
    )
    local v7 = {u44}
    local u50 = React.useMemo(
        function() -- Line: 62; upvalues: u44 (val)
            return u44 and u44.UnixTimestamp < DateTime.now().UnixTimestamp
        end,
        v7
    )
    local v8 = {u44}
    v6 = React.useMemo(
        function() -- Line: 65; upvalues: u44 (val), u104 (upval)
            local v1 = u44

            if v1 then
                v1 = false

                if u44.UnixTimestamp <= DateTime.now().UnixTimestamp then
                    v1 = DateTime.now().UnixTimestamp - u44.UnixTimestamp < u104
                end
            end

            return v1
        end,
        v8
    )
    local v9 = {u37, a1}
    v7 = React.useMemo(
        function() -- Line: 71; upvalues: u37 (val), a1 (val), Cryo (upval)
            return Cryo.List.map(
                (u37 or a1).subscribers,
                function(a1) -- Line: 73
                    return a1.userId
                end
            )
        end,
        v9
    )
    local useEffect = React.useEffect
    local v10 = {u13, u50, a1.scheduledGroupUpId}

    useEffect(
        function() -- Line: 79; upvalues: u13 (val), u50 (val), GetScheduledSquadsStore (upval), a1 (val), u28 (val)
            if not u13 and not u50 then
                (GetScheduledSquadsStore(false)).fetchAndCacheScheduledSquadStatus(
                    a1.scheduledGroupUpId,
                    function() -- Line: 81; upvalues: u28 (upval)
                        u28(false)
                    end
                )
                return
            end

            u28(false)
        end,
        v10
    )

    local useEffect_2 = React.useEffect
    v10 = {}
    local initiatorId = a1 and a1.initiatorId
    local initiatorId_2 = u37 and u37.initiatorId
    v10[1] = initiatorId
    v10[2] = u13
    v10[3] = u50
    v10[4] = initiatorId_2

    useEffect_2(
        function()
            -- Line: 90
            -- upvalues: u13 (val), u50 (val), u23 (val), UserProfileStore (upval), u37 (val), a1 (val), u33 (val)
            if not u13 and not u50 then
                UserProfileStore.get().fetchNamesByUserIds(
                    {
                        (tostring(if not u37 then a1.initiatorId else u37.initiatorId)),
                    },
                    function(a1) -- Line: 96; upvalues: u33 (upval), u23 (upval)
                        local status = a1.status
                        local data = a1.data

                        if status == "success" then
                            u33(data[1].names.getDisplayName(false))
                            u23(false)

                            return
                        end

                        if status == "failed" then
                            u23(false)
                        end
                    end
                )
                return
            end

            u23(false)
        end,
        v10
    )

    v8 = useLocalization({
        deletedScheduledPartyText = "Feature.Squads.Label.DeletedScheduledParty",
        goingText = "Feature.Squads.Description.Going",
        partyText = "Feature.Squads.Label.Party",
        scheduledPartyText = "Feature.Squads.Label.ScheduledParty",
        usersPartyText = {"Feature.Squads.Label.UsersParty", displayName = v5},
    })
    v9 = if not u44 then "" else u44:FormatLocalTime("llll", LocalizationService.RobloxLocaleId)
    local useCallback = React.useCallback
    local v11 = {}
    local scheduledGroupUpId = a1 and a1.scheduledGroupUpId
    local parentChannelId = a1.parentChannelId
    local scheduledGroupUpId_2 = u37 and u37.scheduledGroupUpId
    v11[1] = u10
    v11[2] = scheduledGroupUpId
    v11[3] = parentChannelId
    v11[4] = scheduledGroupUpId_2
    v11[5] = u18
    v11[6] = u8.fireSquadAnalytics
    v11[7] = u8.squadLocation
    v10 = useCallback(
        function()
            -- Line: 128
            -- upvalues: u18 (val), u8 (val), EventNames (upval), ScheduledSquadActionEnum (upval), a1 (val), u37 (val)
            -- upvalues: a1 (val), ScheduledSquadActionSourceEnum (upval), u10 (val)
            u18(true)

            local fireSquadAnalytics = u8.fireSquadAnalytics
            local ScheduledSquadAction = EventNames.ScheduledSquadAction
            local v1 = {
                actionType = ScheduledSquadActionEnum.SeeMoreDetails,
                conversationId = a1.parentChannelId,
            }
            local scheduledGroupUpId = if not u37 then
                a1.scheduledGroupUpId
            else
                u37.scheduledGroupUpId
            v1.scheduledSquadId = scheduledGroupUpId
            v1.source = ScheduledSquadActionSourceEnum.ScheduledSquadCard
            v1.squadId = u10
            v1.squadLocation = u8.squadLocation

            fireSquadAnalytics(ScheduledSquadAction, v1)
        end,
        v11
    )
    local v12 = {u18}
    local v13 = React.useCallback(
        function() -- Line: 153; upvalues: u18 (val)
            u18(false)
        end,
        v12
    )
    local useCallback_3 = React.useCallback
    local v14 = {u4.navigate, a1.parentChannelId, a1.scheduledGroupUpId}
    v11 = useCallback_3(
        function() -- Line: 157; upvalues: u4 (val), a1 (val)
            u4.navigate(
                "SquadLobby",
                {
                    conversationId = a1.parentChannelId,
                    extraParams = {scheduledGroupUpId = tostring(a1.scheduledGroupUpId)},
                }
            )
        end,
        v14
    )

    if v3 or v4 then
        return React.createElement(
            Foundation.View,
            {tag = "size-full-800"},
            {
                Skeleton = React.createElement(
                    Foundation.Skeleton,
                    {
                        Size = UDim2.new(0, 280, 0, v1.Size.Size_2500),
                        radius = Foundation.Enums.Radius.Large,
                    }
                ),
            }
        )
    end

    local createElement_3 = React.createElement
    local View_2 = Foundation.View
    local v15 = {
        tag = "auto-y bg-shift-200 radius-large col padding-y-medium padding-x-large align-x-center gap-medium flex-fill",
        onActivated = v10,
        Size = UDim2.new(0, 280, 0, 0),
    }
    local v16 = {}
    local createElement_4 = React.createElement
    local View_3 = Foundation.View
    local v17 = {}
    local createElement_5 = React.createElement
    local Text = Foundation.Text
    local v18 = {
        LayoutOrder = 1,
        tag = "auto-y size-full-0 text-title-large text-align-x-left content-emphasis text-wrap",
    }
    local deletedScheduledPartyText = if not u13 then
        if not u50 then v8.usersPartyText else v8.partyText
    else
        v8.deletedScheduledPartyText
    v18.Text = deletedScheduledPartyText
    v17.Title = createElement_5(Text, v18)
    v17.Date = if u13 then
        nil
    else
        React.createElement(
            Foundation.Text,
            {
                LayoutOrder = 2,
                tag = "auto-y size-full-0 text-body-medium text-align-x-left content-default text-wrap",
                Text = v9,
            }
        )
    v16.TextContainer = createElement_4(
        View_3,
        {LayoutOrder = 1, tag = "auto-y size-full-0 col gap-xsmall"},
        v17
    )
    v16.Interested = if u13 then
        nil
    else
        React.createElement(
            Foundation.View,
            {LayoutOrder = 2, tag = "row size-full-0 auto-y gap-small align-x-left align-y-center"},
            {
                AvatarGroup = React.createElement(
                    AvatarGroup,
                    {
                        LayoutOrder = 1,
                        max = 4,
                        avatars = v7,
                        backplateStyle = {
                            Color3 = v1.Color.Shift.Shift_200.Color3,
                            Transparency = v1.Color.Shift.Shift_200.Transparency,
                        },
                        size = InputSize.XSmall,
                        type = AvatarGroupType.Stacked,
                    }
                ),
                InterestedCount = React.createElement(
                    Foundation.Text,
                    {
                        LayoutOrder = 2,
                        tag = "auto-xy text-body-medium content-default",
                        Text = ("%*"):format(v8.goingText),
                    }
                ),
            }
        )
    v16.JoinButton = if not v6 then
        nil
    else
        React.createElement(
            SquadComponentAccessWrapper,
            {parentChannelId = a1.parentChannelId},
            {
                React.createElement(
                    SquadJoinButton,
                    {
                        isFullWidth = true,
                        isInCard = true,
                        layoutOrder = 3,
                        shouldAnimate = false,
                        conversationId = a1.parentChannelId,
                        onActivated = v11,
                        squadButtonSource = SquadButtonSourceEnum.ScheduledSquadCard,
                        squadLocation = u8.squadLocation,
                    }
                ),
            }
        )
    v16.Sheet = if u13 then
        nil
    else
        React.createElement(
            ScheduledSquadsMoreInfoSheet,
            {isOpen = v2, onClose = v13, scheduledSquad = u37 or a1}
        )

    return createElement_3(View_2, v15, v16)
end