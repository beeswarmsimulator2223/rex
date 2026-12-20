-- Script path: game:GetService("CorePackages").Packages._Index.UrlBuilder.UrlBuilder.UrlPatterns.VirtualEventsUrlPatterns
-- Decompile time: 0.62 ms

return function(a1) -- Line: 1
    return {
        appsflyer = function(a1_2) -- Line: 4; upvalues: a1 (val)
            return a1.fromString("appsflyer:Ebh5?pid=share&is_retargeting=true&af_dp={mobileUrl}&af_web_dp={webUrl}")({
                mobileUrl = a1.fromString("mobilenav:event_details?eventid={eventId}")(a1_2),
                webUrl = a1.fromString("www:events/{eventId}")(a1_2),
            })
        end,
    }
end