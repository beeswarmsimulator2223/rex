-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Components.ReportConfirmation.ReportConfirmationContainer
-- Decompile time: 9.95 ms

local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local t = require(CorePackages.Packages.t)
local Promise = require(CorePackages.Packages.Promise)
local enumerate = require(CorePackages.Packages.enumerate)
local withStyle = require(CorePackages.Packages.UIBlox).Core.Style.withStyle
local FFlagCoreUiMigrateUIBloxToFoundation = require(CorePackages.Workspace.Packages.SharedFlags).FFlagCoreUiMigrateUIBloxToFoundation
local BlockingUtility = require(CorePackages.Workspace.Packages.BlockingUtility)
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local default = (require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager)).default
local Constants = require(RobloxGui.Modules.VoiceChat.Constants)
local GetFFlagVoiceARUnblockingUnmutingEnabled = require(RobloxGui.Modules.Flags.GetFFlagVoiceARUnblockingUnmutingEnabled)
local ReportActionSelection = require(script.Parent.ReportActionSelection)
local ReportActionAreYouSure = require(script.Parent.ReportActionAreYouSure)
local u84 = enumerate(
    "ReportPages",
    {SelectActions = 1, ConfirmAction = 2}
)
local v1 = Roact.PureComponent:extend("ReportConfirmationContainer")
v1.defaultProps = {
    isVoiceReport = false,
    blockingUtility = BlockingUtility,
    voiceChatServiceManager = default,
    closeMenu = function() -- Line: 36
    end,
}
v1.validateProps = t.interface({
    player = t.strictInterface({UserId = t.number, Name = t.string, DisplayName = t.string}),
    isVoiceReport = t.boolean,
    closeMenu = t.callback,
    blockingAnalytics = t.optional(t.table),
    reportAbuseAnalytics = t.optional(t.table),
})

local function getIsPlayerBlockedByUserId(a1, a2) -- Line: 57; upvalues: Promise (val)
    return Promise.new(function(a1_2, a2_2) -- Line: 58; upvalues: a1 (val), a2 (val)
        a1_2(a1:IsPlayerBlockedByUserId(a2))
    end)
end

