-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatLineReporting.ChatLineReporting.Components.ChatLineReportCompleteModal
-- Decompile time: 3.48 ms

local ChatLineReporting = script:FindFirstAncestor("ChatLineReporting")
local Parent = ChatLineReporting.Parent
local React = require(Parent.React)
local ExpChatShared = require(Parent.ExpChatShared)
local ButtonType = require(Parent.UIBlox).App.Button.Enum.ButtonType
local ReportCompleteDialog = require(Parent.GenericAbuseReporting.ReportCompleteDialog)
local LocalPlayer = (game:GetService("Players")).LocalPlayer
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Constants = require(ChatLineReporting.Common.Constants)
local getDisplayNameFromUserId = require(ChatLineReporting.Common.getDisplayNameFromUserId)
local getPlayer = require(ChatLineReporting.Common.getPlayer)
local mutePlayer = require(ChatLineReporting.Common.mutePlayer)
local sendSystemMessage = require(ChatLineReporting.Common.sendSystemMessage)

return function(a1)
    -- Line: 40
    -- upvalues: ExpChatShared (val), useLocalization (val), getPlayer (val), getDisplayNameFromUserId (val)
    -- upvalues: ButtonType (val), React (val), ReportCompleteDialog (val), LocalPlayer (val), mutePlayer (val)
    -- upvalues: Constants (val), sendSystemMessage (val)
    -- types: a1: table
    local context = ExpChatShared.context
    local v1 = useLocalization(a1.localizationKeys)
    local u26 = nil

    if context.store then
        u26 = getPlayer(context.store:getState().Players.byUserId, a1.selectedMessage.userId)

        if u26 == nil then
            u26 = {
                username = "",
                displayName = getDisplayNameFromUserId(a1.selectedMessage.userId),
                userId = a1.selectedMessage.userId,
            }
        end
    end

    local v2 = {
        completeMute = {"Feature.ReportAbuse.Action.TextMute", name = u26 and u26.displayName or ""},
    }
    v2.systemMuteMessage = {
        "Feature.ReportAbuse.Message.UserTextMutedSystem",
        name = u26 and u26.displayName or "",
    }
    local u54 = useLocalization(v2)
    v2 = {
        buttonType = ButtonType.PrimarySystem,
        props = {
            onActivated = function() -- Line: 67; upvalues: a1 (val)
                a1.onDismiss(nil, "")
            end,
            text = v1.completeClose,
        },
    }

    return (React.createElement(
        ReportCompleteDialog,
        {
            buttonStackInfo = {
                forceFillDirection = Enum.FillDirection.Vertical,
                buttons = if not LocalPlayer then
                    {v2}
                else
                    {
                        {
                            buttonType = ButtonType.Secondary,
                            props = {
                                onActivated = function()
                                    -- Line: 82
                                    -- upvalues: mutePlayer (upval), u26 (ref), LocalPlayer (upval), a1 (val)
                                    -- upvalues: Constants (upval), sendSystemMessage (upval), u54 (val)
                                    local v1 = mutePlayer(u26, LocalPlayer, a1.selectedMessage.isUniverseChat)

                                    if v1 and v1.key == Constants.SuccessfulMuteKey then
                                        sendSystemMessage(u54.systemMuteMessage)
                                    end

                                    a1.onDismiss(v1)
                                end,
                                text = u54.completeMute,
                            },
                        },
                        v2,
                    },
            },
            localizationKeys = a1.localizationKeys,
            onDismiss = function() -- Line: 98; upvalues: a1 (val)
                a1.onDismiss(nil, "")
            end,
        }
    ))
end