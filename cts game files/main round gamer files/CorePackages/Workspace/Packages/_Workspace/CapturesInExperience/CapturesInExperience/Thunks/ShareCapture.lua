-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Thunks.ShareCapture
-- Decompile time: 11.46 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local CaptureService = game:GetService("CaptureService")
local LocalizationService = game:GetService("LocalizationService")
local default = require(Parent.ExternalContentSharingProtocol).ExternalContentSharingProtocol.default
local Localization = require(Parent.RobloxAppLocales).Localization
local SocialStopwatch = require(Parent.SocialStopwatch)
local CaptureType = require(Parent_2.Enums.CaptureType)
local Constants = require(Parent_2.Constants)
local ServerType = require(Parent_2.Enums.ServerType)
local EventNames = require(Parent_2.Analytics.EventNames)

require(Parent_2.Enums.ExternalShareSourceType)

local FireEvent = require(Parent_2.Analytics.FireEvent)
local getPlaceIdFromCapture = require(Parent_2.Utils.getPlaceIdFromCapture)
local Networking = require(Parent_2.App.Networking)

require(Parent_2.Types)

local FFlagUseRbxstorageInGallery = require(Parent_2.Flags.FFlagUseRbxstorageInGallery)
local FFlagEnableCapturesGalleryRetrievalCoreScript = require(Parent_2.Flags.FFlagEnableCapturesGalleryRetrievalCoreScript)
local FFlagCapturesInExpMomentsToastShareButton = require(Parent_2.Flags.FFlagCapturesInExpMomentsToastShareButton)

if FFlagCapturesInExpMomentsToastShareButton then
    CaptureService = require(Parent_2.Services.CaptureService)
end

local ShareLinksNetworking = Networking.ShareLinksNetworking
local LinkType = Networking.ShareLinksRodux.Enums.LinkType
local u86 = Localization.new(LocalizationService.RobloxLocaleId)

local function shareImage(a1, a2)
    -- Line: 40
    -- upvalues: default (val), Constants (val), u86 (val)
    -- types: a1: string, a2: string?
    if not default then
        return
    end

    assert(default ~= nil, "ExternalContentSharingProtocol is required")

    default:shareImage({
        context = Constants.CapturesContext,
        image = a1,
        shareSheetTitle = u86:Format("Feature.Captures.Action.ShareYourCapture"),
        url = a2,
    })
end

local function shareVideo(a1, a2)
    -- Line: 55
    -- upvalues: default (val), Constants (val), u86 (val)
    -- types: a1: string, a2: string?
    if not default then
        return
    end

    assert(default ~= nil, "ExternalContentSharingProtocol is required")

    default:shareVideo({
        context = Constants.CapturesContext,
        shareSheetTitle = u86:Format("Feature.Captures.Action.ShareYourCapture"),
        url = a2,
        video = a1,
    })
end

local function shareCapture(a1, a2)
    -- Line: 70
    -- upvalues: FFlagCapturesInExpMomentsToastShareButton (val), FFlagEnableCapturesGalleryRetrievalCoreScript (val)
    -- upvalues: CaptureService (ref), shareVideo (val), shareImage (val), FFlagUseRbxstorageInGallery (val)
    -- upvalues: CaptureType (val)
    -- types: a2: string?
    local v1

    if FFlagCapturesInExpMomentsToastShareButton
        and not FFlagEnableCapturesGalleryRetrievalCoreScript
        and typeof(a1) ~= "table" then
        if a1.CaptureType == Enum.CaptureType.Video then
            shareVideo(CaptureService:PreVideoCaptureShared(a1), a2)
            CaptureService:OnVideoCaptureShared(a1)

            return
        end

        v1 = CaptureService:PreCaptureShared(a1)
        shareImage(v1, a2)
        CaptureService:OnCaptureShared(v1)

        return
    end

    if FFlagEnableCapturesGalleryRetrievalCoreScript and a1.CaptureTime ~= nil then
        v1 = CaptureService:PreCaptureShared(a1)

        if a1.CaptureType ~= Enum.CaptureType.Video then
            shareImage(v1, a2)
        else
            shareVideo(v1, a2)
        end

        CaptureService:OnCaptureObjectShared(a1)

        return
    end

    if FFlagUseRbxstorageInGallery and a1.type == CaptureType.Video then
        shareVideo(CaptureService:PreVideoCaptureShared(a1.videoCapture), a2)
        CaptureService:OnVideoCaptureShared(a1.videoCapture)

        return
    end

    shareImage(a1.filePath, a2)
    CaptureService:OnCaptureShared(a1.filePath)
end

