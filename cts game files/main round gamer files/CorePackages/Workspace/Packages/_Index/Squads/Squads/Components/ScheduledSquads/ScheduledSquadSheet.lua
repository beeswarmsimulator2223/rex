-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Components.ScheduledSquads.ScheduledSquadSheet
-- Decompile time: 16.92 ms

local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local FFlagSquadsEnableFoundationTestIds = require(Squads.Flags.FFlagSquadsEnableFoundationTestIds)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local SquadExternalContractProvider = require(Parent.SquadsCore.SquadExternalContractProvider)

require(Parent.SquadsCore.Types)

local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useStore = require(Parent.RoactUtils).Hooks.RoactRodux.useStore
local Sheet = Foundation.Sheet
local Text = Foundation.Text
local View = Foundation.View
local createScheduledSquad = require(Parent.SquadsCore.Thunks).createScheduledSquad
local EventNames = require(Parent.SquadsCore.EventNames)
local SquadPromptResponse = require(Parent.SquadsCore.Enums).SquadPromptResponse
local SquadPromptType = require(Parent.SquadsCore.Enums).SquadPromptType
local SquadExternalContractContext = SquadExternalContractProvider.SquadExternalContractContext
local updateScheduledSquad = (require(Parent.SquadsCore.NetworkRequests)).updateScheduledSquad

