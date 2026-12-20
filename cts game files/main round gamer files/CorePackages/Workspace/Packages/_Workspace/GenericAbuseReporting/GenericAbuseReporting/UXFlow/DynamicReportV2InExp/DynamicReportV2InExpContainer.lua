-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.UXFlow.DynamicReportV2InExp.DynamicReportV2InExpContainer
-- Decompile time: 21.63 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local GuiService = game:GetService("GuiService")
local React = require(Parent.React)

require(Parent.RobloxAppEnums)

local useDeviceOrientation = (require(Parent.RobloxAppHooks)).useDeviceOrientation
local InlineEventType = require(Parent.OnPlatformSurveys.InlineEventType)
local InlineSurvey = require(Parent.OnPlatformSurveys.InlineSurvey)
local InlineSurveyPreset = require(Parent.OnPlatformSurveys.InlineSurveyPreset)
local AbuseReportErrorBoundary = require(GenericAbuseReporting.BeduiV2.Components.AbuseReportErrorBoundary)
local getIsInExpSceneSelectionAvailable = require(GenericAbuseReporting.BeduiV2.Components.Nodes.getIsInExpSceneSelectionAvailable)
local getUsers = require(GenericAbuseReporting.BeduiV2.Loaders.getUsers)

require(GenericAbuseReporting.BeduiV2.Loaders.LoaderContext)

local recentlyLeftSignals = require(GenericAbuseReporting.BeduiV2.Utils.Signals.recentlyLeftSignals)
local sendBoundaryErrorTelemetry = require(GenericAbuseReporting.BeduiV2.Analytics.sendBoundaryErrorTelemetry)
local useInExpCustomSubmit_2 = require(GenericAbuseReporting.BeduiV2.Hooks.useInExpCustomSubmit)
local useInExpCustomSubmit = useInExpCustomSubmit_2.useInExpCustomSubmit
local useInExpClientActionHandlers = useInExpCustomSubmit_2.useInExpClientActionHandlers

require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.AbuseSheetFlowTypes)
require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.fetchConfigWithAttributes)

local DynamicReportV2InExpError = require(script.Parent.DynamicReportV2InExpError)
local DynamicReportV2InExpLoading = require(script.Parent.DynamicReportV2InExpLoading)
local AbuseReportContentInExp = require(script.Parent.AbuseReportContentInExp)
local useDynamicInExpConfig = require(script.Parent.useDynamicInExpConfig).useDynamicInExpConfig
local useInExpConfigLoadingSkeleton = require(script.Parent.useInExpConfigLoadingSkeleton).useInExpConfigLoadingSkeleton

require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.useAbuseSheetFlow)

local useIsVoiceChatReportable = (require(script.Parent.useIsVoiceChatReportable)).useIsVoiceChatReportable
require(GenericAbuseReporting.BeduiV2.Utils.appendReportAnythingTags)

local FFlagAbuseReportInExpShowConfigLoadingSkeleton = require(GenericAbuseReporting.Flags.FFlagAbuseReportInExpShowConfigLoadingSkeleton)
local FFlagInlineSurveyOnInExpReport = require(GenericAbuseReporting.Flags.FFlagInlineSurveyOnInExpReport)
local FFlagAbuseReportInExpPlayerListV3 = require(Parent.SharedFlags).FFlagAbuseReportInExpPlayerListV3
local FFlagAbuseReportSubmissionTargetV4 = require(Parent.SharedFlags).FFlagAbuseReportSubmissionTargetV4
local FFlagAbuseReportVoiceMute = require(Parent.SharedFlags).FFlagAbuseReportVoiceMute
local FFlagAbuseReportListTabsV6 = require(GenericAbuseReporting.Flags.FFlagAbuseReportListTabsV6)

