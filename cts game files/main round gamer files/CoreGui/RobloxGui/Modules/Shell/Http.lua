-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Shell.Http
-- Decompile time: 49.68 ms

local HttpService = game:GetService("HttpService")
local HttpRbxApiService = game:GetService("HttpRbxApiService")
local CorePackages = game:GetService("CorePackages")
local Modules = game:GetService("CoreGui").RobloxGui.Modules
local Utility = require(Modules.Shell.Utility)
local Url = require(CorePackages.Workspace.Packages.Http).Url
local v1 = {}
local u53 = string.gsub(string.gsub(game:GetService("ContentProvider").BaseUrl:lower(), "/m.", "/www."), "http://", "https://")
local v2 = string.gsub(u53, "https://www.", "https://assetgame.")

string.gsub(u53, "https://www.", "https://accountsettings.")

v1.BaseUrl = u53
v1.AssetGameBaseUrl = v2
local GetFStringAppLocationForAppPresence = require(Modules.Shell.Flags.GetFStringAppLocationForAppPresence)

local function decodeJSON(a1) -- Line: 47; upvalues: HttpService (val)
    if a1 ~= nil and #a1 ~= 0 then
        local success, err = pcall(function() -- Line: 52; upvalues: HttpService (upval), a1 (val)
            return HttpService:JSONDecode(a1)
        end)

        if not success then
            return nil
        end

        return err
    end

    return nil
end

local function rbxGetAsync(a1, a2) -- Line: 62; upvalues: HttpService (val)
    local success, err = pcall(function() -- Line: 63; upvalues: a1 (val)
        return game:HttpGetAsync(a1)
    end)

    if not success then
        return nil
    end

    if a2 then
        return err
    end

    if err ~= nil and #err ~= 0 then
        local success_2, err_2 = pcall(function() -- Line: 52; upvalues: HttpService (upval), err (val)
            return HttpService:JSONDecode(err)
        end)

        if not success_2 then
            return nil
        end

        return err_2
    end

    return nil
end

local function rbxPostAsync(a1, a2, a3) -- Line: 77; upvalues: HttpService (val)
    local success, err = pcall(function() -- Line: 78; upvalues: a1 (val), a2 (val), a3 (val)
        return game:HttpPostAsync(a1, a2, a3)
    end)

    if not success then
        return nil
    end

    if err ~= nil and #err ~= 0 then
        local success_2, err_2 = pcall(function() -- Line: 52; upvalues: HttpService (upval), err (val)
            return HttpService:JSONDecode(err)
        end)

        if not success_2 then
            return nil
        end

        return err_2
    end

    return nil
end

local function rbxApiGetAsync(a1) -- Line: 89; upvalues: HttpRbxApiService (val), HttpService (val)
    local success, err = pcall(function() -- Line: 90; upvalues: HttpRbxApiService (upval), a1 (val)
        return HttpRbxApiService:GetAsync(a1)
    end)

    if not success then
        return nil
    end

    if err ~= nil and #err ~= 0 then
        local success_2, err_2 = pcall(function() -- Line: 52; upvalues: HttpService (upval), err (val)
            return HttpService:JSONDecode(err)
        end)

        if not success_2 then
            return nil
        end

        return err_2
    end

    return nil
end

local function rbxApiPostAsync(a1, a2, a3, a4) -- Line: 101; upvalues: HttpRbxApiService (val), HttpService (val)
    local success, err = pcall(function()
        -- Line: 102
        -- upvalues: HttpRbxApiService (upval), a1 (val), a2 (val), a3 (val), a4 (val)
        return HttpRbxApiService:PostAsync(a1, a2, a3, a4)
    end)

    if not success then
        return nil
    end

    if err ~= nil and #err ~= 0 then
        local success_2, err_2 = pcall(function() -- Line: 52; upvalues: HttpService (upval), err (val)
            return HttpService:JSONDecode(err)
        end)

        if not success_2 then
            return nil
        end

        return err_2
    end

    return nil
end

local function rbxApiPostAsyncFullUrl(a1, a2, a3, a4)
    -- Line: 113
    -- upvalues: HttpRbxApiService (val), HttpService (val)
    local success, err = pcall(function()
        -- Line: 114
        -- upvalues: HttpRbxApiService (upval), a1 (val), a2 (val), a3 (val), a4 (val)
        return HttpRbxApiService:PostAsyncFullUrl(a1, a2, a3, a4)
    end)

    if not success then
        return nil
    end

    if err ~= nil and #err ~= 0 then
        local success_2, err_2 = pcall(function() -- Line: 52; upvalues: HttpService (upval), err (val)
            return HttpService:JSONDecode(err)
        end)

        if not success_2 then
            return nil
        end

        return err_2
    end

    return nil
end

