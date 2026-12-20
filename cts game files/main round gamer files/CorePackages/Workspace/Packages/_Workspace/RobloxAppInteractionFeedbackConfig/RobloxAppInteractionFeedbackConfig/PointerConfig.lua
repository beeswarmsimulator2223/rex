-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxAppInteractionFeedbackConfig.RobloxAppInteractionFeedbackConfig.PointerConfig
-- Decompile time: 1.17 ms

local Parent = script:FindFirstAncestor("RobloxAppInteractionFeedbackConfig").Parent
require(Parent.InteractionFeedback)

local Sounds = require(Parent.SoundManager).Sounds

return {
    Default = {Release = {Sound = Sounds.AppSelect.Name}},
    PlayExperienceButton = {Release = {Sound = Sounds.NotificationHigh.Name}},
    MakePurchase = {
        Press = {Sound = Sounds.Purchase.Name, Haptic = Enum.HapticEffectType.UIClick},
    },
}