-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsCommon.CoreScriptsCommon.Url
-- Decompile time: 5.76 ms

local v1
local v2 = {}
local ContentProvider = game:GetService("ContentProvider")

local function getBaseDomain(a1) -- Line: 7
    local v1
    _, v1 = a1:find("%.")
    local v2 = a1:sub(v1 + 1)

    if v2:sub(-1) ~= "/" then
        v2 = v2 .. "/"
    end

    return v2
end

local BaseUrl = ContentProvider.BaseUrl
_, v1 = BaseUrl:find("%.")
local v3 = BaseUrl:sub(v1 + 1)

if v3:sub(-1) ~= "/" then
    v3 = v3 .. "/"
end

local u66 = {
    GAME_URL = string.format("https://games.%s", v3),
    RCS_URL = string.format("https://apis.rcs.%s", v3),
    APIS_URL = string.format("https://apis.%s", v3),
    ACCOUNT_SETTINGS_URL = string.format("https://accountsettings.%s", v3),
    GAME_INTERNATIONALIZATION_URL = string.format("https://gameinternationalization.%s", v3),
    LOCALE_URL = string.format("https://locale.%s", v3),
    ROLES_URL = string.format("https://users.%s", v3),
    CATALOG_URL = string.format("https://catalog.%s", v3),
    CREATE_URL = string.format("https://create.%s", v3),
    DEVELOP_URL = string.format("https://develop.%s", v3),
}
local v4 = {
    __newindex = function(a1, a2, a3) -- Line: 45
    end,
    __index = function(a1, a2) -- Line: 46; upvalues: u66 (val)
        return u66[a2]
    end,
}

setmetatable(v2, v4)

return v2