local function rbxRequestInternal(a1) -- Line: 125; upvalues: Utility (val), HttpService (val)
    local u1 = nil
    local u4 = Utility.Signal()

    ;(HttpService:RequestInternal(a1)):Start(function(a1, a2)
        -- Line: 130
        -- upvalues: u1 (ref), HttpService (upval), u4 (val)
        if a1
            and a2.StatusCode ~= 401
            and not (a2.StatusCode < 200)
            and not (400 <= a2.StatusCode) then
            local v1
            local Body = a2.Body

            if Body == nil then
                v1 = nil
            elseif #Body ~= 0 then
                local success, err = pcall(function() -- Line: 52; upvalues: HttpService (upval), Body (val)
                    return HttpService:JSONDecode(Body)
                end)
                v1 = if success then err else nil
            else
                v1 = nil
            end

            u1 = v1
        end

        u4:fire()
    end)

    u4:wait()

    return u1
end

local function buildServiceUrl(a1) -- Line: 145; upvalues: u53 (ref)
    return string.gsub(u53, "https://www.", "https://" .. a1 .. ".")
end

local function isStringNilOrEmpty(a1) -- Line: 149
    local v1 = true

    if a1 ~= nil then
        v1 = #a1 == 0
    end

    return v1
end

function v1.GetCuratedSortAsync(a1, a2) -- Line: 192; upvalues: u53 (ref), HttpService (val)
    local u7 = string.format("%sgames/set?GameSetTargetId=%d&MaxRows=%d", u53, a1, a2)
    local success, err = pcall(function() -- Line: 63; upvalues: u7 (val)
        return game:HttpGetAsync(u7)
    end)

    if not success then
        return nil
    end

    if err ~= nil and #err ~= 0 then
        local success_2, err_2 = pcall(function() -- Line: 52; upvalues: HttpService (upval), err (val)
            return HttpService:JSONDecode(err)
        end)

        if not success_2 then
            return nil
        end

        return err_2
    end

    return nil
end

function v1.GetCuratedSortByUrlAsync(a1) -- Line: 200; upvalues: HttpService (val)
    local success, err = pcall(function() -- Line: 63; upvalues: a1 (val)
        return game:HttpGetAsync(a1)
    end)

    if not success then
        return nil
    end

    if err ~= nil and #err ~= 0 then
        local success_2, err_2 = pcall(function() -- Line: 52; upvalues: HttpService (upval), err (val)
            return HttpService:JSONDecode(err)
        end)

        if not success_2 then
            return nil
        end

        return err_2
    end

    return nil
end

function v1.GetUserPlacesAsync(a1, a2, a3) -- Line: 234; upvalues: u53 (ref), HttpService (val)
    local u9 = string.format("%sgames/list-users-games-json?userid=%d&startIndex=%d&pageSize=%d", u53, a3, a1, a2)
    local success, err = pcall(function() -- Line: 63; upvalues: u9 (val)
        return game:HttpGetAsync(u9)
    end)

    if not success then
        return nil
    end

    if err ~= nil and #err ~= 0 then
        local success_2, err_2 = pcall(function() -- Line: 52; upvalues: HttpService (upval), err (val)
            return HttpService:JSONDecode(err)
        end)

        if not success_2 then
            return nil
        end

        return err_2
    end

    return nil
end

function v1.SearchGamesAsync(a1, a2, a3) -- Line: 242; upvalues: u53 (ref), HttpService (val)
    local u13 = string.format("%sgames/list-json?keyword=%s&StartRows=%d&MaxRows=%d&filterByDeviceType=true", u53, HttpService:UrlEncode(a3), a1, a2)
    local success, err = pcall(function() -- Line: 63; upvalues: u13 (val)
        return game:HttpGetAsync(u13)
    end)

    if not success then
        return nil
    end

    if err ~= nil and #err ~= 0 then
        local success_2, err_2 = pcall(function() -- Line: 52; upvalues: HttpService (upval), err (val)
            return HttpService:JSONDecode(err)
        end)

        if not success_2 then
            return nil
        end

        return err_2
    end

    return nil
end

function v1.GetGamesAsync(a1) -- Line: 305; upvalues: u53 (ref), HttpService (val)
    local u11 = (string.gsub(u53, "https://www.", "https://games."))
        .. "v1/games?universeIds=" .. table.concat(a1, ",")
    local success, err = pcall(function() -- Line: 63; upvalues: u11 (val)
        return game:HttpGetAsync(u11)
    end)

    if not success then
        return nil
    end

    if err ~= nil and #err ~= 0 then
        local success_2, err_2 = pcall(function() -- Line: 52; upvalues: HttpService (upval), err (val)
            return HttpService:JSONDecode(err)
        end)

        if not success_2 then
            return nil
        end

        return err_2
    end

    return nil
end

function v1.PostExperienceGuidelines(a1)
    -- Line: 343
    -- upvalues: buildServiceUrl (val), HttpService (val), Utility (val)
    local v1 = {
        Method = "POST",
        Url = string.format("%sexperience-guidelines-api/experience-guidelines/get-age-recommendation", buildServiceUrl("apis")),
        Body = HttpService:JSONEncode({universeId = a1}),
        Headers = {["Content-Type"] = "application/json", Accept = "application/json"},
    }
    local u16 = nil
    local u19 = Utility.Signal()

    ;(HttpService:RequestInternal(v1)):Start(function(a1, a2)
        -- Line: 130
        -- upvalues: u16 (ref), HttpService (upval), u19 (val)
        if a1
            and a2.StatusCode ~= 401
            and not (a2.StatusCode < 200)
            and not (400 <= a2.StatusCode) then
            local v1
            local Body = a2.Body

            if Body == nil then
                v1 = nil
            elseif #Body ~= 0 then
                local success, err = pcall(function() -- Line: 52; upvalues: HttpService (upval), Body (val)
                    return HttpService:JSONDecode(Body)
                end)
                v1 = if success then err else nil
            else
                v1 = nil
            end

            u16 = v1
        end

        u19:fire()
    end)

    u19:wait()

    return u16
