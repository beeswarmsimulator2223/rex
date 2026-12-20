-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.GameSettingsRowInitializers.PlayerChoiceTranslationSettingInitializer
-- Decompile time: 2.04 ms

local LocalizationService = game:GetService("LocalizationService")
local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local Utility = require(RobloxGui.Modules.Settings.Utility)
local Localization = (require(CorePackages.Workspace.Packages.InExperienceLocales)).Localization
local u30 = {"On", "Off"}

return function(a1, a2, a3)
    -- Line: 19
    -- upvalues: Localization (val), LocalizationService (val), Utility (val), u30 (val)
    local v1 = Localization.new(LocalizationService.RobloxLocaleId)
    local v2 = v1:Format("Translation.PlayerChoiceSettings.GameSettings.PlayerChoiceSettingLabel")
    local v3 = v1:Format("Translation.PlayerChoiceSettings.GameSettings.PlayerChoiceSettingDescription")
    local u21 = if not LocalizationService:GetIsLoadingInternalTranslations() then 2 else 1
    local v4, v5, v6 = Utility:AddNewRow(a1, v2, "Selector", u30, u21, nil, v3)
    a1.PlayerChoiceTranslationFrame = v4
    a1.PlayerChoiceSettingLabel = v5
    a1.PlayerChoiceSettingMode = v6
    a1.PlayerChoiceTranslationFrame.LayoutOrder = a2.PlayerChoiceTranslationFrame

    a1.PlayerChoiceSettingMode.IndexChanged:connect(function(a1)
        -- Line: 38
        -- upvalues: u21 (val), LocalizationService (upval), a3 (val)
        local v1 = a1 == 1
        LocalizationService:IsLoadingInternalTranslationsSettingChanged(v1)
        a3("player_choice_translation", u21 == 1, v1)
    end)

    return a1.PlayerChoiceTranslationFrame, a1.PlayerChoiceSettingLabel, a1.PlayerChoiceSettingMode
end