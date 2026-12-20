-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCards.SocialCards.Components.CallCard.parseCallCard
-- Decompile time: 0.90 ms

require(script.Parent.mapCallCard)
return {
    applyCallCardRefresh = function(a1, a2) -- Line: 39; types: a1: table, a2: table
        local callCard = a2.callCard
        return {
            callId = a1.callId,
            isInitiator = a1.isInitiator,
            status = string.lower(callCard.status),
            durationSeconds = callCard.duration_seconds,
            enableJoin = callCard.enable_join,
        }
    end,
    parseMessageCard = function(a1) -- Line: 19; types: a1: table
        return {
            callId = a1.call_id,
            isInitiator = a1.is_initiator,
            status = a1.status,
            durationSeconds = a1.duration_seconds,
            enableJoin = a1.enable_join,
        }
    end,
}