-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Utils.getPushHistoryPreviewUpdate
-- Decompile time: 2.27 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent

require(Parent.AppChatNetworking)

local DateTime = require(Parent.Time).DateTime
local MessageModel = require(AppChat.Models.MessageModel)
local getUnixTimestampMillis = require(script.Parent.getUnixTimestampMillis)

return function(a1, a2, a3)
    -- Line: 12
    -- upvalues: getUnixTimestampMillis (val), MessageModel (val), DateTime (val)
    -- types: a1: table
    local v1
    local v2 = getUnixTimestampMillis(a3)
    local v3 = getUnixTimestampMillis(a2) or v2
    local id = nil
    local v4 = a1
    local v5 = nil
    local v6 = nil

    for i, j in v4, v5, v6 do
        if j.is_previewable and MessageModel.DoRequiredFieldsPresentFromChannelsApi(j) then
            v1 = getUnixTimestampMillis(j.created_at)

            if v1 then
                if not v3 or v3 < v1 then
                    id = j.id
                    v3 = v1
                end
            end
        end
    end

    if id and v3 then
        v4 = {previewMessageId = id}
        v4.lastUpdated = if not v2 then
            DateTime.fromUnixTimestampMillis(v3)
        else
            if not (v2 < v3) then nil else DateTime.fromUnixTimestampMillis(v3)

        return v4
    end

    return nil
end