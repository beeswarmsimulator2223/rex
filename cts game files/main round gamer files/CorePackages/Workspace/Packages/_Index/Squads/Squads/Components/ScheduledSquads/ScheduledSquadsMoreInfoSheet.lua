-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Components.ScheduledSquads.ScheduledSquadsMoreInfoSheet
-- Decompile time: 34.50 ms

local LocalizationService = game:GetService("LocalizationService")
local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local FFlagSquadsUseProfileFrameThumbnail = require(Squads.Flags.FFlagSquadsUseProfileFrameThumbnail)
local FFlagSquadsEnableFoundationTestIds = require(Squads.Flags.FFlagSquadsEnableFoundationTestIds)
local Cryo = require(Parent.Cryo)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local SquadExternalContractProvider = require(Parent.SquadsCore.SquadExternalContractProvider)

require(Parent.SquadsCore.Types)

local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useStore = require(Parent.RoactUtils).Hooks.RoactRodux.useStore
local UserProfileStore = require(Parent.UserProfiles).Stores.UserProfileStore
local Avatar = Foundation.Avatar
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local Sheet = Foundation.Sheet
local Text = Foundation.Text
local View = Foundation.View
local deleteScheduledSquad = require(Parent.SquadsCore.Thunks).deleteScheduledSquad
local EventNames = require(Parent.SquadsCore.EventNames)
local SquadExternalContractContext = SquadExternalContractProvider.SquadExternalContractContext
local SquadPromptType = require(Parent.SquadsCore.Enums).SquadPromptType
local subscribeToScheduledSquad = require(Parent.SquadsCore.NetworkRequests).subscribeToScheduledSquad
local unsubscribeFromScheduledSquad = require(Parent.SquadsCore.NetworkRequests).unsubscribeFromScheduledSquad
local useCurrentSquadId = require(Parent.SquadsCore.Hooks).useCurrentSquadId
local ScheduledSquadSheet = require(Squads.Components.ScheduledSquads.ScheduledSquadSheet)
local ScheduledSquadActionEnum = require(Squads.Enums.ScheduledSquadActionEnum)
local ScheduledSquadActionSourceEnum = require(Squads.Enums.ScheduledSquadActionSourceEnum)