end

function v1.GetGameIconIdAsync(a1) -- Line: 369; upvalues: u53 (ref), HttpService (val)
    local u6 = u53 .. "places/icons/json?placeId=" .. tostring(a1)
    local success, err = pcall(function() -- Line: 63; upvalues: u6 (val)
        return game:HttpGetAsync(u6)
    end)

    if not success then
        return nil
    end

    if err ~= nil and #err ~= 0 then
        local success_2, err_2 = pcall(function() -- Line: 52; upvalues: HttpService (upval), err (val)
            return HttpService:JSONDecode(err)
        end)

        if not success_2 then
            return nil
        end

        return err_2
    end

    return nil
end

function v1.GetGameVotesAsync(a1) -- Line: 388; upvalues: u53 (ref), HttpService (val)
    local u6 = u53 .. "PlaceItem/GameDetailsVotingPanelJson?placeId=" .. tostring(a1)
    local success, err = pcall(function() -- Line: 63; upvalues: u6 (val)
        return game:HttpGetAsync(u6)
    end)

    if not success then
        return nil
    end

    if err ~= nil and #err ~= 0 then
        local success_2, err_2 = pcall(function() -- Line: 52; upvalues: HttpService (upval), err (val)
            return HttpService:JSONDecode(err)
        end)

        if not success_2 then
            return nil
        end

        return err_2
    end

    return nil
end

function v1.GetRecommendedGamesAsync(a1) -- Line: 415; upvalues: u53 (ref), HttpService (val)
    local u6 = u53 .. "Games/GetRecommendedGamesJson?currentPlaceId=" .. tostring(a1)
    local success, err = pcall(function() -- Line: 63; upvalues: u6 (val)
        return game:HttpGetAsync(u6)
    end)

    if not success then
        return nil
    end

    if err ~= nil and #err ~= 0 then
        local success_2, err_2 = pcall(function() -- Line: 52; upvalues: HttpService (upval), err (val)
            return HttpService:JSONDecode(err)
        end)

        if not success_2 then
            return nil
        end

        return err_2
    end

    return nil
end

function v1.GetGameThumbnailsAsync(a1) -- Line: 444; upvalues: u53 (ref), HttpService (val)
    local u6 = u53 .. "thumbnail/place-thumbnails?placeId=" .. tostring(a1)
    local success, err = pcall(function() -- Line: 63; upvalues: u6 (val)
        return game:HttpGetAsync(u6)
    end)

    if not success then
        return nil
    end

    if err ~= nil and #err ~= 0 then
        local success_2, err_2 = pcall(function() -- Line: 52; upvalues: HttpService (upval), err (val)
            return HttpService:JSONDecode(err)
        end)

        if not success_2 then
            return nil
        end

        return err_2
    end

    return nil
end

function v1.GetBadgesForUniverseAsync(a1, a2) -- Line: 476; upvalues: u53 (ref), HttpService (val)
    local u17 = string.format("%sv1/universes/%d/badges?sortOrder=Asc&limit=100", string.gsub(u53, "https://www.", "https://badges."), a1)

    if a2 then
        u17 = string.format(u17 .. "&cursor=%s", a2)
    end

    local success, err = pcall(function() -- Line: 63; upvalues: u17 (val)
        return game:HttpGetAsync(u17)
    end)

    if not success then
        return nil
    end

    if err ~= nil and #err ~= 0 then
        local success_2, err_2 = pcall(function() -- Line: 52; upvalues: HttpService (upval), err (val)
            return HttpService:JSONDecode(err)
        end)

        if not success_2 then
            return nil
        end

        return err_2
    end

    return nil
end

function v1.GetUserAwardedBadgesAsync(a1, a2) -- Line: 497; upvalues: u53 (ref), HttpService (val)
    local v1 = table.concat(a2, ",")
    local u15 = string.format("%sv1/users/%d/badges/awarded-dates?badgeIds=%s", string.gsub(u53, "https://www.", "https://badges."), a1, v1)
    local success, err = pcall(function() -- Line: 63; upvalues: u15 (val)
        return game:HttpGetAsync(u15)
    end)

    if not success then
        return nil
    end

    if err ~= nil and #err ~= 0 then
        local success_2, err_2 = pcall(function() -- Line: 52; upvalues: HttpService (upval), err (val)
            return HttpService:JSONDecode(err)
        end)

        if not success_2 then
            return nil
        end

        return err_2
    end

    return nil
end

