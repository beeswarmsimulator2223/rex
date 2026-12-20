-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Stores.GetDictationModeSettingStore.createDictationModeSettingStore
-- Decompile time: 2.32 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Signals = require(Parent.Signals)
local createSignal = Signals.createSignal
local createComputed = Signals.createComputed
local FFlagExpChatDictationContinuousByDefault = require(ExpChat.Flags.FFlagExpChatDictationContinuousByDefault)
local DictationMode = require(ExpChat.ChatInput.UI.ChatInputBar.Dictation.DictationMode)
local DictationModeSettingStorage = require(script.Parent.DictationModeSettingStorage)

local function getDefaultMode()
    -- Line: 26
    -- upvalues: FFlagExpChatDictationContinuousByDefault (val), DictationMode (val)
    if FFlagExpChatDictationContinuousByDefault then
        return DictationMode.Continuous
    end

    return DictationMode.Standard
end

return function(a1)
    -- Line: 30
    -- upvalues: DictationModeSettingStorage (val), createSignal (val), createComputed (val)
    -- upvalues: FFlagExpChatDictationContinuousByDefault (val), DictationMode (val)
    -- types: a1: table?
    local u2 = a1

    if not u2 then
        u2 = DictationModeSettingStorage
    end

    local u7, u8 = createSignal((u2.read()))

    return {
        getMode = createComputed(function(a1)
            -- Line: 36
            -- upvalues: u7 (val), FFlagExpChatDictationContinuousByDefault (upval), DictationMode (upval)
            local Standard = u7(a1)

            if not Standard then
                if FFlagExpChatDictationContinuousByDefault then
                    return DictationMode.Continuous
                end

                Standard = DictationMode.Standard
            end

            return Standard
        end),
        setMode = function(a1) -- Line: 40; upvalues: u7 (val), u8 (val), u2 (val)
            if u7(false) == a1 then
                return
            end

            u8(a1)
            u2.write(a1)
        end,
    }
end