-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.AgentTurnFeedback
-- Decompile time: 13.42 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local useLocalization = Localization.Hooks.useLocalization
local default = require(Parent.ExternalContentSharingProtocol).ExternalContentSharingProtocol.default
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local ChatPermissionsContext = require(BuildExperience.Chat.ChatPermissionsContext)

require(BuildExperience.Chat.chatTypes)

local FFlagBuildCheckGamePermissions = require(BuildExperience.Flags.FFlagBuildCheckGamePermissions)
local FeedbackAction = require(BuildExperience.Components.MessageUtilities.FeedbackAction)
local UserFeedback = require(BuildExperience.Components.MessageUtilities.UserFeedback)
local feedbackIcons = require(BuildExperience.Components.MessageUtilities.feedbackIcons)
local sendAgentTurnFeedback = require(BuildExperience.Components.MessageUtilities.sendAgentTurnFeedback)
local AgentRollbackSnackbar = require(BuildExperience.Components.VersionHistory.AgentRollbackSnackbar)
local RestoreVersionDialog = require(BuildExperience.Components.VersionHistory.RestoreVersionDialog)
local GetAgentRollbackRequestStore = require(BuildExperience.Stores.GetAgentRollbackRequestStore)
local GetPlaytestLoadingStore = require(Parent.BuildExperiencePlaytestLaunch.GetPlaytestLoadingStore)
local IconName = Foundation.Enums.IconName
local FFlagEnableTeamTestLua = SharedFlags.FFlagEnableTeamTestLua
local u89 = Signals.createSignal(false)

local function useAgentMessageCopy(a1)
    -- Line: 44
    -- upvalues: React (val), default (val), IconName (val)
    -- types: a1: string?
    local v1, u5 = React.useState(false)
    local u9 = React.useRef(nil)
    local v2 = {a1}
    local v3 = React.useCallback(
        function() -- Line: 48; upvalues: a1 (val), default (upval), u5 (val), u9 (val)
            if a1 ~= nil and a1 ~= "" then
                default:setClipboardText({context = "Build-AgentMessage", text = a1})
            end

            u5(true)

            if u9.current ~= nil then
                task.cancel(u9.current)
            end

            u9.current = task.delay(
                2,
                function() -- Line: 59; upvalues: u9 (upval), u5 (upval)
                    u9.current = nil
                    u5(false)
                end
            )
        end,
        v2
    )

    React.useEffect(
        function() -- Line: 65; upvalues: u9 (val)
            return function() -- Line: 66; upvalues: u9 (upval)
                if u9.current ~= nil then
                    task.cancel(u9.current)
                end
            end
        end,
        {}
    )

    local CheckLarge = if not v1 then IconName.TwoStackedSquares else IconName.CheckLarge

    return CheckLarge, v3
end

