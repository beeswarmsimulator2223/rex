-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatDetails.ParticipantDialog.ParticipantDialogDeprecated
-- Decompile time: 6.77 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent

require(AppChat.types)

local UIBlox = require(Parent.UIBlox)
local Logger = require(script.Parent.Logger)
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local memo = React.memo
local useTelemetry = require(AppChat.Telemetry.useTelemetry)
local ChatDetailsTelemetryEvents = require(AppChat.Components.ChatDetails.ChatDetailsTelemetryEvents)
local ChatDialogTelemetryLayer = require(AppChat.Telemetry.Layers.ChatDialogTelemetryLayer)
local ModalBottomSheet = UIBlox.ModalBottomSheet
local u39 = {
    showRemoveUserButton = false,
    showViewProfileButton = true,
    showChatButton = false,
    viewProfileText = "localizedText.ViewProfile",
    chatText = "localizedText.Chat",
    reportUserText = "localizedText.ReportUser",
    removeFromGroupText = "localizedText.RemoveFromGroup",
    cancelText = "localizedText.Cancel",
}

function u39.openViewProfile(a1) -- Line: 61; upvalues: Logger (val)
    Logger:warning("openViewProfile was not passed to ParticipantDialogDeprecated")
end

function u39.openChat(...) -- Line: 64; upvalues: Logger (val)
    Logger:warning("openChat was not passed to ParticipantDialogDeprecated")
end

function u39.openReportUser(...) -- Line: 67; upvalues: Logger (val)
    Logger:warning("openReportUser was not passed to ParticipantDialogDeprecated")
end

function u39.openRemoveUserDialog(...) -- Line: 70; upvalues: Logger (val)
    Logger:warning("openRemoveUserDialog was not passed to ParticipantDialogDeprecated")
end

function u39.onDismiss(a1) -- Line: 73; upvalues: Logger (val)
    Logger:warning("onDismiss was not passed to ParticipantDialogDeprecated")
end

function ParticipantDialogDeprecated(a1)
    -- Line: 80
    -- upvalues: Cryo (val), u39 (val), useTelemetry (val), ChatDialogTelemetryLayer (val), Logger (val)
    -- upvalues: ChatDetailsTelemetryEvents (val), React (val), ModalBottomSheet (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.join(u39, a1)
    local u10 = useTelemetry(ChatDialogTelemetryLayer.Context)
    local conversationId = u6.conversationId
    local participantId = u6.participantId
    local showRemoveUserButton = u6.showRemoveUserButton
    local onDismiss = u6.onDismiss
        or function() -- Line: 86
        end
    local u16 = {}

    local function insertAction(a1, a2, a3)
        -- Line: 90
        -- upvalues: u16 (val)
        -- types: a1: string?, a2: function?, a3: boolean?
        table.insert(
            u16,
            {
                text = a1,
                stayOnActivated = if not a3 then nil else true,
                onActivated = if not a3 then a2 else nil,
            }
        )
    end

    if u6.showViewProfileButton then
        table.insert(
            u16,
            {
                text = u6.viewProfileText,
                onActivated = function() -- Line: 102; upvalues: Logger (upval), participantId (val), u6 (val)
                    Logger:info("User activated viewProfile | userId: {}", participantId)
                    u6.openViewProfile(participantId)
                end,
            }
        )
    end

    if u6.showChatButton then
        table.insert(
            u16,
            {
                text = u6.chatText,
                onActivated = function()
                    -- Line: 109
                    -- upvalues: Logger (upval), participantId (val), u10 (val), ChatDetailsTelemetryEvents (upval)
                    -- upvalues: u6 (val)
                    Logger:info("User activated openChat | userId: {}", participantId)

                    u10.emit(
                        ChatDetailsTelemetryEvents.ParticipantDialogChatClicked,
                        {}
                    )

                    u6.openChat(participantId)
                end,
            }
        )
    end

    table.insert(
        u16,
        {
            text = u6.reportUserText,
            onActivated = function()
                -- Line: 116
                -- upvalues: Logger (upval), participantId (val), conversationId (val), u10 (val)
                -- upvalues: ChatDetailsTelemetryEvents (upval), u6 (val)
                Logger:info("User activated reportUser | userId: {}, conversationId: {}", participantId, conversationId)

                u10.emit(
                    ChatDetailsTelemetryEvents.ParticipantDialogReportUserClicked,
                    {}
                )

                u6.openReportUser(participantId, conversationId)
            end,
        }
    )

    if showRemoveUserButton then
        table.insert(
            u16,
            {
                text = u6.removeFromGroupText,
                onActivated = function() -- Line: 123; upvalues: u6 (val), participantId (val), conversationId (val)
                    u6.openRemoveUserDialog(participantId, conversationId)
                end,
            }
        )
    end

    table.insert(
        u16,
        {text = u6.cancelText, onActivated = onDismiss}
    )

    return React.createElement(
        ModalBottomSheet,
        {
            bottomGap = 10,
            screenWidth = 400,
            showImages = false,
            onDismiss = onDismiss,
            buttonModels = u16,
        }
    )
end

return memo(ParticipantDialogDeprecated)