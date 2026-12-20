-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.Localization.Translator
-- Decompile time: 3.09 ms

local Parent = script.Parent
local Parent_2 = script.Parent.Parent.Parent
local LocalizationService = require(Parent_2.Utility.Wrappers).Services.LocalizationService
local Constants = require(Parent.Constants)
local GeneratedTranslations = require(Parent_2.Generated.Translations.GeneratedTranslations)
local devAssert = require(Parent_2.Utility.devAssert)
local u29 = require(Parent_2.Utility.getMainGui)()

devAssert(u29 ~= nil, "MainGui not found")

local u48 = Constants.LOCALIZATION_TABLE_NAME .. (game:GetService("HttpService")):GenerateGUID(false)

local function createFoundationLocalizationTable(a1)
    -- Line: 18
    -- upvalues: u48 (val), GeneratedTranslations (val)
    -- types: a1: userdata
    local v1 = a1:FindFirstChild(u48)

    if v1 ~= nil and v1:IsA("LocalizationTable") then
        v1:SetEntries(GeneratedTranslations)
        return v1
    end

    local LocalizationTable = Instance.new("LocalizationTable")
    LocalizationTable.Name = u48
    LocalizationTable.Archivable = false
    LocalizationTable.SourceLocaleId = "en-us"

    LocalizationTable:SetEntries(GeneratedTranslations)

    LocalizationTable.Parent = a1

    return LocalizationTable
end

local u54 = createFoundationLocalizationTable(u29)
local u55 = {}

local function getTranslatorForLocale(a1)
    -- Line: 39
    -- upvalues: u54 (ref), createFoundationLocalizationTable (val), u29 (val), u55 (ref), u48 (val)
    if u54 == nil or u54.Parent == nil then
        u54 = createFoundationLocalizationTable(u29)
        u55 = {}
    end

    local v1 = u55[a1]

    if v1 then
        return v1
    end

    v1 = (u29:FindFirstChild(u48)):GetTranslator(a1)
    u55[a1] = v1

    return v1
end

local function getTranslator() -- Line: 59; upvalues: getTranslatorForLocale (val), LocalizationService (val)
    return (getTranslatorForLocale(LocalizationService.RobloxLocaleId))
end

local function formatByKeyWithFallback(a1, a2, a3) -- Line: 63; upvalues: getTranslatorForLocale (val)
    local success, err = pcall(function() -- Line: 64; upvalues: a3 (val), a1 (val), a2 (val)
        return a3:FormatByKey(a1, a2)
    end)

    if success then
        return err
    end

    if a3.LocaleId == "zh-cjv" then
        return ""
    end

    return getTranslatorForLocale("en-us"):FormatByKey(a1, a2)
end

return {
    FormatByKey = function(a1, a2, a3)
        -- Line: 79
        -- upvalues: formatByKeyWithFallback (val), getTranslatorForLocale (val), LocalizationService (val)
        return formatByKeyWithFallback(a2, a3, (getTranslatorForLocale(LocalizationService.RobloxLocaleId)))
    end,
    FormatByKeyForLocale = function(a1, a2, a3, a4) -- Line: 83; upvalues: formatByKeyWithFallback (val), getTranslatorForLocale (val)
        return formatByKeyWithFallback(a2, a4, (getTranslatorForLocale(a3)))
    end,
}