local function sendShareLatencyEvent(a1)
    -- Line: 112
    -- upvalues: SocialStopwatch (val), FireEvent (val), EventNames (val)
    local v1 = SocialStopwatch.Stopwatch.stop(SocialStopwatch.Events.CaptureShared)
    FireEvent(
        EventNames.CapturesShareLatency,
        {statValue = if not v1 then nil else v1.timeElapsed, externalShareSource = a1}
    )
end

return function(a1, a2, a3)
    -- Line: 120
    -- upvalues: ServerType (val), FFlagCapturesInExpMomentsToastShareButton (val)
    -- upvalues: FFlagEnableCapturesGalleryRetrievalCoreScript (val), CaptureType (val), shareCapture (val)
    -- upvalues: FireEvent (val), EventNames (val), SocialStopwatch (val), getPlaceIdFromCapture (val), LinkType (val)
    -- upvalues: ShareLinksNetworking (val)
    -- types: a3: string?
    return function(a1_2)
        -- Line: 125
        -- upvalues: ServerType (upval), FFlagCapturesInExpMomentsToastShareButton (upval)
        -- upvalues: FFlagEnableCapturesGalleryRetrievalCoreScript (upval), a1 (val), CaptureType (upval)
        -- upvalues: shareCapture (upval), FireEvent (upval), EventNames (upval), a2 (val), SocialStopwatch (upval)
        -- upvalues: getPlaceIdFromCapture (upval), a3 (val), LinkType (upval), ShareLinksNetworking (upval)
        local v1 = a1_2:getState().ServerType == ServerType.StandardServer
        local v2 = FFlagCapturesInExpMomentsToastShareButton
            and not FFlagEnableCapturesGalleryRetrievalCoreScript and typeof(a1) ~= "table"
        local v3 = if FFlagEnableCapturesGalleryRetrievalCoreScript then
            a1.CaptureType == Enum.CaptureType.Video
        else
            if not v2 then
                a1.type == CaptureType.Video
            else
                a1.CaptureType == Enum.CaptureType.Video

        if not v1 then
            shareCapture(a1)
            FireEvent(EventNames.CapturesShareFromNonStandardServer)

            local v4 = a2
            local v5 = SocialStopwatch.Stopwatch.stop(SocialStopwatch.Events.CaptureShared)

            FireEvent(
                EventNames.CapturesShareLatency,
                {
                    statValue = if not v5 then nil else v5.timeElapsed,
                    externalShareSource = v4,
                }
            )

            return
        end

        local JobId = nil
        local PlaceId = game.PlaceId
        local SourcePlaceId = if not v2 then
            if not v3 then
                getPlaceIdFromCapture(a1)
            else
                if not FFlagEnableCapturesGalleryRetrievalCoreScript then
                    a1.videoCapture.SourcePlaceId
                else
                    a1.SourcePlaceId
        else
            a1.SourcePlaceId

        if PlaceId == SourcePlaceId then
            JobId = game.JobId
        end

        local v6 = {
            instanceId = JobId,
            launchData = a3,
            linkType = LinkType.ScreenshotInvite.rawValue(),
            placeId = SourcePlaceId,
        }
        ;((a1_2:dispatch((ShareLinksNetworking.GenerateLink.API(v6)))):andThen(function(a1_2)
            -- Line: 163
            -- upvalues: shareCapture (upval), a1 (upval), a2 (upval), SocialStopwatch (upval), FireEvent (upval)
            -- upvalues: EventNames (upval)
            local shortUrl = a1_2.responseBody.shortUrl
            shareCapture(a1, shortUrl)

            local v1 = a2
            local v2 = SocialStopwatch.Stopwatch.stop(SocialStopwatch.Events.CaptureShared)

            FireEvent(
                EventNames.CapturesShareLatency,
                {
                    statValue = if not v2 then nil else v2.timeElapsed,
                    externalShareSource = v1,
                }
            )
        end)):catch(function(a1_2)
            -- Line: 168
            -- upvalues: FireEvent (upval), EventNames (upval), shareCapture (upval), a1 (upval), a2 (upval)
            -- upvalues: SocialStopwatch (upval)
            warn("GenerateLink failed with error:", a1_2)

            FireEvent(
                EventNames.ShareCaptureGenerateLinkFailed,
                {httpError = a1_2.HttpError}
            )

            shareCapture(a1)

            local v1 = a2
            local v2 = SocialStopwatch.Stopwatch.stop(SocialStopwatch.Events.CaptureShared)

            FireEvent(
                EventNames.CapturesShareLatency,
                {
                    statValue = if not v2 then nil else v2.timeElapsed,
                    externalShareSource = v1,
                }
            )
        end)
    end
end