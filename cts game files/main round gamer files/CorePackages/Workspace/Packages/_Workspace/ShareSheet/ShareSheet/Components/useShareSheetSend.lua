-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Components.useShareSheetSend
-- Decompile time: 18.84 ms

local ShareSheet = script:FindFirstAncestor("ShareSheet")
local Parent = ShareSheet.Parent
local React = require(Parent.React)

require(Parent.AppChat.GetExternalChatMessageSenderStore)
require(Parent.InExperienceLocales)

local LocalizationRoactContext = require(Parent.Localization).LocalizationRoactContext
local Recipient = require(ShareSheet.Recipients.Recipient)

require(ShareSheet.Recipients.RecipientSource)

local ShareSheetTelemetry = require(ShareSheet.telemetry.ShareSheetTelemetry)

local function formatLocalizedSnackbarTitle(a1, a2, a3, a4, a5)
    -- Line: 61
    -- types: a2: boolean, a3: number, a4: table, a5: function?
    if not a2 then
        return a1:Format(if a3 ~= 1 then "Feature.UniversalShareSheet.Response.NotSharedMultipleMessages" else "Feature.UniversalShareSheet.Response.NotSharedMessage")
    end

    if a5 == nil then
        return a1:Format(if a3 ~= 1 then "Feature.UniversalShareSheet.Response.SharedMultipleMessages" else "Feature.UniversalShareSheet.Response.SharedMessage")
    end

    local v1 = a5(a4)
    local v2 = #a4 - 1

    if v2 <= 0 then
        return v1
    end

    return (a1:Format(
        if v2 ~= 1 then "Feature.UniversalShareSheet.SharedCustomMultipleMessages" else "Feature.UniversalShareSheet.Response.SharedCustomMessage",
        {CUSTOM_MESSAGE = v1, N = v2}
    ))
end

