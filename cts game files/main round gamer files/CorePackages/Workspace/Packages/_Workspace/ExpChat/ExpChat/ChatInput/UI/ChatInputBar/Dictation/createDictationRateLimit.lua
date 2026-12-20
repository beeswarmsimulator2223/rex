-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatInput.UI.ChatInputBar.Dictation.createDictationRateLimit
-- Decompile time: 2.06 ms

local Parent = script:FindFirstAncestor("ExpChat").Parent
local Signal = require(Parent.AppCommonLib).Signal
local u20 = (require(Parent.ExpChatShared)).Logger:new("ExpChat/" .. script.Name)

return function(a1) -- Line: 26; upvalues: Signal (val), u20 (val); types: a1: table
    local u3 = Signal.new()
    return {
        stopRequested = u3,
        onIncomingMessage = function(a1_2, a2)
            -- Line: 29
            -- upvalues: a1 (val), u3 (val), u20 (upval)
            -- types: a1_2: userdata, a2: number?
            if a1.getIsListening() and a2 ~= nil then
                if a1_2.Status ~= Enum.TextChatMessageStatus.Floodchecked then
                    return false
                end

                local TextSource = a1_2.TextSource

                if TextSource ~= nil and TextSource.UserId ~= a2 then
                    return false
                end

                local success, err = pcall(function() -- Line: 43; upvalues: u3 (upval)
                    u3:fire()
                end)

                if not success then
                    u20:error("Failed to stop dictation after a rate limit: {}", (tostring(err)))
                end

                return true
            end

            return false
        end,
        getStoppedMessage = function(a1) -- Line: 52
            local success, err = pcall(function() -- Line: 53; upvalues: a1 (val)
                return a1:FormatByKey("CoreScripts.TextChat.MessageStatus.Warning.DictationRateLimited")
            end)

            if success then
                return err
            end

            return ""
        end,
    }
end