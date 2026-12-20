-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VoiceChat.VoiceChat.AgeVerificationOverlay.ApiFetchShowAgeVerificationOverlay
-- Decompile time: 5.86 ms

local VoiceChat = script:FindFirstAncestor("VoiceChat")
local GetShowAgeVerificationOverlay = require(VoiceChat.AgeVerificationOverlay.GetShowAgeVerificationOverlay)
local SetShowAgeVerificationOverlay = require(VoiceChat.AgeVerificationOverlay.SetShowAgeVerificationOverlay)
local Parent = VoiceChat.Parent
local Promise = require(Parent.Promise)
local PerformFetch = require(Parent.Http).PerformFetch
local mutedError = require(Parent.Loggers).mutedError
local Logging = (require(Parent.AppCommonLib)).Logging

return {
    KeyMapper = function(a1) -- Line: 14
        return "luaapp.showageverificationoverlay." .. a1
    end,
    Fetch = function(a1, a2, a3)
        -- Line: 20
        -- upvalues: PerformFetch (val), GetShowAgeVerificationOverlay (val), mutedError (val)
        -- upvalues: SetShowAgeVerificationOverlay (val), Promise (val), Logging (val)
        -- types: a2: string, a3: string?
        if type(a2) ~= "string" then
            error("ApiFetchShowAgeVerificationOverlay thunk expects universeId to be a string")
        end

        local u10 = a3 or ""
        local v1 = u10

        if type(v1) ~= "string" then
            error("ApiFetchShowAgeVerificationOverlay thunk expects placeId to be a string")
        end

        return (PerformFetch.Single(
            "luaapp.showageverificationoverlay." .. a2,
            function(a1_2)
                -- Line: 30
                -- upvalues: GetShowAgeVerificationOverlay (upval), a1 (val), a2 (val), u10 (ref), mutedError (upval)
                -- upvalues: SetShowAgeVerificationOverlay (upval), Promise (upval), Logging (upval)
                return (GetShowAgeVerificationOverlay(a1, a2, u10)):andThen(function(a1)
                    -- Line: 31
                    -- upvalues: mutedError (upval), a2 (upval), a1_2 (val), SetShowAgeVerificationOverlay (upval)
                    -- upvalues: Promise (upval), Logging (upval)
                    local responseBody = a1.responseBody
                    local isVoiceEnabled = false

                    if responseBody.voiceSettings ~= nil then
                        isVoiceEnabled = responseBody.voiceSettings.isVoiceEnabled
                    end

                    if responseBody.showAgeVerificationOverlay then
                        mutedError((("showAgeVerificationOverlay is deprecated but was truthy for universe %*"):format(a2)))
                    end

                    if responseBody ~= nil
                        and responseBody.showAgeVerificationOverlay ~= nil
                        and responseBody.universePlaceVoiceEnabledSettings ~= nil then
                        local isPlaceEnabledForVoice = responseBody.universePlaceVoiceEnabledSettings.isPlaceEnabledForVoice
                        local isUniverseEnabledForVoice = responseBody.universePlaceVoiceEnabledSettings.isUniverseEnabledForVoice
                        local isUniverseEnabledForAvatarVideo = responseBody.universePlaceVoiceEnabledSettings.isUniverseEnabledForAvatarVideo

                        a1_2:dispatch((SetShowAgeVerificationOverlay(a2, isPlaceEnabledForVoice, isUniverseEnabledForVoice, isVoiceEnabled, responseBody.showVoiceOptInOverlay, isUniverseEnabledForAvatarVideo, responseBody.elegibleToSeeVoiceUpsell)))

                        return Promise.resolve(a1)
                    end

                    Logging.warn("Response from GetShowAgeVerificationOverlay is malformed!")

                    return Promise.reject({HttpError = Enum.HttpError.OK})
                end)
            end
        ))
    end,
    GetFetchingStatus = function(a1, a2) -- Line: 71; upvalues: PerformFetch (val)
        return PerformFetch.GetStatus(a1, "luaapp.showageverificationoverlay." .. a2)
    end,
}