return function(a1)
    -- Line: 76
    -- upvalues: FFlagBuildCheckGamePermissions (val), React (val), ChatPermissionsContext (val), feedbackIcons (val)
    -- upvalues: Localization (val), useLocalization (val), LocalizationStrings (val), FFlagEnableTeamTestLua (val)
    -- upvalues: useAgentMessageCopy (val), GetPlaytestLoadingStore (val), SignalsReact (val)
    -- upvalues: GetAgentRollbackRequestStore (val), u89 (val), FeedbackAction (val), sendAgentTurnFeedback (val)
    -- upvalues: UserFeedback (val), AgentRollbackSnackbar (val), RestoreVersionDialog (val)
    -- types: a1: table
    local u69, v1
    local v2 = false

    if FFlagBuildCheckGamePermissions then
        local v3 = React.useContext(ChatPermissionsContext)
        local v4 = false

        if v3 ~= nil then
            v4 = not v3.canEditOnBuild
        end

        v2 = v4
    end

    local turnFeedbackIds = a1.turnFeedbackIds
    local placeId = if turnFeedbackIds == nil then nil else turnFeedbackIds.placeId
    local v5 = if turnFeedbackIds == nil then
        nil
    else
        feedbackIcons.getRollbackTargetVersionNumber(turnFeedbackIds)
    local v6 = React.useContext(Localization.LocalizationRoactContext)
    local v7 = useLocalization({
        revertConfirmationTitle = LocalizationStrings.CHAT_REVERT_CONFIRMATION_TITLE,
        revertConfirmationDescription = LocalizationStrings.CHAT_REVERT_CONFIRMATION_DESCRIPTION,
        revertFailure = LocalizationStrings.CHAT_REVERT_FAILURE,
    })
    local revertFailure = v7.revertFailure
    local revertConfirmationTitle = v7.revertConfirmationTitle
    local revertConfirmationDescription = v7.revertConfirmationDescription

    if v5 ~= nil then
        v1 = v6:Format(
            if not (v5 < 10) then LocalizationStrings.VERSION_HISTORY_VERSION_COMPACT else LocalizationStrings.VERSION_HISTORY_VERSION_PADDED,
            {VERSION_NUMBER = v5}
        )

        if not FFlagEnableTeamTestLua then
            revertConfirmationTitle = v1
        else
            revertConfirmationDescription = v6:Format(
                LocalizationStrings.CHAT_REVERT_TO_VERSION,
                {VERSION = v1}
            )
        end
    end

    v1, u69 = React.useState(false)
    local v8, u74 = React.useState(false)
    local v9, u79 = React.useState(nil)
    local v10, u84 = React.useState("")
    local v11, v12 = useAgentMessageCopy(a1.messageText)
    local u96 = v12
    local v13 = {placeId}
    local u106 = React.useCallback(
        function(a1) -- Line: 124; upvalues: GetPlaytestLoadingStore (upval), placeId (val)
            local v1 = GetPlaytestLoadingStore(a1)

            if placeId == nil then
                return false
            end

            return v1.getAgentStatusForPlaceId(placeId)(a1) == "Loading"
        end,
        v13
    )
    v12 = SignalsReact.useSignalState(u106)
    local u117 = if placeId == nil then
        u89
    else
        GetAgentRollbackRequestStore(false).getIsPendingForPlaceId(placeId)
    local v14 = SignalsReact.useSignalState(u117)
    local v15 = React.useCallback(
        function() -- Line: 136; upvalues: u84 (val)
            u84("")
        end,
        {}
    )
    local v16 = {turnFeedbackIds, u96}
    local v17 = React.useCallback(
        function(a1)
            -- Line: 140
            -- upvalues: turnFeedbackIds (val), FeedbackAction (upval), u69 (val), u96 (ref)
            -- upvalues: sendAgentTurnFeedback (upval), u79 (val)
            if turnFeedbackIds == nil then
                return
            end

            if a1.action == FeedbackAction.REVERT then
                u69(true)
                return
            end

            if a1.action == FeedbackAction.COPY then
                u96()
                sendAgentTurnFeedback(a1.action, turnFeedbackIds)

                return
            end

            u79(a1.action)
            sendAgentTurnFeedback(a1.action, turnFeedbackIds)
        end,
        v16
    )

    if turnFeedbackIds ~= nil and turnFeedbackIds.sequenceId ~= nil then
        local createElement = React.createElement
        local Fragment = React.Fragment
        local v18 = {}
        local createElement_2 = React.createElement
        local v19 = {layoutOrder = a1.LayoutOrder}
        local getFeedbackIcons = feedbackIcons.getFeedbackIcons
        local v20 = {}
        local v21 = false

        if a1.messageText ~= nil then
            v21 = a1.messageText ~= ""
        end

        v20.includeCopy = v21
        v20.copyIconName = v11
        v20.copyTestId = ("%*-copy"):format(a1.testId)
        v20.includeRevert = feedbackIcons.canRevert(turnFeedbackIds)
        v20.isRevertDisabled = v12 or v14 or v2
        v20.isRatingDisabled = v2
        v19.icons = getFeedbackIcons(v20)
        v19.onActivated = v17
        v19.selectedAction = v9
        v19.testId = a1.testId
        v18.Feedback = createElement_2(UserFeedback, v19)
        v18.RevertSnackbar = if v10 == "" then
            nil
        else
            React.createElement(
                AgentRollbackSnackbar,
                {title = v10, onClose = v15}
            )
        v18.RevertDialog = if not v1 or v5 == nil then
            nil
        else
            React.createElement(
                RestoreVersionDialog,
                {
                    isOpen = true,
                    isLoading = v8,
                    title = revertConfirmationTitle,
                    description = revertConfirmationDescription,
                    onRestore = function()
                        -- Line: 195
                        -- upvalues: u106 (val), u117 (val), u79 (val), FeedbackAction (upval)
                        -- upvalues: sendAgentTurnFeedback (upval), turnFeedbackIds (val), u74 (val), u84 (val)
                        -- upvalues: feedbackIcons (upval), u69 (val), revertFailure (ref)
                        if u106(false) or u117(false) then
                            return
                        end

                        u79(FeedbackAction.REVERT)
                        sendAgentTurnFeedback(FeedbackAction.REVERT, turnFeedbackIds)
                        u74(true)
                        u84("")

                        ;((feedbackIcons.requestAgentRollback(turnFeedbackIds)):andThen(function()
                            -- Line: 210
                            -- upvalues: u74 (upval), u69 (upval)
                            u74(false)
                            u69(false)
                        end)):catch(function() -- Line: 214; upvalues: u74 (upval), u84 (upval), revertFailure (upval)
                            u74(false)
                            u84(revertFailure)
                        end)
                    end,
                    onCancel = function() -- Line: 219; upvalues: u69 (val)
                        u69(false)
                    end,
                }
            )

        return (createElement(Fragment, nil, v18))
    end

    return nil
end