-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DictationCore.DictationCore.UI.DictationAffordances
-- Decompile time: 1.76 ms

local Parent = (script:FindFirstAncestor("DictationCore")).Parent
local Foundation = require(Parent.Foundation)

require(script.Parent.useLongPress)

return {
    deriveMicSendButton = function(a1, a2) -- Line: 69; upvalues: Foundation (val); types: a1: table, a2: table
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
                idleSendIcon = if not a1.isMicInUseElsewhere then
                    Foundation.Enums.IconName.Microphone
                else
                    Foundation.Enums.IconName.MicrophoneSlash
                idleSendVariant = Foundation.Enums.ButtonVariant.Utility
                idleSendActivated = a1.onMicTap
                v1 = a1.isMicInUseElsewhere == true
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
            useLongPressOverlay = v2 and not v1 and a1.micGestureHandlers ~= nil,
        }
    end,
    deriveBackgroundColors = function(a1, a2) -- Line: 132; types: a1: table, a2: table
        if a1.isListening then
            return {color3 = a2.listeningColor3, baseTransparency = a2.listeningTransparency}
        end

        return {color3 = a2.defaultColor3, baseTransparency = a2.defaultTransparency}
    end,
    shouldPreventFade = function(a1, a2) -- Line: 153; types: a1: table, a2: boolean?
        return a1.isRecording or a1.isTranscribing or a1.isListening and not a2
    end,
}