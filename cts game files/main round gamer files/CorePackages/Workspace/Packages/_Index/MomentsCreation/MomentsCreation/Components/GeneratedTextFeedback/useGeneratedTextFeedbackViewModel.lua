-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.GeneratedTextFeedback.useGeneratedTextFeedbackViewModel
-- Decompile time: 3.90 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local Localization = require(Parent.Localization)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local useLocalization = Localization.Hooks.useLocalization
local useState = React.useState
local useSignalState = SignalsReact.useSignalState
local GetCreationFlowStore = require(MomentsCreation.Stores.GetCreationFlowStore)
local useCreationController = require(MomentsCreation.CreationController.useCreationController)
local fireAnalyticsEvent = require(MomentsCreation.Analytics.fireAnalyticsEvent)
local makeCreationEventFields = require(MomentsCreation.Analytics.makeCreationEventFields)

require(script.Parent.GeneratedTextFeedbackView)

local EventNames = MomentsCommon.Analytics.EventNames
local SessionManager = MomentsCommon.Analytics.SessionManager
local FunnelEventNames = MomentsCommon.Analytics.FunnelEventNames
local u49 = {disclosure = "Feature.Moments.Description.GenerateTextFeedbackDisclosure"}

local function fireFeedbackEvent(a1)
    -- Line: 36
    -- upvalues: SessionManager (val), FunnelEventNames (val), fireAnalyticsEvent (val), makeCreationEventFields (val)
    fireAnalyticsEvent(a1, makeCreationEventFields.makeCreationBaseFields((SessionManager.getSessionId(FunnelEventNames.FunnelTypes.CreationFlow))))
end

return function(a1)
    -- Line: 41
    -- upvalues: GetCreationFlowStore (val), useCreationController (val), useLocalization (val), u49 (val)
    -- upvalues: useSignalState (val), useState (val), EventNames (val), SessionManager (val), FunnelEventNames (val)
    -- upvalues: fireAnalyticsEvent (val), makeCreationEventFields (val)
    -- types: a1: table
    local v1 = GetCreationFlowStore(false)
    local u5 = useCreationController()
    local success, err = pcall(useLocalization, u49)
    local v2 = useSignalState(v1.getGeneratedDescription)
    local u19, u20 = useState(nil)
    local v3, u24 = useState(false)

    return {
        visible = v2 ~= nil,
        layoutOrder = a1.layoutOrder,
        disclosureText = (if not success then {} else err).disclosure or "",
        selectedAction = u19,
        showReasonDialog = v3,
        onThumbsUp = function()
            -- Line: 55
            -- upvalues: u19 (val), u20 (val), EventNames (upval), SessionManager (upval), FunnelEventNames (upval)
            -- upvalues: fireAnalyticsEvent (upval), makeCreationEventFields (upval), u5 (val)
            if u19 == "thumbs_up" then
                return
            end

            u20("thumbs_up")

            local EditingFlowGenerateTextFeedbackThumbsUp = EventNames.EditingFlowGenerateTextFeedbackThumbsUp
            local v1 = SessionManager.getSessionId(FunnelEventNames.FunnelTypes.CreationFlow)

            fireAnalyticsEvent(EditingFlowGenerateTextFeedbackThumbsUp, makeCreationEventFields.makeCreationBaseFields(v1))
            u5.submitGeneratedTextFeedback("thumbs_up")
        end,
        onThumbsDown = function() -- Line: 64; upvalues: u24 (val)
            u24(true)
        end,
        onNotHelpful = function()
            -- Line: 68
            -- upvalues: u20 (val), u24 (val), EventNames (upval), SessionManager (upval), FunnelEventNames (upval)
            -- upvalues: fireAnalyticsEvent (upval), makeCreationEventFields (upval), u5 (val)
            u20("thumbs_down")
            u24(false)

            local EditingFlowGenerateTextFeedbackThumbsDownNotHelpful = EventNames.EditingFlowGenerateTextFeedbackThumbsDownNotHelpful
            local v1 = SessionManager.getSessionId(FunnelEventNames.FunnelTypes.CreationFlow)

            fireAnalyticsEvent(EditingFlowGenerateTextFeedbackThumbsDownNotHelpful, makeCreationEventFields.makeCreationBaseFields(v1))
            u5.submitGeneratedTextFeedback("not_helpful")
        end,
        onPolicyViolation = function()
            -- Line: 75
            -- upvalues: u20 (val), u24 (val), EventNames (upval), SessionManager (upval), FunnelEventNames (upval)
            -- upvalues: fireAnalyticsEvent (upval), makeCreationEventFields (upval), u5 (val)
            u20("thumbs_down")
            u24(false)

            local EditingFlowGenerateTextFeedbackThumbsDownPolicy = EventNames.EditingFlowGenerateTextFeedbackThumbsDownPolicy
            local v1 = SessionManager.getSessionId(FunnelEventNames.FunnelTypes.CreationFlow)

            fireAnalyticsEvent(EditingFlowGenerateTextFeedbackThumbsDownPolicy, makeCreationEventFields.makeCreationBaseFields(v1))
            u5.submitGeneratedTextFeedback("policy_violation")
        end,
        onDismissDialog = function() -- Line: 82; upvalues: u24 (val)
            u24(false)
        end,
    }
end