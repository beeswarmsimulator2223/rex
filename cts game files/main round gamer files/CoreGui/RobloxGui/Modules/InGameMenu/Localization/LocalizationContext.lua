-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Localization.LocalizationContext
-- Decompile time: 1.36 ms

local function getBaseLanguage(a1) -- Line: 43
    return a1:match("^(%w+)[-_]")
end

local u1 = {}
u1.__index = u1

function u1.new(a1) -- Line: 50; upvalues: u1 (val)
    local v1 = {_translations = a1}
    setmetatable(v1, u1)

    return v1
end

function u1.addTranslations(a1, a2) -- Line: 64
    a1._translations = a2
end

function u1.getRelevantLanguages(a1) -- Line: 74
    local v1 = {}
    table.insert(v1, a1)

    local v2 = a1:match("^(%w+)[-_]")

    if v2 then
        table.insert(v1, v2)
    end

    table.insert(v1, "en-us")

    return v1
end

function u1:_getSourceString(a2, a3) -- Line: 91
    local v1 = self._translations[a2]

    if not v1 then
        return nil
    end

    return v1[a3]
end

function u1.getString(a1, a2, a3, a4) -- Line: 106
    local v1 = a1:_getSourceString(a2, a3)
    local v2 = a2:match("^(%w+)[-_]")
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

return u1