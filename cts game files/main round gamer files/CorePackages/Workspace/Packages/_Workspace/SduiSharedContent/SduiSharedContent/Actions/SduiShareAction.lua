-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Actions.SduiShareAction
-- Decompile time: 49.51 ms

local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local Parent = SduiSharedContent.Parent
local DiscoveryAnalytics = require(Parent.DiscoveryAnalytics)
local default = require(Parent.ExternalContentSharingProtocol).ExternalContentSharingProtocol.default
local Foundation = require(Parent.Foundation)
local HttpRequest = require(Parent.HttpRequest)
local Promise = require(Parent.Promise)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local UrlBuilder_2 = require(Parent.UrlBuilder)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local getActionTelemetryFieldValue = SduiCoreSystem.getActionTelemetryFieldValue
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local getSduiPageEntrySnackbarStore = SduiSharedUtilities.getSduiPageEntrySnackbarStore
local requestTemplateImage = SduiSharedUtilities.requestTemplateImage
local isImageShareInProgress = SduiSharedUtilities.isImageShareInProgress
local ImageShareError = SduiSharedUtilities.ImageShareError
local UrlBase = UrlBuilder_2.UrlBase
local UrlBuilder = UrlBuilder_2.UrlBuilder
local gameCopyExperienceLink = DiscoveryAnalytics.Events.gameCopyExperienceLink
local gameShareExperienceLink = DiscoveryAnalytics.Events.gameShareExperienceLink
local FFlagLuaAppAddUniverseIdToEngagementEvents = require(Parent.SharedFlags).FFlagLuaAppAddUniverseIdToEngagementEvents
local FFlagSduiImageShare = require(Parent.SharedFlags).FFlagSduiImageShare
local FFlagSduiImageShareLinkFallback = require(Parent.SharedFlags).FFlagSduiImageShareLinkFallback
local v1 = game:DefineFastInt("SduiImageShareLinkTimeoutSeconds", 10)
local FFlagSduiImageShareFunnelTelemetry = require(Parent.SharedFlags).FFlagSduiImageShareFunnelTelemetry
local createImageShareFunnel = require(SduiSharedContent.Analytics.createImageShareFunnel)
local isDesktopPlatform = require(script.Parent.isDesktopPlatform)
local u90 = math.max(v1, 1)

local function logExperienceDetailsShareAnalytics(a1, a2, a3, a4, a5)
    -- Line: 65
    -- upvalues: Players (val), isDesktopPlatform (val), gameCopyExperienceLink (val)
    -- upvalues: FFlagLuaAppAddUniverseIdToEngagementEvents (val), gameShareExperienceLink (val)
    -- types: a1: string, a2: string, a3: string?, a4: string?, a5: string?
    local LocalPlayer = Players.LocalPlayer

    if not LocalPlayer then
        return
    end

    local v1 = tostring(LocalPlayer.UserId)

    if isDesktopPlatform() then
        gameCopyExperienceLink(
            {
                ctx = a2,
                uid = v1,
                placeId = a1,
                stamp = a4,
                targetId = if not FFlagLuaAppAddUniverseIdToEngagementEvents then nil else a5,
            },
            a2
        )
        return
    end

    gameShareExperienceLink(
        {
            shareToAppsflyer = true,
            ctx = a2,
            uid = v1,
            placeId = a1,
            shortShareLinkFailed = a3 == nil,
            stamp = a4,
            linkId = a3,
            targetId = if not FFlagLuaAppAddUniverseIdToEngagementEvents then nil else a5,
        },
        a2
    )
end

