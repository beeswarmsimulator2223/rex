-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxAppInteractionFeedbackConfig.RobloxAppInteractionFeedbackConfig.TouchConfig
-- Decompile time: 1.07 ms

local Parent = script:FindFirstAncestor("RobloxAppInteractionFeedbackConfig").Parent
require(Parent.InteractionFeedback)

local Sounds = require(Parent.SoundManager).Sounds

return {
    Default = {SecondaryActivated = {Haptic = Enum.HapticEffectType.UIHover}},
    PlayExperienceButton = {Release = {Sound = Sounds.NotificationHigh.Name}},
    MakePurchase = {
        Press = {Sound = Sounds.Purchase.Name, Haptic = Enum.HapticEffectType.UIClick},
    },
    TileLongPress = {Press = {Haptic = Enum.HapticEffectType.UIClick}},
}