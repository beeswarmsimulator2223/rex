-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialServerDrivenUi.SocialServerDrivenUi.Actions.SduiRecordPartyChatConversationUpsellAcknowledgementAction
-- Decompile time: 5.26 ms

local SocialServerDrivenUi = script:FindFirstAncestor("SocialServerDrivenUi")
local Parent = SocialServerDrivenUi.Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local SduiActionType = SduiCoreSystem.SduiActionType
local RecordModalSequenceResponse = require(Parent.AppChatNetworking).http.RecordModalSequenceResponse
local getSduiApiStore = require(Parent.SduiSharedUtilities).getSduiApiStore
local recordedModalActions = require(SocialServerDrivenUi.Common.recordedModalActions)

local function orNil(a1) -- Line: 17
    if typeof(a1) == "string" and a1 ~= "" then
        return a1
    end

    return nil
end

return function(a1, a2, a3)
    -- Line: 21
    -- upvalues: SduiErrorType (val), SduiActionType (val), recordedModalActions (val)
    -- upvalues: RecordModalSequenceResponse (val), getSduiApiStore (val)
    local v1
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                message = "Missing actionParams",
                name = SduiActionType.RecordPartyChatConversationUpsellAcknowledgement,
            },
            a3.appPage
        )
        return
    end

    local modalAction = actionParams.modalAction
    local v2 = recordedModalActions.toRecordedModalAction(modalAction)

    if v2 == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                propName = "modalAction",
                name = SduiActionType.RecordPartyChatConversationUpsellAcknowledgement,
                message = ("Invalid or missing modalAction: %*"):format((tostring(modalAction))),
            },
            a3.appPage
        )
        return
    end

    local modalSequence = actionParams.modalSequence

    if (if typeof(modalSequence) ~= "string" then
        nil
    else
        if modalSequence == "" then nil else modalSequence)
        == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                message = "Missing actionParam: modalSequence",
                propName = "modalSequence",
                name = SduiActionType.RecordPartyChatConversationUpsellAcknowledgement,
            },
            a3.appPage
        )
        return
    end

    local modalVariant = actionParams.modalVariant
    local v3 = if typeof(modalVariant) ~= "string" then
        nil
    else
        if modalVariant == "" then nil else modalVariant
    local conversationId = actionParams.conversationId
    local v4 = if typeof(conversationId) ~= "string" then
        nil
    else
        if conversationId == "" then nil else conversationId
    local friendId = actionParams.friendId
    local v5 = if typeof(friendId) ~= "string" then nil else if friendId == "" then nil else friendId

    if v4 == nil and v5 == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                message = "Missing actionParam: one of conversationId or friendId is required",
                propName = "conversationId",
                name = SduiActionType.RecordPartyChatConversationUpsellAcknowledgement,
            },
            a3.appPage
        )
        return
    end

    ;(RecordModalSequenceResponse(
        nil,
        {
            actionType = v2,
            modalSequence = v1,
            modalVariant = v3,
            conversationId = v4,
            friendId = if v4 == nil then v5 else nil,
        }
    )):catch(function(a1) -- Line: 77; upvalues: a3 (val), SduiErrorType (upval), SduiActionType (upval)
        a3.dependencies.logger.reportError(
            SduiErrorType.ActionNetworkRequestFailed,
            {
                name = SduiActionType.RecordPartyChatConversationUpsellAcknowledgement,
                message = ("RecordModalSequenceResponse failed: %*"):format((tostring(a1))),
            },
            a3.appPage
        )
    end)

    if modalAction == recordedModalActions.ModalAction.Close and a3.configKey ~= nil then
        local clearConfigEntries = getSduiApiStore().clearConfigEntries

        if clearConfigEntries then
            clearConfigEntries(a3.configKey)
        end
    end
end