function v1.PostFavoriteToggleAsync(a1) -- Line: 510; upvalues: u53 (ref), HttpService (val)
    local u6 = u53 .. "favorite/toggle?assetID=" .. tostring(a1)
    local u7 = "favoriteToggle"
    local u8 = nil
    local success, err = pcall(function() -- Line: 78; upvalues: u6 (val), u7 (val), u8 (val)
        return game:HttpPostAsync(u6, u7, u8)
    end)

    if not success then
        return nil
    end

    if err ~= nil and #err ~= 0 then
        local success_2, err_2 = pcall(function() -- Line: 52; upvalues: HttpService (upval), err (val)
            return HttpService:JSONDecode(err)
        end)

        if not success_2 then
            return nil
        end

        return err_2
    end

    return nil
end

function v1.PostGameVoteAsync(a1, a2) -- Line: 531; upvalues: u53 (ref), HttpService (val)
    local u11 = u53 .. "voting/vote?assetId=" .. (tostring(a1)) .. "&vote=" .. tostring(a2)
    local u12 = "vote"
    local u13 = nil
    local success, err = pcall(function() -- Line: 78; upvalues: u11 (val), u12 (val), u13 (val)
        return game:HttpPostAsync(u11, u12, u13)
    end)

    if not success then
        return nil
    end

    if err ~= nil and #err ~= 0 then
        local success_2, err_2 = pcall(function() -- Line: 52; upvalues: HttpService (upval), err (val)
            return HttpService:JSONDecode(err)
        end)

        if not success_2 then
            return nil
        end

        return err_2
    end

    return nil
end

function v1.RegisterAppPresence()
    -- Line: 542
    -- upvalues: buildServiceUrl (val), GetFStringAppLocationForAppPresence (val), HttpService (val)
    local u5 = string.format("%s/v1/presence/register-app-presence", buildServiceUrl("presence"))
    local v1 = {location = GetFStringAppLocationForAppPresence()}
    local u14 = (HttpService:JSONEncode(v1))
    local u15 = nil
    local success, err = pcall(function() -- Line: 78; upvalues: u5 (val), u14 (val), u15 (val)
        return game:HttpPostAsync(u5, u14, u15)
    end)

    if not success then
        return nil
    end

    if err ~= nil and #err ~= 0 then
        local success_2, err_2 = pcall(function() -- Line: 52; upvalues: HttpService (upval), err (val)
            return HttpService:JSONDecode(err)
        end)

        if not success_2 then
            return nil
        end

        return err_2
    end

    return nil
end

function v1.GetCrossplayEnabledStatusAsync()
    -- Line: 565
    -- upvalues: buildServiceUrl (val), Utility (val), HttpService (val)
    local v1 = {
        Method = "GET",
        Url = string.format("%suser-settings-api/v1/user-settings?requestedUserSettings=xboxCrossPlayStatusIsEnabled", buildServiceUrl("apis")),
    }
    local u7 = nil
    local u10 = Utility.Signal()

    ;(HttpService:RequestInternal(v1)):Start(function(a1, a2)
        -- Line: 130
        -- upvalues: u7 (ref), HttpService (upval), u10 (val)
        if a1
            and a2.StatusCode ~= 401
            and not (a2.StatusCode < 200)
            and not (400 <= a2.StatusCode) then
            local v1
            local Body = a2.Body

            if Body == nil then
                v1 = nil
            elseif #Body ~= 0 then
                local success, err = pcall(function() -- Line: 52; upvalues: HttpService (upval), Body (val)
                    return HttpService:JSONDecode(Body)
                end)
                v1 = if success then err else nil
            else
                v1 = nil
            end

            u7 = v1
        end

        u10:fire()
    end)

    u10:wait()

    return u7
end

function v1.PostCrossplayStatusAsync(a1)
    -- Line: 578
    -- upvalues: buildServiceUrl (val), HttpService (val), Utility (val)
    local v1 = {
        Method = "POST",
        Url = string.format("%suser-settings-api/v1/user-settings", buildServiceUrl("apis")),
        Body = HttpService:JSONEncode({xboxCrossPlayStatusIsEnabled = a1}),
        Headers = {["Content-Type"] = "application/json", Accept = "application/json"},
    }
    local u16 = nil
    local u19 = Utility.Signal()

    ;(HttpService:RequestInternal(v1)):Start(function(a1, a2)
        -- Line: 130
        -- upvalues: u16 (ref), HttpService (upval), u19 (val)
        if a1
            and a2.StatusCode ~= 401
            and not (a2.StatusCode < 200)
            and not (400 <= a2.StatusCode) then
            local v1
            local Body = a2.Body

            if Body == nil then
                v1 = nil
            elseif #Body ~= 0 then
                local success, err = pcall(function() -- Line: 52; upvalues: HttpService (upval), Body (val)
                    return HttpService:JSONDecode(Body)
                end)
                v1 = if success then err else nil
            else
                v1 = nil
            end

            u16 = v1
        end

        u19:fire()
    end)

    u19:wait()

    return u16
end

