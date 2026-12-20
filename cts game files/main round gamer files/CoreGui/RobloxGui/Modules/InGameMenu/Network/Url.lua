-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Network.Url
-- Decompile time: 5.37 ms

local ContentProvider = game:GetService("ContentProvider")

local function parseBaseUrlInformation() -- Line: 11; upvalues: ContentProvider (val)
    local v1
    local BaseUrl = ContentProvider.BaseUrl

    if BaseUrl:sub(#BaseUrl) ~= "/" then
        BaseUrl = BaseUrl .. "/"
    end

    _, v1 = BaseUrl:find("://")
    local v2, v3 = BaseUrl:find("%.", v1 + 1)

    return BaseUrl, (BaseUrl:sub(v1 + 1, v2 - 1)), (BaseUrl:sub(v3 + 1))
end

local function preventTableModification(a1, a2, a3) -- Line: 33
    error("Attempt to modify read-only table")
end

local function createReadOnlyTable(a1) -- Line: 36; upvalues: preventTableModification (val)
    return (setmetatable(
        {},
        {__metatable = false, __index = a1, __newindex = preventTableModification}
    ))
end

local v1, v2, v3 = parseBaseUrlInformation()

return (setmetatable(
    {},
    {
        __metatable = false,
        __index = {
            DOMAIN = v3,
            PREFIX = v2,
            BASE_URL = v1,
            BASE_URL_SECURE = string.gsub(v1, "http://", "https://"),
            API_URL = string.format("https://api.%s", v3),
            APIS_URL = string.format("https://apis.%s", v3),
            AUTH_URL = string.format("https://auth.%s", v3),
            ACCOUNT_SETTINGS_URL = string.format("https://accountsettings.%s", v3),
            AVATAR_URL = string.format("https://avatar.%s", v3),
            CATALOG_URL = string.format("https://catalog.%s", v3),
            CREATOR_HUB_URL = string.format("https://create.%s", v3),
            GAME_URL = string.format("https://games.%s", v3),
            GAME_ASSET_URL = string.format("https://assetgame.%s", v3),
            CHAT_URL = string.format("https://chat.%sv2", v3),
            FRIEND_URL = string.format("https://friends.%sv1", v3),
            PRESENCE_URL = string.format("https://presence.%sv1", v3),
            NOTIFICATION_URL = string.format("https://notifications.%s", v3),
            REALTIME_URL = string.format("https://realtime.%s", v3),
            WEB_URL = string.format("https://web.%s", v3),
            WWW_URL = string.format("https://www.%s", v3),
            ADS_URL = string.format("https://ads.%s", v3),
            FOLLOWINGS_URL = string.format("https://followings.%s", v3),
            ECONOMY_URL = string.format("https://economy.%s", v3),
            THUMBNAILS_URL = string.format("https://thumbnails.%s", v3),
            BADGES_URL = string.format("https://badges.%s", v3),
            ACCOUNT_SETTINGS = string.format("https://accountsettings.%s", v3),
            PREMIUM_FEATURES = string.format("https://premiumfeatures.%s", v3),
            LOCALE = string.format("https://locale.%s", v3),
            METRICS_URL = string.format("https://metrics.%sv1", v3),
            APIS_RCS_URL = string.format("https://apis.rcs.%s", v3),
            DISCUSSIONS_URL = string.format("https://discussions.%s", v3),
            BLOG_URL = "https://blog.roblox.com/",
            CORP_URL = "https://corp.roblox.com/",
            GAME_I18N_URL = string.format("https://gameinternationalization.%s", v3),
            getUserProfileUrl = function(a1, a2) -- Line: 117
                return string.format("%susers/%s/profile", a1.BASE_URL, a2)
            end,
            getUserFriendsUrl = function(a1, a2) -- Line: 121
                return string.format("%susers/%s/friends", a1.BASE_URL, a2)
            end,
            getUserInventoryUrl = function(a1, a2) -- Line: 125
                return string.format("%susers/%s/inventory", a1.BASE_URL, a2)
            end,
            getPlaceDefaultThumbnailUrl = function(a1, a2, a3, a4) -- Line: 129
                return string.format("%sThumbs/Asset.ashx?width=%d&height=%d&assetId=%s&ignorePlaceMediaItems=true", a1.BASE_URL, a3, a4, (tostring(a2)))
            end,
            isVanitySite = function(a1) -- Line: 138
                return a1.PREFIX ~= "www"
            end,
            makeQueryString = function(a1, a2) -- Line: 143
                local v1, v2, v3
                local v4 = {}

                for k, v in pairs(a2) do
                    if v ~= nil then
                        if type(v) ~= "table" then
                            v1 = tostring(v)
                            table.insert(v4, k .. "=" .. v1)
                        else
                            v3 = #v

                            for i = 1, v3 do
                                v2 = v[i]
                                table.insert(v4, k .. "=" .. v2)
                            end
                        end
                    end
                end

                return table.concat(v4, "&")
            end,
        },
        __newindex = preventTableModification,
    }
))