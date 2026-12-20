-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VoiceChat.Helpers.showUFRVoiceRestriction
-- Decompile time: 2.92 ms

local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")

require(CorePackages.Workspace.Packages.VoiceChat.createVoiceRestrictionController)

local UniversalFeatureRestrictions = require(CorePackages.Workspace.Packages.UniversalFeatureRestrictions)

return function(a1) -- Line: 20; upvalues: Players (val), UniversalFeatureRestrictions (val); types: a1: table
    local LocalPlayer = Players.LocalPlayer

    if not LocalPlayer then
        return
    end

    local UserId = LocalPlayer.UserId
    local manager = a1.manager
    local Analytics = manager.Analytics
    local banReason = a1.settings.banReason
    local previousSessionId = if not manager.service then "" else manager.previousSessionId
    local u11 = false
    local u12 = false
    local u13 = false

    local function logBanDialogEvent(a1)
        -- Line: 36
        -- upvalues: Analytics (val), banReason (val), UserId (val), previousSessionId (val)
        -- types: a1: string
        Analytics:reportBanMessageEvent(a1)
        Analytics:reportBanMessageEventV2(a1, banReason, UserId, previousSessionId)
    end

    UniversalFeatureRestrictions.showFeatureRestriction(
        UniversalFeatureRestrictions.AbuseVector.Voice,
        {
            onShown = function()
                -- Line: 42
                -- upvalues: u11 (ref), Analytics (val), banReason (val), UserId (val), previousSessionId (val)
                if not u11 then
                    u11 = true
                    Analytics:reportBanMessageEvent("Shown")
                    Analytics:reportBanMessageEventV2("Shown", banReason, UserId, previousSessionId)
                end
            end,
            onAppeal = function()
                -- Line: 48
                -- upvalues: u12 (ref), Analytics (val), banReason (val), UserId (val), previousSessionId (val)
                u12 = true
                Analytics:reportBanMessageEvent("Denied")
                Analytics:reportBanMessageEventV2("Denied", banReason, UserId, previousSessionId)
            end,
            onDismiss = function()
                -- Line: 52
                -- upvalues: u13 (ref), u12 (ref), Analytics (val), banReason (val), UserId (val)
                -- upvalues: previousSessionId (val)
                if u13 then
                    return
                end

                u13 = true

                if not u12 then
                    Analytics:reportBanMessageEvent("Acknowledged")
                    Analytics:reportBanMessageEventV2("Acknowledged", banReason, UserId, previousSessionId)
                end
            end,
            onAcknowledgementSuccess = a1.onAcknowledgementSuccess,
        }
    )
end