return function(a1)
    -- Line: 40
    -- upvalues: React (val), SquadExternalContractContext (val), useDispatch (val), useLocalUserId (val)
    -- upvalues: useStore (val), useLocalization (val), SquadPromptType (val), updateScheduledSquad (val)
    -- upvalues: EventNames (val), SquadPromptResponse (val), createScheduledSquad (val), Sheet (val)
    -- upvalues: FFlagSquadsEnableFoundationTestIds (val), Text (val), Foundation (val), View (val)
    -- types: a1: table
    local v1
    local u4 = React.useContext(SquadExternalContractContext)
    local u6 = useDispatch()
    local v2 = useLocalUserId()
    local u10 = useStore()
    local v3 = useLocalization({
        cancelText = "CommonUI.Controls.Action.Cancel",
        deleteText = "Feature.Chat.Action.Delete",
        fieldIsRequiredText = "Feature.Squads.Label.ThisFieldIsRequired",
        saveText = "Feature.Chat.Action.Save",
        scheduledPartyText = "Feature.Squads.Label.ScheduledParty",
        scheduleAPartyText = "Feature.Squads.Action.ScheduleAParty",
        startTimeText = "Feature.Squads.Label.StartTime",
        titleText = "Feature.Squads.Description.Title",
    })
    local u25, u26 = React.useState(if not a1.scheduledSquad then nil else if not a1.scheduledSquad.startTime then nil else a1.scheduledSquad.startTime)
    local u30, u31 = React.useState(false)
    local u42, u43 = React.useState(if not a1.scheduledSquad then "" else a1.scheduledSquad.title)
    local u47, u48 = React.useState(false)

    if u47 then
        local fieldIsRequiredText = v3.fieldIsRequiredText
    end

    local useEffect = React.useEffect
    local v4 = {a1.isOpen, a1.scheduledSquad and a1.scheduledSquad.startTime}

    useEffect(
        function() -- Line: 66; upvalues: u26 (val), a1 (val), u31 (val), u48 (val)
            u26(if not a1.scheduledSquad then nil else if not a1.scheduledSquad.startTime then nil else a1.scheduledSquad.startTime)
            u31(false)
            u48(false)
        end,
        v4
    )

    local scheduledSquad = a1.scheduledSquad

    if scheduledSquad then
        scheduledSquad = (tostring(a1.scheduledSquad.initiatorId)) == tostring(v2)
    end

    local v5 = DateTime.now()
    local u95 = v5:ToLocalTime()
    local useCallback = React.useCallback
    local v6 = {a1.onClose, u4.setSquadPrompt, u10}
    local u116 = useCallback(
        function() -- Line: 82; upvalues: a1 (val), u4 (val), u10 (val), SquadPromptType (upval)
            a1.onClose()

            u4.setSquadPrompt(
                u10,
                {hideCancelButton = true, promptType = SquadPromptType.Error}
            )
        end,
        v6
    )
    local v7 = {u47, u48, u43}

    React.useCallback(
        function(a1) -- Line: 90; upvalues: u47 (val), u48 (val), u43 (val)
            if u47 then
                u48(false)
            end

            u43(a1)
        end,
        v7
    )

    local u137 = React.useCallback(
        function(a1, a2) -- Line: 98; types: a1: number, a2: number
            local v1 = {31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31}

            if a1 == 2 then
                if a2 % 4 == 0 and a2 % 100 ~= 0 then
                    return 29
                end

                if a2 % 400 == 0 then
                    return 29
                end
            end

            return v1[a1]
        end,
        {}
    )
    local v8 = {u31, u26, u30}
    v7 = React.useCallback(
        function(a1, a2)
            -- Line: 111
            -- upvalues: u30 (val), u31 (val), u26 (val)
            -- types: a1: userdata?, a2: userdata?
            if a1 and u30 then
                u31(false)
            end

            u26(if not a1 then nil else a1:ToIsoDate())
        end,
        v8
    )
    local useCallback_4 = React.useCallback
    local v9 = {
        u116,
        false,
        scheduledSquad,
        a1.conversationId,
        a1.scheduledSquad,
        a1.onClose,
        u25,
        u31,
        u48,
        u47,
        u42,
        u4.setSquadPrompt,
        u4.fireSquadAnalytics,
        u4.squadLocation,
    }
    local v10 = useCallback_4(
        function()
            -- Line: 120
            -- upvalues: u25 (val), u31 (val), scheduledSquad (val), a1 (val), updateScheduledSquad (upval), u42 (val)
            -- upvalues: u116 (val), u4 (val), EventNames (upval), SquadPromptType (upval), SquadPromptResponse (upval)
            -- upvalues: u6 (val), createScheduledSquad (upval)
            local v1
            local v2 = false

            if u25 then
                v1 = DateTime.fromIsoDate(u25)

                if v1 and v1.UnixTimestampMillis < DateTime.now().UnixTimestampMillis then
                    u31(true)

                    v2 = true
                end
            else
                u31(true)

                v2 = true
            end

            if not v2 then
                if scheduledSquad and a1.scheduledSquad then
                    v1 = updateScheduledSquad
                    local v3 = {}
                    local scheduledSquad_2 = a1.scheduledSquad
                        and a1.scheduledSquad.scheduledGroupUpId
                    v3.scheduledGroupUpId = scheduledSquad_2
                    v3.title = u42
                    v3.startTime = u25

                    v1(v3, a1.onClose, u116)

                    local fireSquadAnalytics = u4.fireSquadAnalytics
                    local SquadPromptResponded = EventNames.SquadPromptResponded
                    local v4 = {promptType = SquadPromptType.ScheduleSquad}
                    local scheduledSquad_3 = a1.scheduledSquad
                        and a1.scheduledSquad.scheduledGroupUpId
                    v4.scheduledSquadId = scheduledSquad_3
                    v4.squadLocation = u4.squadLocation
                    v4.responseType = SquadPromptResponse.Update

                    fireSquadAnalytics(SquadPromptResponded, v4)

                    return
                end

                a1.onClose()

                u6(
                    createScheduledSquad(
                        {
                            parentChannelId = a1.conversationId or "",
                            title = u42,
                            startTime = u25,
                        },
                        u4.setSquadPrompt
                    )
                )

                u4.fireSquadAnalytics(
                    EventNames.SquadPromptResponded,
                    {
                        promptType = SquadPromptType.ScheduleSquad,
                        squadLocation = u4.squadLocation,
                        responseType = SquadPromptResponse.Create,
                    }
                )
            end
        end,
        v9
    )
    local v11 = {u95, u137}
    v8 = React.useCallback(
        function() -- Line: 191; upvalues: u95 (val), u137 (val)
            local Year, v1
            local Day = u95.Day
            local v2 = u137(if not (12 < u95.Month + 6) then u95.Month + 6 else (u95.Month + 6) % 12, if not (12 < u95.Month + 6) then u95.Year else u95.Year + 1)

            if v2 < Day then
                return DateTime.fromLocalTime(Year, v1, v2)
            end

            return DateTime.fromLocalTime(Year, v1, Day)
        end,
        v11
    )
    local useCallback_6 = React.useCallback
    local v12 = {
        a1.scheduledSquad and a1.scheduledSquad.scheduledGroupUpId,
        u4.fireSquadAnalytics,
        a1.onClose,
        u4.squadLocation,
    }
    v9 = useCallback_6(
        function()
            -- Line: 208
            -- upvalues: a1 (val), u4 (val), EventNames (upval), SquadPromptType (upval), SquadPromptResponse (upval)
            a1.onClose()

            local fireSquadAnalytics = u4.fireSquadAnalytics
            local SquadPromptResponded = EventNames.SquadPromptResponded
            local v1 = {promptType = SquadPromptType.ScheduleSquad}
            local scheduledSquad = a1.scheduledSquad and a1.scheduledSquad.scheduledGroupUpId
            v1.scheduledSquadId = scheduledSquad
            v1.squadLocation = u4.squadLocation
            v1.responseType = SquadPromptResponse.Cancel

            fireSquadAnalytics(SquadPromptResponded, v1)
        end,
        v12
    )
    local createElement = React.createElement
    local Root = Sheet.Root
    local v13 = {preferCenterSheet = true, onClose = a1.onClose, isOpen = a1.isOpen}
    v13.testId = if not FFlagSquadsEnableFoundationTestIds then nil else "--social-squad-scheduled-party-sheet"
    local v14 = {
        Header = React.createElement(
            Sheet.Header,
            {},
            {
                Title = React.createElement(
                    Text,
                    {
                        LayoutOrder = 1,
                        tag = "size-full-0 auto-y text-wrap text-heading-medium text-align-x-left",
                        Text = v3.scheduleAPartyText,
                        testId = if not FFlagSquadsEnableFoundationTestIds then
                            nil
                        else
                            "--social-squad-scheduled-party-sheet--title",
                    }
                ),
            }
        ),
    }
    local createElement_4 = React.createElement
    local Content = Sheet.Content
    local v15 = {}
    local createElement_5 = React.createElement
    local DateTimePicker = Foundation.DateTimePicker
    local v16 = {
        LayoutOrder = 2,
        isRequired = true,
        defaultDates = if not scheduledSquad then
            nil
        else
            if not a1.scheduledSquad then
                nil
            else
                DateTime.fromIsoDate(a1.scheduledSquad.startTime),
        hasError = u30,
        label = v3.startTimeText,
        onChanged = v7,
    }
    v16.selectableDateRange = {endDate = v8(), startDate = v5}
    v16.variant = Foundation.Enums.DateTimePickerVariant.SingleWithTime
    v16.width = UDim.new(1, 0)
    v16.testId = if not FFlagSquadsEnableFoundationTestIds then
        nil
    else
        "--social-squad-scheduled-party-sheet--start-time-picker"
    v15.DateTimePicker = createElement_5(DateTimePicker, v16)
    v14.Content = createElement_4(
        Content,
        {},
        v15
    )
    local createElement_6 = React.createElement
    local Actions = Sheet.Actions
    v15 = {}
    local createElement_7 = React.createElement
    local v17 = {}
    local createElement_8 = React.createElement
    local Button = Foundation.Button
    local v18 = {LayoutOrder = 1}

    if not scheduledSquad or not a1.scheduledSquad then
        v1 = false
    else
        v1 = false

        if a1.scheduledSquad.startTime == u25 then
            v1 = a1.scheduledSquad.title == u42
        end
    end

    v18.isDisabled = v1
    v18.onActivated = v10
    v18.text = v3.saveText
    v18.variant = Foundation.Enums.ButtonVariant.Emphasis
    v18.width = UDim.new(1, 0)
    v18.testId = if not FFlagSquadsEnableFoundationTestIds then
        nil
    else
        "--social-squad-scheduled-party-sheet--save-button"
    v17.ConfirmButton = createElement_8(Button, v18)
    v17.CancelButton = React.createElement(
        Foundation.Button,
        {
            LayoutOrder = 2,
            onActivated = v9,
            text = v3.cancelText,
            variant = Foundation.Enums.ButtonVariant.Standard,
            width = UDim.new(1, 0),
            testId = if not FFlagSquadsEnableFoundationTestIds then
                nil
            else
                "--social-squad-scheduled-party-sheet--cancel-button",
        }
    )
    v15.ActionList = createElement_7(
        View,
        {tag = "col auto-y gap-small size-full-0"},
        v17
    )
    v14.Action = createElement_6(
        Actions,
        {},
        v15
    )

    return createElement(Root, v13, v14)
end