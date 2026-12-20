-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Feedback.Network.PostFeedback
-- Decompile time: 4.35 ms

local Parent_3 = script.Parent.Parent.Parent
local Parent_5 = script.Parent.Parent
local InGameMenu = Parent_3.InGameMenu
local Url = require(InGameMenu.Network.Url)
local Constants = require(Parent_5.Resources.Constants)
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local CorePackages = game:GetService("CorePackages")
local Promise = (require(CorePackages.Packages.InGameMenuDependencies)).Promise
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local GetFFlagEnableSendImageFeedbackToBackend = require(RobloxGui.Modules.Flags.GetFFlagEnableSendImageFeedbackToBackend)

local function request(a1, a2, a3) -- Line: 28; upvalues: HttpService (val)
    return (HttpService:RequestInternal(a1)):Start(function(a1, a2_2) -- Line: 29; upvalues: a2 (val), a3 (val)
        if a1 then
            a2()
            return
        end

        a3((tostring(a2_2.StatusMessage)))
    end)
end

return function(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 38
    -- upvalues: GetFFlagEnableSendImageFeedbackToBackend (val), Players (val), Constants (val), Url (val)
    -- upvalues: HttpService (val), Promise (val)
    local v1

    if GetFFlagEnableSendImageFeedbackToBackend() then
        local InGameTranslations = Constants.ServiceSourceType.InGameTranslations

        if a4 == "" or a4 == nil then
            a4 = "UID_" .. game.GameId
            InGameTranslations = Constants.ServiceSourceType.InGameTranslationsNoEntryId
        end

        if a1 == Constants.ContentType.Image then
            InGameTranslations = Constants.ServiceSourceType.InGameUniverseAndImageAsset
        end

        local v2 = {ContentType = a1, Value = a3}

        if a1 == Constants.ContentType.Image then
            if a3 == nil or a3 == "" then
                v2 = nil
            end
        end

        v1 = {
            LocalizationFeedback = {
                FeedbackTarget = {
                    ServiceSource = {Type = InGameTranslations, ExternalId = a4},
                    Source = {ContentType = a1, Value = a2},
                    Translation = v2,
                },
                Locale = if not Players.LocalPlayer.LocaleId then
                    ""
                else
                    Players.LocalPlayer.LocaleId:gsub("-", "_"),
                ReasonType = a7,
                Suggestion = {ContentType = Constants.ContentType.Text, Value = a5},
                Comments = a6,
            },
        }
    else
        local v3 = 1

        if a4 == "" or a4 == nil then
            a4 = "UID_" .. game.GameId
            v3 = 2
        end

        v1 = {
            LocalizationFeedback = {
                FeedbackTarget = {
                    ServiceSource = {Type = v3, ExternalId = a4},
                    Source = {ContentType = 1, Value = a2},
                    Translation = {ContentType = 1, Value = a3},
                },
                Locale = if not Players.LocalPlayer.LocaleId then
                    ""
                else
                    Players.LocalPlayer.LocaleId:gsub("-", "_"),
                ReasonType = a7,
                Suggestion = {ContentType = 1, Value = a5},
                Comments = a6,
            },
        }
    end

    local u145 = {
        Method = "POST",
        Url = string.format("%sfeedback-api/v1/feedback/create-localization", Url.APIS_URL),
    }
    u145.Body = HttpService:JSONEncode(v1)
    u145.Headers = {["Content-Type"] = "application/json", Accept = "application/json"}

    return Promise.new(function(a1, a2) -- Line: 144; upvalues: u145 (val), HttpService (upval)
        spawn(function() -- Line: 145; upvalues: u145 (upval), a1 (val), a2 (val), HttpService (upval)
            local v1 = u145
            local u1 = a1
            local u2 = a2

            ;(HttpService:RequestInternal(v1)):Start(function(a1, a2) -- Line: 29; upvalues: u1 (val), u2 (val)
                if a1 then
                    u1()
                    return
                end

                u2((tostring(a2.StatusMessage)))
            end)
        end)
    end)
end