function v1.GetRecommendedUsersndsAsync() -- Line: 604; upvalues: buildServiceUrl (val), HttpService (val)
    local u5 = string.format("%s/v1/recommended-users", buildServiceUrl("friends"))
    local success, err = pcall(function() -- Line: 63; upvalues: u5 (val)
        return game:HttpGetAsync(u5)
    end)

    if not success then
        return nil
    end

    if err ~= nil and #err ~= 0 then
        local success_2, err_2 = pcall(function() -- Line: 52; upvalues: HttpService (upval), err (val)
            return HttpService:JSONDecode(err)
        end)

        if not success_2 then
            return nil
        end

        return err_2
    end

    return nil
end

function v1.GetUsersPresenceAsync(a1) -- Line: 626; upvalues: HttpService (val), buildServiceUrl (val)
    local u7 = HttpService:JSONEncode({userIds = a1})
    local u13 = string.format("%s/v1/presence/users", buildServiceUrl("presence"))
    local u14 = nil
    local success, err = pcall(function() -- Line: 78; upvalues: u13 (val), u7 (val), u14 (val)
        return game:HttpPostAsync(u13, u7, u14)
    end)

    if not success then
        return nil
    end

    if err ~= nil and #err ~= 0 then
        local success_2, err_2 = pcall(function() -- Line: 52; upvalues: HttpService (upval), err (val)
            return HttpService:JSONDecode(err)
        end)

        if not success_2 then
            return nil
        end

        return err_2
    end

    return nil
end

function v1.GetPlatformUserBalanceAsync() -- Line: 644; upvalues: buildServiceUrl (val), HttpService (val)
    local u5 = string.format("%sv1/user/currency", buildServiceUrl("economy"))
    local success, err = pcall(function() -- Line: 63; upvalues: u5 (val)
        return game:HttpGetAsync(u5)
    end)

    if not success then
        return nil
    end

    if err ~= nil and #err ~= 0 then
        local success_2, err_2 = pcall(function() -- Line: 52; upvalues: HttpService (upval), err (val)
            return HttpService:JSONDecode(err)
        end)

        if not success_2 then
            return nil
        end

        return err_2
    end

    return nil
end

function v1.GetTotalUserBalanceAsync() -- Line: 655; upvalues: buildServiceUrl (val), HttpService (val)
    local u5 = string.format("%sv1/user/currency", buildServiceUrl("economy"))
    local success, err = pcall(function() -- Line: 63; upvalues: u5 (val)
        return game:HttpGetAsync(u5)
    end)

    if not success then
        return nil
    end

    if err ~= nil and #err ~= 0 then
        local success_2, err_2 = pcall(function() -- Line: 52; upvalues: HttpService (upval), err (val)
            return HttpService:JSONDecode(err)
        end)

        if not success_2 then
            return nil
        end

        return err_2
    end

    return nil
end

function v1.GetUserOwnedPackagesAsync(a1, a2) -- Line: 747; upvalues: u53 (ref), HttpService (val)
    local u16 = u53
        .. "users/inventory/list-json?userId="
            .. (tostring(a1))
                .. "&assetTypeId=" .. (tostring(32)) .. "&pageNumber=" .. tostring(a2 or 1)
    local success, err = pcall(function() -- Line: 63; upvalues: u16 (val)
        return game:HttpGetAsync(u16)
    end)

    if not success then
        return nil
    end

    if err ~= nil and #err ~= 0 then
        local success_2, err_2 = pcall(function() -- Line: 52; upvalues: HttpService (upval), err (val)
            return HttpService:JSONDecode(err)
        end)

        if not success_2 then
            return nil
        end

        return err_2
    end

    return nil
end

function v1.GetCurrentlyWearingAsync(a1) -- Line: 763; upvalues: u53 (ref), HttpService (val)
    local u9 = string.format("%s/v1/users/%d/currently-wearing", string.gsub(u53, "https://www.", "https://avatar."), a1)
    local success, err = pcall(function() -- Line: 63; upvalues: u9 (val)
        return game:HttpGetAsync(u9)
    end)

    if not success then
        return nil
    end

    if err ~= nil and #err ~= 0 then
        local success_2, err_2 = pcall(function() -- Line: 52; upvalues: HttpService (upval), err (val)
            return HttpService:JSONDecode(err)
        end)

        if not success_2 then
            return nil
        end

        return err_2
    end

    return nil
end

function v1.SetWearingAssetsAsync(a1) -- Line: 791; upvalues: HttpService (val), buildServiceUrl (val), Utility (val)
    local v1 = HttpService:JSONEncode({assetIds = a1})
    local v2 = {
        Method = "POST",
        Url = string.format("%s/v1/avatar/set-wearing-assets", buildServiceUrl("avatar")),
        Body = v1,
        Headers = {["Content-Type"] = "application/json"},
    }
    local u17 = nil
    local u20 = Utility.Signal()

    ;(HttpService:RequestInternal(v2)):Start(function(a1, a2)
        -- Line: 130
        -- upvalues: u17 (ref), HttpService (upval), u20 (val)
        if a1
            and a2.StatusCode ~= 401
            and not (a2.StatusCode < 200)
            and not (400 <= a2.StatusCode) then
            local v1
            local Body = a2.Body

            if Body == nil then
                v1 = nil
            elseif #Body ~= 0 then
                local success, err = pcall(function() -- Line: 52; upvalues: HttpService (upval), Body (val)
                    return HttpService:JSONDecode(Body)
                end)
                v1 = if success then err else nil
            else
                v1 = nil
            end

            u17 = v1
        end

        u20:fire()
    end)

    u20:wait()

    return u17
