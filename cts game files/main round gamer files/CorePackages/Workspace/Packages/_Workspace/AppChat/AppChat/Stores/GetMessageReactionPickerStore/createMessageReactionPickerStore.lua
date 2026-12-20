-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetMessageReactionPickerStore.createMessageReactionPickerStore
-- Decompile time: 2.57 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent

require(Parent.React)

local Signals = require(Parent.Signals)
require(AppChat.Components.ChatConversation.MessageReactions.ReactionTelemetryConstants)

return function() -- Line: 37; upvalues: Signals (val)
    local u3, u4 = Signals.createSignal(nil)
    local u8, u9 = Signals.createSignal(nil)

    local function setShown(a1) -- Line: 43; upvalues: u8 (val), u9 (val); types: a1: table?
        local v1 = u8(false)
        u9(a1)

        if v1 ~= nil and v1 ~= a1 then
            v1.onShownEnded()
        end
    end

    return {
        getOpenPicker = u3,
        getShownPicker = u8,
        openPicker = function(a1) -- Line: 51; upvalues: u4 (val), u8 (val), u9 (val); types: a1: table
            u4(a1)

            local v1 = u8(false)
            u9(a1)

            if v1 ~= nil and v1 ~= a1 then
                v1.onShownEnded()
            end
        end,
        closePicker = function() -- Line: 56; upvalues: u4 (val)
            u4(nil)
        end,
        closePickerForMessage = function(a1) -- Line: 60; upvalues: u3 (val), u4 (val), u8 (val), u9 (val); types: a1: string
            local v1 = u3(false)

            if v1 ~= nil and v1.messageId == a1 then
                u4(nil)
            end

            local v2 = u8(false)

            if v2 ~= nil and v2.messageId == a1 then
                local v3 = u8(false)
                u9(nil)

                if v3 ~= nil and v3 ~= nil then
                    v3.onShownEnded()
                end
            end
        end,
        onPickerClosed = function() -- Line: 71; upvalues: u3 (val), u8 (val), u9 (val)
            if u3(false) == nil then
                local v1 = u8(false)
                u9(nil)

                if v1 ~= nil and v1 ~= nil then
                    v1.onShownEnded()
                end
            end
        end,
    }
end