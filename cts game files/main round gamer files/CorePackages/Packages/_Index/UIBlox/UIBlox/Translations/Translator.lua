-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Translations.Translator
-- Decompile time: 3.89 ms

local LocalizationService = game:GetService("LocalizationService")
local GuiService = game:GetService("GuiService")
local Parent = script.Parent
local Constants = require(Parent.Constants)
local GeneratedTranslations = require(Parent.GeneratedTranslations)

local function createUIBloxLocalizationTable(a1)
    -- Line: 9
    -- upvalues: GuiService (val), Constants (val), GeneratedTranslations (val)
    if GuiService:FindFirstChild(Constants.LOCALIZATION_TABLE_NAME) then
        return
    end

    local LocalizationTable = Instance.new("LocalizationTable")
    LocalizationTable.Name = Constants.LOCALIZATION_TABLE_NAME
    LocalizationTable.Archivable = false
    LocalizationTable.SourceLocaleId = "en-us"

    LocalizationTable:SetEntries(GeneratedTranslations)

    LocalizationTable.Parent = a1
end

if not GuiService:FindFirstChild(Constants.LOCALIZATION_TABLE_NAME) then
    local LocalizationTable = Instance.new("LocalizationTable")
    LocalizationTable.Name = Constants.LOCALIZATION_TABLE_NAME
    LocalizationTable.Archivable = false
    LocalizationTable.SourceLocaleId = "en-us"

    LocalizationTable:SetEntries(GeneratedTranslations)

    LocalizationTable.Parent = GuiService
end

local Translator = GuiService.UIBloxLocalization:GetTranslator("en-us")
local u39 = {}

local function getTranslatorForLocale(a1) -- Line: 28; upvalues: u39 (val), GuiService (val)
    local v1 = u39[a1]

    if v1 then
        return v1
    end

    v1 = GuiService.UIBloxLocalization:GetTranslator(a1)
    u39[a1] = v1

    return v1
end

local function getTranslator() -- Line: 40; upvalues: LocalizationService (val), u39 (val), GuiService (val)
    local RobloxLocaleId = LocalizationService.RobloxLocaleId
    local v1 = u39[RobloxLocaleId]

    if v1 then
        return v1
    end

    v1 = GuiService.UIBloxLocalization:GetTranslator(RobloxLocaleId)
    u39[RobloxLocaleId] = v1

    return v1
end

local function formatByKeyWithFallback(a1, a2, a3) -- Line: 44; upvalues: Translator (val)
    local success, err = pcall(function() -- Line: 45; upvalues: a3 (val), a1 (val), a2 (val)
        return a3:FormatByKey(a1, a2)
    end)

    if success then
        return err
    end

    if a3.LocaleId == "zh-cjv" then
        return ""
    end

    return Translator:FormatByKey(a1, a2)
end

return {
    FormatByKey = function(a1, a2, a3)
        -- Line: 60
        -- upvalues: formatByKeyWithFallback (val), LocalizationService (val), u39 (val), GuiService (val)
        local RobloxLocaleId = LocalizationService.RobloxLocaleId
        local v1 = u39[RobloxLocaleId]

        if not v1 then
            u39[RobloxLocaleId] = (GuiService.UIBloxLocalization:GetTranslator(RobloxLocaleId))
        end

        return formatByKeyWithFallback(a2, a3, v1)
    end,
    FormatByKeyForLocale = function(a1, a2, a3, a4) -- Line: 64; upvalues: formatByKeyWithFallback (val), u39 (val), GuiService (val)
        local v1 = u39[a3]

        if not v1 then
            u39[a3] = (GuiService.UIBloxLocalization:GetTranslator(a3))
        end

        return formatByKeyWithFallback(a2, a4, v1)
    end,
}