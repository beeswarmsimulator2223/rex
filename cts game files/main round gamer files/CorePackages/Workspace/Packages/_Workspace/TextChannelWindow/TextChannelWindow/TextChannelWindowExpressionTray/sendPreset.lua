-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.TextChannelWindowExpressionTray.sendPreset
-- Decompile time: 6.41 ms

local TextChatService = game:GetService("TextChatService")
local TextChannelWindow = script:FindFirstAncestor("TextChannelWindow")
local isDirectChatChannel = require(TextChannelWindow.isDirectChatChannel)
local FFlagExpChatUniverseChatPresetEnabled = require(TextChannelWindow.Flags.FFlagExpChatUniverseChatPresetEnabled)
local FFlagExpChatTextChannelWindowQuickWordsNonDirect = require(TextChannelWindow.Flags.FFlagExpChatTextChannelWindowQuickWordsNonDirect)
local Logger = require(TextChannelWindow.Logger)

local function getRBXGeneralChannel() -- Line: 23; upvalues: TextChatService (val)
    local RBXGeneral = TextChatService:FindFirstChild("RBXGeneral", true)

    if RBXGeneral and RBXGeneral:IsA("TextChannel") then
        return RBXGeneral
    end

    return nil
end

return function(a1, a2)
    -- Line: 31
    -- upvalues: FFlagExpChatTextChannelWindowQuickWordsNonDirect (val), isDirectChatChannel (val)
    -- upvalues: TextChatService (val), FFlagExpChatUniverseChatPresetEnabled (val), Logger (val)
    -- types: a1: string, a2: userdata?
    local err, err_2, success, success_2
    local u20 = a2

    if FFlagExpChatTextChannelWindowQuickWordsNonDirect then
        if u20 ~= nil and isDirectChatChannel(u20) then
            return "DirectChat"
        end

        if u20 then
            success_2, err_2 = pcall(function() -- Line: 56; upvalues: u20 (ref), a1 (val)
                u20:SendPresetAsync(a1)
            end)

            if not success_2 then
                Logger:warning("SendPresetAsync failed: {}", (tostring(err_2)))
                return "SendFailed"
            end

            return "Sent"
        end

        if not FFlagExpChatUniverseChatPresetEnabled then
            return "NoChannel"
        end

        success, err = pcall(function() -- Line: 46; upvalues: TextChatService (upval), a1 (val)
            TextChatService:SendUniverseChatPresetAsync(a1)
        end)

        if success then
            return "Sent"
        end

        Logger:warning("SendUniverseChatPresetAsync failed: {}", (tostring(err)))

        return "SendFailed"
    end

    if u20 ~= nil and u20.Name ~= "RBXGeneral" then
        local RBXGeneral = TextChatService:FindFirstChild("RBXGeneral", true)
        u20 = if not RBXGeneral then
            nil
        else
            if not RBXGeneral:IsA("TextChannel") then nil else RBXGeneral
    end

    if u20 then
        success_2, err_2 = pcall(function() -- Line: 56; upvalues: u20 (ref), a1 (val)
            u20:SendPresetAsync(a1)
        end)

        if not success_2 then
            Logger:warning("SendPresetAsync failed: {}", (tostring(err_2)))
            return "SendFailed"
        end

        return "Sent"
    end

    if not FFlagExpChatUniverseChatPresetEnabled then
        return "NoChannel"
    end

    success, err = pcall(function() -- Line: 46; upvalues: TextChatService (upval), a1 (val)
        TextChatService:SendUniverseChatPresetAsync(a1)
    end)

    if success then
        return "Sent"
    end

    Logger:warning("SendUniverseChatPresetAsync failed: {}", (tostring(err)))

    return "SendFailed"
end