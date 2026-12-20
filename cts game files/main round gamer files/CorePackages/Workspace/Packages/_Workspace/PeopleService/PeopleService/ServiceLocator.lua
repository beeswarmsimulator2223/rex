-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleService.PeopleService.ServiceLocator
-- Decompile time: 3.14 ms

local v1 = {}
local u1 = {}

local function loadService(a1) -- Line: 14; upvalues: u1 (ref)
    local v1 = nil

    if a1 == "PeopleUtility" then
        v1 = require(script.Parent.PeopleUtility)
    elseif a1 == "PeopleListStore" then
        v1 = require(script.Parent.PeopleListStore)
    elseif a1 == "PeopleAnalyticsManager" then
        v1 = require(script.Parent.Analytics.PeopleAnalyticsManager)
    elseif a1 == "PerUserVoiceVolumeSessionLifecycle" then
        v1 = require(script.Parent.Analytics.PerUserVoiceVolumeSessionLifecycle)
    elseif a1 == "SettingsHubService" then
        v1 = require(script.Parent.Integration.SettingsHubService)
    elseif a1 == "PeopleVoiceChatStore" then
        v1 = require(script.Parent.ButtonStores.PeopleVoiceChatStore)
    elseif a1 == "PeopleBlockStatusStore" then
        v1 = require(script.Parent.ButtonStores.PeopleBlockStatusStore)
    elseif a1 == "FriendStatusStore" then
        v1 = require(script.Parent.ButtonStores.FriendStatusStore)
    elseif a1 == "PeopleReportAbuseMenu" then
        v1 = require(script.Parent.Integration.PeopleReportAbuseMenu)
    elseif a1 == "PeopleBlockingModalManager" then
        v1 = require(script.Parent.Integration.PeopleBlockingModalManager)
    elseif a1 == "Flags" then
        v1 = require(script.Parent.Flags)
    elseif a1 == "Constants" then
        v1 = require(script.Parent.Constants)
    elseif a1 ~= "FocusNavigationService" then
        error("Unknown service: " .. a1)
    else
        v1 = require(script.Parent.FocusNavigationService)
    end

    u1[a1] = v1

    return v1
end

function v1.register(a1, a2) -- Line: 51; upvalues: u1 (ref)
    u1[a1] = a2
end

function v1.get(a1) -- Line: 55; upvalues: u1 (ref), loadService (val)
    if not u1[a1] then
        loadService(a1)
    end

    return u1[a1]
end

function v1.has(a1) -- Line: 62; upvalues: u1 (ref)
    return u1[a1] ~= nil
end

function v1.clear() -- Line: 66; upvalues: u1 (ref)
    u1 = {}
end

return v1