-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VoiceChat.Helpers.showLegacyVoiceRestriction
-- Decompile time: 6.76 ms

local CorePackages = game:GetService("CorePackages")
local LocalizationService = game:GetService("LocalizationService")
local Players = game:GetService("Players")
local buildLegacyVoiceRestrictionDetail = require(script.Parent.buildLegacyVoiceRestrictionDetail)

require(CorePackages.Workspace.Packages.VoiceChat.createVoiceRestrictionController)

local getRestrictionType = require(script.Parent.getRestrictionType)
local Localization = (require(CorePackages.Workspace.Packages.InExperienceLocales)).Localization
local UniversalFeatureRestrictions = require(CorePackages.Workspace.Packages.UniversalFeatureRestrictions)
local VoiceChat = require(CorePackages.Workspace.Packages.VoiceChat)
local u49 = Localization.new(LocalizationService.RobloxLocaleId)

local function format(a1, a2) -- Line: 25; upvalues: u49 (val); types: a1: string, a2: table?
    return u49:Format(a1, a2)
end

return function(a1)
    -- Line: 33
    -- upvalues: Players (val), getRestrictionType (val), buildLegacyVoiceRestrictionDetail (val), format (val)
    -- upvalues: VoiceChat (val), UniversalFeatureRestrictions (val)
    -- types: a1: table
    local LocalPlayer = Players.LocalPlayer

    if not LocalPlayer then
        return
    end

    local UserId = LocalPlayer.UserId
    local manager = a1.manager
    local settings = a1.settings
    local trigger = a1.trigger
    local isCurrent = a1.isCurrent
    local previousSessionId = if not manager.service then "" else manager.previousSessionId
    local Analytics = manager.Analytics
    local u16 = getRestrictionType(settings)
    local banReason = if not settings then nil else settings.banReason
    local u27 = nil
    local u28 = nil

    if not settings then
        local NudgeAnalyticsData, NudgeAnalyticsData_2 = manager:GetNudgeAnalyticsData()
        u27 = NudgeAnalyticsData
        u28 = NudgeAnalyticsData_2
    end

    local v1, v2 = buildLegacyVoiceRestrictionDetail({
        settings = settings,
        userId = UserId,
        now = DateTime.now().UnixTimestamp,
        format = format,
    })
    local u41 = false
    local u42 = false
    local u43 = false

    local function logBanDialogEvent(a1)
        -- Line: 67
        -- upvalues: Analytics (val), banReason (val), UserId (val), previousSessionId (val)
        -- types: a1: string
        Analytics:reportBanMessageEvent(a1)
        Analytics:reportBanMessageEventV2(a1, banReason, UserId, previousSessionId)
    end

    local showFeatureRestrictionDirect = UniversalFeatureRestrictions.showFeatureRestrictionDirect
    local Voice = UniversalFeatureRestrictions.AbuseVector.Voice
    local v3 = {
        onShown = function()
            -- Line: 72
            -- upvalues: u43 (ref), u16 (val), Analytics (val), banReason (val), UserId (val), previousSessionId (val)
            if not u43 then
                u43 = true

                if u16 ~= "Nudge" then
                    Analytics:reportBanMessageEvent("Shown")
                    Analytics:reportBanMessageEventV2("Shown", banReason, UserId, previousSessionId)
                end
            end
        end,
        onDismiss = function()
            -- Line: 90
            -- upvalues: u41 (ref), u16 (val), trigger (val), isCurrent (val), VoiceChat (upval), manager (val)
            -- upvalues: Analytics (val), u27 (ref), u28 (ref), u42 (ref), banReason (val), UserId (val)
            -- upvalues: previousSessionId (val)
            if u41 then
                return
            end

            u41 = true
            local v1 = true

            if u16 ~= "TemporaryBan" then
                v1 = u16 == "NudgeBan"
            end

            if trigger ~= "micTap" and v1 and isCurrent() then
                VoiceChat.PostInformedOfBan(
                    function(a1, a2, a3) -- Line: 99; upvalues: manager (upval)
                        return manager:PostRequest(a1, a2, a3)
                    end,
                    true
                )
            end

            if u16 ~= "Nudge" then
                if not u42 then
                    local v2
                    Analytics:reportBanMessageEvent(if u16 ~= "NudgeBan" then "Acknowledged" else "Understood")
                    Analytics:reportBanMessageEventV2(v2, banReason, UserId, previousSessionId)
                end

                return
            end

            Analytics:reportClosedNudge(u27, u28)

            if u42 then
                return
            end

            Analytics:reportAcknowledgedNudge(u27, u28)
        end,
    }
    v3.onAppeal = if u16 == "Nudge" then
        function()
            -- Line: 81
            -- upvalues: u42 (ref), u16 (val), Analytics (val), u27 (ref), u28 (ref), banReason (val), UserId (val)
            -- upvalues: previousSessionId (val)
            u42 = true

            if u16 == "Nudge" then
                Analytics:reportDeniedNudge(u27, u28)
                return
            end

            Analytics:reportBanMessageEvent("Denied")
            Analytics:reportBanMessageEventV2("Denied", banReason, UserId, previousSessionId)
        end
    else
        if u16 ~= "NudgeBan" then
            nil
        else
            function()
                -- Line: 81
                -- upvalues: u42 (ref), u16 (val), Analytics (val), u27 (ref), u28 (ref), banReason (val), UserId (val)
                -- upvalues: previousSessionId (val)
                u42 = true

                if u16 == "Nudge" then
                    Analytics:reportDeniedNudge(u27, u28)
                    return
                end

                Analytics:reportBanMessageEvent("Denied")
                Analytics:reportBanMessageEventV2("Denied", banReason, UserId, previousSessionId)
            end
    v3.disclaimerVariant = v2

    showFeatureRestrictionDirect(Voice, v1, v3)
end