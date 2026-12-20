-- Script path: game:GetService("CorePackages").Packages._Index.UrlBuilder.UrlBuilder.UrlPatterns.CatalogUrlPatterns
-- Decompile time: 1.03 ms

return function(a1) -- Line: 3
    local u1 = {}
    u1.info = {
        webbundle = a1.fromString("www:bundles/{assetId}"),
        webasset = a1.fromString("www:catalog/{assetId}"),
        webpage = function(a1) -- Line: 10; upvalues: u1 (val)
            if a1.assetType == "Bundle" then
                return u1.info.webbundle(a1)
            end

            if a1.assetType == "Asset" then
                return u1.info.webasset(a1)
            end

            warn(string.format("%s - unknown assetType of %s", tostring(script.name), (tostring(a1.assetType))))

            return nil
        end,
        appsflyer = function(a1_2) -- Line: 20; upvalues: a1 (val), u1 (val)
            return a1.fromString("appsflyer:Ebh5?pid=share&is_retargeting=true&af_dp={mobileUrl}&af_web_dp={webUrl}")({
                mobileUrl = a1.fromString("mobilenav:item_details?itemId={assetId}&itemType={assetType}")(a1_2),
                webUrl = u1.info.webpage(a1_2),
            })
        end,
    }

    return u1
end