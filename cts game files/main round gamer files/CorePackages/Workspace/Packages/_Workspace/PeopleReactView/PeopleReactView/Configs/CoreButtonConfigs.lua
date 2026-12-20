-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleReactView.PeopleReactView.Configs.CoreButtonConfigs
-- Decompile time: 17.56 ms

local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local PeopleReactView = script:FindFirstAncestor("PeopleReactView")
local Parent = PeopleReactView.Parent
local CoreScriptsCommon = require(Parent.CoreScriptsCommon)
local React = require(Parent.React)
local PeopleService = require(Parent.PeopleService)
local SignalsReact = require(Parent.SignalsReact)
local Signals = require(Parent.Signals)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local SharedFlags = require(Parent.SharedFlags)
local SwitchServer = require(Parent.SwitchServer)
local FFlagShowSwitchServerButton = SharedFlags.FFlagShowSwitchServerButton
local FFlagHidePeoplePageInviteFriends = SharedFlags.FFlagHidePeoplePageInviteFriends
local FFlagAddInviteFriendsIntegration = SharedFlags.FFlagAddInviteFriendsIntegration
local FFlagPeopleTabUseSwitchServerModule = require(PeopleReactView.Flags.FFlagPeopleTabUseSwitchServerModule)
local FFlagPeopleTabSkipSwitchServerInSideSheet = require(PeopleReactView.Flags.FFlagPeopleTabSkipSwitchServerInSideSheet)
local FFlagGameInviteInExpJoinOrInviteLabel = require(Parent.GameInvite.FFlagGameInviteInExpJoinOrInviteLabel)
local isSideSheetEnabled = require(Parent.InExperienceSideSheetUtils.isSideSheetEnabled)
local isPlatformInviteUIEnabled = require(Parent.GameInvite.isPlatformInviteUIEnabled)
local u70 = FFlagPeopleTabSkipSwitchServerInSideSheet and isSideSheetEnabled
local Constants = require(PeopleReactView.Constants)
local STANDARD_SERVER = CoreScriptsCommon.Constants.STANDARD_SERVER
local Constants_2 = SwitchServer.Constants
local useSignalBinding = SignalsReact.useSignalBinding
local useSignalState = SignalsReact.useSignalState
local GetSwitchServerStore = SwitchServer.GetSwitchServerStore
local SwitchServerTelemetry = SwitchServer.SwitchServerTelemetry
local u85 = nil

if FFlagPeopleTabSkipSwitchServerInSideSheet then
    u85 = Signals.createSignal(false)
end

local u86 = false

local function sendSwitchServerButtonImpressionOnce() -- Line: 65; upvalues: u86 (ref), SwitchServerTelemetry (val)
    if not u86 then
        u86 = true
        SwitchServerTelemetry.sendSwitchServerButtonActions({event_type = "impression"})
    end
end

