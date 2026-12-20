-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterventionShared.InterventionShared.Hooks.useParsedBadUtterances
-- Decompile time: 2.61 ms

local InterventionShared = script:FindFirstAncestor("InterventionShared")
local Parent = InterventionShared.Parent
local LocalPlayer = (game:GetService("Players")).LocalPlayer
local Cryo = require(Parent.Cryo)
local LocalizationService = game:GetService("LocalizationService")
local u26 = require(Parent.RobloxAppLocales).Localization.new(LocalizationService.RobloxLocaleId)
local useLocalization = require(Parent.Localization).Hooks.useLocalization

require(InterventionShared.Utils.Types)

return function(a1, a2)
    -- Line: 44
    -- upvalues: LocalPlayer (val), u26 (val), useLocalization (val), Cryo (val)
    -- types: a1: table, a2: table?
    local utteranceText, v1
    local labelTranslationKey = if not a2 then nil else a2.labelTranslationKey
    local shouldAddPlayerName = if not a2 then nil else a2.shouldAddPlayerName
    local v2 = {}
    local v3 = {}

    if labelTranslationKey and labelTranslationKey ~= "" then
        v3[labelTranslationKey] = "Feature.NotApproved." .. labelTranslationKey
    end

    local v4 = nil
    local v5 = nil

    for i, j in a1, v4, v5 do
        utteranceText = j.utteranceText
        table.insert(
            v2,
            if not LocalPlayer or not shouldAddPlayerName then
                utteranceText
            else
                u26:Format(
                    "Feature.InExperienceIntervention.Label.Player",
                    {username = LocalPlayer.Name, evidence = utteranceText}
                )
        )

        v3[j.labelTranslationKey] = "Feature.NotApproved." .. j.labelTranslationKey
    end

    local v6 = useLocalization(v3)
    v4 = {}

    for k, n in v3 do
        v1 = v6[k]

        if v1 and v1 ~= "" then
            v4[v1] = true
        end
    end

    return {
        textItems = Cryo.List.reverse(v2),
        abuseTypes = Cryo.Dictionary.keys(v4),
    }
end