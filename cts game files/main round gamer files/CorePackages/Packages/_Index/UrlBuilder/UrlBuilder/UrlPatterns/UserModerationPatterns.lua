-- Script path: game:GetService("CorePackages").Packages._Index.UrlBuilder.UrlBuilder.UrlPatterns.UserModerationPatterns
-- Decompile time: 0.42 ms

return function(a1) -- Line: 1
    return {
        moderationDetail = a1.fromString("usermoderation:v1/not-approved"),
        reactivate = a1.fromString("usermoderation:v1/not-approved/reactivate"),
        reminder = a1.fromString("usermoderation:v1/reminder"),
        dismissIntervention = a1.fromString("usermoderation:v1/dismiss-intervention"),
        accessDetail = a1.fromString("usermoderation:v2/not-approved"),
    }
end