-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Localization.Localization.LocalizationContext
-- Decompile time: 1.95 ms

local u0 = {}
u0.__index = u0

function u0.getBaseLanguage(a1) -- Line: 47
    return a1:match("^(%w+)[-_]")
end

function u0.new(a1) -- Line: 51; upvalues: u0 (val)
    local v1 = {_translations = a1}
    setmetatable(v1, u0)

    return v1
end

function u0.addTranslations(a1, a2) -- Line: 65
    a1._translations = a2
end

function u0.getRelevantLanguages(a1) -- Line: 75; upvalues: u0 (val)
    local v1 = {}
    table.insert(v1, a1)

    local v2 = u0.getBaseLanguage(a1)

    if v2 then
        table.insert(v1, v2)
    end

    table.insert(v1, "en-us")

    return v1
end

function u0:_getSourceString(a2, a3) -- Line: 92
    local v1 = self._translations[a2]

    if not v1 then
        return nil
    end

    return v1[a3]
end

function u0.getString(a1, a2, a3, a4) -- Line: 107; upvalues: u0 (val)
    local v1 = a1:_getSourceString(a2, a3)
    local v2 = u0.getBaseLanguage(a2)
    local v3 = nil

    if v2 then
        v3 = a1:_getSourceString(v2, a3)
    end

    local v4 = a1:_getSourceString("en-us", a3)
    local v5 = v1 or v3 or v4

    if not v5 then
        error(("Couldn't find value for translation key %q!\nTried these languages: %s, %s, %s"):format(a3, a2, v2, "en-us"), 2)
    end

    if a4 then
        return (v5:gsub("{(.-)}", a4))
    end

    return v5
end

return u0