local function fetchLandingPageShareUrl(a1, a2)
    -- Line: 103
    -- upvalues: UrlBuilder (val), UrlBase (val), Promise (val), HttpService (val), HttpRequest (val)
    -- types: a1: string, a2: table
    local v1 = UrlBuilder.new({path = "deeplinks/v2/get-or-create-static", base = UrlBase.APIS})()
    local page = a2.page

    if type(page) == "string" and page ~= "" then
        local v2 = HttpService:JSONEncode({linkType = 9, targetId = page, customData = HttpService:JSONEncode(a2)})
        return (HttpRequest.config({
            requestFunction = function(a1, a2, a3)
                -- Line: 121
                -- upvalues: HttpRequest (upval)
                -- types: a1: string, a2: string, a3: table
                return HttpRequest.requestFunctions.RequestInternal(a1, a2, a3)
            end,
        })(
            v1,
            "POST",
            {postBody = v2}
        )):andThen(function(a1) -- Line: 126
            local responseBody = a1.responseBody or a1.result

            if responseBody and typeof(responseBody.link) == "string" then
                return responseBody.link
            end

            error("Share link response missing link")
        end)
    end

    return Promise.reject((("Missing page in linkData (linkType=%*)"):format(a1)))
end

local function fetchShareLinkId(a1, a2)
    -- Line: 137
    -- upvalues: UrlBuilder (val), UrlBase (val), HttpService (val), HttpRequest (val)
    -- types: a1: string, a2: table
    local v1 = UrlBuilder.new({path = "sharelinks/v1/get-or-create-link", base = UrlBase.APIS})()
    local v2 = HttpService:JSONEncode({linkType = a1, data = HttpService:JSONEncode(a2)})

    return (HttpRequest.config({
        requestFunction = function(a1, a2, a3) -- Line: 150; upvalues: HttpRequest (upval); types: a1: string, a2: string
            return HttpRequest.requestFunctions.RequestInternal(a1, a2, a3)
        end,
    })(
        v1,
        "POST",
        {postBody = v2}
    )):andThen(function(a1) -- Line: 155
        local responseBody = a1.responseBody or a1.result

        if responseBody and responseBody.linkId then
            return responseBody.linkId
        end

        error("Share link response missing linkId")
    end)
end

local function fetchShortShareUrl(a1, a2, a3)
    -- Line: 165
    -- upvalues: fetchShareLinkId (val), UrlBuilder (val)
    -- types: a1: string, a2: table, a3: function?
    return (fetchShareLinkId(a1, a2)):andThen(function(a1_2)
        -- Line: 171
        -- upvalues: a3 (val), UrlBuilder (upval), a1 (val)
        -- types: a1_2: string
        local v1 = tostring((DateTime.now()).UnixTimestampMillis)

        if a3 then
            a3(a1_2, v1)
        end

        return UrlBuilder.sharelinks.shortUrl({linkId = a1_2, type = a1, stamp = v1})
    end)
end

local function resolveShareUrl(a1)
    -- Line: 184
    -- upvalues: Promise (val), fetchLandingPageShareUrl (val), fetchShortShareUrl (val)
    -- types: a1: table
    local linkType = a1.linkType

    if linkType == nil then
        return Promise.resolve(a1.url)
    end

    local linkData = a1.linkData

    if linkData == nil then
        return Promise.reject((("Missing linkData in ShareLinkFetchData (linkType=%*)"):format(linkType)))
    end

    if linkType == "LandingPage" then
        return fetchLandingPageShareUrl(linkType, linkData)
    end

    return fetchShortShareUrl(linkType, linkData)
end

local function reportShareFailure(a1, a2, a3)
    -- Line: 199
    -- upvalues: SduiErrorType (val), SduiActionType (val), getSduiPageEntrySnackbarStore (val), Foundation (val)
    -- types: a2: string?
    a3.dependencies.logger.reportError(
        SduiErrorType.FailedToExecuteAction,
        {name = SduiActionType.Share, message = tostring(a1)},
        a3.appPage
    )

    if a2 then
        local v1 = a3.dependencies.localization:Format("Feature.Toast.NetworkingError.SomethingIsWrong")
        ;(getSduiPageEntrySnackbarStore()).show(
            a2,
            {title = v1, icon = Foundation.Enums.IconName.TriangleExclamation}
        )
    end