return React.memo(function(a1)
    -- Line: 78
    -- upvalues: React (val), useIsVoiceChatReportable (val), getIsInExpSceneSelectionAvailable (val)
    -- upvalues: FFlagAbuseReportListTabsV6 (val), useDynamicInExpConfig (val), useDeviceOrientation (val)
    -- upvalues: GuiService (val), FFlagAbuseReportInExpShowConfigLoadingSkeleton (val)
    -- upvalues: useInExpConfigLoadingSkeleton (val), getUsers (val), FFlagAbuseReportInExpPlayerListV3 (val)
    -- upvalues: recentlyLeftSignals (val), FFlagAbuseReportSubmissionTargetV4 (val), useInExpClientActionHandlers (val)
    -- upvalues: useInExpCustomSubmit (val), FFlagInlineSurveyOnInExpReport (val), sendBoundaryErrorTelemetry (val)
    -- upvalues: DynamicReportV2InExpLoading (val), DynamicReportV2InExpError (val), InlineSurvey (val)
    -- upvalues: InlineEventType (val), InlineSurveyPreset (val), AbuseReportErrorBoundary (val)
    -- upvalues: AbuseReportContentInExp (val), FFlagAbuseReportVoiceMute (val)
    -- types: a1: table
    local v1, v2, v3, v4
    local preselectedPlayer = a1.preselectedPlayer
    local u6 = React.useMemo(
        function() -- Line: 81
            return (tostring(game.GameId))
        end,
        {}
    )
    local u9 = useIsVoiceChatReportable(a1.voiceChatServiceManager)
    local u12 = a1.isInAppBugReportAvailable == true
    local useMemo = React.useMemo
    local v5 = {a1.isReportTabVisible}
    local u19 = useMemo(
        function() -- Line: 91; upvalues: a1 (val), getIsInExpSceneSelectionAvailable (upval)
            return a1.isReportTabVisible and getIsInExpSceneSelectionAvailable()
        end,
        v5
    )
    local v6 = {u6, preselectedPlayer, u9, u19, u12}
    v5 = useDynamicInExpConfig(
        a1.isReportTabVisible,
        (React.useMemo(
            function()
                -- Line: 96
                -- upvalues: u6 (val), u9 (val), u19 (val), FFlagAbuseReportListTabsV6 (upval), u12 (val)
                -- upvalues: preselectedPlayer (val)
                local v1 = {
                    experienceTargetId = u6,
                    isVoiceChatReportable = u9,
                    isSceneSelectionAvailable = u19,
                }

                if FFlagAbuseReportListTabsV6 and u12 then
                    v1.isInAppBugReportAvailable = true
                end

                if preselectedPlayer then
                    v1.preselectedAbuserId = tostring(preselectedPlayer.UserId)
                    v1.preselectedAbuserDisplayName = preselectedPlayer.DisplayName
                    v1.preselectedAbuserUsername = preselectedPlayer.Name
                end

                return v1
            end,
            v6
        ))
    )
    local config = v5.config
    local hasError = v5.hasError
    local setHasError = v5.setHasError
    local abuseVector = v5.abuseVector
    local u45, u46 = React.useState(nil)
    local v7 = useDeviceOrientation()
    local v8 = GuiService.ViewportDisplaySize == Enum.DisplaySize.Small
    local v9 = true

    if v7 ~= "Landscape" then
        v9 = not v8
    end

    local isReportTabVisible = a1.isReportTabVisible

    if isReportTabVisible then
        isReportTabVisible = false

        if config == nil then
            isReportTabVisible = not hasError
        end
    end

    local v10 = false

    if FFlagAbuseReportInExpShowConfigLoadingSkeleton then
        v10 = useInExpConfigLoadingSkeleton(a1.isReportTabVisible, isReportTabVisible)
    end

    local useMemo_3 = React.useMemo
    local v11 = {a1.inExpChatMessagesLoader, a1.inExpVoiceUsersLoader}
    local v12 = useMemo_3(
        function() -- Line: 138; upvalues: getUsers (upval), a1 (val)
            local v1 = {users = {type = "listItem", fetch = getUsers}}

            if a1.inExpChatMessagesLoader then
                v1.inExpChatMessages = a1.inExpChatMessagesLoader
            end

            if a1.inExpVoiceUsersLoader then
                v1.voiceUsers = a1.inExpVoiceUsersLoader
            end

            return v1
        end,
        v11
    )
    local u89 = React.useRef(DateTime.now().UnixTimestampMillis)
    local useEffect = React.useEffect
    local v13 = {a1.isReportTabVisible}

    useEffect(
        function() -- Line: 159; upvalues: a1 (val), u89 (val)
            if a1.isReportTabVisible then
                u89.current = DateTime.now().UnixTimestampMillis
            end
        end,
        v13
    )

    if FFlagAbuseReportInExpPlayerListV3 then
        React.useEffect(
            function() -- Line: 171; upvalues: recentlyLeftSignals (upval)
                recentlyLeftSignals.init()
            end,
            {}
        )
    end

    local u107 = if not FFlagAbuseReportListTabsV6 then nil else React.useRef(false)
    local openInAppBugReport = if not FFlagAbuseReportListTabsV6 then nil else a1.openInAppBugReport

    if not FFlagAbuseReportListTabsV6 then
        v13 = nil
    else
        v1 = {openInAppBugReport}
        v13 = React.useMemo(
            function() -- Line: 179; upvalues: openInAppBugReport (val), u107 (val)
                if not openInAppBugReport then
                    return nil
                end

                return function() -- Line: 183; upvalues: u107 (upval), openInAppBugReport (upval)
                    if u107 then
                        u107.current = true
                    end

                    openInAppBugReport()
                end
            end,
            v1
        )
    end

    local useEffect_3 = React.useEffect
    local v14 = {a1.isReportTabVisible, u46}

    useEffect_3(
        function() -- Line: 192; upvalues: a1 (val), u46 (val), FFlagAbuseReportListTabsV6 (upval), u107 (val)
            if not a1.isReportTabVisible then
                u46(nil)

                if FFlagAbuseReportListTabsV6 and u107 then
                    u107.current = false
                end
            end
        end,
        v14
    )

    local v15 = {
        voiceChatServiceManager = a1.voiceChatServiceManager,
        inExpChatMessagesLoader = a1.inExpChatMessagesLoader,
        menuOpenTimeRef = u89,
        reportAnythingSnapshotRef = a1.reportAnythingSnapshotRef,
        openInAppBugReport = v13,
    }
    v1 = nil
    v14 = nil

    if not FFlagAbuseReportSubmissionTargetV4 then
        v1 = useInExpCustomSubmit(v15)
    else
        v14 = useInExpClientActionHandlers(v15)
    end

    local v16 = nil
    local v17 = nil
    local v18 = nil

    if FFlagInlineSurveyOnInExpReport then
        v2, v3 = React.useState(false)
        v16 = v2
        local u173 = v3
        local onReportFinish = a1.onReportFinish
        v4 = {onReportFinish, u173}
        v17 = React.useCallback(
            function(a1)
                -- Line: 228
                -- upvalues: FFlagAbuseReportListTabsV6 (upval), u107 (val), u173 (ref), onReportFinish (val)
                -- types: a1: table
                local current = FFlagAbuseReportListTabsV6

                if current then
                    current = false

                    if u107 ~= nil then
                        current = u107.current
                    end
                end

                if FFlagAbuseReportListTabsV6 and u107 then
                    u107.current = false
                end

                if a1.didSubmit and not current and u173 then
                    u173(true)
                end

                if onReportFinish then
                    onReportFinish(a1)
                end
            end,
            v4
        )
        v4 = {u173}
        v18 = React.useCallback(
            function() -- Line: 243; upvalues: u173 (ref)
                if u173 then
                    u173(false)
                end
            end,
            v4
        )
    end

    local v19 = {setHasError}
    v2 = React.useCallback(
        function() -- Line: 250; upvalues: setHasError (val)
            setHasError(true)
        end,
        v19
    )
    v4 = {abuseVector, u6, setHasError}
    v3 = React.useCallback(
        function(a1)
            -- Line: 254
            -- upvalues: sendBoundaryErrorTelemetry (upval), abuseVector (val), u6 (val), setHasError (val)
            warn("AbuseReportErrorBoundary (in-exp) caught:", a1)

            sendBoundaryErrorTelemetry(
                a1,
                {abuse_vector = abuseVector, target_id = u6}
            )

            setHasError(true)
        end,
        v4
    )
    local v20 = {u45, u46}
    v19 = React.useMemo(
        function() -- Line: 263; upvalues: u45 (val), u46 (val)
            return {pendingInlineAlert = u45, setInlineAlert = u46}
        end,
        v20
    )

    if v10 then
        return (React.createElement(
            DynamicReportV2InExpLoading,
            {shouldUseOverlaidControls = v9}
        ))
    end

    if a1.isReportTabVisible and hasError then
        return (React.createElement(DynamicReportV2InExpError, nil))
    end

    v4 = nil

    if FFlagInlineSurveyOnInExpReport and v16 then
        v4 = React.createElement(
            InlineSurvey,
            {
                eventType = InlineEventType.InExperienceReportButtonClicked,
                preset = InlineSurveyPreset.ModalInviteToModalSurvey,
                onClose = v18,
            }
        )
    end

    if not a1.isReportTabVisible or not config or hasError then
        v20 = nil
    else
        local createElement_4 = React.createElement
        local v21 = {}
        local createElement_5 = React.createElement
        local v22 = {
            rawConfig = config,
            abuseVector = abuseVector,
            targetId = u6,
            onClose = a1.onClose,
        }
        v22.onCustomSubmit = if FFlagAbuseReportSubmissionTargetV4 then nil else v1
        v22.clientActionHandlers = if not FFlagAbuseReportSubmissionTargetV4 then nil else v14
        v22.onFinish = if not FFlagInlineSurveyOnInExpReport then a1.onReportFinish else v17
        v22.onResolveError = v2
        v22.shouldUseOverlaidControls = v9
        v22.loaders = v12
        v22.attemptTrigger = if not preselectedPlayer then "onFirstAction" else "onOpen"
        v22.inlineAlertController = v19
        v22.voiceChatServiceManager = if FFlagAbuseReportInExpPlayerListV3 then
            a1.voiceChatServiceManager
        else
            if not FFlagAbuseReportVoiceMute then nil else a1.voiceChatServiceManager
        v21.AbuseReportContentInExp = createElement_5(AbuseReportContentInExp, v22)
        v20 = createElement_4(
            AbuseReportErrorBoundary,
            {onError = v3},
            v21
        )
    end

    if not FFlagInlineSurveyOnInExpReport then
        return v20
    end

    if v20 == nil and v4 == nil then
        return nil
    end

    return (React.createElement(
        React.Fragment,
        nil,
        {Content = v20, Survey = v4}
    ))
end)