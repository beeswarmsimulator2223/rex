-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatInput.UI.ChatInputBar.Dictation.DictationFTUXStorage
-- Decompile time: 1.35 ms

local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local perUserAppStorage = require(Parent.ExpChatShared.perUserAppStorage)

return {
    hasBeenDismissed = function() -- Line: 16; upvalues: perUserAppStorage (val)
        return perUserAppStorage.getEntry("ExpChatDictationFtux").dismissed == true
    end,
    markDismissed = function() -- Line: 21; upvalues: perUserAppStorage (val)
        perUserAppStorage.updateEntry(
            "ExpChatDictationFtux",
            function(a1) -- Line: 22; types: a1: table
                if a1.dismissed == true then
                    return nil
                end

                a1.dismissed = true

                return a1
            end
        )
    end,
    hasBeenUsed = function() -- Line: 31; upvalues: perUserAppStorage (val)
        return perUserAppStorage.getEntry("ExpChatDictationFtux").used == true
    end,
    markUsed = function() -- Line: 36; upvalues: perUserAppStorage (val)
        perUserAppStorage.updateEntry(
            "ExpChatDictationFtux",
            function(a1) -- Line: 37; types: a1: table
                if a1.used == true then
                    return nil
                end

                a1.used = true

                return a1
            end
        )
    end,
}