function v1.init(a1)
    -- Line: 63
    -- upvalues: GetFFlagVoiceARUnblockingUnmutingEnabled (val), Constants (val), u84 (val), Promise (val)
    local player = a1.props.player
    local participants = a1.props.voiceChatServiceManager.participants

    a1:setState({absoluteWidth = 0})

    if a1.props.onSizeChanged then
        a1.props.onSizeChanged:Connect(function(a1_2) -- Line: 72; upvalues: a1 (val)
            a1:setState({absoluteWidth = a1_2.X})
        end)
    end

    local v1 = participants[tostring(player.UserId)]
    a1.userFullName = player.DisplayName .. "(@" .. player.Name .. ")"

    function a1.onMuteCheckboxActivated(a1_2) -- Line: 82; upvalues: a1 (val)
        a1:setState({muteFlipped = a1_2})
    end

    function a1.onBlockCheckboxActivated(a1_2) -- Line: 88; upvalues: a1 (val)
        a1:setState({blockFlipped = a1_2})
    end

    function a1.processMuteAndBlocking()
        -- Line: 94
        -- upvalues: a1 (val), player (val), GetFFlagVoiceARUnblockingUnmutingEnabled (upval), Constants (upval)
        local blockFlipped = a1.state.blockFlipped
        local muteFlipped = a1.state.muteFlipped

        if not blockFlipped or a1.state.targetInitiallyBlocked then
            if not blockFlipped
                and a1.state.targetInitiallyBlocked
                and GetFFlagVoiceARUnblockingUnmutingEnabled()
                and a1.props.blockingUtility:UnblockPlayerAsync(player) then
                a1.props.blockingAnalytics:action(
                    "SettingsHub",
                    "unblockUser",
                    {blockeeUserId = player.UserId}
                )
            end
        elseif a1.props.blockingUtility:BlockPlayerAsync(player) then
            a1.props.blockingAnalytics:action(
                "SettingsHub",
                "blockUser",
                {blockeeUserId = player.UserId}
            )
        end

        local v1 = a1.props.voiceChatServiceManager.participants[tostring(player.UserId)]

        if not muteFlipped then
            if not muteFlipped
                and a1.state.targetInitiallyVoiceMuted
                and GetFFlagVoiceARUnblockingUnmutingEnabled() then
                a1.props.blockingUtility:UnmutePlayer(player)
                a1.props.reportAbuseAnalytics:reportEventAndIncrement("unmuteUser")

                if v1 and v1.isMutedLocally then
                    a1.props.voiceChatServiceManager:ToggleMutePlayer(player.UserId, Constants.VOICE_CONTEXT_TYPE.REPORT_MENU)
                end
            end
        elseif not a1.state.targetInitiallyVoiceMuted then
            a1.props.blockingUtility:MutePlayer(player)
            a1.props.reportAbuseAnalytics:reportEventAndIncrement("muteUser")

            if v1 and not v1.isMutedLocally then
                a1.props.voiceChatServiceManager:ToggleMutePlayer(player.UserId, Constants.VOICE_CONTEXT_TYPE.REPORT_MENU)
            end
        elseif not muteFlipped
            and a1.state.targetInitiallyVoiceMuted
            and GetFFlagVoiceARUnblockingUnmutingEnabled() then
            a1.props.blockingUtility:UnmutePlayer(player)
            a1.props.reportAbuseAnalytics:reportEventAndIncrement("unmuteUser")

            if v1 and v1.isMutedLocally then
                a1.props.voiceChatServiceManager:ToggleMutePlayer(player.UserId, Constants.VOICE_CONTEXT_TYPE.REPORT_MENU)
            end
        end

        a1.props.closeMenu()
    end

    function a1.onActionSelectionDoneActivated(a1_2, a2) -- Line: 151; upvalues: a1 (val), u84 (upval)
        a1:setState({blockFlipped = a1_2, muteFlipped = a2})

        if not a1_2 and not a2 then
            a1.processMuteAndBlocking()
            return
        end

        if a2 == a1.state.targetInitiallyVoiceMuted
            and a1_2 == a1.state.targetInitiallyBlocked then
            a1.processMuteAndBlocking()
            return
        end

        a1:setState({currentPage = u84.ConfirmAction})
    end

    function a1.onYesOrNoConfirmation() -- Line: 174; upvalues: a1 (val)
        a1.processMuteAndBlocking()
    end

    function a1.onYesOrNoCancel() -- Line: 178; upvalues: a1 (val), u84 (upval)
        a1:setState({currentPage = u84.SelectActions})
    end

    a1:setState({currentPage = u84.SelectActions})

    if not v1 then
        a1:setState({targetInitiallyVoiceMuted = false, muteFlipped = false})
    else
        a1:setState({targetInitiallyVoiceMuted = v1.isMutedLocally, muteFlipped = v1.isMutedLocally})
    end

    local blockingUtility = a1.props.blockingUtility
    local UserId = player.UserId

    ;(Promise.new(function(a1, a2) -- Line: 58; upvalues: blockingUtility (val), UserId (val)
        a1(blockingUtility:IsPlayerBlockedByUserId(UserId))
    end)):andThen(function(a1_2) -- Line: 201; upvalues: a1 (val)
        a1:setState({targetInitiallyBlocked = a1_2, blockFlipped = a1_2})
    end)
end

