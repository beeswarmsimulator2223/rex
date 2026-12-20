-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Components.ScheduledSquads.ScheduledSquadsListSheet
-- Decompile time: 21.99 ms

local LocalizationService = game:GetService("LocalizationService")
local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local FFlagSquadsEnableFoundationTestIds = require(Squads.Flags.FFlagSquadsEnableFoundationTestIds)
local Cryo = require(Parent.Cryo)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local SquadExternalContractProvider = require(Parent.SquadsCore.SquadExternalContractProvider)

require(Parent.SquadsCore.Types)

local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useNavigation = require(Parent.Navigation).useNavigation
local useStore = require(Parent.RoactUtils).Hooks.RoactRodux.useStore
local AvatarGroup = Foundation.AvatarGroup
local AvatarGroupType = Foundation.Enums.AvatarGroupType
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local Loading = Foundation.Loading
local Sheet = Foundation.Sheet
local Text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens
local View = Foundation.View
local getSubscribedScheduledSquads = require(Parent.SquadsCore.NetworkRequests).getSubscribedScheduledSquads
local SquadExternalContractContext = SquadExternalContractProvider.SquadExternalContractContext
local SquadPromptType = require(Parent.SquadsCore.Enums).SquadPromptType
local EventNames = require(Parent.SquadsCore.EventNames)
local subscribeToScheduledSquad = require(Parent.SquadsCore.NetworkRequests).subscribeToScheduledSquad
local unsubscribeFromScheduledSquad = require(Parent.SquadsCore.NetworkRequests).unsubscribeFromScheduledSquad
local useCurrentSquadId = require(Parent.SquadsCore.Hooks).useCurrentSquadId
local ScheduledSquadActionEnum = require(Squads.Enums.ScheduledSquadActionEnum)
local ScheduledSquadActionSourceEnum = require(Squads.Enums.ScheduledSquadActionSourceEnum)

