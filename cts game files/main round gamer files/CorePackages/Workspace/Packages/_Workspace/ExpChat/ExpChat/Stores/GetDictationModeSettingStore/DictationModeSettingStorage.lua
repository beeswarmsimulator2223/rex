-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Stores.GetDictationModeSettingStore.DictationModeSettingStorage
-- Decompile time: 1.32 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local perUserAppStorage = require(Parent.ExpChatShared.perUserAppStorage)
local DictationMode = require(ExpChat.ChatInput.UI.ChatInputBar.Dictation.DictationMode)

return {
    read = function() -- Line: 15; upvalues: perUserAppStorage (val), DictationMode (val)
        local ExpChatDictationModeSetting = perUserAppStorage.getEntry("ExpChatDictationModeSetting")

        if ExpChatDictationModeSetting.mode ~= DictationMode.Standard
            and ExpChatDictationModeSetting.mode ~= DictationMode.Continuous then
            return nil
        end

        return ExpChatDictationModeSetting.mode
    end,
    write = function(a1) -- Line: 23; upvalues: perUserAppStorage (val)
        perUserAppStorage.updateEntry(
            "ExpChatDictationModeSetting",
            function(a1_2) -- Line: 24; upvalues: a1 (val); types: a1_2: table
                if a1_2.mode == a1 then
                    return nil
                end

                a1_2.mode = a1

                return a1_2
            end
        )
    end,
}