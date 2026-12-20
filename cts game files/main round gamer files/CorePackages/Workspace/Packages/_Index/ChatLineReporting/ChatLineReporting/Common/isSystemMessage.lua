-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatLineReporting.ChatLineReporting.Common.isSystemMessage
-- Decompile time: 1.13 ms

local ChatLineReporting = script:FindFirstAncestor("ChatLineReporting")
local Parent = ChatLineReporting.Parent
local Constants = require(ChatLineReporting.Common.Constants)
local SharedFlags = require(Parent.SharedFlags)
local FFlagEnableGlobalChatAbuseReporting = SharedFlags.FFlagEnableGlobalChatAbuseReporting
local FFlagAbuseReportAttributedRBXSystemMessages = SharedFlags.FFlagAbuseReportAttributedRBXSystemMessages

function isSystemMessage(a1)
    -- Line: 15
    -- upvalues: FFlagAbuseReportAttributedRBXSystemMessages (val), FFlagEnableGlobalChatAbuseReporting (val)
    -- upvalues: Constants (val)
    -- types: a1: table
    if not FFlagAbuseReportAttributedRBXSystemMessages then
        if FFlagEnableGlobalChatAbuseReporting and not a1.textChannel then
            if a1.userId and a1.userId ~= "0" then
                return false
            end

            return true
        end

        if a1.textChannel.Name == Constants.ChannelTypes.System then
            return true
        end
    end

    if a1.userId and a1.userId ~= "0" then
        return false
    end

    return true
end

return isSystemMessage