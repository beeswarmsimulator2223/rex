-- Script path: game:GetService("CorePackages").Packages._Index.UrlBuilder.UrlBuilder.UrlBase
-- Decompile time: 2.77 ms

local u23 = string.gsub(string.gsub(string.gsub((game:GetService("ContentProvider")).BaseUrl, ".*://", ""), "/.*", ""), "^www%.", "")
local v1 = {
    new = function(a1, a2) -- Line: 24; upvalues: u23 (ref)
        assert(type(a1) == "string", "UrlBase.new: `name` should be a string")

        local v1 = if a2 ~= nil then a2 else {}

        if type(v1) == "number" or type(v1) == "string" then
            v1 = {version = v1}
        end

        assert(type(v1) == "table", "UrlBase.new: `params` should be a table")

        local proto = v1.proto
        local version = v1.version
        local path = v1.path

        if proto == nil then
            proto = if v1.secure ~= false then "https" else "http"
        end

        local v2 = proto

        if #proto > 0 then
            v2 = v2 .. "://"
        end

        v2 = v2 .. a1

        if #a1 > 0 then
            v2 = v2 .. "."
        end

        v2 = v2 .. u23

        if version ~= nil and #tostring(version) > 0 then
            v2 = v2 .. "/v" .. tostring(version)
        end

        if path ~= nil and #path > 0 then
            v2 = v2 .. "/" .. path
        end

        return v2
    end,
}
local v2 = u23
local v3 = string.sub(v2, -6) == "qq.com"
v1.API = v1.new("api")
v1.APIS = v1.new("apis")
v1.APIS_RBXCDN = "https://apis.rbxcdn.com"
v1.AUTH = v1.new("auth")
v1.CHAT = v1.new("chat")
v1.CREATE = v1.new("create")
v1.FRIENDS = v1.new("friends", 1)
v1.ASSETGAME = v1.new("assetgame")
v1.GAMES = v1.new("games", 1)
v1.NOTIFICATION = v1.new("notification", 2)
v1.NOTIFICATIONS = v1.new("notifications", 2)
v1.PRESENCE = v1.new("presence", 1)
v1.REALTIME = v1.new("realtime")
v1.WEB = v1.new("web")
v1.WWW = v1.new("www")
v1.ADS = v1.new("ads", 1)
v1.ADCONFIGURATION = v1.new("adconfiguration", 2)
v1.FOLLOWINGS = v1.new("followings", 1)
v1.PREMIUM = v1.new("premiumfeatures", 1)
v1.BLOG = "https://blog.roblox.com"
v1.CORP = if not v3 then "https://corp.roblox.com" else "https://roblox.qq.com"
v1.USERMODERATION = v1.new("usermoderation")
v1.ACCOUNTINFORMATION = v1.new("accountinformation", 1)
v1.ACCOUNTSETTINGS = v1.new("accountsettings")
v1.BADGES = v1.new("badges", 1)
v1.INVENTORY = v1.new("inventory", 1)
v1.CATALOG = v1.new("catalog", 1)
v1.AVATAR = v1.new("avatar", 1)
v1.MOBILENAV = "roblox://navigation"
v1.APPSFLYER = "https://ro.blox.com"

return v1