-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleReactView.PeopleReactView.Components.Card.CardMenu
-- Decompile time: 19.67 ms

local PeopleReactView = script:FindFirstAncestor("PeopleReactView")
local Parent = PeopleReactView.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local Foundation = require(Parent.Foundation)
local IconName = Foundation.Enums.IconName
local InputSize = Foundation.Enums.InputSize
local Menu = Foundation.Menu
local View = Foundation.View
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local PersonButtonConfigs = require(PeopleReactView.Configs.PersonButtonConfigs)
local useGetPeopleService = require(PeopleReactView.Hooks.useGetPeopleService)
local PersonButton = require(PeopleReactView.Components.Buttons.PersonButton)
local CardMenuWithVoiceVolume = require(PeopleReactView.Components.Card.CardMenuWithVoiceVolume)
local useDismissWhenOutOfView = require(PeopleReactView.Hooks.useDismissWhenOutOfView)
local Constants = require(PeopleReactView.Constants)
local Flags = require(Parent.PeopleService).getService("Flags")
local FFlagVoiceVolumeControlsPerUserPlayerGridMenu = Flags.FFlagVoiceVolumeControlsPerUserPlayerGridMenu
local FFlagPeoplePageDismissCardMenuOnScrollOutOfView = Flags.FFlagPeoplePageDismissCardMenuOnScrollOutOfView
local FFlagVoiceChatVolumePerUserDisableInteractionWhenMuted = require(PeopleReactView.Flags.FFlagVoiceChatVolumePerUserDisableInteractionWhenMuted)
local FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry = Flags.FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry

return React.memo(function(a1)
    -- Line: 42
    -- upvalues: useLocalization (val), Constants (val), FFlagVoiceVolumeControlsPerUserPlayerGridMenu (val)
    -- upvalues: useGetPeopleService (val), PersonButtonConfigs (val), SignalsReact (val)
    -- upvalues: FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry (val), React (val)
    -- upvalues: FFlagPeoplePageDismissCardMenuOnScrollOutOfView (val), useDismissWhenOutOfView (val), IconName (val)
    -- upvalues: PersonButton (val), View (val), CardMenuWithVoiceVolume (val)
    -- upvalues: FFlagVoiceChatVolumePerUserDisableInteractionWhenMuted (val), Menu (val), InputSize (val)
    -- types: a1: table
    local u93, v1
    local u38 = useLocalization({
        unblock = Constants.PEOPLEPAGE.PERSON_BUTTONS.LOCALIZED_STRINGS.UNBLOCK,
        block = Constants.PEOPLEPAGE.PERSON_BUTTONS.LOCALIZED_STRINGS.BLOCK,
        unmute = Constants.PEOPLEPAGE.PERSON_BUTTONS.LOCALIZED_STRINGS.UNMUTE,
        mute = Constants.PEOPLEPAGE.PERSON_BUTTONS.LOCALIZED_STRINGS.MUTE,
        report = Constants.PEOPLEPAGE.PERSON_BUTTONS.LOCALIZED_STRINGS.REPORT,
        voiceSectionTitle = if not FFlagVoiceVolumeControlsPerUserPlayerGridMenu then
            nil
        else
            Constants.PEOPLEPAGE.CARD_MENU.LOCALIZED_STRINGS.VOICE_SECTION_TITLE,
    })
    local PeopleBlockStatusStore = useGetPeopleService("PeopleBlockStatusStore")
    local PeopleVoiceChatStore = useGetPeopleService("PeopleVoiceChatStore")
    local PeopleAnalyticsManager = useGetPeopleService("PeopleAnalyticsManager")
    local Constants_2 = useGetPeopleService("Constants")
    local u55 = PersonButtonConfigs(a1.person.UserId)
    local u62 = SignalsReact.useSignalState(PeopleBlockStatusStore.getPlayerBlockStatus(a1.person.UserId))
    local u69 = SignalsReact.useSignalState(PeopleVoiceChatStore.getPlayerIsLocalMuted(a1.person.UserId))
    local v2 = SignalsReact.useSignalState(PeopleVoiceChatStore.getPlayerIsTalking(a1.person.UserId))
    local u82 = if not FFlagVoiceVolumeControlsPerUserPlayerGridMenu then
        false
    else
        SignalsReact.useSignalState(PeopleVoiceChatStore.getShowVolumeControl)

    if not FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry then
        u93 = false
    else
        u93 = u82

        if u93 then
            u93 = u55[Constants_2.PERSON_BUTTONS.MUTE_PLAYER].shouldShow()
        end
    end

    local u97, u98 = React.useState(false)
    local useCallback = React.useCallback
    local v3 = {a1.onIsOpenChanged}
    local u106 = useCallback(
        function(a1_2) -- Line: 73; upvalues: a1 (val), u98 (val); types: a1_2: boolean
            a1.onIsOpenChanged(a1_2)
            u98(a1_2)
        end,
        v3
    )
    local v4 = {u106}
    local v5 = React.useCallback(
        function() -- Line: 78; upvalues: PeopleAnalyticsManager (val), u106 (val)
            PeopleAnalyticsManager:trackPersonCardMenuToggled(false)
            u106(false)
        end,
        v4
    )
    local v6 = {
        u97,
        u106,
        if not FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry then nil else u93,
        if not FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry then nil else Constants_2,
    }
    v3 = React.useCallback(
        function()
            -- Line: 84
            -- upvalues: u97 (val), PeopleAnalyticsManager (val)
            -- upvalues: FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry (upval), u93 (val)
            -- upvalues: Constants_2 (val), u106 (val)
            local v1 = not u97
            PeopleAnalyticsManager:trackPersonCardMenuToggled(v1)

            if FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry and v1 and u93 then
                PeopleAnalyticsManager:recordPerUserVoiceVolumeUiOpened(Constants_2.ANALYTICS.ENTRY_POINT.PEOPLE_CARD)
            end

            u106(v1)
        end,
        v6
    )

    if FFlagPeoplePageDismissCardMenuOnScrollOutOfView then
        useDismissWhenOutOfView(u97, v5, (React.useRef(nil)))
    end

    local v7 = {u55}
    v6 = React.useMemo(
        function() -- Line: 112; upvalues: u55 (val), Constants_2 (val)
            return u55[Constants_2.PERSON_BUTTONS.MUTE_PLAYER].animatedIcon
        end,
        v7
    )
    local v8 = nil

    if FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry then
        local getPlayerIsLocalMuted = PeopleVoiceChatStore.getPlayerIsLocalMuted
        v1 = {getPlayerIsLocalMuted}
        v8 = React.useCallback(
            function(a1) -- Line: 119; upvalues: getPlayerIsLocalMuted (val); types: a1: number
                if a1 and getPlayerIsLocalMuted then
                    return getPlayerIsLocalMuted(a1)(false)
                end

                return false
            end,
            v1
        )
    end

    if not FFlagVoiceVolumeControlsPerUserPlayerGridMenu then
        v1 = {u62, u69, u106, u55, u38}
        v7 = React.useMemo(
            function()
                -- Line: 201
                -- upvalues: u55 (val), Constants_2 (val), u69 (val), u38 (val), IconName (upval), u62 (val), u106 (val)
                local v1
                local u4 = u55[Constants_2.PERSON_BUTTONS.MUTE_PLAYER]
                local u9 = u55[Constants_2.PERSON_BUTTONS.BLOCK_PLAYER]
                local u14 = u55[Constants_2.PERSON_BUTTONS.REPORT_PLAYER]
                local v2 = {}

                if u4.shouldShow() then
                    v1 = {id = "mute"}
                    local unmute = if not u69 then u38.mute else u38.unmute
                    v1.text = unmute
                    local SpeakerSlash = if not u69 then IconName.Speaker else IconName.SpeakerSlash
                    v1.icon = SpeakerSlash

                    function v1.onActivated() -- Line: 213; upvalues: u4 (val), Constants_2 (upval)
                        u4.onActivated(Constants_2.ANALYTICS.ENTRY_POINT.PEOPLE_CARD)
                    end

                    table.insert(v2, v1)
                end

                if u9.shouldShow() then
                    v1 = {id = "block"}
                    local unblock = if not u62 then u38.block else u38.unblock
                    v1.text = unblock
                    v1.icon = IconName.CircleSlash

                    function v1.onActivated() -- Line: 223; upvalues: u9 (val), Constants_2 (upval), u106 (upval)
                        u9.onActivated(Constants_2.ANALYTICS.ENTRY_POINT.PEOPLE_CARD)
                        u106(false)
                    end

                    table.insert(v2, v1)
                end

                if u14.shouldShow() then
                    table.insert(
                        v2,
                        {
                            id = "report",
                            text = u38.report,
                            icon = IconName.Flag,
                            onActivated = function() -- Line: 234; upvalues: u14 (val), Constants_2 (upval)
                                u14.onActivated(Constants_2.ANALYTICS.ENTRY_POINT.PEOPLE_CARD)
                            end,
                        }
                    )
                end

                return v2
            end,
            v1
        )
    else
        v1 = {u62, u69, u106, u55, u38, u82}
        v7 = React.useMemo(
            function()
                -- Line: 130
                -- upvalues: u55 (val), Constants_2 (val), u69 (val), u38 (val), IconName (upval), u82 (val), u62 (val)
                -- upvalues: u106 (val)
                local u4 = u55[Constants_2.PERSON_BUTTONS.MUTE_PLAYER]
                local u9 = u55[Constants_2.PERSON_BUTTONS.BLOCK_PLAYER]
                local u14 = u55[Constants_2.PERSON_BUTTONS.REPORT_PLAYER]
                local PEOPLE_CARD = Constants_2.ANALYTICS.ENTRY_POINT.PEOPLE_CARD
                local v1 = {}
                local v2 = {}
                local v3 = nil

                if u4.shouldShow() then
                    local v4 = {id = "mute"}
                    local unmute = if not u69 then u38.mute else u38.unmute
                    v4.text = unmute
                    local SpeakerSlash = if not u69 then IconName.Speaker else IconName.SpeakerSlash
                    v4.icon = SpeakerSlash

                    function v4.onActivated() -- Line: 145; upvalues: u4 (val), PEOPLE_CARD (val)
                        u4.onActivated(PEOPLE_CARD)
                    end

                    v3 = v4
                end

                if v3 and not u82 then
                    table.insert(v2, v3)
                end

                if u9.shouldShow() then
                    local v5 = {id = "block"}
                    local unblock = if not u62 then u38.block else u38.unblock
                    v5.text = unblock
                    v5.icon = IconName.CircleSlash

                    function v5.onActivated() -- Line: 161; upvalues: u9 (val), PEOPLE_CARD (val), u106 (upval)
                        u9.onActivated(PEOPLE_CARD)
                        u106(false)
                    end

                    table.insert(v2, v5)
                end

                if u14.shouldShow() then
                    table.insert(
                        v2,
                        {
                            id = "report",
                            text = u38.report,
                            icon = IconName.Flag,
                            onActivated = function() -- Line: 172; upvalues: u14 (val), PEOPLE_CARD (val)
                                u14.onActivated(PEOPLE_CARD)
                            end,
                        }
                    )
                end

                if #v2 > 0 then
                    table.insert(
                        v1,
                        {items = v2}
                    )
                end

                if v3 and u82 then
                    table.insert(
                        v1,
                        {showVolumeSlider = true, title = u38.voiceSectionTitle, items = {v3}}
                    )
                end

                return v1
            end,
            v1
        )
    end

    local v9 = React.createElement(
        PersonButton,
        {
            isBackgroundTransparent = true,
            LayoutOrder = 1,
            icon = {on = if not v2 then IconName.ThreeDotsHorizontal else nil},
            animatedIcon = if not v2 then nil else v6,
            onActivated = v3,
            isBuilderIcon = not v2,
        }
    )
    local v10 = if not FFlagPeoplePageDismissCardMenuOnScrollOutOfView then
        nil
    else
        React.createElement(
            View,
            {LayoutOrder = 1, tag = "auto-xy", ref = nil},
            {Button = v9}
        )

    if next(v7) == nil then
        return nil
    end

    if FFlagVoiceVolumeControlsPerUserPlayerGridMenu then
        return React.createElement(
            CardMenuWithVoiceVolume,
            {
                isOpen = u97,
                menuGroups = v7,
                onPressedOutside = v5,
                userId = a1.person.UserId,
                voiceVolumeMin = Constants_2.VOICE_CHAT.VOICE_VOLUME.MIN,
                voiceVolumeMax = Constants_2.VOICE_CHAT.VOICE_VOLUME.MAX,
                getPlayerVoiceVolume = PeopleVoiceChatStore.getPlayerVoiceVolume,
                subscribePlayerVoiceVolume = PeopleVoiceChatStore.subscribePlayerVoiceVolume,
                setPlayerVoiceVolume = PeopleVoiceChatStore.setPlayerVoiceVolume,
                isMutedByLocalUser = if not FFlagVoiceChatVolumePerUserDisableInteractionWhenMuted then nil else u69,
                getPlayerIsLocalMuted = if not FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry then nil else v8,
                getVoiceSessionId = if not FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry then
                    nil
                else
                    PeopleVoiceChatStore.getVoiceSessionId,
            },
            {MenuAnchor = v10 or v9}
        )
    end

    return React.createElement(
        Menu,
        {isOpen = u97, items = v7, size = InputSize.Medium, onPressedOutside = v5},
        {MenuAnchor = v10 or v9}
    )
end)