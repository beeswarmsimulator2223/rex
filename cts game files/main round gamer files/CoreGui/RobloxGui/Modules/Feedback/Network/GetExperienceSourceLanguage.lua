-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Feedback.Network.GetExperienceSourceLanguage
-- Decompile time: 3.71 ms

local CorePackages = game:GetService("CorePackages")
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local Url = require(CorePackages.Workspace.Packages.CoreScriptsCommon).Url
local Promise = require(CorePackages.Packages.Promise)
local Parent_2 = script.Parent.Parent
local resolveSourceLanguageName = require(Parent_2.Network.resolveSourceLanguageName)

local function requestJson(a1) -- Line: 25; upvalues: Promise (val), HttpService (val)
    return Promise.new(function(a1_2, a2) -- Line: 26; upvalues: HttpService (upval), a1 (val)
        (HttpService:RequestInternal({Method = "GET", Url = a1})):Start(function(a1, a2_2)
            -- Line: 30
            -- upvalues: a2 (val), HttpService (upval), a1_2 (val)
            if not a1 then
                a2("Connection error")
                return
            end

            if not (a2_2.StatusCode < 200) and not (400 <= a2_2.StatusCode) then
                local success, err = pcall(function() -- Line: 36; upvalues: HttpService (upval), a2_2 (val)
                    return HttpService:JSONDecode(a2_2.Body)
                end)

                if success then
                    a1_2(err)
                    return
                end

                a2("Failed to decode response body")

                return
            end

            a2("Status code: " .. tostring(a2_2.StatusCode))
        end)
    end)
end

return function()
    -- Line: 49
    -- upvalues: Players (val), Url (val), Promise (val), HttpService (val), requestJson (val)
    -- upvalues: resolveSourceLanguageName (val)
    local LocaleId = Players.LocalPlayer.LocaleId
    local u15 = string.format("%sv1/locales?displayValueLocale=%s", Url.LOCALE_URL, if not LocaleId then "" else LocaleId:gsub("-", "_"))
    local v1 = string.format("%sv1/source-language/games/%d", Url.GAME_INTERNATIONALIZATION_URL, game.GameId)

    return (Promise.all({
        Promise.new(function(a1, a2) -- Line: 26; upvalues: HttpService (upval), u15 (val)
            (HttpService:RequestInternal({Method = "GET", Url = u15})):Start(function(a1_2, a2_2)
                -- Line: 30
                -- upvalues: a2 (val), HttpService (upval), a1 (val)
                if not a1_2 then
                    a2("Connection error")
                    return
                end

                if not (a2_2.StatusCode < 200) and not (400 <= a2_2.StatusCode) then
                    local success, err = pcall(function() -- Line: 36; upvalues: HttpService (upval), a2_2 (val)
                        return HttpService:JSONDecode(a2_2.Body)
                    end)

                    if success then
                        a1(err)
                        return
                    end

                    a2("Failed to decode response body")

                    return
                end

                a2("Status code: " .. tostring(a2_2.StatusCode))
            end)
        end),
        requestJson(v1),
    })):andThen(function(a1) -- Line: 61; upvalues: resolveSourceLanguageName (upval), Promise (upval)
        local v1 = a1[1]
        local v2 = a1[2]
        local v3 = resolveSourceLanguageName(v1.data, v2.languageCode)

        if v3 == nil then
            return Promise.reject("Could not resolve source language name")
        end

        return v3
    end)
end