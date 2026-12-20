-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleService.PeopleService.Analytics.PerUserVoiceVolumeSessionLifecycle
-- Decompile time: 12.53 ms

local Players = game:GetService("Players")
local VoiceChatService = game:GetService("VoiceChatService")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local CoreGui = game:GetService("CoreGui")
local PeopleService = script:FindFirstAncestor("PeopleService")
local Parent = PeopleService.Parent
local Flags = require(PeopleService.Flags)
local FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry = Flags.FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry
local FFlagVoiceVolumeControlsPerUserPlayerListButton = Flags.FFlagVoiceVolumeControlsPerUserPlayerListButton
local FFlagVoiceVolumeControlsPerUserPlayerGridMenu = Flags.FFlagVoiceVolumeControlsPerUserPlayerGridMenu
local VoiceVolumeControlsEligibility = require(Parent.VoiceChatCore).VoiceVolumeControlsEligibility
local EngineFeature = game:GetEngineFeature("RbxAnalyticsServiceExposePlaySessionId")
local u41 = false
local u42 = false
local u43 = false
local u44 = nil
local u45 = nil
local u46 = nil

local function getVoiceChatServiceManager() -- Line: 29; upvalues: CoreGui (val)
    local RobloxGui = CoreGui:WaitForChild("RobloxGui")
    return require(((RobloxGui:WaitForChild("Modules")):WaitForChild("VoiceChat")):WaitForChild("VoiceChatServiceManager")).default
end

local function getPlaySessionId() -- Line: 34; upvalues: EngineFeature (val), RbxAnalyticsService (val)
    if EngineFeature then
        return RbxAnalyticsService:GetPlaySessionId()
    end

    return nil
end

local function getVoiceSessionId(a1) -- Line: 41
    local u1 = nil

    if pcall(function() -- Line: 43; upvalues: u1 (ref), a1 (val)
            u1 = a1:GetSessionId()
        end)
        and u1 ~= nil
        and u1 ~= "" then
        return u1
    end

    return nil
end

local function beginSession(a1)
    -- Line: 52
    -- upvalues: u42 (ref), u43 (ref), VoiceVolumeControlsEligibility (val), VoiceChatService (val), u44 (ref)
    -- upvalues: PeopleService (val)
    if u42 then
        return
    end

    u42 = true
    u43 = VoiceVolumeControlsEligibility.isVoiceChatVolumeSliderVisible(true, VoiceChatService.UseNewAudioApi)
    local u9 = nil
    u44 = if not pcall(function() -- Line: 43; upvalues: u9 (ref), a1 (val)
        u9 = a1:GetSessionId()
    end) then
        nil
    else
        if u9 == nil then nil else if u9 == "" then nil else u9

    if u43 then
        require(PeopleService.Analytics.PeopleAnalyticsManager):resetPerUserVoiceVolumeSession()
    end
end

local function flushSession()
    -- Line: 66
    -- upvalues: u42 (ref), u43 (ref), u44 (ref), PeopleService (val), EngineFeature (val), RbxAnalyticsService (val)
    if not u42 then
        return
    end

    u42 = false

    if not u43 then
        u43 = false
        u44 = nil

        return
    end

    local PeopleAnalyticsManager = require(PeopleService.Analytics.PeopleAnalyticsManager)
    local v1 = u44

    PeopleAnalyticsManager:flushPerUserVoiceVolumeSession(if not EngineFeature then nil else RbxAnalyticsService:GetPlaySessionId(), v1)

    u43 = false
    u44 = nil
end

local function tryBeginIfJoined(a1)
    -- Line: 85
    -- upvalues: u42 (ref), u43 (ref), VoiceVolumeControlsEligibility (val), VoiceChatService (val), u44 (ref)
    -- upvalues: PeopleService (val)
    local v1 = a1:getService()

    if (v1 and v1.VoiceChatState) == Enum.VoiceChatState.Joined then
        if u42 then
            return
        end

        u42 = true
        u43 = VoiceVolumeControlsEligibility.isVoiceChatVolumeSliderVisible(true, VoiceChatService.UseNewAudioApi)
        local u18 = nil
        u44 = if not pcall(function() -- Line: 43; upvalues: u18 (ref), a1 (val)
            u18 = a1:GetSessionId()
        end) then
            nil
        else
            if u18 == nil then nil else if u18 == "" then nil else u18

        if u43 then
            require(PeopleService.Analytics.PeopleAnalyticsManager):resetPerUserVoiceVolumeSession()
        end
    end
end

