-- Script path: game:GetService("CorePackages").Packages._Index.UrlBuilder.UrlBuilder.UrlPatterns.StaticUrlPatterns
-- Decompile time: 3.74 ms

game:DefineFastFlag("EnableShopGiftCardsURL", false)
return function(a1) -- Line: 3
    local function isQQ() -- Line: 4; upvalues: a1 (val)
        return string.find(a1.fromString("corp:")(), "qq.com")
    end

    return {
        catalog = a1.fromString("www:catalog"),
        buildersClub = a1.fromString("www:mobile-app-upgrades/native-ios/bc"),
        trades = a1.fromString("www:trades"),
        profile = a1.fromString("www:users/profile"),
        friends = a1.fromString("www:users/friends"),
        groups = a1.fromString("www:my/communities"),
        inventory = a1.fromString("www:users/inventory"),
        messages = a1.fromString("www:my/messages"),
        feed = a1.fromString("www:feeds/inapp"),
        develop = a1.fromString("www:develop"),
        creatorHub = a1.fromString("create:"),
        blog = a1.fromString("blog:"),
        giftCards = function(a1_2) -- Line: 21; upvalues: a1 (val)
            local v1 = "www:giftcards?ref={source}"

            if game:GetFastFlag("EnableShopGiftCardsURL") then
                v1 = "www:shopgiftcards?ref={source}"
            end

            return a1.fromString(v1)({source = a1_2 or ""})
        end,
        giftCardsWithRedeem = function(a1_2, a2) -- Line: 29; upvalues: a1 (val)
            if a2 and a2 ~= "" then
                return a1.fromString("www:giftcards-" .. a2 .. "?ref={source}")({source = a1_2})
            end

            return a1.fromString("www:shopgiftcards?ref={source}")({source = a1_2})
        end,
        redeem = a1.fromString("www:redeem"),
        amazonStore = a1.fromString("https://www.amazon.com/roblox"),
        help = a1.fromString(if not string.find(a1.fromString("corp:")(), "qq.com") then "www:help" else "corp:faq"),
        safetyDashboard = {
            main = a1.fromString("www:safety-dashboard?t_source={source|app}"),
            reportInbox = function(a1_2) -- Line: 42; upvalues: a1 (val)
                return (a1.fromString("www:safety-dashboard?t_source={source|app}")(a1_2))
                    .. "#/report-inbox"
            end,
            violation = a1.fromString("www:safety-dashboard?vid={id}&t_source={source|app}"),
            violations = function(a1_2) -- Line: 46; upvalues: a1 (val)
                return (a1.fromString("www:safety-dashboard?t_source={source|app}")(a1_2))
                    .. "#/violations"
            end,
        },
        appealsPortal = {
            main = a1.fromString("www:report-appeals?t_source={source|app}"),
            violation = a1.fromString("www:report-appeals?vid={id}&t_source={source|app}"),
        },
        supportCenter = {
            main = a1.fromString("www:support-center"),
            ticket = a1.fromString("www:support-center#!/tickets/{universeId}/{ticketId}"),
        },
        email = {
            getSetEmail = a1.fromString("accountSettings:v1/email"),
            sendVerificationEmail = a1.fromString("accountSettings:v1/email/verify"),
        },
        about = {
            us = function(a1_2) -- Line: 67; upvalues: a1 (val)
                return a1.fromString("www:info/about-us?locale={localeCode}")({localeCode = a1_2 or ""})
            end,
            careers = function(a1_2) -- Line: 71; upvalues: a1 (val)
                if string.find(a1.fromString("corp:")(), "qq.com") then
                    return a1.fromString("corp:careers.html")
                end

                return a1.fromString("www:info/jobs?locale={localeCode}")({localeCode = a1_2 or ""})
            end,
            parents = function(a1_2) -- Line: 79; upvalues: a1 (val)
                return a1.fromString("www:info/parents?locale={localeCode}")({localeCode = a1_2 or ""})
            end,
            terms = function(a1_2) -- Line: 83; upvalues: a1 (val)
                if string.find(a1.fromString("corp:")(), "qq.com") and a1_2.useGameQQUrls then
                    return a1.fromString("https://game.qq.com/contract.shtml")()
                end

                return a1.fromString("www:info/terms")()
            end,
            privacy = function(a1_2) -- Line: 90; upvalues: a1 (val)
                if string.find(a1.fromString("corp:")(), "qq.com") and a1_2.useGameQQUrls then
                    return a1.fromString("https://game.qq.com/privacy_guide.shtml")()
                end

                return a1.fromString("www:info/privacy")()
            end,
            guidelines = a1.fromString("www:info/community-guidelines"),
            support = a1.fromString("www:support"),
        },
        settings = {
            account = a1.fromString("www:my/account#!/info"),
            security = a1.fromString("www:my/account#!/security"),
            privacy = a1.fromString("www:my/account#!/privacy"),
            parentalControls = a1.fromString("www:my/account#!/parental-controls"),
            billing = a1.fromString("www:my/account#!/billing"),
            subscriptions = a1.fromString("www:my/account#!/subscriptions"),
            robux = a1.fromString("www:my/account#!/robux"),
            notifications = a1.fromString("www:my/account#!/notifications"),
            appPermissions = a1.fromString("www:my/account#!/app-permissions"),
            screentimeSettings = a1.fromString("www:my/account#!/privacy/Screentime"),
            blockedExperiencesSettings = a1.fromString("www:my/account#!/privacy/ContentRestrictions/BlockedExperiences"),
            blockedUsersSettings = a1.fromString("www:my/account#!/privacy/BlockedUsers"),
            experienceChatSettings = a1.fromString("www:my/account#!/privacy/Communication/ExperienceChat"),
            partySettings = a1.fromString("www:my/account#!/privacy/Communication/Party"),
            partySettingsV2 = a1.fromString("www:my/account#!/privacy/Communication/PartyAndPartyChat"),
            communicationSettings = a1.fromString("www:my/account#!/privacy/Communication"),
            voiceSettings = a1.fromString("www:my/account#!/privacy/Communication/Voice"),
            tradingInventorySettings = a1.fromString("www:my/account#!/privacy/TradingAndInventory"),
            friendsContactsSettings = a1.fromString("www:my/account#!/privacy/FriendsAndContacts"),
            privateServerSettings = a1.fromString("www:my/account#!/privacy/VisibilityAndPrivateServers/PrivateServerPrivacy"),
            visibilitySettings = a1.fromString("www:my/account#!/privacy/VisibilityAndPrivateServers/Visibility"),
        },
        tencent = {
            childrenPrivacyGuide = a1.fromString("https://game.qq.com/privacy_guide_children.shtml"),
            luobuRiderTerms = a1.fromString("https://roblox.qq.com/web201904/newsdetail.html?newsid=12429812"),
            reputationInfo = a1.fromString("https://gamecredit.qq.com/static/games/index.htm"),
            luobuThirdPartyDataUse = a1.fromString("https://game.qq.com/zlkdatasys/privacy_SDK.html"),
        },
        idVerification = {
            verify = a1.fromString("www:id-verification/verify"),
            getAge = a1.fromString("apis:age-verification-service/v1/age-verification/get-verified-age"),
        },
        notifications = {
            clearUnread = a1.fromString("notifications:stream-notifications/clear-unread"),
            unreadCount = a1.fromString("notifications:stream-notifications/unread-count"),
        },
        securityAlert = a1.fromString("www:security-feedback?payload={payload}&username={username}"),
        securityAlertWithChannel = a1.fromString("www:security-feedback?payload={payload}&username={username}&channel={channel}"),
    }
end