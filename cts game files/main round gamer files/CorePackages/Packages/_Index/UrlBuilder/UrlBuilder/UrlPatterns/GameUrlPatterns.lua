-- Script path: game:GetService("CorePackages").Packages._Index.UrlBuilder.UrlBuilder.UrlPatterns.GameUrlPatterns
-- Decompile time: 1.68 ms

local AppsFlyerUtil = require(script.Parent.utils.AppsFlyerUtil)
return function(a1) -- Line: 4; upvalues: AppsFlyerUtil (val)
    local u1 = {}
    u1.info = {
        webpage = a1.fromString("www:games/{placeId}"),
        store = a1.fromString("www:games/store-section/{universeId}"),
        badges = a1.fromString("www:games/badges-section/{universeId}"),
        servers = a1.fromString("www:games/servers-section/{universeId}"),
        serversPreopenCreateVip = a1.fromString("www:games/servers-section-preopen-create-vip/{universeId}"),
        group = a1.fromString("www:communities/{creatorId}"),
        user = a1.fromString("www:users/{creatorId}/profile"),
        pass = a1.fromString("www:game-pass/{passId}"),
        creator = function(a1) -- Line: 19; upvalues: u1 (val)
            if a1.creatorType == "Group" then
                return u1.info.group(a1)
            end

            if a1.creatorType == "User" then
                return u1.info.user(a1)
            end

            warn(string.format("%s - unknown creatorType of %s", tostring(script.name), (tostring(a1.creatorType))))

            return nil
        end,
        appsflyer = function(a1_2) -- Line: 28; upvalues: a1 (val), AppsFlyerUtil (upval), u1 (val)
            local description = a1_2.description
            local image = a1_2.image
            local title = a1_2.title

            if description and image and title then
                return a1.fromString("appsflyer:Ebh5?pid=share&is_retargeting=true&af_og_title={title}&af_og_image={image}&af_og_description={description}&af_dp={mobileUrl}&af_web_dp={webUrl}")({
                    image = image,
                    title = title,
                    description = AppsFlyerUtil.sanitizeDescription(description),
                    mobileUrl = a1.fromString("mobilenav:game_details?gameId={universeId}")(a1_2),
                    webUrl = u1.info.webpage(a1_2),
                })
            end

            return a1.fromString("appsflyer:Ebh5?pid=share&is_retargeting=true&af_dp={mobileUrl}&af_web_dp={webUrl}")({
                mobileUrl = a1.fromString("mobilenav:game_details?gameId={universeId}")(a1_2),
                webUrl = u1.info.webpage(a1_2),
            })
        end,
    }
    u1.details = a1.fromString("games:games?{universeIds}")
    u1.playability = a1.fromString("games:games/multiget-playability-status?{universeIds}")
    u1.media = a1.fromString("games:games/{universeId}/media")
    u1.favorite = a1.fromString("games:games/{universeId}/favorites")
    u1.social = a1.fromString("games:games/{universeId}/social-links/list")
    u1.recommended = a1.fromString("games:games/recommendations/game/{universeId}?{paginationKey|}&{maxRows|6}")
    u1.thumbnail = a1.fromString("games:games/game-thumbnails?{height|150}&{width|150}&{imageTokens}")
    u1.vote = {
        all = a1.fromString("games:games/{universeId}/votes"),
        get = a1.fromString("games:games/{universeId}/votes/user"),
        set = a1.fromString("games:games/{universeId}/user-votes"),
    }
    u1.follow = {
        get = a1.fromString("followings:users/{userId}/universes/{universeId}/status"),
        set = a1.fromString("followings:users/{userId}/universes/{universeId}"),
    }
    u1.report = a1.fromString("www:abusereport/asset?id={placeId}")
    u1.place = a1.fromString("games:games/multiget-place-details?{placeIds}")

    return u1
end