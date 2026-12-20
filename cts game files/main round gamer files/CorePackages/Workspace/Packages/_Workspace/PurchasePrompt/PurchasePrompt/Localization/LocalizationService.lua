-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Localization.LocalizationService
-- Decompile time: 3.72 ms

local Parent = script.Parent.Parent
local ItemType = require(Parent.Enums.ItemType)
local PurchaseError = require(Parent.Enums.PurchaseError)
local Symbol = require(Parent.Symbols.Symbol)
local KeyMappings = require(script.Parent.KeyMappings)
local FormattedParam = Symbol.named("FormattedParam")

local function isFormattedParam(a1) -- Line: 44; upvalues: FormattedParam (val)
    local v1 = false

    if typeof(a1) == "table" then
        v1 = a1[FormattedParam] == true
    end

    return v1
end

local function createFormattedParam(a1) -- Line: 48; upvalues: FormattedParam (val)
    return {[FormattedParam] = true, ["format"] = a1}
end

local function getLocalizedString(a1, a2) -- Line: 58
    local translations = a1.translations
    local fallbackTranslations = a1.fallbackTranslations

    if fallbackTranslations ~= nil and translations[a2] == nil then
        return fallbackTranslations[a2]
    end

    return translations[a2]
end

local function addGroupDelimiters(a1, a2) -- Line: 81
    local v1, v2
    local v3 = string.format("%%1%s%%2", a2)
    local v4 = a1

    repeat
        v1, v2 = string.gsub(v4, "^(-?%d+)(%d%d%d)", v3)
        v4 = v1
    until v2 == 0

    return v4
end

return {
    getKeyFromItemType = function(a1) -- Line: 98; upvalues: ItemType (val), KeyMappings (val)
        local v1 = ItemType.isMember(a1)

        if not v1 then
            v1 = true

            if typeof(a1) ~= "number" then
                v1 = typeof(a1) == "string"
            end
        end

        assert(v1, "provided item type " .. (tostring(a1)) .. " must be a number, string, or ItemType enum")

        if a1 == ItemType.Bundle then
            return "CoreScripts.PurchasePrompt.ItemType.Bundle"
        end

        return KeyMappings.AssetTypeById[tostring(a1)]
    end,
    getErrorKey = function(a1) -- Line: 122; upvalues: PurchaseError (val), KeyMappings (val)
        assert(PurchaseError.isMember(a1), "provided value " .. (tostring(a1)) .. " is not a member of PurchaseError enum")
        return KeyMappings.PurchaseErrorKey[a1]
    end,
}