return function(a1)
    -- Line: 50
    -- upvalues: useDispatch (val), useLocalUserId (val), React (val), SquadExternalContractContext (val)
    -- upvalues: useCurrentSquadId (val), useStore (val), Cryo (val), SquadPromptType (val), UserProfileStore (val)
    -- upvalues: useLocalization (val), View (val), FFlagSquadsEnableFoundationTestIds (val), Avatar (val)
    -- upvalues: FFlagSquadsUseProfileFrameThumbnail (val), Text (val), deleteScheduledSquad (val), EventNames (val)
    -- upvalues: ScheduledSquadActionEnum (val), ScheduledSquadActionSourceEnum (val)
    -- upvalues: unsubscribeFromScheduledSquad (val), subscribeToScheduledSquad (val), ScheduledSquadSheet (val)
    -- upvalues: Sheet (val), LocalizationService (val), Foundation (val), Button (val), ButtonVariant (val)
    -- types: a1: table
    local v1, v2
    local u2 = useDispatch()
    local u4 = useLocalUserId()
    local u8 = React.useContext(SquadExternalContractContext)
    local u10 = useCurrentSquadId()
    local u12 = useStore()
    local u16 = u8.useGetConversationFromId(a1.scheduledSquad.parentChannelId)
    local v3 = DateTime.fromIsoDate(a1.scheduledSquad.startTime)
    local v4 = v3 and v3.UnixTimestamp < DateTime.now().UnixTimestamp
    local v5, u32 = React.useState(false)
    local u38, u39 = React.useState(a1.scheduledSquad.subscribers)
    local v6 = {u38}
    local u45 = React.useMemo(
        function() -- Line: 64; upvalues: Cryo (upval), u38 (val)
            return Cryo.List.map(
                u38,
                function(a1) -- Line: 65
                    return (tostring(a1.userId))
                end
            )
        end,
        v6
    )
    local useEffect = React.useEffect
    local v7 = {a1.scheduledSquad.subscribers}

    useEffect(
        function() -- Line: 70; upvalues: u39 (val), a1 (val)
            u39(a1.scheduledSquad.subscribers)
        end,
        v7
    )

    local u62 = (tostring(a1.scheduledSquad.initiatorId)) == tostring(u4)
    local v8 = {u62, u4, u45}
    local u73 = React.useMemo(
        function() -- Line: 75; upvalues: u62 (val), Cryo (upval), u45 (val), u4 (val)
            return u62
                or Cryo.List.findWhere(
                    u45,
                    function(a1) -- Line: 77; upvalues: u4 (upval)
                        return a1 == tostring(u4)
                    end
                )
                    ~= nil
        end,
        v8
    )
    local u77, u78 = React.useState({})
    local v9, u83 = React.useState(true)
    local useCallback = React.useCallback
    local v10 = {a1.onClose}
    local u91 = useCallback(
        function() -- Line: 86; upvalues: u32 (val), a1 (val)
            u32(false)

            if a1.onClose then
                a1.onClose()
            end
        end,
        v10
    )
    local useCallback_2 = React.useCallback
    local v11 = {u91, u8.setSquadPrompt, u12}
    local u103 = useCallback_2(
        function() -- Line: 93; upvalues: u91 (val), u8 (val), u12 (val), SquadPromptType (upval)
            u91()

            u8.setSquadPrompt(
                u12,
                {hideCancelButton = true, promptType = SquadPromptType.Error}
            )
        end,
        v11
    )

    React.useEffect(
        function()
            -- Line: 102
            -- upvalues: u83 (val), UserProfileStore (upval), Cryo (upval), u45 (val), u16 (val), u78 (val), u91 (val)
            -- upvalues: u103 (val)
            u83(true)

            UserProfileStore.get().fetchNamesByUserIds(
                Cryo.List.join(
                    u45,
                    u16 and u16.participants or {}
                ),
                function(a1) -- Line: 105; upvalues: u78 (upval), u83 (upval), u91 (upval), u103 (upval)
                    if a1.status ~= "success" then
                        if a1.status == "failed" then
                            u83(false)
                            u91()
                            u103()
                        end

                        return
                    end

                    local v1 = {}

                    for i, j in a1.data do
                        v1[j.userId] = (j.names.getCombinedName(false))
                    end

                    u78(v1)
                    u83(false)
                end
            )
        end,
        {
            u91,
            u103,
            u83,
            u45,
            u8.setSquadPrompt,
            u12,
            u16 and u16.participants or nil,
        }
    )

    v10 = useLocalization({
        deleteText = "Feature.Squads.Action.Delete",
        dontJoinText = "Feature.Squads.Action.DontJoin",
        editText = "Feature.Squads.Action.Edit",
        goingText = "Feature.Squads.Description.Going",
        joinText = "Feature.Squads.Action.Join",
        notGoingText = "Feature.Squads.Description.NotGoing",
        partyText = "Feature.Squads.Label.Party",
        usersPartyText = {
            "Feature.Squads.Label.UsersParty",
            displayName = u77[tostring(a1.scheduledSquad.initiatorId)],
        },
        willYouJoinScheduledPartyText = {
            "Feature.Squads.Label.WillYouJoinScheduledParty",
            displayName = u77[tostring(a1.scheduledSquad.initiatorId)],
        },
    })
    local v12 = {u77, u38}
    v11 = React.useMemo(
        function()
            -- Line: 149
            -- upvalues: u38 (val), React (upval), View (upval), FFlagSquadsEnableFoundationTestIds (upval)
            -- upvalues: Avatar (upval), FFlagSquadsUseProfileFrameThumbnail (upval), Text (upval), u77 (val)
            local createElement, createElement_2, createElement_3, v1, v2, v3
            local v4 = {}
            local v5 = nil
            local v6 = nil

            for i, j in u38, v5, v6 do
                v3 = ("--social-squad-scheduled-party-info-sheet--going-user-%*"):format(j.userId)
                createElement = React.createElement
                v1 = {}
                createElement_2 = React.createElement
                v2 = {
                    LayoutOrder = 1,
                    userId = j.userId,
                    includeProfileFrame = FFlagSquadsUseProfileFrameThumbnail,
                    testId = if not FFlagSquadsEnableFoundationTestIds then nil else ("%*--avatar"):format(v3),
                }
                v1.Avatar = createElement_2(Avatar, v2)
                createElement_3 = React.createElement
                v2 = {
                    LayoutOrder = 2,
                    tag = "auto-xy fill text-truncate-end text-title-medium text-align-x-left",
                    Text = u77[tostring(j.userId)],
                    testId = if not FFlagSquadsEnableFoundationTestIds then nil else ("%*--name"):format(v3),
                }
                v1.DisplayName = createElement_3(Text, v2)

                table.insert(
                    v4,
                    (createElement(
                        View,
                        {
                            tag = "size-full-0 auto-y row align-x-left align-y-center gap-small",
                            testId = if not FFlagSquadsEnableFoundationTestIds then nil else v3,
                        },
                        v1
                    ))
                )
            end

            return v4
        end,
        v12
    )
    local useMemo_4 = React.useMemo
    local v13 = {}
    local participants_2 = u16 and u16.participants
    v13[1] = u77
    v13[2] = u45
    v13[3] = participants_2
    local v14 = useMemo_4(
        function()
            -- Line: 179
            -- upvalues: u16 (val), Cryo (upval), u45 (val), React (upval), View (upval)
            -- upvalues: FFlagSquadsEnableFoundationTestIds (upval), Avatar (upval)
            -- upvalues: FFlagSquadsUseProfileFrameThumbnail (upval), Text (upval), u77 (val)
            local v1 = {}

            if u16 and u16.participants then
                local createElement, createElement_2, createElement_3, v2, v3, v4
                local v5 = Cryo.List.toSet(u45)
                local v6 = nil
                local v7 = nil

                for i, j in u16.participants, v6, v7 do
                    if not v5[tostring(j)] then
                        v4 = ("--social-squad-scheduled-party-info-sheet--not-going-user-%*"):format(j)
                        createElement = React.createElement
                        v2 = {}
                        createElement_2 = React.createElement
                        v3 = {
                            LayoutOrder = 1,
                            userId = j,
                            includeProfileFrame = FFlagSquadsUseProfileFrameThumbnail,
                            testId = if not FFlagSquadsEnableFoundationTestIds then nil else ("%*--avatar"):format(v4),
                        }
                        v2.Avatar = createElement_2(Avatar, v3)
                        createElement_3 = React.createElement
                        v3 = {
                            LayoutOrder = 2,
                            tag = "auto-xy fill text-truncate-end text-title-medium text-align-x-left",
                            Text = u77[tostring(j)],
                            testId = if not FFlagSquadsEnableFoundationTestIds then nil else ("%*--name"):format(v4),
                        }
                        v2.DisplayName = createElement_3(Text, v3)

                        table.insert(
                            v1,
                            (createElement(
                                View,
                                {
                                    tag = "size-full-0 auto-y row align-x-left align-y-center gap-small padding-y-small",
                                    testId = if not FFlagSquadsEnableFoundationTestIds then nil else v4,
                                },
                                v2
                            ))
                        )
                    end
                end
            end

            return v1
        end,
        v13
    )
    local useCallback_3 = React.useCallback
    local v15 = {
        u10,
        u91,
        a1.scheduledSquad.parentChannelId,
        a1.scheduledSquad.scheduledGroupUpId,
        u8.fireSquadAnalytics,
        u8.setSquadPrompt,
        u8.squadLocation,
        u12,
    }
    v12 = useCallback_3(
        function()
            -- Line: 216
            -- upvalues: u91 (val), u2 (val), deleteScheduledSquad (upval), a1 (val), u8 (val), EventNames (upval)
            -- upvalues: ScheduledSquadActionEnum (upval), ScheduledSquadActionSourceEnum (upval), u10 (val)
            u91()
            u2(deleteScheduledSquad(a1.scheduledSquad.scheduledGroupUpId, u8.setSquadPrompt))

            u8.fireSquadAnalytics(
                EventNames.ScheduledSquadAction,
                {
                    actionType = ScheduledSquadActionEnum.Delete,
                    conversationId = a1.scheduledSquad.parentChannelId,
                    scheduledSquadId = a1.scheduledSquad.scheduledGroupUpId,
                    source = ScheduledSquadActionSourceEnum.ScheduledSquadsMoreInfoSheet,
                    squadId = u10,
                    squadLocation = u8.squadLocation,
                }
            )
        end,
        v15
    )

    local function u223() -- Line: 241; upvalues: u39 (val), Cryo (upval), u38 (val), u4 (val)
        u39(
            Cryo.List.filter(
                u38,
                function(a1) -- Line: 242; upvalues: u4 (upval)
                    return (tostring(a1.userId)) ~= tostring(u4)
                end
            )
        )
    end

    local function u232() -- Line: 247; upvalues: u39 (val), Cryo (upval), u38 (val), u4 (val)
        u39(
            Cryo.List.join(
                u38,
                {{userId = tostring(u4)}}
            )
        )
    end

    local useCallback_4 = React.useCallback
    local v16 = {
        u73,
        u8.squadLocation,
        u10,
        a1.scheduledSquad,
        u8.fireSquadAnalytics,
        u91,
        u103,
        u223,
        u232,
        u10,
    }
    local v17 = useCallback_4(
        function()
            -- Line: 252
            -- upvalues: u73 (val), unsubscribeFromScheduledSquad (upval), a1 (val), u223 (val), u103 (val)
            -- upvalues: subscribeToScheduledSquad (upval), u232 (val), u91 (val), u8 (val), EventNames (upval)
            -- upvalues: ScheduledSquadActionEnum (upval), ScheduledSquadActionSourceEnum (upval), u10 (val)
            if not u73 then
                subscribeToScheduledSquad(
                    {scheduledGroupUpId = a1.scheduledSquad.scheduledGroupUpId},
                    u232,
                    u103
                )
            else
                unsubscribeFromScheduledSquad(
                    {scheduledGroupUpId = a1.scheduledSquad.scheduledGroupUpId},
                    u223,
                    u103
                )
            end

            u91()

            local fireSquadAnalytics = u8.fireSquadAnalytics
            local ScheduledSquadAction = EventNames.ScheduledSquadAction
            local v1 = {}
            local Unsubscribe = if not u73 then
                ScheduledSquadActionEnum.Subscribe
            else
                ScheduledSquadActionEnum.Unsubscribe
            v1.actionType = Unsubscribe
            v1.conversationId = a1.scheduledSquad.parentChannelId
            v1.scheduledSquadId = a1.scheduledSquad.scheduledGroupUpId
            v1.source = ScheduledSquadActionSourceEnum.ScheduledSquadsMoreInfoSheet
            v1.squadId = u10
            v1.squadLocation = u8.squadLocation

            fireSquadAnalytics(ScheduledSquadAction, v1)
        end,
        v16
    )
    local useCallback_5 = React.useCallback
    local v18 = {u10, a1.scheduledSquad, u8.fireSquadAnalytics, u8.squadLocation}
    local v19 = useCallback_5(
        function()
            -- Line: 294
            -- upvalues: u32 (val), u8 (val), EventNames (upval), ScheduledSquadActionEnum (upval), a1 (val)
            -- upvalues: ScheduledSquadActionSourceEnum (upval), u10 (val)
            u32(true)

            u8.fireSquadAnalytics(
                EventNames.ScheduledSquadAction,
                {
                    actionType = ScheduledSquadActionEnum.Edit,
                    conversationId = a1.scheduledSquad.parentChannelId,
                    scheduledSquadId = a1.scheduledSquad.scheduledGroupUpId,
                    source = ScheduledSquadActionSourceEnum.ScheduledSquadsMoreInfoSheet,
                    squadId = u10,
                    squadLocation = u8.squadLocation,
                }
            )
        end,
        v18
    )

    if v5 then
        return React.createElement(
            ScheduledSquadSheet,
            {
                isOpen = a1.isOpen,
                onClose = u91,
                scheduledSquad = a1.scheduledSquad,
                snapPoints = {0.4, 0.7},
            }
        )
    end

    local createElement_2 = React.createElement
    local Root = Sheet.Root
    local v20 = {preferCenterSheet = true, onClose = u91, isOpen = a1.isOpen}
    v20.snapPoints = {0.4, 0.7}
    v20.testId = if not FFlagSquadsEnableFoundationTestIds then
        nil
    else
        "--social-squad-scheduled-party-info-sheet"
    local v21 = {}
    local createElement_3 = React.createElement
    local Header = Sheet.Header
    local v22 = {}
    local createElement_4 = React.createElement
    local v23 = {}
    local createElement_5 = React.createElement
    local v24 = {
        LayoutOrder = 1,
        tag = "size-full-0 auto-y text-heading-medium text-align-x-left text-truncate-end",
    }
    local usersPartyText = if v4 then
        if v4 then
            v10.partyText
        else
            if u73 then v10.partyText else v10.willYouJoinScheduledPartyText
    else
        if not u73 then
            if v4 then
                v10.partyText
            else
                if u73 then v10.partyText else v10.willYouJoinScheduledPartyText
        else
            v10.usersPartyText
    v24.Text = usersPartyText
    v24.testId = if not FFlagSquadsEnableFoundationTestIds then
        nil
    else
        "--social-squad-scheduled-party-info-sheet--title"
    v23.ScheduledSquadTitle = createElement_5(Text, v24)
    local createElement_6 = React.createElement
    v24 = {
        LayoutOrder = 2,
        tag = "size-full-0 auto-y text-body-medium text-align-x-left",
        Text = if not v3 then "" else v3:FormatLocalTime("LLL", LocalizationService.RobloxLocaleId),
        testId = if not FFlagSquadsEnableFoundationTestIds then
            nil
        else
            "--social-squad-scheduled-party-info-sheet--date-time",
    }
    v23.DateTime = createElement_6(Text, v24)
    v22.View = createElement_4(
        View,
        {tag = "size-full-0 auto-y col"},
        v23
    )
    v21.Header = createElement_3(
        Header,
        {},
        v22
    )
    local createElement_7 = React.createElement
    local Content = Sheet.Content
    v22 = {
        Loading = if not v9 then
            nil
        else
            React.createElement(
                Foundation.Loading,
                {
                    testId = if not FFlagSquadsEnableFoundationTestIds then
                        nil
                    else
                        "--social-squad-scheduled-party-info-sheet--loading",
                }
            ),
    }

    if v9 then
        v2 = nil
    else
        local createElement_9 = React.createElement
        v23 = {}
        local createElement_10 = React.createElement
        v24 = {
            LayoutOrder = 1,
            tag = "size-full-0 auto-y content-emphasis text-align-x-left",
            Text = ("%*"):format(v10.goingText),
            testId = if not FFlagSquadsEnableFoundationTestIds then
                nil
            else
                "--social-squad-scheduled-party-info-sheet--going-label",
        }
        v23.SubscribedUsersText = createElement_10(Text, v24)
        v23.SubscribedUsers = React.createElement(
            View,
            {LayoutOrder = 2, tag = "size-full-0 auto-y col gap-small"},
            unpack(v11)
        )
        local createElement_11 = React.createElement
        v24 = {
            LayoutOrder = 3,
            tag = "size-full-0 auto-y content-emphasis text-align-x-left",
            Text = ("%*"):format(v10.notGoingText),
            testId = if not FFlagSquadsEnableFoundationTestIds then
                nil
            else
                "--social-squad-scheduled-party-info-sheet--not-going-label",
        }
        v23.NotSubscribedUsersText = createElement_11(Text, v24)
        v23.NotSubscribedUsers = React.createElement(
            View,
            {LayoutOrder = 4, tag = "size-full-0 auto-y col gap-small"},
            unpack(v14)
        )
        v2 = createElement_9(
            View,
            {tag = "size-full-0 auto-y col gap-small padding-y-small"},
            v23
        )
    end

    v22.View = v2
    v21.Content = createElement_7(
        Content,
        {},
        v22
    )

    if v4 then
        v1 = nil
    else
        local createElement_12 = React.createElement
        local Actions = Sheet.Actions
        v22 = {}
        local createElement_13 = React.createElement
        v23 = {
            JoinButton = if u62 or u73 then
                nil
            else
                React.createElement(
                    Button,
                    {
                        LayoutOrder = 1,
                        onActivated = v17,
                        text = v10.joinText,
                        variant = ButtonVariant.Emphasis,
                        width = UDim.new(1, 0),
                        testId = if not FFlagSquadsEnableFoundationTestIds then
                            nil
                        else
                            "--social-squad-scheduled-party-info-sheet--join-button",
                    }
                ),
        }
        v23.DontJoinButton = if u62 or not u73 then
            nil
        else
            React.createElement(
                Button,
                {
                    LayoutOrder = 2,
                    onActivated = v17,
                    text = v10.dontJoinText,
                    variant = ButtonVariant.Standard,
                    width = UDim.new(1, 0),
                    testId = if not FFlagSquadsEnableFoundationTestIds then
                        nil
                    else
                        "--social-squad-scheduled-party-info-sheet--dont-join-button",
                }
            )
        v23.EditButton = if not u62 then
            nil
        else
            React.createElement(
                Button,
                {
                    LayoutOrder = 3,
                    onActivated = v19,
                    text = v10.editText,
                    variant = ButtonVariant.Standard,
                    width = UDim.new(1, 0),
                    testId = if not FFlagSquadsEnableFoundationTestIds then
                        nil
                    else
                        "--social-squad-scheduled-party-info-sheet--edit-button",
                }
            )
        v23.DeleteButton = if not u62 then
            nil
        else
            React.createElement(
                Button,
                {
                    LayoutOrder = 4,
                    onActivated = v12,
                    text = v10.deleteText,
                    variant = ButtonVariant.Alert,
                    width = UDim.new(1, 0),
                    testId = if not FFlagSquadsEnableFoundationTestIds then
                        nil
                    else
                        "--social-squad-scheduled-party-info-sheet--delete-button",
                }
            )
        v22[1] = createElement_13(
            View,
            {tag = "size-full-0 auto-y col gap-small"},
            v23
        )
        v1 = createElement_12(
            Actions,
            {},
            v22
        )
    end

    v21.Actions = v1

    return (createElement_2(Root, v20, v21))
end