end

function v1.PurchaseProductAsync(a1, a2, a3, a4) -- Line: 848; upvalues: u53 (ref), HttpService (val)
    local u12 = string.format("%s/v1/purchases/products/%d", string.gsub(u53, "https://www.", "https://economy."), a1)
    local u17 = HttpService:JSONEncode({expectedCurrency = a4, expectedPrice = a2, expectedSellerId = a3})
    local u18 = nil
    local success, err = pcall(function() -- Line: 78; upvalues: u12 (val), u17 (val), u18 (val)
        return game:HttpPostAsync(u12, u17, u18)
    end)

    if not success then
        return nil
    end

    if err ~= nil and #err ~= 0 then
        local success_2, err_2 = pcall(function() -- Line: 52; upvalues: HttpService (upval), err (val)
            return HttpService:JSONDecode(err)
        end)

        if not success_2 then
            return nil
        end

        return err_2
    end

    return nil
end

function v1.MultiGetBundleDetailsAsync(a1) -- Line: 889; upvalues: u53 (ref), HttpService (val)
    local v1 = table.concat(a1, ",")
    local u13 = string.format("%sv1/bundles/details?bundleIds=%s", string.gsub(u53, "https://www.", "https://catalog."), v1)
    local success, err = pcall(function() -- Line: 63; upvalues: u13 (val)
        return game:HttpGetAsync(u13)
    end)

    if not success then
        return nil
    end

    if err ~= nil and #err ~= 0 then
        local success_2, err_2 = pcall(function() -- Line: 52; upvalues: HttpService (upval), err (val)
            return HttpService:JSONDecode(err)
        end)

        if not success_2 then
            return nil
        end

        return err_2
    end

    return nil
end

function v1.GetUserOwnedBundlesAsync(a1, a2) -- Line: 914; upvalues: u53 (ref), HttpService (val)
    local u19 = string.format("%sv1/users/%s/bundles?sortOrder=Asc&limit=100", string.gsub(u53, "https://www.", "https://catalog."), (tostring(a1)))

    if a2 then
        u19 = string.format(u19 .. "&cursor=%s", a2)
    end

    local success, err = pcall(function() -- Line: 63; upvalues: u19 (val)
        return game:HttpGetAsync(u19)
    end)

    if not success then
        return nil
    end

    if err ~= nil and #err ~= 0 then
        local success_2, err_2 = pcall(function() -- Line: 52; upvalues: HttpService (upval), err (val)
            return HttpService:JSONDecode(err)
        end)

        if not success_2 then
            return nil
        end

        return err_2
    end

    return nil
end

function v1.GetAssetThumbnailBatchAsync(a1, a2, a3) -- Line: 938; upvalues: u53 (ref), HttpService (val)
    local u28 = string.format((string.gsub(u53, "https://www.", "https://games.")) .. "v1/games/game-thumbnails?%s&height=" .. (tostring(a3)) .. "&width=" .. tostring(a2), "imageTokens=" .. table.concat(a1, "&imageTokens="))
    local success, err = pcall(function() -- Line: 63; upvalues: u28 (val)
        return game:HttpGetAsync(u28)
    end)

    if not success then
        return nil
    end

    if err ~= nil and #err ~= 0 then
        local success_2, err_2 = pcall(function() -- Line: 52; upvalues: HttpService (upval), err (val)
            return HttpService:JSONDecode(err)
        end)

        if not success_2 then
            return nil
        end

        return err_2
    end

    return nil
end

function v1.ReportAbuseAsyncV2(a1, a2, a3, a4, a5, a6, a7, a8, a9)
    -- Line: 952
    -- upvalues: HttpService (val), Url (val), HttpRbxApiService (val)
    -- types: a1: string, a2: string, a3: string, a4: string, a5: string, a6: string, a7: string, a8: string, a9: string
    local u42 = HttpService:JSONEncode({
        tags = {
            ENTRY_POINT = {valueList = {{data = a6}}},
            SUBMITTER_USER_ID = {valueList = {{data = a1}}},
            REPORT_TARGET_USER_ID = {valueList = {{data = a3}}},
            REPORTED_ABUSE_CATEGORY = {valueList = {{data = a8}}},
            REPORTED_ABUSE_VECTOR = {valueList = {{data = a7}}},
            REPORTER_COMMENT = {valueList = {{data = a9}}},
            REPORT_TARGET_ASSET_ID = {valueList = {{data = a2}}},
            REPORT_TARGET_ASSET_NAME = {valueList = {{data = a4}}},
            REPORT_TARGET_ASSET_DESCRIPTION = {valueList = {{data = a5}}},
        },
    })
    local u46 = Url.APIS_URL .. "abuse-reporting/v2/abuse-report"

    if not u42 then
        return nil
    end

    local Default = Enum.ThrottlingPriority.Default
    local ApplicationJson = Enum.HttpContentType.ApplicationJson
    local success, err = pcall(function()
        -- Line: 114
        -- upvalues: HttpRbxApiService (upval), u46 (val), u42 (val), Default (val), ApplicationJson (val)
        return HttpRbxApiService:PostAsyncFullUrl(u46, u42, Default, ApplicationJson)
    end)

    if not success then
        return nil
    end

    if err ~= nil and #err ~= 0 then
        local success_2, err_2 = pcall(function() -- Line: 52; upvalues: HttpService (upval), err (val)
            return HttpService:JSONDecode(err)
        end)

        if not success_2 then
            return nil
        end

        return err_2
    end

    return nil
