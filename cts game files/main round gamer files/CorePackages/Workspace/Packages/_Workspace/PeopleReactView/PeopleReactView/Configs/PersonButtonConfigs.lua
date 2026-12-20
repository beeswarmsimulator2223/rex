-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleReactView.PeopleReactView.Configs.PersonButtonConfigs
-- Decompile time: 14.97 ms

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local PeopleReactView = script:FindFirstAncestor("PeopleReactView")
local Parent = PeopleReactView.Parent
local PeopleService = require(Parent.PeopleService)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)

require(Parent.Signals)

local RobloxAppHooks = require(Parent.RobloxAppHooks)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local ButtonVariant = require(Parent.Foundation).Enums.ButtonVariant
local useSignalState = SignalsReact.useSignalState
local useDeviceOrientation = RobloxAppHooks.useDeviceOrientation
local Constants = require(PeopleReactView.Constants)
local Constants_2 = PeopleService.getService("Constants")
local Flags = PeopleService.getService("Flags")
local GetFFlagNewPeopleButtonOrder = Flags.GetFFlagNewPeopleButtonOrder
local EngineFeature = game:GetEngineFeature("RbxAnalyticsServiceExposePlaySessionId")
local GetFFlagAddPeoplePageCardLayout = Flags.GetFFlagAddPeoplePageCardLayout
local FFlagStandardizeSafetyIcon = require(Parent.SharedFlags).FFlagStandardizeSafetyIcon
local FFlagPeopleListButtonOverflow = require(PeopleReactView.Flags.FFlagPeopleListButtonOverflow)

local function getPlaySessionId() -- Line: 41; upvalues: EngineFeature (val), RbxAnalyticsService (val)
    if EngineFeature then
        return RbxAnalyticsService:GetPlaySessionId()
    end

    return ""
end

