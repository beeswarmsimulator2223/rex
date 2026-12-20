-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.ExperienceDetails.Hooks.useExperienceDetailsShare
-- Decompile time: 18.28 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local UniversalAppPolicy = require(Parent.UniversalAppPolicy)
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local default = require(Parent.ExternalContentSharingProtocol).ExternalContentSharingProtocol.default
local UrlBuilder_2 = require(Parent.UrlBuilder)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local NavigationRodux = require(Parent.NavigationRodux)
local ToastRodux = require(Parent.ToastRodux)
local HttpRequest = require(Parent.HttpRequest)

require(Parent.LuauPolyfill)

local DiscoveryAnalytics = require(Parent.DiscoveryAnalytics)
local DiscoveryUtils = require(Parent.DiscoveryUtils)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useAppPolicy = UniversalAppPolicy.useAppPolicy
local UrlBuilder = UrlBuilder_2.UrlBuilder
local UrlBase = UrlBuilder_2.UrlBase
local AppPage = RobloxAppEnums.AppPage
local NavigateDown = NavigationRodux.Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local ToastType = ToastRodux.Enums.ToastType
local SetCurrentToastMessage = ToastRodux.Actions.SetCurrentToastMessage
local gameCopyExperienceLink = DiscoveryAnalytics.Events.gameCopyExperienceLink
local gameShareExperienceLink = DiscoveryAnalytics.Events.gameShareExperienceLink
local logResponseError = DiscoveryUtils.logResponseError
local DiscoveryEventErrorLogger = DiscoveryUtils.DiscoveryEventErrorLogger
local FFlagLuaAppAddUniverseIdToEngagementEvents = require(Parent.SharedFlags).FFlagLuaAppAddUniverseIdToEngagementEvents

local function fetchShareLinkId(a1)
    -- Line: 46
    -- upvalues: UrlBuilder (val), UrlBase (val), HttpService (val), HttpRequest (val), DiscoveryEventErrorLogger (val)
    -- upvalues: logResponseError (val)
    -- types: a1: string
    local v1 = UrlBuilder.new({path = "sharelinks/v1/get-or-create-link", base = UrlBase.APIS})()
    local v2 = {linkType = "ExperienceDetails", data = {universeId = a1}}
    local v3 = HttpService:JSONEncode({linkType = v2.linkType, data = HttpService:JSONEncode(v2.data)})

    return ((HttpRequest.config({
        requestFunction = function(a1, a2, a3) -- Line: 65; upvalues: HttpRequest (upval); types: a1: string, a2: string
            return HttpRequest.requestFunctions.RequestInternal(a1, a2, a3)
        end,
    })(
        v1,
        "POST",
        {postBody = v3}
    )):andThen(function(a1_2) -- Line: 73; upvalues: DiscoveryEventErrorLogger (upval), a1 (val)
        local responseBody = a1_2.responseBody or a1_2.result

        if responseBody and responseBody.linkId then
            return responseBody.linkId
        end

        local reportError = DiscoveryEventErrorLogger.reportError
        local v1 = {universeId = a1}
        local responseBody_2 = a1_2.responseBody or a1_2.result
        v1.responseBody = responseBody_2

        reportError("FetchShareLinkIdInvalidResponse", "Share link response missing linkId", v1)
        error("Failed to fetch share link id")
    end)):catch(function(a1_2)
        -- Line: 89
        -- upvalues: logResponseError (upval), DiscoveryEventErrorLogger (upval), a1 (val)
        local StatusCode = if type(a1_2) ~= "table" then
            nil
        else
            if not a1_2.StatusCode then nil else a1_2.StatusCode
        logResponseError(
            "sharelinks/v1/get-or-create-link",
            {StatusCode = StatusCode}
        )

        DiscoveryEventErrorLogger.reportError(
            "FetchShareLinkIdFailed",
            "Failed to fetch share link id",
            {universeId = a1, statusCode = StatusCode, error = tostring(a1_2)}
        )

        error(a1_2)
    end)
end

local function generateExperienceDetailsShareLinkUrl(a1, a2, a3)
    -- Line: 101
    -- upvalues: UrlBuilder (val)
    -- types: a1: string?, a2: string, a3: string
    if not a1 then
        return UrlBuilder.game.info.appsflyer({universeId = a2, placeId = a3}), nil
    end

    local v1 = tostring((DateTime.now()).UnixTimestampMillis)

    return UrlBuilder.sharelinks.shortUrl({type = "ExperienceDetails", linkId = a1, stamp = v1}), v1
end

