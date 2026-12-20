-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.PresetChat.useOnPresetActivated
-- Decompile time: 5.91 ms

local TextChatService = game:GetService("TextChatService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ExpChatShared = require(Parent.ExpChatShared)
local React = require(Parent.React)
local GetPresetChatStore = require(ExpChat.Stores.GetPresetChatStore)
local sendPreset = require(script.Parent.sendPreset)
local FFlagExpChatUniverseChatPresetEnabled = require(ExpChat.Flags.FFlagExpChatUniverseChatPresetEnabled)
local FFlagExpChatPresetChatAutocompleteEnabled = require(ExpChat.Flags.FFlagExpChatPresetChatAutocompleteEnabled)
local FFlagExpChatPresetTrayDismissAnalytics = require(ExpChat.Flags.FFlagExpChatPresetTrayDismissAnalytics)
local u40 = ExpChatShared.Flags.FIntPresetChatCooldownLuaMs / 1000
local u45 = ExpChatShared.Logger:new("ExpChat/PresetChat/useOnPresetActivated")

local function getRBXGeneralChannel() -- Line: 31; upvalues: TextChatService (val)
    local RBXGeneral = TextChatService:FindFirstChild("RBXGeneral", true)

    if RBXGeneral and RBXGeneral:IsA("TextChannel") then
        return RBXGeneral
    end

    return nil
end

return function(a1)
    -- Line: 39
    -- upvalues: GetPresetChatStore (val), React (val), FFlagExpChatPresetTrayDismissAnalytics (val)
    -- upvalues: FFlagExpChatPresetChatAutocompleteEnabled (val), u40 (val), sendPreset (val), u45 (val)
    -- upvalues: TextChatService (val), FFlagExpChatUniverseChatPresetEnabled (val)
    -- types: a1: table
    local u3 = GetPresetChatStore(false)
    local textChannel = a1.textChannel
    local closePresetTray = a1.closePresetTray

    return React.useCallback(
        function(a1)
            -- Line: 44
            -- upvalues: FFlagExpChatPresetTrayDismissAnalytics (upval), u3 (val)
            -- upvalues: FFlagExpChatPresetChatAutocompleteEnabled (upval), u40 (upval), sendPreset (upval)
            -- upvalues: textChannel (val), u45 (upval), closePresetTray (val), TextChatService (upval)
            -- upvalues: FFlagExpChatUniverseChatPresetEnabled (upval)
            -- types: a1: string
            if FFlagExpChatPresetTrayDismissAnalytics and u3.getIsTrayOpen(false) then
                u3.incrementPresetClickCount(a1)
            end

            if FFlagExpChatPresetChatAutocompleteEnabled then
                u3.setPresetCooldownEndsAt(os.clock() + u40)

                local v1 = sendPreset(a1, textChannel)

                if v1 ~= "Sent" then
                    u3.setPresetCooldownEndsAt(nil)
                end

                if v1 == "NoChannel" then
                    u45:warning("Preset {} activated but no target text channel was provided; skipping send.", a1)
                    closePresetTray()

                    return
                end

                if not FFlagExpChatPresetTrayDismissAnalytics then
                    u3.incrementPresetClickCount(a1)
                end

                closePresetTray()

                return
            end

            local u57 = textChannel

            if u57 ~= nil and u57.Name ~= "RBXGeneral" then
                local RBXGeneral = TextChatService:FindFirstChild("RBXGeneral", true)
                u57 = if not RBXGeneral then
                    nil
                else
                    if not RBXGeneral:IsA("TextChannel") then nil else RBXGeneral
            end

            u3.setPresetCooldownEndsAt(os.clock() + u40)

            if u57 then
                if not pcall(function() -- Line: 105; upvalues: u57 (ref), a1 (val)
                    u57:SendPresetAsync(a1)
                end) then
                    u3.setPresetCooldownEndsAt(nil)
                end

                if not FFlagExpChatPresetTrayDismissAnalytics then
                    u3.incrementPresetClickCount(a1)
                end

                closePresetTray()

                return
            end

            if not FFlagExpChatUniverseChatPresetEnabled then
                u45:warning("Preset {} activated but no target text channel was provided; skipping send.", a1)
                u3.setPresetCooldownEndsAt(nil)
                closePresetTray()

                return
            end

            if not pcall(function() -- Line: 98; upvalues: TextChatService (upval), a1 (val)
                TextChatService:SendUniverseChatPresetAsync(a1)
            end) then
                u3.setPresetCooldownEndsAt(nil)
            end

            if not FFlagExpChatPresetTrayDismissAnalytics then
                u3.incrementPresetClickCount(a1)
            end

            closePresetTray()
        end,
        {textChannel, u3, closePresetTray}
    )
end