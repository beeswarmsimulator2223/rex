-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceLocales.InExperienceLocales.Localization
-- Decompile time: 3.93 ms

local Parent = script:FindFirstAncestor("InExperienceLocales").Parent
local LocalizationContext = require(Parent.Localization).LocalizationContext
local Signal = (require(Parent.AppCommonLib)).Signal
local Locales = game:GetService("CoreGui").RobloxGui.Modules.Common:FindFirstChild("Locales")

local function loadTables(a1) -- Line: 31; upvalues: Locales (val), LocalizationContext (val); types: a1: string
    local v1

    if not Locales then
        error("ERROR: Locales tables does not exist")
    end

    local v2 = {}

    for i, v in ipairs((LocalizationContext.getRelevantLanguages(a1))) do
        v1 = Locales:FindFirstChild(v)

        if v1 then
            v2[v] = (require(v1))
        end
    end

    return v2
end

local u27 = {}
u27.__index = u27

function u27.new(a1)
    -- Line: 50
    -- upvalues: Signal (val), LocalizationContext (val), loadTables (val), u27 (val)
    -- types: a1: string
    local v1 = {
        locale = a1,
        changed = Signal.new(),
        localizationContext = LocalizationContext.new((loadTables(a1))),
    }
    setmetatable(v1, u27)

    return v1
end

function u27.SetLocale(a1, a2) -- Line: 60; upvalues: loadTables (val); types: a1: table, a2: string
    a1.locale = a2
    a1.localizationContext:addTranslations((loadTables(a2)))
    a1.changed:fire()
end

function u27.GetLocale(a1) -- Line: 67
    return a1.locale
end

function u27.Format(a1, a2, a3) -- Line: 71; types: a1: table, a2: string, a3: table?
    if not a2 then
        error("ERROR: NO STRING FOR KEY")
    end

    return (a1.localizationContext:getString(a1.locale, a2, a3))
end

return u27