end

local function shareEntryImage(a1, a2, a3, a4, a5, a6)
    -- Line: 215
    -- upvalues: isImageShareInProgress (val), FFlagSduiImageShareFunnelTelemetry (val), createImageShareFunnel (val)
    -- upvalues: resolveShareUrl (val), u90 (val), SduiErrorType (val), SduiActionType (val), requestTemplateImage (val)
    -- upvalues: FFlagSduiImageShareLinkFallback (val), default (val), ImageShareError (val), reportShareFailure (val)
    -- upvalues: isDesktopPlatform (val), getSduiPageEntrySnackbarStore (val), Foundation (val), Promise (val)
    -- types: a1: string, a2: string, a3: table, a4: string?, a6: table
    local u19, v1

    if isImageShareInProgress() then
        return
    end

    if not FFlagSduiImageShareFunnelTelemetry then
        u19 = nil
    else
        v1 = {configKey = a1, template = a2}
        local linkType = a3.linkType or (if a3.url == nil then "None" else "Url")
        v1.linkType = linkType
        u19 = createImageShareFunnel(v1)
    end

    v1 = resolveShareUrl(a3)

    if FFlagSduiImageShareFunnelTelemetry and u19 then
        v1 = v1:andThen(function(a1) -- Line: 241; upvalues: u19 (val); types: a1: string?
            u19.linkSettled(if a1 == nil then "None" else "Resolved")
            return a1
        end)
    end

    local u45 = (v1:timeout(u90, "Share link timed out")):catch(function(a1)
        -- Line: 248
        -- upvalues: FFlagSduiImageShareFunnelTelemetry (upval), u19 (val), a5 (val), SduiErrorType (upval)
        -- upvalues: SduiActionType (upval)
        if FFlagSduiImageShareFunnelTelemetry and u19 then
            u19.linkSettled(if a1 ~= "Share link timed out" then "Failed" else "TimedOut")
        end

        a5.dependencies.logger.reportError(
            SduiErrorType.FailedToExecuteAction,
            {
                name = SduiActionType.Share,
                message = ("Share link failed open: %*"):format((tostring(a1))),
            },
            a5.appPage
        )

        return nil
    end)
    local v2 = {
        captureBackgroundColor = a6.captureBackgroundColor,
        captureBackgroundImage = a6.captureBackgroundImage,
        holdSpinnerUntil = u45,
    }
    v2.holdSpinnerOnFailure = if not FFlagSduiImageShareLinkFallback then nil else true
    v2.onRendered = if not FFlagSduiImageShareFunnelTelemetry then
        nil
    else
        if not u19 then nil else u19.cardLoaded
    v2.onCaptured = if not FFlagSduiImageShareFunnelTelemetry then
        nil
    else
        if not u19 then nil else u19.screenshotCaptured
    local v3 = requestTemplateImage(a1, a2, v2)

    if FFlagSduiImageShareLinkFallback then
        (v3:andThen(
            function(a1)
                -- Line: 272
                -- upvalues: u45 (val), FFlagSduiImageShareFunnelTelemetry (upval), u19 (val), default (upval), a3 (val)
                -- types: a1: string
                return u45:andThen(function(a1_2)
                    -- Line: 273
                    -- upvalues: FFlagSduiImageShareFunnelTelemetry (upval), u19 (upval), default (upval), a3 (upval)
                    -- upvalues: a1 (val)
                    -- types: a1_2: string?
                    if FFlagSduiImageShareFunnelTelemetry and u19 then
                        u19.shareSheetRequested("Image", a1_2 ~= nil)
                    end

                    default:shareImage({context = a3.shareUrlContext or "", image = a1, url = a1_2})
                end)
            end,
            function(a1)
                -- Line: 283
                -- upvalues: ImageShareError (upval), u45 (val), FFlagSduiImageShareFunnelTelemetry (upval), u19 (val)
                -- upvalues: reportShareFailure (upval), a4 (val), a5 (val), SduiErrorType (upval)
                -- upvalues: SduiActionType (upval), default (upval), a3 (val), isDesktopPlatform (upval)
                -- upvalues: getSduiPageEntrySnackbarStore (upval), Foundation (upval)
                local u4 = ImageShareError.getReason(a1)

                if u4 ~= ImageShareError.Reason.Cancelled then
                    return u45:andThen(function(a1_2)
                        -- Line: 297
                        -- upvalues: FFlagSduiImageShareFunnelTelemetry (upval), u19 (upval), u4 (val)
                        -- upvalues: reportShareFailure (upval), a1 (val), a4 (upval), a5 (upval), SduiErrorType (upval)
                        -- upvalues: SduiActionType (upval), default (upval), a3 (upval), isDesktopPlatform (upval)
                        -- upvalues: getSduiPageEntrySnackbarStore (upval), Foundation (upval)
                        -- types: a1_2: string?
                        if a1_2 == nil then
                            if FFlagSduiImageShareFunnelTelemetry and u19 then
                                u19.aborted(u4)
                            end

                            reportShareFailure(a1, a4, a5)

                            return
                        end

                        a5.dependencies.logger.reportError(
                            SduiErrorType.FailedToExecuteAction,
                            {
                                name = SduiActionType.Share,
                                message = ("Image capture failed, sharing the link: %*"):format((tostring(a1))),
                            },
                            a5.appPage
                        )

                        if FFlagSduiImageShareFunnelTelemetry and u19 then
                            u19.shareSheetRequested("Link", true, u4)
                        end

                        default:shareUrl({context = a3.shareUrlContext or "", url = a1_2})

                        if isDesktopPlatform() and a4 then
                            (getSduiPageEntrySnackbarStore()).show(
                                a4,
                                {
                                    title = a5.dependencies.localization:Format("Feature.GameDetails.Toast.LinkCopied"),
                                    icon = Foundation.Enums.IconName.CircleCheck,
                                }
                            )
                        end
                    end)
                end

                u45:cancel()

                if FFlagSduiImageShareFunnelTelemetry and u19 then
                    u19.aborted(u4)
                end
            end
        )):catch(function(a1) -- Line: 326; upvalues: reportShareFailure (upval), a4 (val), a5 (val)
            reportShareFailure(a1, a4, a5)
        end)
        return
    end

    ;((Promise.all({v3, u45})):andThen(function(a1)
        -- Line: 331
        -- upvalues: FFlagSduiImageShareFunnelTelemetry (upval), u19 (val), default (upval), a3 (val)
        -- types: a1: table
        local v1 = a1[1]
        local v2 = a1[2]

        if FFlagSduiImageShareFunnelTelemetry and u19 then
            u19.shareSheetRequested("Image", v2 ~= nil)
        end

        default:shareImage({context = a3.shareUrlContext or "", image = v1, url = v2})
    end)):catch(function(a1)
        -- Line: 343
        -- upvalues: FFlagSduiImageShareFunnelTelemetry (upval), u19 (val), ImageShareError (upval)
        -- upvalues: reportShareFailure (upval), a4 (val), a5 (val)
        local v1 = tostring(a1)

        if string.find(v1, "PageEntryImageShare was cancelled", 1, true) == nil
            and string.find(v1, "PageEntryImageShare was unmounted", 1, true) == nil
            and string.find(v1, "The screenshot was cancelled", 1, true) == nil then
            if FFlagSduiImageShareFunnelTelemetry and u19 then
                u19.aborted(ImageShareError.getReason(a1))
            end

            reportShareFailure(a1, a4, a5)

            return
        end

        if FFlagSduiImageShareFunnelTelemetry and u19 then
            u19.aborted(ImageShareError.Reason.Cancelled)
        end
    end)
