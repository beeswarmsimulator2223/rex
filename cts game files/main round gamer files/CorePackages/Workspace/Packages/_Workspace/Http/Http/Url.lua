-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Http.Http.Url
-- Decompile time: 11.66 ms

local ContentProvider = game:GetService("ContentProvider")

local function parseBaseUrlInformation() -- Line: 12; upvalues: ContentProvider (val)
    local v1
    local BaseUrl = ContentProvider.BaseUrl

    if BaseUrl:sub(#BaseUrl) ~= "/" then
        BaseUrl = BaseUrl .. "/"
    end

    _, v1 = BaseUrl:find("://")
    local v2, v3 = BaseUrl:find("%.", v1 + 1)

    return BaseUrl, (BaseUrl:sub(v1 + 1, v2 - 1)), (BaseUrl:sub(v3 + 1))
end

local function preventTableModification(a1, a2, a3) -- Line: 34
    error("Attempt to modify read-only table")
end

local function createReadOnlyTable(a1) -- Line: 37; upvalues: preventTableModification (val)
    return (setmetatable(
        {},
        {__metatable = false, __index = a1, __newindex = preventTableModification}
    ))
end

local v1, v2, v3 = parseBaseUrlInformation()
local v4 = string.format("https://api.%s", v3)
local v5 = string.format("https://apis.%s", v3)
local v6 = string.format("https://auth.%s", v3)
local v7 = string.format("https://accountsettings.%s", v3)
local v8 = string.format("https://avatar.%s", v3)
local v9 = string.format("https://catalog.%s", v3)
local v10 = string.format("https://create.%s", v3)
local v11 = string.format("https://inventory.%s", v3)
local v12 = string.format("https://chat.%sv2", v3)
local v13 = string.format("https://friends.%sv1", v3)
local v14 = string.format("https://users.%sv1", v3)
local v15 = string.format("https://assetgame.%s", v3)
local v16 = string.format("https://games.%s", v3)
local v17 = string.format("https://groups.%s", v3)
local v18 = string.format("https://notifications.%s", v3)
local v19 = string.format("https://presence.%sv1", v3)
local v20 = string.format("https://realtime.%s", v3)
local v21 = string.format("https://web.%s", v3)
local v22 = string.format("https://www.%s", v3)
local v23 = string.format("https://ads.%s", v3)
local v24 = string.format("https://adconfiguration.%s", v3)
local v25 = string.format("https://followings.%s", v3)
local v26 = string.format("https://economy.%s", v3)
local v27 = string.format("https://thumbnails.%s", v3)
local v28 = string.format("https://thumbnailsdelivery.%s", v3)
local v29 = string.format("https://accountsettings.%s", v3)
local v30 = string.format("https://premiumfeatures.%s", v3)
local v31 = string.format("https://locale.%s", v3)
local v32 = string.format("https://badges.%s", v3)
local v33 = string.format("https://metrics.%sv1", v3)
local v34 = string.format("https://apis.rcs.%s", v3)
local v35 = string.format("https://discussions.%s", v3)
local v36 = string.format("https://contacts.%s", v3)
local v37 = string.format("https://search.%s", v3)
local v38 = string.format("https://static.%s", v3)
local v39 = string.format("https://gamesearchuitreatments.api.%s", v3)
local v40 = string.format("https://gameinternationalization.%s", v3)
local v41 = string.format("https://economycreatorstats.%s", v3)
local v42 = string.format("https://usermoderation.%s", v3)
local v43 = string.gsub(v1, "http://", "https://")
local v44 = string.format("https://voice.%s", v3)
local v45 = string.format("https://translations.%s", v3)
local v46 = string.format("https://twostepverification.%s", v3)
local v47 = string.format("https://privatemessages.%sv1", v3)
local v48 = v38

if v3 == "roblox.com/" then
    v48 = string.gsub(v48, v3, "rbxcdn.com/")
end

return (setmetatable(
    {},
    {
        __metatable = false,
        __index = {
            DOMAIN = v3,
            PREFIX = v2,
            BASE_URL = v43,
            BASE_URL_SECURE = v43,
            API_URL = v4,
            APIS_URL = v5,
            AUTH_URL = v6,
            ACCOUNT_SETTINGS_URL = v7,
            AVATAR_URL = v8,
            CATALOG_URL = v9,
            CREATOR_HUB_URL = v10,
            INVENTORY_URL = v11,
            GAME_URL = v16,
            GAME_ASSET_URL = v15,
            GROUPS_URL = v17,
            CHAT_URL = v12,
            FRIEND_URL = v13,
            USERS_URL = v14,
            PRESENCE_URL = v19,
            NOTIFICATION_URL = v18,
            REALTIME_URL = v20,
            WEB_URL = v21,
            WWW_URL = v22,
            ADS_URL = v23,
            AD_CONFIGURATION_URL = v24,
            SEARCH_URL = v37,
            GAME_SEARCH_UI_TREATMENTS = v39,
            GAME_INTERNATIONALIZATION_URL = v40,
            FOLLOWINGS_URL = v25,
            ECONOMY_URL = v26,
            THUMBNAILS_URL = v27,
            THUMBNAILSDELIVERY_URL = v28,
            BADGES_URL = v32,
            ACCOUNT_SETTINGS = v29,
            PREMIUM_FEATURES = v30,
            LOCALE = v31,
            METRICS_URL = v33,
            APIS_RCS_URL = v34,
            DISCUSSIONS_URL = v35,
            CONTACTS_URL = v36,
            STATIC_URL = v38,
            STATIC_CDN_URL = v48,
            BLOG_URL = "https://blog.roblox.com/",
            CORP_URL = "https://corp.roblox.com/",
            STORE_URL = "https://www.amazon.com/roblox",
            ECNOMY_CREATOR_STATS = v41,
            USER_MODERATION_URL = v42,
            VOICE_URL = v44,
            TRANSLATIONS_URL = v45,
            TWOSTEPVERIFICATION_URL = v46,
            PRIVATEMESSAGES_URL = v47,
            getUserProfileUrl = function(a1, a2) -- Line: 155
                return string.format("%susers/%s/profile", a1.BASE_URL, a2)
            end,
            getUserFriendsUrl = function(a1, a2) -- Line: 159
                return string.format("%susers/%s/friends", a1.BASE_URL, a2)
            end,
            getUserInventoryUrl = function(a1, a2) -- Line: 163
                return string.format("%susers/%s/inventory", a1.BASE_URL, a2)
            end,
            getPlaceDefaultThumbnailUrl = function(a1, a2, a3, a4) -- Line: 167
                return string.format("%sThumbs/Asset.ashx?width=%d&height=%d&assetId=%s&ignorePlaceMediaItems=true", a1.BASE_URL, a3, a4, (tostring(a2)))
            end,
            isVanitySite = function(a1) -- Line: 177
                return a1.PREFIX ~= "www"
            end,
            makeQueryString = function(a1, a2) -- Line: 182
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
            stripHttpsAndTrailingSlash = function(a1) -- Line: 205; types: a1: string
                return (string.gsub(string.gsub(a1, "^https://", ""), "/*$", ""))
            end,
        },
        __newindex = preventTableModification,
    }
))