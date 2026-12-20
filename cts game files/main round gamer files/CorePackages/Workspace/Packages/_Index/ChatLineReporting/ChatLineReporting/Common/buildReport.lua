-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatLineReporting.ChatLineReporting.Common.buildReport
-- Decompile time: 2.18 ms

local Parent = script:FindFirstAncestor("ChatLineReporting").Parent
local FFlagExpChatPresetChatEnabled = require(Parent.ExpChatShared).Flags.FFlagExpChatPresetChatEnabled
local FFlagEnableChatReportingTextChannelTag = require(Parent.SharedFlags).FFlagEnableChatReportingTextChannelTag
local u20 = game:DefineFastFlag("ChangePresetTagName", false)
local u21 = {Variant = {CLRv1 = "CLRv1"}}

function buildReport(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 15
    -- upvalues: u21 (val), FFlagExpChatPresetChatEnabled (val), u20 (val), FFlagEnableChatReportingTextChannelTag (val)
    -- types: a1: number, a2: string, a3: string, a4: string, a5: string?, a6: string?, a7: string?, a8: string?
    local v1 = {
        tags = {
            ENTRY_POINT = {valueList = {{data = "in-experience"}}},
            SUBMITTER_USER_ID = {valueList = {{data = tostring(a1)}}},
            REPORTED_ABUSE_CATEGORY = {valueList = {{data = a3}}},
            REPORTER_COMMENT = {valueList = {{data = a4}}},
            REPORTED_ABUSE_VECTOR = {valueList = {{data = "chat"}}},
            REPORT_TARGET_USER_ID = {valueList = {{data = a2}}},
            VARIANT = {valueList = {{data = u21.Variant.CLRv1}}},
        },
    }

    if a5 then
        v1.tags.REPORT_TARGET_MESSAGE_ID = {valueList = {{data = a5}}}
    end

    if FFlagExpChatPresetChatEnabled and a6 and a6 ~= "" then
        if not u20 then
            v1.tags.REPORT_TARGET_PRESET_ID = {valueList = {{data = a6}}}
        else
            v1.tags.PRESET_ID = {valueList = {{data = a6}}}
        end

        if a7 and a7 ~= "" then
            if not u20 then
                v1.tags.REPORT_TARGET_PRESET_VERSION = {valueList = {{data = a7}}}
            else
                v1.tags.PRESET_CHAT_VERSION = {valueList = {{data = a7}}}
            end
        end
    end

    if FFlagEnableChatReportingTextChannelTag then
        v1.tags.IN_GAME_CHAT_TEXT_CHANNEL = {valueList = {{data = a8 or "RBXGlobal"}}}
    end

    return v1
end

return buildReport