return function(a1)
    -- Line: 84
    -- upvalues: React (val), LocalizationRoactContext (val), ShareSheetTelemetry (val), Recipient (val)
    -- upvalues: formatLocalizedSnackbarTitle (val)
    -- types: a1: table
    local v1, u5 = React.useState(false)
    local u9 = React.useRef(false)
    local u13 = React.useContext(LocalizationRoactContext)
    local useCallback = React.useCallback
    local v2 = {
        a1.chatShare,
        a1.context,
        a1.formatSuccessSnackbarText,
        a1.onCloseWithReason,
        a1.onSendActivated,
        a1.onShareSendResultSnackbar,
        a1.recipients,
        a1.recipientSource,
        a1.selectedConversationIds,
        a1.telemetryId,
        a1.url,
        u13,
    }

    return {
        isSending = v1,
        onSendActivated = useCallback(
            function(a1_2)
                -- Line: 90
                -- upvalues: u9 (val), ShareSheetTelemetry (upval), a1 (val), Recipient (upval), u5 (val), u13 (val)
                -- upvalues: formatLocalizedSnackbarTitle (upval)
                -- types: a1_2: string
                if u9.current then
                    return
                end

                local u8 = string.find(a1_2, "%S") ~= nil

                if u8 then
                    ShareSheetTelemetry.logInteraction({
                        context = a1.context,
                        recipientSource = a1.recipientSource,
                        telemetryId = a1.telemetryId or "",
                        interactionType = ShareSheetTelemetry.InteractionType.CustomMessageSubmitted,
                    })
                end

                local u24 = {}

                if a1.chatShare ~= nil then
                    for i, j in a1.recipients do
                        if a1.selectedConversationIds[j.id]
                            and Recipient.canSend(a1.chatShare, j) then
                            table.insert(u24, j)
                        end
                    end
                end

                local u54 = #u24
                local chatShare = a1.chatShare

                if chatShare ~= nil and u54 ~= 0 then
                    u9.current = true
                    u5(true)

                    local u62 = false
                    local u63 = false
                    local u64 = false
                    local u65 = {}
                    local url = if a1_2 ~= "" then ("%* %*"):format(a1.url, a1_2) else a1.url

                    local function finishSending()
                        -- Line: 131
                        -- upvalues: u9 (upval), u5 (upval), u63 (ref), u64 (ref), a1 (upval), chatShare (val)
                        -- upvalues: u54 (val), u65 (val), ShareSheetTelemetry (upval), u24 (val), u13 (upval)
                        -- upvalues: formatLocalizedSnackbarTitle (upval)
                        u9.current = false
                        u5(false)

                        if not u63 and not u64 then
                            return
                        end

                        if a1.onShareSendResultSnackbar then
                            local navigateToChat = chatShare.navigateToChat
                            local conversationId = if u54 ~= 1 then
                                nil
                            else
                                if #u65 ~= 1 then nil else u65[1].conversationId

                            a1.onShareSendResultSnackbar({
                                action = if not u64 or not navigateToChat then
                                    nil
                                else
                                    {
                                        onActivated = function()
                                            -- Line: 147
                                            -- upvalues: ShareSheetTelemetry (upval), a1 (upval), u54 (upval)
                                            -- upvalues: u24 (upval), conversationId (val), navigateToChat (val)
                                            local logInteraction = ShareSheetTelemetry.logInteraction
                                            local v1 = {
                                                context = a1.context,
                                                recipientSource = a1.recipientSource,
                                                telemetryId = a1.telemetryId or "",
                                                interactionType = ShareSheetTelemetry.InteractionType.ViewMessage,
                                                requestedConversationId = if u54 ~= 1 then nil else u24[1].id,
                                                resolvedConversationId = conversationId,
                                            }
                                            local Conversation = if not conversationId then
                                                ShareSheetTelemetry.ViewDestination.ChatLanding
                                            else
                                                ShareSheetTelemetry.ViewDestination.Conversation
                                            v1.viewDestination = Conversation

                                            logInteraction(v1)
                                            navigateToChat(conversationId)
                                        end,
                                        text = u13:Format("CommonUI.Messages.Action.View"),
                                    },
                                title = formatLocalizedSnackbarTitle(u13, u64, u54, u65, a1.formatSuccessSnackbarText),
                            })
                        end

                        if u64 then
                            a1.onSendActivated()
                            a1.onCloseWithReason(ShareSheetTelemetry.CloseReason.SendSuccess)
                        end
                    end

                    local function send(a1_2)
                        -- Line: 181
                        -- upvalues: u24 (val), ShareSheetTelemetry (upval), a1 (upval), u8 (val), Recipient (upval)
                        -- upvalues: chatShare (val), url (val), u64 (ref), u65 (val), u63 (ref), u62 (ref)
                        -- types: a1_2: number
                        local u2 = u24[a1_2]
                        local u15 = ShareSheetTelemetry.startMessageSendResult({
                            context = a1.context,
                            recipientSource = a1.recipientSource,
                            telemetryId = a1.telemetryId or "",
                            requestedConversationId = u2.id,
                            hasCustomMessage = u8,
                        })

                        return ((Recipient.send(chatShare, u2, url)):catch(function() -- Line: 191
                            return {status = "failure"}
                        end)):andThen(function(a1)
                            -- Line: 196
                            -- upvalues: u15 (val), u64 (upval), u65 (upval), Recipient (upval), u2 (val), u63 (upval)
                            -- upvalues: u62 (upval)
                            u15(a1)

                            if a1.status == "success" and a1.conversationId then
                                u64 = true
                                table.insert(
                                    u65,
                                    {
                                        conversationId = a1.conversationId,
                                        displayName = Recipient.getName(u2, false),
                                    }
                                )

                                return
                            end

                            if a1.status == "failure" then
                                u63 = true
                                return
                            end

                            if a1.status == "declined" then
                                u62 = true
                            end
                        end)
                    end

                    local v1 = send(1)

                    for k = 2, u54 do
                        v1 = v1:andThen(function() -- Line: 214; upvalues: u62 (ref), send (val), k (val)
                            if not u62 then
                                return send(k)
                            end
                        end)
                    end

                    v1:andThen(finishSending)

                    return
                end

                a1.onSendActivated()
            end,
            v2
        ),
    }
end