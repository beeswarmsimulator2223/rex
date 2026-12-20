-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.PresetChat.sendPreset
-- Decompile time: 1.97 ms

local TextChatService = game:GetService("TextChatService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local FFlagExpChatUniverseChatPresetEnabled = require(ExpChat.Flags.FFlagExpChatUniverseChatPresetEnabled)

local function getRBXGeneralChannel() -- Line: 23; upvalues: TextChatService (val)
    local RBXGeneral = TextChatService:FindFirstChild("RBXGeneral", true)

    if RBXGeneral and RBXGeneral:IsA("TextChannel") then
        return RBXGeneral
    end

    return nil
end

return function(a1, a2)
    -- Line: 31
    -- upvalues: TextChatService (val), FFlagExpChatUniverseChatPresetEnabled (val)
    -- types: a1: string, a2: userdata?
    local u15 = a2

    if u15 ~= nil and u15.Name ~= "RBXGeneral" then
        local RBXGeneral = TextChatService:FindFirstChild("RBXGeneral", true)
        u15 = if not RBXGeneral then
            nil
        else
            if not RBXGeneral:IsA("TextChannel") then nil else RBXGeneral
    end

    if u15 then
        return if not pcall(function() -- Line: 52; upvalues: u15 (ref), a1 (val)
            u15:SendPresetAsync(a1)
        end) then
            "SendFailed"
        else
            "Sent"
    end

    if not FFlagExpChatUniverseChatPresetEnabled then
        return "NoChannel"
    end

    return if not pcall(function() -- Line: 46; upvalues: TextChatService (upval), a1 (val)
        TextChatService:SendUniverseChatPresetAsync(a1)
    end) then
        "SendFailed"
    else
        "Sent"
end