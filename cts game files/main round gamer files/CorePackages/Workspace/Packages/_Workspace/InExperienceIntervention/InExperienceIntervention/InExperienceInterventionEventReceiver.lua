-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceIntervention.InExperienceIntervention.InExperienceInterventionEventReceiver
-- Decompile time: 18.70 ms

local InExperienceIntervention = script:FindFirstAncestor("InExperienceIntervention")
local Parent = InExperienceIntervention.Parent
local Chat = game:GetService("Chat")
local FeatureRestrictionManager = game:GetService("FeatureRestrictionManager")
local HttpService = game:GetService("HttpService")
local NotificationService = game:GetService("NotificationService")
local React = require(Parent.React)
local dictationSafetyReminderSignal = require(Parent.InterventionShared).Signals.dictationSafetyReminderSignal
local experienceChatInterventionShownSignal = require(Parent.InterventionShared).Signals.experienceChatInterventionShownSignal
local Constants = require(Parent.InterventionShared).Utils.Constants
local determineUFRInterventionType = require(Parent.InterventionShared).Utils.determineUFRInterventionType
local featureRestrictionDisplayDirectSignal = require(Parent.UniversalFeatureRestrictions.featureRestrictionDisplayDirectSignal)
local featureRestrictionDisplaySignal = require(Parent.UniversalFeatureRestrictions.featureRestrictionDisplaySignal)
local GetModerationDetail = require(Parent.InterventionShared).Http.GetModerationDetail
local InExperienceInterventionAnalytics = require(InExperienceIntervention.InExperienceInterventionAnalytics)
local InterventionAnalytics = require(Parent.InterventionShared).InterventionAnalytics
local InterventionTreatmentConfigList = require(InExperienceIntervention.InterventionTreatmentConfigs.InterventionTreatmentConfigList)
local InterventionTypes = InterventionAnalytics.Constants.InterventionTypes
local GetFFlagGameJoinTimeoutChatAttemptEnabled = require(Parent.SharedFlags).GetFFlagGameJoinTimeoutChatAttemptEnabled
local FFlagUFRRunUnlessFeatureRestricted = require(Parent.UniversalFeatureRestrictions.FFlagUFRRunUnlessFeatureRestricted)
local FFlagExpChatDictationContinuousSafetyReminder = require(Parent.SharedFlags).FFlagExpChatDictationContinuousSafetyReminder
local FFlagExpChatDictationStopOnSafetyIntervention = (require(Parent.SharedFlags)).FFlagExpChatDictationStopOnSafetyIntervention