return function(a1)
    -- Line: 49
    -- upvalues: useLocalUserId (val), useNavigation (val), useTokens (val), useStore (val), React (val)
    -- upvalues: SquadExternalContractContext (val), useCurrentSquadId (val), useLocalization (val)
    -- upvalues: getSubscribedScheduledSquads (val), SquadPromptType (val), Cryo (val), View (val), EventNames (val)
    -- upvalues: ScheduledSquadActionEnum (val), ScheduledSquadActionSourceEnum (val)
    -- upvalues: FFlagSquadsEnableFoundationTestIds (val), Text (val), LocalizationService (val), AvatarGroup (val)
    -- upvalues: AvatarGroupType (val), InputSize (val), Button (val), unsubscribeFromScheduledSquad (val)
    -- upvalues: subscribeToScheduledSquad (val), ButtonVariant (val), Sheet (val), Loading (val)
    -- types: a1: table
    local v1
    local u2 = useLocalUserId()
    local u4 = useNavigation()
    local u6 = useTokens()
    local u8 = useStore()
    local u12 = React.useContext(SquadExternalContractContext)
    local u14 = useCurrentSquadId()
    local u17 = useLocalization({
        editText = "Feature.Squads.Action.Edit",
        goingText = "Feature.Squads.Description.Going",
        interestedText = "Feature.Squads.Description.Interested",
        noScheduledSquadsText = "Feature.Squads.Description.YouHaveNoScheduledParties",
        scheduledPartyText = "Feature.Squads.Label.ScheduledParty",
        upcomingPartiesText = "Feature.Squads.Label.UpcomingParties",
    })
    local v2, u22 = React.useState(true)
    local u26, u27 = React.useState({})
    local useCallback = React.useCallback
    local v3 = {a1.onClose}
    local u33 = useCallback(
        function() -- Line: 69; upvalues: a1 (val)
            if a1.onClose then
                a1.onClose()
            end
        end,
        v3
    )
    local useEffect = React.useEffect
    local v4 = {
        getSubscribedScheduledSquads,
        a1.isOpen,
        u33,
        u22,
        u27,
        u12.setSquadPrompt,
        u8,
    }

    useEffect(
        function()
            -- Line: 76
            -- upvalues: a1 (val), getSubscribedScheduledSquads (upval), u22 (val), u27 (val), u12 (val), u8 (val)
            -- upvalues: SquadPromptType (upval), u33 (val)
            if a1.isOpen then
                getSubscribedScheduledSquads(
                    function(a1) -- Line: 78; upvalues: u22 (upval), u27 (upval)
                        u22(false)
                        u27(a1.scheduledGroupUps)
                    end,
                    function() -- Line: 81; upvalues: u12 (upval), u8 (upval), SquadPromptType (upval), u33 (upval)
                        u12.setSquadPrompt(
                            u8,
                            {hideCancelButton = true, promptType = SquadPromptType.Error}
                        )

                        u33()
                    end
                )
            end
        end,
        v4
    )

    local useCallback_2 = React.useCallback
    v4 = {u12.setSquadPrompt, u8}
    local u52 = useCallback_2(
        function() -- Line: 101; upvalues: u12 (val), u8 (val), SquadPromptType (upval)
            u12.setSquadPrompt(
                u8,
                {hideCancelButton = true, promptType = SquadPromptType.Error}
            )
        end,
        v4
    )
    local v5 = {u26, u33, u52}
    v3 = React.useMemo(
        function()
            -- Line: 108
            -- upvalues: u26 (val), u2 (val), Cryo (upval), React (upval), View (upval), u33 (val), u4 (val), u12 (val)
            -- upvalues: EventNames (upval), ScheduledSquadActionEnum (upval), ScheduledSquadActionSourceEnum (upval)
            -- upvalues: u14 (val), FFlagSquadsEnableFoundationTestIds (upval), Text (upval), u17 (val)
            -- upvalues: LocalizationService (upval), AvatarGroup (upval), u6 (val), AvatarGroupType (upval)
            -- upvalues: InputSize (upval), Button (upval), u8 (val), SquadPromptType (upval)
            -- upvalues: unsubscribeFromScheduledSquad (upval), u27 (val), u52 (val), subscribeToScheduledSquad (upval)
            -- upvalues: ButtonVariant (upval)
            local Emphasis, createElement, createElement_2, createElement_3, createElement_4, createElement_5,
                createElement_6, createElement_7, editText, v1, v2, v3, v4, v5, v6, v7, v8
            local v9 = {}
            local v10 = nil
            local v11 = nil

            for i, j in u26, v10, v11 do
                if (tostring(j.initiatorId)) == tostring(u2) then
                    u19 = true
                else
                    local u19 = false
                end

                v7 = Cryo.List.map(
                    j.subscribers,
                    function(a1) -- Line: 114
                        return a1.userId
                    end
                )
                local u36 = u19

                if not u36 then
                    u36 = Cryo.List.findWhere(
                        v7,
                        function(a1) -- Line: 119; upvalues: u2 (upval)
                            return (tostring(a1)) == tostring(u2)
                        end
                    )
                        ~= nil
                end

                v8 = DateTime.fromIsoDate(j.startTime)
                v1 = ("--social-squad-scheduled-parties-list-sheet--item-%*"):format(j.scheduledGroupUpId)
                createElement = React.createElement
                v2 = {
                    tag = "size-full-0 auto-y col gap-xsmall radius-large padding-y-small padding-x-medium",
                    LayoutOrder = #v9 + 1,
                    onActivated = function()
                        -- Line: 131
                        -- upvalues: u33 (upval), u4 (upval), j (val), u12 (upval), EventNames (upval)
                        -- upvalues: ScheduledSquadActionEnum (upval), ScheduledSquadActionSourceEnum (upval)
                        -- upvalues: u14 (upval)
                        u33()

                        u4.navigate(
                            "ChatConversation",
                            {conversationId = j.parentChannelId}
                        )

                        u12.fireSquadAnalytics(
                            EventNames.ScheduledSquadAction,
                            {
                                actionType = ScheduledSquadActionEnum.NavigateToAssociatedChat,
                                conversationId = j.parentChannelId,
                                scheduledSquadId = j.scheduledGroupUpId,
                                source = ScheduledSquadActionSourceEnum.SubscribedScheduledSquadsListSheet,
                                squadId = u14,
                                squadLocation = u12.squadLocation,
                            }
                        )
                    end,
                }
                v2.testId = if not FFlagSquadsEnableFoundationTestIds then nil else v1
                v3 = {}
                createElement_2 = React.createElement
                v4 = {
                    LayoutOrder = 1,
                    tag = "size-full-0 auto-y text-title-large text-align-x-left text-truncate-end",
                    Text = u17.scheduledPartyText,
                    testId = if not FFlagSquadsEnableFoundationTestIds then nil else ("%*--title"):format(v1),
                }
                v3.TitleText = createElement_2(Text, v4)
                createElement_3 = React.createElement
                v4 = {
                    LayoutOrder = 2,
                    tag = "size-full-0 auto-y text-body-medium text-align-x-left text-truncate-end",
                    Text = if not v8 then "" else v8:FormatLocalTime("LLL", LocalizationService.RobloxLocaleId),
                    testId = if not FFlagSquadsEnableFoundationTestIds then nil else ("%*--date-time"):format(v1),
                }
                v3.DateTimeText = createElement_3(Text, v4)
                createElement_4 = React.createElement
                v5 = {}
                createElement_5 = React.createElement
                v6 = {
                    LayoutOrder = 1,
                    max = 3,
                    avatars = v7,
                    backplateStyle = {
                        Color3 = u6.Color.Shift.Shift_200.Color3,
                        Transparency = u6.Color.Shift.Shift_200.Transparency,
                    },
                    type = AvatarGroupType.Stacked,
                    size = InputSize.XSmall,
                    testId = if not FFlagSquadsEnableFoundationTestIds then nil else ("%*--avatar-group"):format(v1),
                }
                v5.AvatarGroup = createElement_5(AvatarGroup, v6)
                createElement_6 = React.createElement
                v6 = {
                    LayoutOrder = 2,
                    tag = "size-full-0 auto-y text-caption-medium text-align-x-left",
                    Text = ("%*"):format(u17.goingText),
                    testId = if not FFlagSquadsEnableFoundationTestIds then nil else ("%*--going-label"):format(v1),
                }
                v5.NumberSubscribed = createElement_6(Text, v6)
                v3.SubscribedContainer = createElement_4(
                    View,
                    {
                        LayoutOrder = 3,
                        tag = "size-full-0 auto-y row gap-small padding-y-xsmall align-y-center align-x-left",
                    },
                    v5
                )
                createElement_7 = React.createElement
                v4 = {
                    LayoutOrder = 4,
                    testId = if not FFlagSquadsEnableFoundationTestIds then nil else ("%*--action-button"):format(v1),
                    onActivated = function()
                        -- Line: 187
                        -- upvalues: u19 (val), u33 (upval), u12 (upval), u8 (upval), j (val), SquadPromptType (upval)
                        -- upvalues: u36 (val), unsubscribeFromScheduledSquad (upval), Cryo (upval), u2 (upval)
                        -- upvalues: u27 (upval), u26 (upval), i (val), u52 (upval), subscribeToScheduledSquad (upval)
                        -- upvalues: EventNames (upval), ScheduledSquadActionEnum (upval)
                        -- upvalues: ScheduledSquadActionSourceEnum (upval), u14 (upval)
                        if u19 then
                            u33()

                            u12.setSquadPrompt(
                                u8,
                                {
                                    additionalInfo = j,
                                    conversationId = j.parentChannelId,
                                    promptType = SquadPromptType.ScheduleSquad,
                                }
                            )
                        elseif not u36 then
                            subscribeToScheduledSquad(
                                {scheduledGroupUpId = j.scheduledGroupUpId},
                                function()
                                    -- Line: 219
                                    -- upvalues: Cryo (upval), j (upval), u2 (upval), u27 (upval), u26 (upval)
                                    -- upvalues: i (upval)
                                    local v1 = Cryo.Dictionary.join(
                                        j,
                                        {
                                            subscribers = Cryo.List.join(
                                                j.subscribers,
                                                {{userId = u2}}
                                            ),
                                        }
                                    )
                                    u27(Cryo.List.replaceIndex(u26, i, v1))
                                end,
                                u52
                            )
                        else
                            unsubscribeFromScheduledSquad(
                                {scheduledGroupUpId = j.scheduledGroupUpId},
                                function()
                                    -- Line: 201
                                    -- upvalues: Cryo (upval), j (upval), u2 (upval), u27 (upval), u26 (upval)
                                    -- upvalues: i (upval)
                                    local v1 = Cryo.Dictionary.join(
                                        j,
                                        {
                                            subscribers = Cryo.List.filter(
                                                j.subscribers,
                                                function(a1) -- Line: 205; upvalues: u2 (upval)
                                                    return (tostring(a1.userId)) ~= tostring(u2)
                                                end
                                            ),
                                        }
                                    )
                                    u27(Cryo.List.replaceIndex(u26, i, v1))
                                end,
                                u52
                            )
                        end

                        local fireSquadAnalytics = u12.fireSquadAnalytics
                        local ScheduledSquadAction = EventNames.ScheduledSquadAction
                        local v1 = {}
                        local Edit = if not u19 then
                            if not u36 then
                                ScheduledSquadActionEnum.Subscribe
                            else
                                ScheduledSquadActionEnum.Unsubscribe
                        else
                            ScheduledSquadActionEnum.Edit
                        v1.actionType = Edit
                        v1.conversationId = j.parentChannelId
                        v1.scheduledSquadId = j.scheduledGroupUpId
                        v1.source = ScheduledSquadActionSourceEnum.SubscribedScheduledSquadsListSheet
                        v1.squadId = u14
                        v1.squadLocation = u12.squadLocation

                        fireSquadAnalytics(ScheduledSquadAction, v1)
                    end,
                }
                editText = if not u19 then u17.interestedText else u17.editText
                v4.text = editText
                Emphasis = if u19 then
                    ButtonVariant.Standard
                else
                    if not u36 then ButtonVariant.Emphasis else ButtonVariant.Standard
                v4.variant = Emphasis
                v4.width = UDim.new(1, 0)
                v3.ActionButton = createElement_7(Button, v4)

                table.insert(v9, (createElement(View, v2, v3)))
            end

            return v9
        end,
        v5
    )
    local createElement = React.createElement
    local Root = Sheet.Root
    local v6 = {preferCenterSheet = true, onClose = u33, isOpen = a1.isOpen}
    v6.snapPoints = {0.4, 0.7}
    v6.testId = if not FFlagSquadsEnableFoundationTestIds then
        nil
    else
        "--social-squad-scheduled-parties-list-sheet"
    local v7 = {}
    local createElement_2 = React.createElement
    local Header = Sheet.Header
    local v8 = {}
    local createElement_3 = React.createElement
    local v9 = {
        LayoutOrder = 1,
        tag = "size-full-0 auto-y text-wrap text-heading-medium text-align-x-left",
        Text = u17.upcomingPartiesText,
        testId = if not FFlagSquadsEnableFoundationTestIds then
            nil
        else
            "--social-squad-scheduled-parties-list-sheet--title",
    }
    v8.Title = createElement_3(Text, v9)
    v7.Header = createElement_2(
        Header,
        {},
        v8
    )
    local createElement_4 = React.createElement
    local Content = Sheet.Content
    v8 = {
        Loading = if not v2 then
            nil
        else
            React.createElement(
                Loading,
                {
                    testId = if not FFlagSquadsEnableFoundationTestIds then
                        nil
                    else
                        "--social-squad-scheduled-parties-list-sheet--loading",
                }
            ),
    }
    v8.ScheduledSquadsList = if v2 or not (#Cryo.Dictionary.keys(u26) > 0) then
        nil
    else
        React.createElement(
            View,
            {tag = "auto-y size-full-0 col gap-xsmall"},
            unpack(v3)
        )

    if v2 or #Cryo.Dictionary.keys(u26) ~= 0 then
        v1 = nil
    else
        local createElement_6 = React.createElement
        v9 = {
            tag = "size-full-0 auto-y text-label-medium text-align-x-left",
            Text = u17.noScheduledSquadsText,
            testId = if not FFlagSquadsEnableFoundationTestIds then
                nil
            else
                "--social-squad-scheduled-parties-list-sheet--empty-label",
        }
        v1 = createElement_6(Text, v9)
    end

    v8.NoUpcomingScheduledSquads = v1
    v7.Content = createElement_4(
        Content,
        {},
        v8
    )

    return createElement(Root, v6, v7)
end