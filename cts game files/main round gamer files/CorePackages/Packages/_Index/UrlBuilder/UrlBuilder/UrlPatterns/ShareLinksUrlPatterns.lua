-- Script path: game:GetService("CorePackages").Packages._Index.UrlBuilder.UrlBuilder.UrlPatterns.ShareLinksUrlPatterns
-- Decompile time: 0.53 ms

return function(a1) -- Line: 7
    return {
        appsflyer = function(a1_2, a2) -- Line: 10; upvalues: a1 (val); types: a1_2: string, a2: string
            local v1 = {linkId = a1_2, linkType = a2}
            return a1.fromString("appsflyer:Ebh5?pid=share&is_retargeting=true&af_dp={mobileUrl}&af_web_dp={webUrl}")({
                mobileUrl = a1.fromString("mobilenav:share_links?code={linkId}&type={linkType}")(v1),
                webUrl = a1.fromString("www:share-links?code={linkId}&type={linkType}")(v1),
            })
        end,
        shortUrl = function(a1_2) -- Line: 25; upvalues: a1 (val); types: a1_2: table
            return a1.fromString("www:share?code={linkId}&type={type}&stamp={stamp|}")(a1_2)
        end,
    }
end