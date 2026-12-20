-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatInput.UI.ChatInputBar.Dictation.DictationAffordances
-- Decompile time: 2.46 ms

local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local Foundation = require(Parent.Foundation)

return {
    deriveMicSendButton = function(a1, a2) -- Line: 56; upvalues: Foundation (val); types: a2: table
        local idleSendIcon = a2.idleSendIcon
        local idleSendVariant = a2.idleSendVariant
        local idleSendActivated = a2.idleSendActivated
        local v1 = a2.idleSendDisabled or false
        local v2 = false

        if a1.isRecording then
            idleSendActivated = a1.onMicTap
            v1 = false
        elseif a1.isTranscribing then
            v1 = true
        elseif a1.isListening then
            idleSendIcon = Foundation.Enums.IconName.X
            idleSendVariant = Foundation.Enums.ButtonVariant.Standard
            idleSendActivated = a1.dictation.cancel
            v1 = false
        elseif a2.hasEmptyInputText and a1.isDictationEligible then
            if not a2.isTextBoxFocused then
                idleSendIcon = Foundation.Enums.IconName.Microphone
                idleSendVariant = Foundation.Enums.ButtonVariant.Utility
                idleSendActivated = a1.onMicTap
                v1 = false
                v2 = true
            else
                v1 = true
            end
        end

        return {
            icon = idleSendIcon,
            variant = idleSendVariant,
            isDisabled = v1,
            onActivated = idleSendActivated,
            useLongPressOverlay = v2 and a1.micGestureHandlers ~= nil,
        }
    end,
    deriveBackgroundColors = function(a1, a2) -- Line: 115; types: a2: table
        if a1.isListening then
            return {color3 = a2.listeningColor3, baseTransparency = a2.listeningTransparency}
        end

        return {color3 = a2.defaultColor3, baseTransparency = a2.defaultTransparency}
    end,
    shouldPreventFade = function(a1, a2) -- Line: 131; types: a2: boolean
        return a1.isRecording or a1.isTranscribing or a1.isListening and not a2
    end,
}