return function(a1, a2)
    -- Line: 74
    -- upvalues: FFlagShowSwitchServerButton (val), FFlagPeopleTabUseSwitchServerModule (val), React (val)
    -- upvalues: Signals (val), u70 (val), RunService (val), RobloxReplicatedStorage (val), useSignalState (val)
    -- upvalues: u85 (ref), GetSwitchServerStore (val), useLocalization (val), Constants (val)
    -- upvalues: FFlagGameInviteInExpJoinOrInviteLabel (val), Constants_2 (val), PeopleService (val)
    -- upvalues: useSignalBinding (val), FFlagHidePeoplePageInviteFriends (val), FFlagAddInviteFriendsIntegration (val)
    -- upvalues: isSideSheetEnabled (val), isPlatformInviteUIEnabled (val), Players (val), STANDARD_SERVER (val)
    -- upvalues: u86 (ref), SwitchServerTelemetry (val)
    -- types: a1: boolean, a2: table?
    local v1 = if not FFlagShowSwitchServerButton or FFlagPeopleTabUseSwitchServerModule then
        nil
    else
        React.useMemo(
            function()
                -- Line: 80
                -- upvalues: Signals (upval), u70 (upval), RunService (upval), RobloxReplicatedStorage (upval)
                local v1, v2 = Signals.createSignal(nil)

                if u70 then
                    return v1
                end

                if not RunService:IsStudio() then
                    local GetServerType = RobloxReplicatedStorage:WaitForChild("GetServerType", 2)

                    if GetServerType then
                        local success, err = pcall(function() -- Line: 89; upvalues: GetServerType (val)
                            return GetServerType:InvokeServer()
                        end)

                        if success then
                            v2(err)
                        end
                    end
                end

                return v1
            end,
            {}
        )
    local u16 = if not FFlagShowSwitchServerButton then
        nil
    else
        if FFlagPeopleTabUseSwitchServerModule then nil else useSignalState(v1)
    local u31 = if not FFlagShowSwitchServerButton or not FFlagPeopleTabUseSwitchServerModule then
        false
    else
        useSignalState(if not u70 then GetSwitchServerStore(false).shouldEnableSwitchServer else if not u85 then GetSwitchServerStore(false).shouldEnableSwitchServer else u85)
    local u72 = useLocalization({
        inviteFriends = Constants.PEOPLEPAGE.CORE_BUTTONS.LOCALIZED_STRINGS.INVITE_FRIENDS,
        joinOrInvite = if not FFlagGameInviteInExpJoinOrInviteLabel then
            nil
        else
            Constants.PEOPLEPAGE.CORE_BUTTONS.LOCALIZED_STRINGS.JOIN_OR_INVITE,
        muteAll = Constants.PEOPLEPAGE.CORE_BUTTONS.LOCALIZED_STRINGS.MUTE_ALL,
        unmuteAll = Constants.PEOPLEPAGE.CORE_BUTTONS.LOCALIZED_STRINGS.UNMUTE_ALL,
        switchServer = Constants_2.BUTTON.LABEL,
        muteSelf = Constants.PEOPLEPAGE.CORE_BUTTONS.LOCALIZED_STRINGS.MUTE_SELF,
        unmuteSelf = Constants.PEOPLEPAGE.CORE_BUTTONS.LOCALIZED_STRINGS.UNMUTE_SELF,
    })
    local PeopleVoiceChatStore = PeopleService.getService("PeopleVoiceChatStore")
    local PeopleAnalyticsManager = PeopleService.getService("PeopleAnalyticsManager")
    local SettingsHubService = PeopleService.getService("SettingsHubService")
    local voiceChatServiceConnected = PeopleVoiceChatStore.voiceChatServiceConnected
    local u88 = useSignalState(PeopleVoiceChatStore.voiceUIVisible)
    local allPlayersMuted = PeopleVoiceChatStore.allPlayersMuted
    local u92 = useSignalBinding(allPlayersMuted)
    local localMuted = PeopleVoiceChatStore.localMuted
    local u96 = useSignalBinding(localMuted)
    local u100 = u92:map(function(a1) -- Line: 135; upvalues: u72 (val)
        return a1 and u72.unmuteAll or u72.muteAll
    end)
    local u104 = u96:map(function(a1) -- Line: 139; upvalues: u72 (val)
        if a1 == nil then
            return u72.muteSelf
        end

        if a1 then
            local unmuteSelf = u72.unmuteSelf

            if unmuteSelf then
                return unmuteSelf
            end
        end

        return u72.muteSelf
    end)

    return (React.useMemo(
        function()
            -- Line: 146
            -- upvalues: FFlagHidePeoplePageInviteFriends (upval), FFlagAddInviteFriendsIntegration (upval)
            -- upvalues: isSideSheetEnabled (upval), FFlagGameInviteInExpJoinOrInviteLabel (upval)
            -- upvalues: isPlatformInviteUIEnabled (upval), u72 (val), Constants (upval), RunService (upval)
            -- upvalues: Players (upval), SettingsHubService (val), PeopleAnalyticsManager (val), u100 (val)
            -- upvalues: allPlayersMuted (val), u88 (val), u92 (val), PeopleVoiceChatStore (val)
            -- upvalues: FFlagShowSwitchServerButton (upval), Constants_2 (upval)
            -- upvalues: FFlagPeopleTabUseSwitchServerModule (upval), u31 (val), u16 (val), STANDARD_SERVER (upval)
            -- upvalues: a2 (val), u86 (upval), SwitchServerTelemetry (upval), u104 (val), localMuted (val), a1 (val)
            -- upvalues: u96 (val)
            local v1 = {}

            if not FFlagHidePeoplePageInviteFriends
                or not FFlagAddInviteFriendsIntegration
                or not isSideSheetEnabled then
                local v2 = {id = "inviteFriends", isNewIcon = true, layoutOrder = 1}
                local joinOrInvite = if not FFlagGameInviteInExpJoinOrInviteLabel then
                    u72.inviteFriends
                else
                    if isPlatformInviteUIEnabled() then u72.inviteFriends else u72.joinOrInvite
                v2.text = joinOrInvite
                v2.onIcon = Constants.PEOPLEPAGE.CORE_BUTTONS.ICON.INVITE_FRIENDS_NEW

                function v2.shouldShow() -- Line: 158; upvalues: RunService (upval), Players (upval)
                    local v1 = not RunService:IsStudio()

                    if v1 then
                        v1 = false

                        if Players.LocalPlayer ~= nil then
                            v1 = 0 < Players.LocalPlayer.UserId
                        end
                    end

                    return v1
                end

                function v2.onActivated()
                    -- Line: 161
                    -- upvalues: SettingsHubService (upval), PeopleAnalyticsManager (upval)
                    local v1 = SettingsHubService.hubRef()

                    if v1 then
                        PeopleAnalyticsManager:trackGameInviteEntryPoint()
                        v1:InviteToGame()
                    end
                end

                table.insert(v1, v2)
            end

            table.insert(
                v1,
                {
                    id = "muteAll",
                    isNewIcon = true,
                    layoutOrder = 2,
                    text = u100,
                    onIcon = Constants.PEOPLEPAGE.CORE_BUTTONS.ICON.HEADPHONE_NEW,
                    offIcon = Constants.PEOPLEPAGE.CORE_BUTTONS.ICON.HEADPHONE_MUTED_NEW,
                    buttonState = allPlayersMuted,
                    shouldShow = function() -- Line: 182; upvalues: u88 (upval)
                        return u88
                    end,
                    onActivated = function()
                        -- Line: 185
                        -- upvalues: u92 (upval), PeopleAnalyticsManager (upval), PeopleVoiceChatStore (upval)
                        local v1 = u92:getValue()
                        PeopleAnalyticsManager:trackToggleMuteAll(v1)
                        PeopleVoiceChatStore.toggleMuteAll()
                    end,
                }
            )

            if FFlagShowSwitchServerButton and not isSideSheetEnabled then
                table.insert(
                    v1,
                    {
                        id = "switchServer",
                        isNewIcon = true,
                        layoutOrder = 3,
                        text = u72.switchServer,
                        onIcon = Constants_2.BUTTON.ICON,
                        shouldShow = function()
                            -- Line: 202
                            -- upvalues: FFlagPeopleTabUseSwitchServerModule (upval), u31 (upval), u16 (upval)
                            -- upvalues: STANDARD_SERVER (upval), Players (upval)
                            if FFlagPeopleTabUseSwitchServerModule then
                                return u31
                            end

                            local EngineFeature = game:GetEngineFeature("GameIdToExcludeAvailable")

                            if EngineFeature then
                                EngineFeature = false

                                if u16 == STANDARD_SERVER then
                                    EngineFeature = 1 < Players.MaxPlayers
                                end
                            end

                            return EngineFeature
                        end,
                        onActivated = a2[Constants.PEOPLEPAGE.BUTTON_ACTIVATED_TABLE_KEYS.SWITCH_SERVER],
                        onMount = function() -- Line: 213; upvalues: u86 (upval), SwitchServerTelemetry (upval)
                            if not u86 then
                                u86 = true
                                SwitchServerTelemetry.sendSwitchServerButtonActions({event_type = "impression"})
                            end
                        end,
                    }
                )
            end

            table.insert(
                v1,
                {
                    id = "muteSelf",
                    isNewIcon = false,
                    text = u104,
                    onIcon = Constants.PEOPLEPAGE.CORE_BUTTONS.ICON.MICROPHONE,
                    offIcon = Constants.PEOPLEPAGE.CORE_BUTTONS.ICON.MICROPHONE_MUTED,
                    animatedIcon = PeopleVoiceChatStore.getMuteSelfIcon(),
                    buttonState = localMuted,
                    shouldShow = function() -- Line: 228; upvalues: u88 (upval), a1 (upval)
                        return u88 and not a1
                    end,
                    onActivated = function()
                        -- Line: 231
                        -- upvalues: u96 (upval), PeopleAnalyticsManager (upval), PeopleVoiceChatStore (upval)
                        local v1 = u96:getValue() or false
                        PeopleAnalyticsManager:trackToggleMuteSelf(v1)
                        PeopleVoiceChatStore.toggleMuteSelf()
                    end,
                    layoutOrder = if not FFlagShowSwitchServerButton then 3 else 4,
                }
            )

            return v1
        end,
        {u88, voiceChatServiceConnected, v1}
    ))
end