function v1:renderContent()
    -- Line: 209
    -- upvalues: Roact (val), ReportActionSelection (val), RobloxTranslator (val), ReportActionAreYouSure (val)
    -- upvalues: u84 (val)
    local currentPage = self.state.currentPage
    local v1 = 1.3

    if self.props.onSizeChanged then
        local absoluteWidth = self.state.absoluteWidth
        v1 = if not (absoluteWidth >= 800) then
            if not (absoluteWidth > 600) then absoluteWidth / 600 else 1
        else
            1.3
    end

    local muteFlipped = if self.state.muteFlipped == nil then
        false
    else
        self.state.muteFlipped
    local blockFlipped = if self.state.blockFlipped == nil then
        false
    else
        self.state.blockFlipped
    local v2 = Roact.createElement(
        ReportActionSelection,
        {
            titleText = RobloxTranslator:FormatByKey("Feature.SettingsHub.Heading.Report.ThanksForReport"),
            subtitleText = RobloxTranslator:FormatByKey("Feature.SettingsHub.ReportSubmitted.ThankYou"),
            instructionText = RobloxTranslator:FormatByKey("Feature.SettingsHub.Label.Report.OtherActionsHeader"),
            muteText = RobloxTranslator:FormatByKey(
                "Feature.SettingsHub.ReportSubmitted.MutePlayer",
                {Player = self.userFullName}
            ),
            blockText = RobloxTranslator:FormatByKey(
                "Feature.SettingsHub.ReportSubmitted.BlockPlayer",
                {Player = self.userFullName}
            ),
            doneText = RobloxTranslator:FormatByKey("Feature.SettingsHub.Action.Report.Done"),
            showVoiceMuting = self.props.isVoiceReport,
            isVoiceMuted = muteFlipped or self.state.targetInitiallyVoiceMuted,
            isBlocked = blockFlipped or self.state.targetInitiallyBlocked,
            onMuteCheckboxActivated = self.onMuteCheckboxActivated,
            onBlockCheckboxActivated = self.onBlockCheckboxActivated,
            onDoneActivated = self.onActionSelectionDoneActivated,
            uiScale = v1,
            ZIndex = self.props.ZIndex,
        }
    )
    local v3 = Roact.createElement(
        ReportActionAreYouSure,
        {
            mutedTitleText = RobloxTranslator:FormatByKey(
                "Feature.SettingsHub.ReportSubmitted.MutePlayer",
                {Player = self.userFullName}
            ),
            blockedTitleText = RobloxTranslator:FormatByKey(
                "Feature.SettingsHub.ReportSubmitted.BlockPlayer",
                {Player = self.userFullName}
            ),
            mutedAndBlockedTitleText = RobloxTranslator:FormatByKey(
                "Feature.SettingsHub.ReportSubmitted.Label.MuteAndBlockPlayer",
                {DisplayName = self.userFullName}
            ),
            mutedSubtitleText = RobloxTranslator:FormatByKey(
                "Feature.SettingsHub.ReportSubmitted.MutedSubtitleText",
                {Player = self.userFullName}
            ),
            blockedSubtitleText = RobloxTranslator:FormatByKey(
                "Feature.SettingsHub.ReportSubmitted.BlockedSubtitleText",
                {Player = self.userFullName}
            ),
            mutedAndBlockedSubtitleText = RobloxTranslator:FormatByKey(
                "Feature.SettingsHub.ReportSubmitted.Label.MuteAndBlockWarning",
                {Player = self.userFullName}
            ),
            cancelText = RobloxTranslator:FormatByKey("InGame.InspectMenu.Action.Cancel"),
            confirmText = RobloxTranslator:FormatByKey("InGame.InspectMenu.Action.Confirm"),
            isMuted = self.state.muteFlipped,
            isBlocked = self.state.blockFlipped,
            onCancelActivated = self.onYesOrNoCancel,
            onConfirmActivated = self.onYesOrNoConfirmation,
            uiScale = v1,
            ZIndex = self.props.ZIndex,
        }
    )
    local v4 = nil

    if currentPage == u84.SelectActions then
        return v2
    end

    if currentPage == u84.ConfirmAction then
        v4 = v3
    end

    return v4
end

function v1.render(a1) -- Line: 297; upvalues: FFlagCoreUiMigrateUIBloxToFoundation (val), withStyle (val)
    if FFlagCoreUiMigrateUIBloxToFoundation then
        return a1:renderContent()
    end

    return withStyle(function(a1_2) -- Line: 301; upvalues: a1 (val)
        return a1:renderContent()
    end)
end

return v1