end

return function(a1, a2, a3)
    -- Line: 365
    -- upvalues: SduiErrorType (val), SduiActionType (val), FFlagSduiImageShare (val), shareEntryImage (val)
    -- upvalues: Promise (val), fetchLandingPageShareUrl (val), fetchShareLinkId (val), UrlBuilder (val), default (val)
    -- upvalues: isDesktopPlatform (val), getSduiPageEntrySnackbarStore (val), Foundation (val)
    -- upvalues: getActionTelemetryFieldValue (val), FFlagLuaAppAddUniverseIdToEngagementEvents (val)
    -- upvalues: logExperienceDetailsShareAnalytics (val), reportShareFailure (val)
    local v1
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParams", name = SduiActionType.Share},
            a3.appPage
        )
        return
    end

    local shareLinkData = actionParams.shareLinkData

    if not shareLinkData then
        shareLinkData = {}
    end

    local u22 = actionParams.entryPointKey or nil
    local u25 = shareLinkData.shareUrlContext or ""
    local imageShareTemplate = actionParams.imageShareTemplate
    local configKey = a3.configKey

    if FFlagSduiImageShare
        and configKey ~= nil
        and typeof(imageShareTemplate) == "string"
        and imageShareTemplate ~= "" then
        local captureBackgroundColor = actionParams.captureBackgroundColor
        local Color3 = if typeof(captureBackgroundColor) ~= "Color3" then
            if typeof(captureBackgroundColor) ~= "table" then nil else captureBackgroundColor.Color3
        else
            captureBackgroundColor
        local captureBackgroundImage = actionParams.captureBackgroundImage
        local v2 = {captureBackgroundColor = Color3}
        v2.captureBackgroundImage = if type(captureBackgroundImage) ~= "string" then
            nil
        else
            if captureBackgroundImage == "" then nil else captureBackgroundImage

        shareEntryImage(configKey, imageShareTemplate, shareLinkData, u22, a3, v2)

        return
    end

    local v3 = shareLinkData.linkType ~= nil
    local u84 = nil
    local u85 = nil

    if not v3 then
        local url = shareLinkData.url
        v1 = if url ~= nil then
            Promise.resolve(url)
        else
            Promise.reject("Missing url in shareLinkData")
    else
        local linkType = shareLinkData.linkType
        local linkData = shareLinkData.linkData

        if linkData == nil then
            v1 = Promise.reject((("Missing linkData in ShareLinkFetchData (linkType=%*)"):format(linkType)))
        else
            local u106

            if not FFlagSduiImageShare then
                if not FFlagSduiImageShare then
                    v1 = (fetchShareLinkId(linkType, linkData)):andThen(function(a1)
                        -- Line: 434
                        -- upvalues: u84 (ref), u85 (ref), UrlBuilder (upval), linkType (val)
                        -- types: a1: string
                        u84 = a1
                        u85 = tostring((DateTime.now()).UnixTimestampMillis)

                        return UrlBuilder.sharelinks.shortUrl({linkId = a1, type = linkType, stamp = u85})
                    end)
                else
                    function u106(a1, a2)
                        -- Line: 428
                        -- upvalues: u84 (ref), u85 (ref)
                        -- types: a1: string, a2: string
                        u84 = a1
                        u85 = a2
                    end

                    v1 = (fetchShareLinkId(linkType, linkData)):andThen(function(a1)
                        -- Line: 171
                        -- upvalues: u106 (val), UrlBuilder (upval), linkType (val)
                        -- types: a1: string
                        local v1 = tostring((DateTime.now()).UnixTimestampMillis)

                        if u106 then
                            u106(a1, v1)
                        end

                        return UrlBuilder.sharelinks.shortUrl({linkId = a1, type = linkType, stamp = v1})
                    end)
                end
            elseif linkType == "LandingPage" then
                v1 = fetchLandingPageShareUrl(linkType, linkData)
            elseif not FFlagSduiImageShare then
                v1 = (fetchShareLinkId(linkType, linkData)):andThen(function(a1)
                    -- Line: 434
                    -- upvalues: u84 (ref), u85 (ref), UrlBuilder (upval), linkType (val)
                    -- types: a1: string
                    u84 = a1
                    u85 = tostring((DateTime.now()).UnixTimestampMillis)

                    return UrlBuilder.sharelinks.shortUrl({linkId = a1, type = linkType, stamp = u85})
                end)
            else
                function u106(a1, a2) -- Line: 428; upvalues: u84 (ref), u85 (ref); types: a1: string, a2: string
                    u84 = a1
                    u85 = a2
                end

                v1 = (fetchShareLinkId(linkType, linkData)):andThen(function(a1)
                    -- Line: 171
                    -- upvalues: u106 (val), UrlBuilder (upval), linkType (val)
                    -- types: a1: string
                    local v1 = tostring((DateTime.now()).UnixTimestampMillis)

                    if u106 then
                        u106(a1, v1)
                    end

                    return UrlBuilder.sharelinks.shortUrl({linkId = a1, type = linkType, stamp = v1})
                end)
            end
        end
    end

    ;(v1:andThen(function(a1_2)
        -- Line: 454
        -- upvalues: default (upval), u25 (val), isDesktopPlatform (upval), u22 (val), a3 (val)
        -- upvalues: getSduiPageEntrySnackbarStore (upval), Foundation (upval), shareLinkData (val)
        -- upvalues: getActionTelemetryFieldValue (upval), a1 (val), a2 (val)
        -- upvalues: FFlagLuaAppAddUniverseIdToEngagementEvents (upval), logExperienceDetailsShareAnalytics (upval)
        -- upvalues: u84 (ref), u85 (ref)
        -- types: a1_2: string
        local v1
        local v2 = {context = u25, url = a1_2}

        default:shareUrl(v2)

        if isDesktopPlatform() and u22 then
            v1 = a3.dependencies.localization:Format("Feature.GameDetails.Toast.LinkCopied")
            ;(getSduiPageEntrySnackbarStore()).show(
                u22,
                {title = v1, icon = Foundation.Enums.IconName.CircleCheck}
            )
        end

        if shareLinkData.linkType == "ExperienceDetails" then
            v1 = getActionTelemetryFieldValue(a1, a2, "rootPlaceId")
                or getActionTelemetryFieldValue(a1, a2, "placeId")

            if v1 ~= nil then
                v2 = getActionTelemetryFieldValue(a1, a2, "ctx") or "ExperienceDetailsShare"

                if FFlagLuaAppAddUniverseIdToEngagementEvents then
                    local universeId = getActionTelemetryFieldValue(a1, a2, "universeId")

                    if universeId == nil and type(shareLinkData.linkData) == "table" then
                        universeId = shareLinkData.linkData.universeId
                    end

                    local v3 = logExperienceDetailsShareAnalytics
                    local v4 = tostring(v1)
                    local v5 = if universeId == nil then nil else tostring(universeId)

                    v3(v4, v2, u84, u85, v5)

                    return
                end

                logExperienceDetailsShareAnalytics(tostring(v1), v2, u84, u85)
            end
        end
    end)):catch(function(a1)
        -- Line: 497
        -- upvalues: FFlagSduiImageShare (upval), reportShareFailure (upval), u22 (val), a3 (val), SduiErrorType (upval)
        -- upvalues: SduiActionType (upval), getSduiPageEntrySnackbarStore (upval), Foundation (upval)
        if FFlagSduiImageShare then
            reportShareFailure(a1, u22, a3)
            return
        end

        a3.dependencies.logger.reportError(
            SduiErrorType.FailedToExecuteAction,
            {name = SduiActionType.Share, message = tostring(a1)},
            a3.appPage
        )

        if u22 then
            local v1 = a3.dependencies.localization:Format("Feature.Toast.NetworkingError.SomethingIsWrong")
            ;(getSduiPageEntrySnackbarStore()).show(
                u22,
                {title = v1, icon = Foundation.Enums.IconName.TriangleExclamation}
            )
        end
    end)
end