end

function v1.GetConsecutiveDaysLoggedInAsync()
    -- Line: 1035
    -- upvalues: buildServiceUrl (val), Utility (val), HttpService (val)
    local v1 = {
        Method = "GET",
        Url = string.format("%sv1/xbox/get-login-consecutive-days", buildServiceUrl("auth")),
    }
    local u7 = nil
    local u10 = Utility.Signal()

    ;(HttpService:RequestInternal(v1)):Start(function(a1, a2)
        -- Line: 130
        -- upvalues: u7 (ref), HttpService (upval), u10 (val)
        if a1
            and a2.StatusCode ~= 401
            and not (a2.StatusCode < 200)
            and not (400 <= a2.StatusCode) then
            local v1
            local Body = a2.Body

            if Body == nil then
                v1 = nil
            elseif #Body ~= 0 then
                local success, err = pcall(function() -- Line: 52; upvalues: HttpService (upval), Body (val)
                    return HttpService:JSONDecode(Body)
                end)
                v1 = if success then err else nil
            else
                v1 = nil
            end

            u7 = v1
        end

        u10:fire()
    end)

    u10:wait()

    return u7
end

function v1.IsValidUsername(a1, a2) -- Line: 1051; upvalues: u53 (ref), HttpService (val), Utility (val)
    local v1 = true

    if a1 ~= nil then
        v1 = #a1 == 0
    end

    if not v1 then
        v1 = true

        if a2 ~= nil then
            v1 = #a2 == 0
        end

        if not v1 then
            local v2 = {
                Method = "GET",
                Url = string.format("%sv2/usernames/validate?request.username=%s&request.birthday=%s", string.gsub(u53, "https://www.", "https://auth."), HttpService:UrlEncode(a1), a2),
            }
            local u31 = nil
            local u34 = Utility.Signal()

            ;(HttpService:RequestInternal(v2)):Start(function(a1, a2)
                -- Line: 130
                -- upvalues: u31 (ref), HttpService (upval), u34 (val)
                if a1
                    and a2.StatusCode ~= 401
                    and not (a2.StatusCode < 200)
                    and not (400 <= a2.StatusCode) then
                    local v1
                    local Body = a2.Body

                    if Body == nil then
                        v1 = nil
                    elseif #Body ~= 0 then
                        local success, err = pcall(function() -- Line: 52; upvalues: HttpService (upval), Body (val)
                            return HttpService:JSONDecode(Body)
                        end)
                        v1 = if success then err else nil
                    else
                        v1 = nil
                    end

                    u31 = v1
                end

                u34:fire()
            end)

            u34:wait()

            return u31
        end
    end
end

function v1.IsValidPassword(a1, a2) -- Line: 1073; upvalues: u53 (ref), HttpService (val), Utility (val)
    local v1 = true

    if a1 ~= nil then
        v1 = #a1 == 0
    end

    if not v1 then
        v1 = true

        if a2 ~= nil then
            v1 = #a2 == 0
        end

        if not v1 then
            local v2 = {
                Method = "GET",
                Url = string.format("%sv2/passwords/validate?request.username=%s&request.password=%s", string.gsub(u53, "https://www.", "https://auth."), HttpService:UrlEncode(a1), HttpService:UrlEncode(a2)),
            }
            local u35 = nil
            local u38 = Utility.Signal()

            ;(HttpService:RequestInternal(v2)):Start(function(a1, a2)
                -- Line: 130
                -- upvalues: u35 (ref), HttpService (upval), u38 (val)
                if a1
                    and a2.StatusCode ~= 401
                    and not (a2.StatusCode < 200)
                    and not (400 <= a2.StatusCode) then
                    local v1
                    local Body = a2.Body

                    if Body == nil then
                        v1 = nil
                    elseif #Body ~= 0 then
                        local success, err = pcall(function() -- Line: 52; upvalues: HttpService (upval), Body (val)
                            return HttpService:JSONDecode(Body)
                        end)
                        v1 = if success then err else nil
                    else
                        v1 = nil
                    end

                    u35 = v1
                end

                u38:fire()
            end)

            u38:wait()

            return u35
        end
    end
end