function InExperienceInterventionEventReceiver(a1)
    -- Line: 39
    -- upvalues: React (val), NotificationService (val), Constants (val), HttpService (val)
    -- upvalues: InterventionTreatmentConfigList (val), Chat (val), FFlagExpChatDictationStopOnSafetyIntervention (val)
    -- upvalues: experienceChatInterventionShownSignal (val), GetFFlagGameJoinTimeoutChatAttemptEnabled (val)
    -- upvalues: FeatureRestrictionManager (val), GetModerationDetail (val), InExperienceInterventionAnalytics (val)
    -- upvalues: determineUFRInterventionType (val), InterventionTypes (val)
    -- upvalues: FFlagExpChatDictationContinuousSafetyReminder (val), dictationSafetyReminderSignal (val)
    -- upvalues: featureRestrictionDisplaySignal (val), InterventionAnalytics (val)
    -- upvalues: featureRestrictionDisplayDirectSignal (val), FFlagUFRRunUnlessFeatureRestricted (val)
    -- types: a1: table
    React.useEffect(
        function()
            -- Line: 40
            -- upvalues: NotificationService (upval), Constants (upval), HttpService (upval)
            -- upvalues: InterventionTreatmentConfigList (upval), a1 (val), Chat (upval)
            -- upvalues: FFlagExpChatDictationStopOnSafetyIntervention (upval)
            -- upvalues: experienceChatInterventionShownSignal (upval)
            -- upvalues: GetFFlagGameJoinTimeoutChatAttemptEnabled (upval), FeatureRestrictionManager (upval)
            -- upvalues: GetModerationDetail (upval), InExperienceInterventionAnalytics (upval)
            -- upvalues: determineUFRInterventionType (upval), InterventionTypes (upval)
            -- upvalues: FFlagExpChatDictationContinuousSafetyReminder (upval), dictationSafetyReminderSignal (upval)
            -- upvalues: featureRestrictionDisplaySignal (upval), InterventionAnalytics (upval)
            -- upvalues: featureRestrictionDisplayDirectSignal (upval), FFlagUFRRunUnlessFeatureRestricted (upval)
            local u5 = NotificationService.RobloxEventReceived:Connect(function(a1_2)
                -- Line: 41
                -- upvalues: Constants (upval), HttpService (upval), InterventionTreatmentConfigList (upval), a1 (upval)
                if a1_2.namespace == Constants.FEATURE_INTERV_SIGNAL_NAMESPACE then
                    local success, err = pcall(function() -- Line: 43; upvalues: HttpService (upval), a1_2 (val)
                        return HttpService:JSONDecode(a1_2.detail)
                    end)

                    if not success then
                        return
                    end

                    local v1 = nil
                    local v2 = nil

                    for i, j in InterventionTreatmentConfigList, v1, v2 do
                        if j.shouldTriggerEventReceived(err) then
                            j.onTriggerEventReceived(err)
                        end

                        if j.shouldTriggerVisualTreatment(err) then
                            j.onTriggerVisualTreatment(a1.uiStateDispatch, err)
                        end

                        if j.shouldTriggerBehavioralTreatment(err) then
                            j.onTriggerBehavioralTreatment(err)
                        end
                    end
                end
            end)
            local u11 = Chat.TimeoutChatAttempt:Connect(function(a1_2, a2)
                -- Line: 65
                -- upvalues: a1 (upval), Constants (upval), FFlagExpChatDictationStopOnSafetyIntervention (upval)
                -- upvalues: experienceChatInterventionShownSignal (upval)
                a1.uiStateDispatch({
                    isShown = true,
                    type = Constants.UIStateActions.ToggleNotificationDialog,
                    treatmentType = Constants.TreatmentType.ChatTimeoutChatAttempt,
                    endTime = a2,
                })

                if FFlagExpChatDictationStopOnSafetyIntervention then
                    experienceChatInterventionShownSignal:fire()
                end
            end)
            local u21 = nil

            if GetFFlagGameJoinTimeoutChatAttemptEnabled() then
                u21 = FeatureRestrictionManager.TimeoutChatAttempt:Connect(function(a1_2, a2)
                    -- Line: 80
                    -- upvalues: a1 (upval), Constants (upval), FFlagExpChatDictationStopOnSafetyIntervention (upval)
                    -- upvalues: experienceChatInterventionShownSignal (upval)
                    a1.uiStateDispatch({
                        isShown = true,
                        type = Constants.UIStateActions.ToggleNotificationDialog,
                        treatmentType = Constants.TreatmentType.ChatTimeoutGameJoin,
                        endTime = a2,
                    })

                    if FFlagExpChatDictationStopOnSafetyIntervention then
                        experienceChatInterventionShownSignal:fire()
                    end
                end)
            end

            local u27 = FeatureRestrictionManager.FeatureTimeoutAttempt:Connect(function(a1_2, a2, a3, a4)
                -- Line: 95
                -- upvalues: a1 (upval), Constants (upval), FFlagExpChatDictationStopOnSafetyIntervention (upval)
                -- upvalues: experienceChatInterventionShownSignal (upval)
                -- types: a2: number, a3: number
                if a4 == Enum.FeatureRestrictionAbuseVector.ExperienceChat then
                    a1.uiStateDispatch({
                        isShown = true,
                        type = Constants.UIStateActions.ToggleNotificationDialog,
                        treatmentType = Constants.TreatmentType.ChatTimeoutChatAttempt,
                        endTime = a2 + a3,
                    })

                    if FFlagExpChatDictationStopOnSafetyIntervention then
                        experienceChatInterventionShownSignal:fire()
                    end
                end
            end)
            local u33 = FeatureRestrictionManager.ShowFeatureInterventionDetails:Connect(function(a1_2)
                -- Line: 111
                -- upvalues: GetModerationDetail (upval), Constants (upval), InExperienceInterventionAnalytics (upval)
                -- upvalues: FFlagExpChatDictationStopOnSafetyIntervention (upval)
                -- upvalues: experienceChatInterventionShownSignal (upval), determineUFRInterventionType (upval)
                -- upvalues: InterventionTypes (upval), a1 (upval)
                if a1_2 == Enum.FeatureRestrictionAbuseVector.ExperienceChat then
                    local u2 = nil
                    ;((GetModerationDetail({abuseVector = Constants.AbuseVectorType.ExperienceChat})):andThen(function(a1)
                        -- Line: 116
                        -- upvalues: u2 (ref)
                        u2 = a1
                    end)):catch(function(a1) -- Line: 119; upvalues: InExperienceInterventionAnalytics (upval)
                        InExperienceInterventionAnalytics.sendAnalyticsEvent(InExperienceInterventionAnalytics.Constants.EventTypes.GetModerationDetailFailed, nil, DateTime.now().UnixTimestampMillis, nil, nil, nil, a1.error)
                    end):await()

                    if not u2 or not u2.acknowledgeable then
                        return
                    end

                    if FFlagExpChatDictationStopOnSafetyIntervention then
                        experienceChatInterventionShownSignal:fire()
                    end

                    local punishmentTypeDescription = u2.punishmentTypeDescription
                    local v1 = determineUFRInterventionType(punishmentTypeDescription)

                    if v1 == InterventionTypes.UFRTimeout then
                        a1.uiStateDispatch({
                            isShown = true,
                            type = Constants.UIStateActions.ToggleNotificationDialog,
                            treatmentType = Constants.TreatmentType.ChatTimeoutDialogV2,
                            detail = {moderationDetail = u2},
                        })
                    elseif v1 == InterventionTypes.UFRNudge then
                        a1.uiStateDispatch({
                            isShown = true,
                            type = Constants.UIStateActions.ToggleNotificationDialog,
                            treatmentType = Constants.TreatmentType.ChatNudgeDialogV2,
                            detail = {moderationDetail = u2},
                        })
                    end
                end
            end)
            local u39 = FeatureRestrictionManager.FeatureTimeoutRestored:Connect(function(a1) -- Line: 173
                print("FeatureTimeoutRestored - Abuse Vector: ", a1)
            end)
            local u47 = nil

            if FFlagExpChatDictationContinuousSafetyReminder then
                u47 = dictationSafetyReminderSignal:connect(function()
                    -- Line: 183
                    -- upvalues: a1 (upval), Constants (upval)
                    a1.uiStateDispatch({
                        isShown = true,
                        type = Constants.UIStateActions.ToggleNotificationDialog,
                        treatmentType = Constants.TreatmentType.DictationSafetyReminderToast,
                    })
                end)
            end

            local u52 = featureRestrictionDisplaySignal:connect(function(a1_2)
                -- Line: 193
                -- upvalues: GetModerationDetail (upval), InterventionAnalytics (upval), Constants (upval), a1 (upval)
                local abuseVector = a1_2.abuseVector
                local options = a1_2.options
                local u3 = nil

                ;((GetModerationDetail({abuseVector = abuseVector})):andThen(function(a1)
                    -- Line: 199
                    -- upvalues: u3 (ref)
                    u3 = a1
                end)):catch(function(a1)
                    -- Line: 202
                    -- upvalues: InterventionAnalytics (upval), Constants (upval), abuseVector (val)
                    InterventionAnalytics.sendAnalyticsEvent(
                        InterventionAnalytics.TelemetryConfigs.GetModerationDetailFailed,
                        {
                            eventType = InterventionAnalytics.Constants.EventTypes.GetModerationDetailFailed,
                            placement = Constants.InterventionPlacementType.InExperience,
                            renderedTimestamp = DateTime.now().UnixTimestampMillis,
                            error = a1.error,
                            abuseVector = abuseVector,
                        }
                    )
                end):await()

                if u3 and next(u3) ~= nil then
                    a1.uiStateDispatch({
                        isShown = true,
                        type = Constants.UIStateActions.ToggleNotificationDialog,
                        treatmentType = Constants.TreatmentType.UniversalFeatureRestriction,
                        detail = {moderationDetail = u3, options = options, abuseVector = abuseVector},
                    })
                end
            end)
            local u57 = featureRestrictionDisplayDirectSignal:connect(function(a1_2)
                -- Line: 236
                -- upvalues: a1 (upval), Constants (upval), FFlagUFRRunUnlessFeatureRestricted (upval)
                local abuseVector = a1_2.abuseVector
                local moderationDetail = a1_2.moderationDetail
                local options = a1_2.options

                if not moderationDetail then
                    return
                end

                a1.uiStateDispatch({
                    isShown = true,
                    type = Constants.UIStateActions.ToggleNotificationDialog,
                    treatmentType = Constants.TreatmentType.UniversalFeatureRestriction,
                    detail = {
                        moderationDetail = moderationDetail,
                        options = options,
                        abuseVector = abuseVector,
                        onClosed = a1_2.onClosed,
                    },
                })

                if FFlagUFRRunUnlessFeatureRestricted and a1_2.onHandled then
                    a1_2.onHandled()
                end
            end)

            return function()
                -- Line: 264
                -- upvalues: u5 (val), u11 (val), GetFFlagGameJoinTimeoutChatAttemptEnabled (upval), u21 (ref)
                -- upvalues: u27 (val), u33 (val), u39 (val), u47 (ref), u52 (val), u57 (val)
                u5:Disconnect()
                u11:Disconnect()

                if GetFFlagGameJoinTimeoutChatAttemptEnabled() then
                    u21:Disconnect()
                end

                u27:Disconnect()
                u33:Disconnect()
                u39:Disconnect()

                if u47 then
                    u47:disconnect()
                end

                u52:disconnect()
                u57:disconnect()
            end
        end,
        {}
    )
    return React.createElement(
        "Frame",
        {BackgroundTransparency = 1}
    )
end

return InExperienceInterventionEventReceiver