local function handleCopyLink(a1, a2, a3, a4)
    -- Line: 119
    -- upvalues: fetchShareLinkId (val), generateExperienceDetailsShareLinkUrl (val), Players (val)
    -- upvalues: gameCopyExperienceLink (val), FFlagLuaAppAddUniverseIdToEngagementEvents (val), default (val)
    -- upvalues: SetCurrentToastMessage (val), ToastType (val)
    -- types: a1: string, a2: string, a3: string
    ((fetchShareLinkId(a1)):andThen(function(a1_2)
        -- Line: 121
        -- upvalues: generateExperienceDetailsShareLinkUrl (upval), a1 (val), a2 (val), Players (upval)
        -- upvalues: gameCopyExperienceLink (upval), a3 (val), FFlagLuaAppAddUniverseIdToEngagementEvents (upval)
        -- upvalues: default (upval), a4 (val), SetCurrentToastMessage (upval), ToastType (upval)
        local v1, v2 = generateExperienceDetailsShareLinkUrl(a1_2, a1, a2)
        local LocalPlayer = Players.LocalPlayer and Players.LocalPlayer.UserId

        gameCopyExperienceLink(
            {
                ctx = a3,
                uid = tostring(LocalPlayer),
                placeId = a2,
                stamp = v2,
                targetId = if not FFlagLuaAppAddUniverseIdToEngagementEvents then nil else a1,
            },
            a3
        )

        default:shareUrl({context = "GameDetailsMoreWebURL", url = v1})

        a4(
            SetCurrentToastMessage({
                toastMessage = "Feature.GameDetails.Toast.LinkCopied",
                toastType = ToastType.SuccessConfirmation,
            })
        )
    end)):catch(function(a1) -- Line: 143; upvalues: a4 (val), SetCurrentToastMessage (upval), ToastType (upval)
        a4(
            SetCurrentToastMessage({
                toastMessage = "Feature.Toast.NetworkingError.SomethingIsWrong",
                toastType = ToastType.NetworkingError,
            })
        )
    end)
end

return function(a1, a2, a3)
    -- Line: 156
    -- upvalues: useDispatch (val), useAppPolicy (val), React (val), handleCopyLink (val), AppPage (val)
    -- upvalues: FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateDown (val), fetchShareLinkId (val)
    -- upvalues: generateExperienceDetailsShareLinkUrl (val), Players (val), gameShareExperienceLink (val)
    -- upvalues: FFlagLuaAppAddUniverseIdToEngagementEvents (val), default (val), UrlBuilder (val)
    -- types: a1: string, a2: string?, a3: string
    local u4 = useDispatch()
    local u7 = useAppPolicy(function(a1) -- Line: 162
        return a1.shouldShareToAccountProvider()
    end)

    return React.useCallback(
        function()
            -- Line: 166
            -- upvalues: a2 (val), u7 (val), handleCopyLink (upval), a1 (val), a3 (val), u4 (val), AppPage (upval)
            -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), NavigateDown (upval)
            -- upvalues: fetchShareLinkId (upval), generateExperienceDetailsShareLinkUrl (upval), Players (upval)
            -- upvalues: gameShareExperienceLink (upval), FFlagLuaAppAddUniverseIdToEngagementEvents (upval)
            -- upvalues: default (upval), UrlBuilder (upval)
            if not a2 then
                return
            end

            if not u7 then
                handleCopyLink(a1, a2, a3, u4)
                return
            end

            if not u7 then
                ((fetchShareLinkId(a1)):andThen(function(a1_2)
                    -- Line: 194
                    -- upvalues: generateExperienceDetailsShareLinkUrl (upval), a1 (upval), a2 (upval), Players (upval)
                    -- upvalues: gameShareExperienceLink (upval), a3 (upval)
                    -- upvalues: FFlagLuaAppAddUniverseIdToEngagementEvents (upval), default (upval)
                    local v1, v2 = generateExperienceDetailsShareLinkUrl(a1_2, a1, a2)
                    local LocalPlayer = Players.LocalPlayer and Players.LocalPlayer.UserId

                    gameShareExperienceLink(
                        {
                            shareToAppsflyer = true,
                            ctx = a3,
                            uid = tostring(LocalPlayer),
                            placeId = a2,
                            shortShareLinkFailed = not a1_2,
                            stamp = v2,
                            linkId = a1_2,
                            targetId = if not FFlagLuaAppAddUniverseIdToEngagementEvents then nil else a1,
                        },
                        a3
                    )

                    default:shareUrl({context = "GameDetailsMoreWebURL", url = v1})
                end)):catch(function(a1_2)
                    -- Line: 217
                    -- upvalues: a1 (upval), a2 (upval), UrlBuilder (upval), Players (upval)
                    -- upvalues: gameShareExperienceLink (upval), a3 (upval)
                    -- upvalues: FFlagLuaAppAddUniverseIdToEngagementEvents (upval), default (upval)
                    local v1 = a2
                    local v2 = UrlBuilder.game.info.appsflyer({universeId = a1, placeId = v1})
                    local LocalPlayer = Players.LocalPlayer and Players.LocalPlayer.UserId

                    gameShareExperienceLink(
                        {
                            shortShareLinkFailed = true,
                            shareToAppsflyer = true,
                            ctx = a3,
                            uid = tostring(LocalPlayer),
                            placeId = a2,
                            stamp = nil,
                            targetId = if not FFlagLuaAppAddUniverseIdToEngagementEvents then nil else a1,
                        },
                        a3
                    )

                    default:shareUrl({context = "GameDetailsMoreWebURL", url = v2})
                end)
                return
            end

            local v1 = {
                name = AppPage.SdkShare,
                extraProps = {context = "GameDetailsMoreWebURL", universeId = a1},
            }

            if FFlagSignalsNavP3Dispatch then
                NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                return
            end

            u4(NavigateDown(v1))
        end,
        {a1, a2, u7, u4, a3}
    )
end