function v1.PostSponsoredGameClickAsync(a1) -- Line: 1100; upvalues: buildServiceUrl (val), HttpService (val)
    local u6 = string.format("%sv1/sponsored-games/click", buildServiceUrl("ads"))
    local u10, u11 = string.format("\"%s\"", a1)
    local success, err = pcall(function() -- Line: 78; upvalues: u6 (val), u10 (val), u11 (val)
        return game:HttpPostAsync(u6, u10, u11)
    end)

    if not success then
        return nil
    end

    if err ~= nil and #err ~= 0 then
        local success_2, err_2 = pcall(function() -- Line: 52; upvalues: HttpService (upval), err (val)
            return HttpService:JSONDecode(err)
        end)

        if not success_2 then
            return nil
        end

        return err_2
    end

    return nil
end

function v1.GetUserVoteCountFromVotingApiAsync()
    -- Line: 1117
    -- upvalues: buildServiceUrl (val), Utility (val), HttpService (val)
    local v1 = {
        Method = "GET",
        Url = string.format("%svoting-api/user/get-vote-count?targetType=Place", buildServiceUrl("apis")),
    }
    local u7 = nil
    local u10 = Utility.Signal()

    ;(HttpService:RequestInternal(v1)):Start(function(a1, a2)
        -- Line: 130
        -- upvalues: u7 (ref), HttpService (upval), u10 (val)
        if a1
            and a2.StatusCode ~= 401
            and not (a2.StatusCode < 200)
            and not (400 <= a2.StatusCode) then
            local v1
            local Body = a2.Body

            if Body == nil then
                v1 = nil
            elseif #Body ~= 0 then
                local success, err = pcall(function() -- Line: 52; upvalues: HttpService (upval), Body (val)
                    return HttpService:JSONDecode(Body)
                end)
                v1 = if success then err else nil
            else
                v1 = nil
            end

            u7 = v1
        end

        u10:fire()
    end)

    u10:wait()

    return u7
end

function v1.CreateCrossDeviceLoginCode() -- Line: 1134; upvalues: buildServiceUrl (val), HttpService (val)
    local u5 = string.format("%sauth-token-service/v1/login/create", buildServiceUrl("apis"))
    local u6 = ""
    local u7 = nil
    local success, err = pcall(function() -- Line: 78; upvalues: u5 (val), u6 (val), u7 (val)
        return game:HttpPostAsync(u5, u6, u7)
    end)

    if not success then
        return nil
    end

    if err ~= nil and #err ~= 0 then
        local success_2, err_2 = pcall(function() -- Line: 52; upvalues: HttpService (upval), err (val)
            return HttpService:JSONDecode(err)
        end)

        if not success_2 then
            return nil
        end

        return err_2
    end

    return nil
end

function v1.CheckCrossDeviceLoginStatus(a1, a2)
    -- Line: 1148
    -- upvalues: buildServiceUrl (val), HttpService (val), Utility (val)
    local v1 = {
        Method = "POST",
        Url = string.format("%sauth-token-service/v1/login/status", buildServiceUrl("apis")),
        Body = HttpService:JSONEncode({code = a1, privateKey = a2}),
        Headers = {["Content-Type"] = "application/json", Accept = "application/json"},
    }
    local u17 = nil
    local u20 = Utility.Signal()

    ;(HttpService:RequestInternal(v1)):Start(function(a1, a2)
        -- Line: 130
        -- upvalues: u17 (ref), HttpService (upval), u20 (val)
        if a1
            and a2.StatusCode ~= 401
            and not (a2.StatusCode < 200)
            and not (400 <= a2.StatusCode) then
            local v1
            local Body = a2.Body

            if Body == nil then
                v1 = nil
            elseif #Body ~= 0 then
                local success, err = pcall(function() -- Line: 52; upvalues: HttpService (upval), Body (val)
                    return HttpService:JSONDecode(Body)
                end)
                v1 = if success then err else nil
            else
                v1 = nil
            end

            u17 = v1
        end

        u20:fire()
    end)

    u20:wait()

    return u17
end

function v1.CancelCrossDeviceLogin(a1)
    -- Line: 1167
    -- upvalues: buildServiceUrl (val), HttpService (val), Utility (val)
    local v1 = {
        Method = "POST",
        Url = string.format("%sauth-token-service/v1/login/cancel", buildServiceUrl("apis")),
        Body = HttpService:JSONEncode({code = a1}),
        Headers = {["Content-Type"] = "application/json", Accept = "application/json"},
    }
    local u16 = nil
    local u19 = Utility.Signal()

    ;(HttpService:RequestInternal(v1)):Start(function(a1, a2)
        -- Line: 130
        -- upvalues: u16 (ref), HttpService (upval), u19 (val)
        if a1
            and a2.StatusCode ~= 401
            and not (a2.StatusCode < 200)
            and not (400 <= a2.StatusCode) then
            local v1
            local Body = a2.Body

            if Body == nil then
                v1 = nil
            elseif #Body ~= 0 then
                local success, err = pcall(function() -- Line: 52; upvalues: HttpService (upval), Body (val)
                    return HttpService:JSONDecode(Body)
                end)
                v1 = if success then err else nil
            else
                v1 = nil
            end

            u16 = v1
        end

        u19:fire()
    end)

    u19:wait()

    return u16
end

return v1