return {
    ensureStarted = function()
        -- Line: 93
        -- upvalues: u41 (ref), FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry (val)
        -- upvalues: FFlagVoiceVolumeControlsPerUserPlayerListButton (val)
        -- upvalues: FFlagVoiceVolumeControlsPerUserPlayerGridMenu (val), CoreGui (val), Players (val), u46 (ref)
        -- upvalues: u42 (ref), u43 (ref), u44 (ref), PeopleService (val), EngineFeature (val)
        -- upvalues: RbxAnalyticsService (val), u45 (ref), VoiceVolumeControlsEligibility (val), VoiceChatService (val)
        if u41 or not FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry then
            return
        end

        if not FFlagVoiceVolumeControlsPerUserPlayerListButton
            and not FFlagVoiceVolumeControlsPerUserPlayerGridMenu then
            return
        end

        if not game:GetEngineFeature("VoiceChatSupported") then
            return
        end

        u41 = true
        task.defer(function()
            -- Line: 111
            -- upvalues: CoreGui (upval), Players (upval), u46 (upval), u42 (upval), u43 (upval), u44 (upval)
            -- upvalues: PeopleService (upval), EngineFeature (upval), RbxAnalyticsService (upval), u45 (upval)
            -- upvalues: VoiceVolumeControlsEligibility (upval), VoiceChatService (upval)
            local RobloxGui = CoreGui:WaitForChild("RobloxGui")
            local default = require(((RobloxGui:WaitForChild("Modules")):WaitForChild("VoiceChat")):WaitForChild("VoiceChatServiceManager")).default
            local LocalPlayer = Players.LocalPlayer

            if LocalPlayer then
                u46 = Players.PlayerRemoving:Connect(function(a1)
                    -- Line: 116
                    -- upvalues: LocalPlayer (val), u42 (upval), u43 (upval), u44 (upval), PeopleService (upval)
                    -- upvalues: EngineFeature (upval), RbxAnalyticsService (upval)
                    if a1 ~= LocalPlayer or not u42 then
                        return
                    end

                    u42 = false

                    if not u43 then
                        u43 = false
                        u44 = nil

                        return
                    end

                    local PeopleAnalyticsManager = require(PeopleService.Analytics.PeopleAnalyticsManager)
                    local v1 = u44

                    PeopleAnalyticsManager:flushPerUserVoiceVolumeSession(if not EngineFeature then nil else RbxAnalyticsService:GetPlaySessionId(), v1)

                    u43 = false
                    u44 = nil
                end)
            end

            ;((default:asyncInit()):andThen(function()
                -- Line: 125
                -- upvalues: u45 (upval), default (val), u42 (upval), u43 (upval)
                -- upvalues: VoiceVolumeControlsEligibility (upval), VoiceChatService (upval), u44 (upval)
                -- upvalues: PeopleService (upval), EngineFeature (upval), RbxAnalyticsService (upval)
                function u45(a1, a2)
                    -- Line: 126
                    -- upvalues: default (upval), u42 (upval), u43 (upval), VoiceVolumeControlsEligibility (upval)
                    -- upvalues: VoiceChatService (upval), u44 (upval), PeopleService (upval), EngineFeature (upval)
                    -- upvalues: RbxAnalyticsService (upval)
                    if a2 == Enum.VoiceChatState.Joined then
                        local u5 = default

                        if u42 then
                            return
                        end

                        u42 = true
                        u43 = VoiceVolumeControlsEligibility.isVoiceChatVolumeSliderVisible(true, VoiceChatService.UseNewAudioApi)
                        local u14 = nil
                        u44 = if not pcall(function() -- Line: 43; upvalues: u14 (ref), u5 (val)
                            u14 = u5:GetSessionId()
                        end) then
                            nil
                        else
                            if u14 == nil then nil else if u14 == "" then nil else u14

                        if not u43 then
                            return
                        end

                        require(PeopleService.Analytics.PeopleAnalyticsManager):resetPerUserVoiceVolumeSession()

                        return
                    end

                    if a2 ~= Enum.VoiceChatState.Ended
                        and a2 ~= Enum.VoiceChatState.Failed then
                        return
                    end

                    if not u42 then
                        return
                    end

                    u42 = false

                    if not u43 then
                        u43 = false
                        u44 = nil

                        return
                    end

                    local PeopleAnalyticsManager = require(PeopleService.Analytics.PeopleAnalyticsManager)
                    local v1 = u44

                    PeopleAnalyticsManager:flushPerUserVoiceVolumeSession(if not EngineFeature then nil else RbxAnalyticsService:GetPlaySessionId(), v1)

                    u43 = false
                    u44 = nil
                end

                default:subscribe("OnStateChanged", u45)

                local u7 = default
                local v1 = u7:getService()

                if (v1 and v1.VoiceChatState) == Enum.VoiceChatState.Joined then
                    if u42 then
                        return
                    end

                    u42 = true
                    u43 = VoiceVolumeControlsEligibility.isVoiceChatVolumeSliderVisible(true, VoiceChatService.UseNewAudioApi)
                    local u25 = nil
                    u44 = if not pcall(function() -- Line: 43; upvalues: u25 (ref), u7 (val)
                        u25 = u7:GetSessionId()
                    end) then
                        nil
                    else
                        if u25 == nil then nil else if u25 == "" then nil else u25

                    if u43 then
                        require(PeopleService.Analytics.PeopleAnalyticsManager):resetPerUserVoiceVolumeSession()
                    end
                end
            end)):catch(function() -- Line: 140
            end)
        end)
    end,
}