return function(a1, a2)
    -- Line: 66
    -- upvalues: PeopleService (val), useDeviceOrientation (val), RobloxAppEnums (val)
    -- upvalues: FFlagPeopleListButtonOverflow (val), useLocalization (val), Constants (val), React (val), Players (val)
    -- upvalues: getPlaySessionId (val), useSignalState (val), GetFFlagAddPeoplePageCardLayout (val), Constants_2 (val)
    -- upvalues: GetFFlagNewPeopleButtonOrder (val), ButtonVariant (val), FFlagStandardizeSafetyIcon (val)
    -- upvalues: GuiService (val)
    -- types: a1: number?, a2: boolean?
    local u119, u135, u148
    local PeopleVoiceChatStore = PeopleService.getService("PeopleVoiceChatStore")
    local PeopleReportAbuseMenu = PeopleService.getService("PeopleReportAbuseMenu")
    local PeopleAnalyticsManager = PeopleService.getService("PeopleAnalyticsManager")
    local SettingsHubService = PeopleService.getService("SettingsHubService")
    local FriendStatusStore = PeopleService.getService("FriendStatusStore")
    local PeopleBlockStatusStore = PeopleService.getService("PeopleBlockStatusStore")
    local PeopleUtility = PeopleService.getService("PeopleUtility")
    local u42 = useDeviceOrientation() == RobloxAppEnums.DeviceOrientationMode.Portrait

    if not u42 then
        u42 = FFlagPeopleListButtonOverflow

        if u42 then
            u42 = a2 == true
        end
    end

    local u65 = useLocalization({
        requestSent = Constants.PEOPLEPAGE.PERSON_BUTTONS.LOCALIZED_STRINGS.REQUEST_SENT,
        friend = Constants.PEOPLEPAGE.PERSON_BUTTONS.LOCALIZED_STRINGS.FRIEND,
        addFriend = Constants.PEOPLEPAGE.PERSON_BUTTONS.LOCALIZED_STRINGS.ADD_FRIEND,
        unblock = Constants.PEOPLEPAGE.PERSON_BUTTONS.LOCALIZED_STRINGS.UNBLOCK,
    })
    local v1 = {u65}
    local u71 = React.useMemo(
        function() -- Line: 91; upvalues: u65 (val)
            return {
                isFriend = u65.friend,
                addPerson = u65.addFriend,
                requestSent = u65.requestSent,
            }
        end,
        v1
    )
    local v2 = {a1}
    local u79 = React.useMemo(
        function() -- Line: 99; upvalues: a1 (val), Players (upval)
            if a1 then
                return (Players:GetPlayerByUserId(a1))
            end

            return nil
        end,
        v2
    )
    local u84 = React.useMemo(
        getPlaySessionId,
        {}
    )
    local u89 = PeopleVoiceChatStore.getPlayerMuteState(a1)
    local u92 = PeopleVoiceChatStore.getPlayerAnimatedIcon(a1)
    local u95 = PeopleVoiceChatStore.getPlayerIsLocalMuted(a1)
    local u100 = useSignalState(PeopleVoiceChatStore.getPlayerShouldShowMuteButton(a1))
    local u108 = useSignalState(FriendStatusStore.getShouldShowFriendButton(a1, u79))

    if not GetFFlagAddPeoplePageCardLayout() then
        u119 = FriendStatusStore.getFriendStatus(a1)
    else
        local v3 = {a1}
        u119 = React.useMemo(
            function() -- Line: 113; upvalues: FriendStatusStore (val), a1 (val)
                return FriendStatusStore.getFriendStatus(a1)
            end,
            v3
        )
    end

    if not GetFFlagAddPeoplePageCardLayout() then
        u135 = FriendStatusStore.getFriendButtonText(a1, u71)
    else
        local v4 = {a1, u71}
        u135 = React.useMemo(
            function() -- Line: 120; upvalues: FriendStatusStore (val), a1 (val), u71 (val)
                return FriendStatusStore.getFriendButtonText(a1, u71)
            end,
            v4
        )
    end

    if not GetFFlagAddPeoplePageCardLayout() then
        u148 = FriendStatusStore.getFriendButtonVariant(a1)
    else
        local v5 = {a1}
        u148 = React.useMemo(
            function() -- Line: 127; upvalues: FriendStatusStore (val), a1 (val)
                return FriendStatusStore.getFriendButtonVariant(a1)
            end,
            v5
        )
    end

    local v6 = {a1}
    local u163 = useSignalState(
        (React.useMemo(
            function() -- Line: 133; upvalues: a1 (val), PeopleBlockStatusStore (val)
                if a1 then
                    return (PeopleBlockStatusStore.getPlayerBlockStatus(a1))
                end

                return nil
            end,
            v6
        ))
    )
    local v7 = {a1}
    local u177 = React.useMemo(
        function() -- Line: 138; upvalues: PeopleUtility (val), u79 (val), a1 (val)
            return PeopleUtility.showPersonButtons(u79, a1)
        end,
        v7
    )

    return (React.useMemo(
        function()
            -- Line: 143
            -- upvalues: Constants_2 (upval), u92 (val), u89 (val), u100 (val), PeopleAnalyticsManager (val), a1 (val)
            -- upvalues: u95 (val), GetFFlagAddPeoplePageCardLayout (upval), PeopleVoiceChatStore (val)
            -- upvalues: GetFFlagNewPeopleButtonOrder (upval), u163 (val), u65 (val), Constants (upval), u177 (val)
            -- upvalues: u79 (val), PeopleBlockStatusStore (val), ButtonVariant (upval), u42 (val), u135 (val)
            -- upvalues: u119 (val), u148 (val), u108 (val), FriendStatusStore (val), FFlagStandardizeSafetyIcon (upval)
            -- upvalues: PeopleReportAbuseMenu (val), GuiService (upval), u84 (val), SettingsHubService (val)
            local v1 = {}
            local v2 = {
                isBuilderIcon = false,
                id = Constants_2.PERSON_BUTTONS.MUTE_PLAYER,
                animatedIcon = u92,
                buttonState = u89,
                shouldShow = function() -- Line: 151; upvalues: u100 (upval)
                    return u100
                end,
                onActivated = function(a1_2)
                    -- Line: 154
                    -- upvalues: PeopleAnalyticsManager (upval), a1 (upval), u95 (upval)
                    -- upvalues: GetFFlagAddPeoplePageCardLayout (upval), PeopleVoiceChatStore (upval)
                    -- types: a1_2: string?
                    local v1 = PeopleAnalyticsManager
                    local v2 = u95(false)
                    local v3 = if not GetFFlagAddPeoplePageCardLayout() then nil else a1_2

                    v1:trackToggleMutePlayer(a1, v2, v3)
                    PeopleVoiceChatStore.togglePlayerMute(a1)
                end,
                layoutOrder = if not GetFFlagNewPeopleButtonOrder() then 10 else 30,
                isGrayedOut = u95,
            }

            if not GetFFlagAddPeoplePageCardLayout() then
                table.insert(v1, v2)
            else
                v1[Constants_2.PERSON_BUTTONS.MUTE_PLAYER] = v2
            end

            local v3 = {
                isBuilderIcon = true,
                id = Constants_2.PERSON_BUTTONS.BLOCK_PLAYER,
                text = if not u163 then nil else u65.unblock,
                onIcon = if not u163 then Constants.PEOPLEPAGE.PERSON_BUTTONS.ICON.BLOCK_NEW else nil,
                shouldShow = function() -- Line: 181; upvalues: u177 (upval)
                    return u177
                end,
                onActivated = function(a1)
                    -- Line: 184
                    -- upvalues: u79 (upval), u163 (upval), PeopleBlockStatusStore (upval)
                    -- upvalues: GetFFlagAddPeoplePageCardLayout (upval)
                    -- types: a1: string?
                    if u79 then
                        local v1

                        if u163 then
                            local unblockPlayer = PeopleBlockStatusStore.unblockPlayer
                            v1 = if not GetFFlagAddPeoplePageCardLayout() then nil else a1

                            unblockPlayer(u79, v1)

                            return
                        end

                        local blockPlayer = PeopleBlockStatusStore.blockPlayer
                        v1 = if not GetFFlagAddPeoplePageCardLayout() then nil else a1

                        blockPlayer(u79, v1)
                    end
                end,
                buttonVariant = if not u163 then nil else ButtonVariant.Subtle,
                layoutOrder = if not GetFFlagNewPeopleButtonOrder() then 40 else 10,
            }

            if not GetFFlagAddPeoplePageCardLayout() then
                table.insert(v1, v3)
            else
                v1[Constants_2.PERSON_BUTTONS.BLOCK_PLAYER] = v3
            end

            local v4 = {
                layoutOrder = 60,
                isBuilderIcon = true,
                id = Constants_2.PERSON_BUTTONS.ADD_FRIEND,
                text = if not u42 then u135 else nil,
                onIcon = if u42 then Constants.PEOPLEPAGE.PERSON_BUTTONS.ICON.ADD_FRIEND_NEW else nil,
                offIcon = if u42 then Constants.PEOPLEPAGE.PERSON_BUTTONS.ICON.FRIEND_NEW else nil,
                buttonState = u119,
                buttonVariant = if not u42 then u148 else nil,
                shouldShow = function() -- Line: 218; upvalues: u108 (upval)
                    return u108
                end,
                onActivated = function(a1)
                    -- Line: 221
                    -- upvalues: PeopleAnalyticsManager (upval), GetFFlagAddPeoplePageCardLayout (upval)
                    -- upvalues: FriendStatusStore (upval), u79 (upval)
                    -- types: a1: string?
                    PeopleAnalyticsManager:trackRequestFriendship(if not GetFFlagAddPeoplePageCardLayout() then nil else a1)
                    FriendStatusStore.sendFriendRequest(u79)
                end,
                isDisabled = FriendStatusStore.getIsFriendButtonDisabled(a1),
                isGrayedOut = FriendStatusStore.getIsFriendButtonGrayedOut(a1),
            }

            if not GetFFlagAddPeoplePageCardLayout() then
                table.insert(v1, v4)
            else
                v1[Constants_2.PERSON_BUTTONS.ADD_FRIEND] = v4
            end

            local v5 = {isBuilderIcon = true, id = Constants_2.PERSON_BUTTONS.REPORT_PLAYER}
            local REPORT_PLAYER_FLAG = if not FFlagStandardizeSafetyIcon then
                Constants.PEOPLEPAGE.PERSON_BUTTONS.ICON.REPORT_PLAYER_NEW
            else
                Constants.PEOPLEPAGE.PERSON_BUTTONS.ICON.REPORT_PLAYER_FLAG
            v5.onIcon = REPORT_PLAYER_FLAG

            function v5.shouldShow() -- Line: 247; upvalues: u177 (upval)
                return u177
            end

            function v5.onActivated(a1)
                -- Line: 250
                -- upvalues: u79 (upval), PeopleReportAbuseMenu (upval), GetFFlagAddPeoplePageCardLayout (upval)
                -- types: a1: string?
                if u79 then
                    local v1 = PeopleReportAbuseMenu
                    local v2 = if not GetFFlagAddPeoplePageCardLayout() then "MenuPlayerList" else a1

                    v1:ReportPlayer(u79, v2)
                end
            end

            v5.layoutOrder = if not GetFFlagNewPeopleButtonOrder() then 30 else 40

            if not GetFFlagAddPeoplePageCardLayout() then
                table.insert(v1, v5)
            else
                v1[Constants_2.PERSON_BUTTONS.REPORT_PLAYER] = v5
            end

            local v6 = {
                layoutOrder = 20,
                isBuilderIcon = true,
                id = Constants_2.PERSON_BUTTONS.INSPECT,
                onIcon = Constants.PEOPLEPAGE.PERSON_BUTTONS.ICON.INSPECT_NEW,
                shouldShow = function() -- Line: 272; upvalues: GuiService (upval)
                    return GuiService:GetInspectMenuEnabled()
                end,
                onActivated = function(a1)
                    -- Line: 275
                    -- upvalues: u79 (upval), GetFFlagAddPeoplePageCardLayout (upval), PeopleAnalyticsManager (upval)
                    -- upvalues: u84 (upval), GuiService (upval), SettingsHubService (upval)
                    -- types: a1: string?
                    if u79 then
                        if not GetFFlagAddPeoplePageCardLayout() then
                            PeopleAnalyticsManager:trackInspectButton(game.GameId, u84)
                        else
                            PeopleAnalyticsManager:trackInspectButton(game.GameId, u84, a1)
                        end

                        GuiService:InspectPlayerFromUserIdWithCtx(u79.UserId, "escapeMenu")

                        local v1 = SettingsHubService.hubRef()

                        if v1 then
                            v1:SetVisibility(false)
                        end
                    end
                end,
            }

            if GetFFlagAddPeoplePageCardLayout() then
                v1[Constants_2.PERSON_BUTTONS.INSPECT] = v6
                return v1
            end

            table.insert(v1, v6)

            return v1
        end,
        {u100, u108, u177, u163, u42, u135, u148, u119}
    ))
end