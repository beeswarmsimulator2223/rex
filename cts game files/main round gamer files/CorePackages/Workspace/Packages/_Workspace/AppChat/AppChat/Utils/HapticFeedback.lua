-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Utils.HapticFeedback
-- Decompile time: 0.43 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
require(Parent.InteractionFeedback)

return {
    HapticFeedbackContext = {Default = "Default"},
    HapticFeedbackType = {Press = "Press", Hover = "Hover", Release = "Release"},
    HapticFeedbackConfig = {
        Default = {
            Press = {Haptic = Enum.HapticEffectType.UIClick},
            Hover = {Haptic = Enum.HapticEffectType.UIHover},
            Release = {Haptic = Enum.HapticEffectType.UIClick},
        },
    },
}