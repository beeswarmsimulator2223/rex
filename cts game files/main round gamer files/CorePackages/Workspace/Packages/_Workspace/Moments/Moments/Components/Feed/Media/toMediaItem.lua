-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Media.toMediaItem
-- Decompile time: 13.92 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local HttpService = game:GetService("HttpService")
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)

require(Parent.MomentsTypes)

local FFlagMomentsOptimisticProfilePending = require(Parent.SharedFlags).FFlagMomentsOptimisticProfilePending
local tutils = require(Parent.tutils)

require(Moments.Components.Feed.FeedTypes)

local FFlagMomentsRenderAvatarPostsInFeed = require(Parent.SharedFlags).FFlagMomentsRenderAvatarPostsInFeed
local FFlagMomentsDeferAvatarPostsHydration = require(Parent.SharedFlags).FFlagMomentsDeferAvatarPostsHydration
local FFlagMomentsServeEDPVideos = require(Parent.SharedFlags).FFlagMomentsServeEDPVideos
local FFlagMomentsTTSFeedPlayback = require(Moments.Flags.FFlagMomentsTTSFeedPlayback)
local FFlagMomentsTTSPendingPreviewPlayback = require(Moments.Flags.FFlagMomentsTTSPendingPreviewPlayback)
local GetFFlagMomentsRenderPostAssets = require(Parent.MomentsCommon.GetFFlagMomentsRenderPostAssets)
local deriveMomentFromPost = require(Moments.Utils.deriveMomentFromPost)
local MomentsGetPostAssetStore = require(Parent.DataHydration.MomentsGetPostAssetStore)
local FFlagMomentsVideoPermissionContextFix = MomentsCommon.Flags.FFlagMomentsVideoPermissionContextFix
local getRbxThumb = Foundation.Utility.getRbxThumb
local ThumbnailType = Foundation.Enums.ThumbnailType

local function getMediaContentUri(a1, a2, a3) -- Line: 56; types: a1: number, a3: string?
    local v1 = ("rbxassetid://%*"):format(a1)

    if a2 == Enum.CaptureType.Video and a3 ~= nil then
        return (("%*&accessContext=%*&permissionContext=ignoreUniverse"):format(v1, a3))
    end

    return v1
end

local function getMediaContents(a1, a2, a3)
    -- Line: 65
    -- upvalues: FFlagMomentsVideoPermissionContextFix (val)
    -- types: a1: number, a3: string?
    local fromUri = Content.fromUri
    local v1 = ("rbxassetid://%*"):format(a1)
    local v2 = fromUri(if a2 ~= Enum.CaptureType.Video then v1 else if a3 ~= nil then ("%*&accessContext=%*&permissionContext=ignoreUniverse"):format(v1, a3) else v1)

    if FFlagMomentsVideoPermissionContextFix
        and game.GameId == 0
        and a2 == Enum.CaptureType.Video
        and a3 ~= nil then
        return (Content.fromUri((("rbxassetid://%*&accessContext=%*"):format(a1, a3)))), v2
    end

    return v2, nil
end

local function getLocalTts(a1, a2) -- Line: 87; types: a1: userdata?
    if a1 ~= nil and a2 ~= nil then
        local tts = a2.tts

        if tts ~= nil and tts.text ~= nil and tts.text ~= "" then
            return tts
        end

        return nil
    end

    return nil
end

return function(a1, a2)
    -- Line: 98
    -- upvalues: FFlagMomentsRenderAvatarPostsInFeed (val), FFlagMomentsTTSFeedPlayback (val)
    -- upvalues: FFlagMomentsDeferAvatarPostsHydration (val), GetFFlagMomentsRenderPostAssets (val)
    -- upvalues: FFlagMomentsOptimisticProfilePending (val), FFlagMomentsServeEDPVideos (val), HttpService (val)
    -- upvalues: getRbxThumb (val), ThumbnailType (val), getMediaContents (val)
    -- upvalues: FFlagMomentsTTSPendingPreviewPlayback (val), MomentsGetPostAssetStore (val), deriveMomentFromPost (val)
    -- upvalues: tutils (val)
    -- types: a2: table?
    local u5 = false

    if a2 ~= nil then
        u5 = a2.includeLocalTts == true
    end

    if FFlagMomentsRenderAvatarPostsInFeed and a1.kind == "avatarMoment" then
        local moment = a1.moment
        local edits = moment.metadata.edits

        if not FFlagMomentsTTSFeedPlayback and edits ~= nil and edits.ttsAudios ~= nil then
            edits = table.clone(edits)
            edits.ttsAudios = nil
        end

        local u19 = {isExternalBase = true, momentId = moment.momentId}
        u19.sourceKey = ("avatar-post:%*"):format(moment.momentId)
        u19.content = Content.none
        u19.captureType = Enum.CaptureType.Screenshot
        u19.edits = edits
        local deferred = a1.deferred

        if FFlagMomentsDeferAvatarPostsHydration and deferred ~= nil then
            u19.sourceKey = ("avatar-post-pending:%*"):format(moment.momentId)

            function u19.resolve(a1)
                -- Line: 119
                -- upvalues: deferred (val), u19 (val), moment (val), FFlagMomentsTTSFeedPlayback (upval)
                deferred.startLoading()

                local v1 = deferred.getLoadResult(a1)

                if v1 ~= nil and v1.item ~= nil then
                    local v2 = table.clone(u19)
                    v2.sourceKey = ("avatar-post:%*"):format(moment.momentId)
                    v2.resolve = nil
                    local edits = v1.item.moment.metadata.edits

                    if not FFlagMomentsTTSFeedPlayback and edits ~= nil and edits.ttsAudios ~= nil then
                        edits = table.clone(edits)
                        edits.ttsAudios = nil
                    end

                    v2.edits = edits

                    return v2
                end

                return u19
            end
        end

        return u19
    end

    if a1.kind ~= "moment" then
        return nil
    end

    local moment_2 = a1.moment

    if moment_2 ~= nil and moment_2.metadata ~= nil then
        local v1, v2, v3, v4

        if GetFFlagMomentsRenderPostAssets() then
            local function createMediaItem(a1, a2)
                -- Line: 149
                -- upvalues: FFlagMomentsOptimisticProfilePending (upval), FFlagMomentsServeEDPVideos (upval)
                -- upvalues: HttpService (upval), getRbxThumb (upval), ThumbnailType (upval)
                -- upvalues: FFlagMomentsTTSFeedPlayback (upval), getMediaContents (upval)
                -- upvalues: FFlagMomentsTTSPendingPreviewPlayback (upval), u5 (val)
                -- types: a2: string
                local v1, v2, v3, v4
                local localContent = if not FFlagMomentsOptimisticProfilePending then
                    nil
                else
                    a1.localContent
                local assetId = a1.assetId
                local assetAccessContext = if not FFlagMomentsServeEDPVideos then
                    a1.metadata.assetAccessContext
                else
                    if a1.entityType ~= "edpVideo" then a1.metadata.assetAccessContext else nil
                local v5 = if assetAccessContext == nil then
                    nil
                else
                    if assetAccessContext == "" then nil else HttpService:UrlEncode(assetAccessContext)

                if localContent ~= nil then
                    v2 = localContent
                elseif not (assetId > 0) then
                    v2 = nil
                else
                    v2 = Content.fromUri(if v5 == nil then getRbxThumb(ThumbnailType.Asset, assetId) else ("%*&accessContext=%*"):format(getRbxThumb(ThumbnailType.Asset, assetId), v5))
                end

                local edits = a1.metadata.edits

                if not FFlagMomentsTTSFeedPlayback and edits ~= nil and edits.ttsAudios ~= nil then
                    v3 = table.clone(edits)
                    v3.ttsAudios = nil
                    edits = v3
                end

                v3, v4 = getMediaContents(assetId, a1.metadata.captureType, v5)
                local v6 = {momentId = a1.momentId, sourceKey = a2, content = localContent or v3}
                v6.preloadContent = if localContent ~= nil then nil else v4
                v6.posterContent = v2
                v6.captureType = a1.metadata.captureType
                v6.edits = edits

                if not FFlagMomentsTTSPendingPreviewPlayback
                    or not FFlagMomentsTTSFeedPlayback
                    or not u5
                    or localContent == nil then
                    v1 = nil
                elseif edits ~= nil then
                    local tts = edits.tts
                    v1 = if tts == nil then
                        nil
                    else
                        if tts.text == nil then nil else if tts.text ~= "" then tts else nil
                else
                    v1 = nil
                end

                v6.localTts = v1

                return v6
            end

            local u57 = createMediaItem(moment_2, (("json:%*"):format(moment_2.assetId)))
            local postAssetId = if moment_2.postAsset == nil then
                nil
            else
                moment_2.postAsset.postAssetId

            if postAssetId ~= nil and not (postAssetId <= 0) then
                function u57.resolve(a1)
                    -- Line: 205
                    -- upvalues: MomentsGetPostAssetStore (upval), postAssetId (val), deriveMomentFromPost (upval)
                    -- upvalues: moment_2 (val), createMediaItem (val), u57 (val), tutils (upval)
                    local v1 = MomentsGetPostAssetStore(false).getAndFetchPostAsset(postAssetId).data(a1)

                    if v1 ~= nil then
                        local v2 = deriveMomentFromPost(moment_2, v1)

                        if v2 ~= nil then
                            local v3 = createMediaItem(v2, (("post:%*"):format(postAssetId)))
                            v3.cornerRadius = u57.cornerRadius

                            if v3.content.Uri == u57.content.Uri
                                and v3.captureType == u57.captureType then
                                local deepEqual = tutils.deepEqual
                                local edits = v3.edits or {}
                                local edits_2 = u57.edits or {}

                                if deepEqual(edits, edits_2) then
                                    v3.sourceKey = u57.sourceKey
                                end
                            end

                            return v3
                        end
                    end

                    return u57
                end

                return u57
            end

            return u57
        end

        local assetId_2 = moment_2.assetId
        local localContent = if not FFlagMomentsOptimisticProfilePending then nil else moment_2.localContent
        local assetAccessContext = if not FFlagMomentsServeEDPVideos then
            moment_2.metadata.assetAccessContext
        else
            if moment_2.entityType ~= "edpVideo" then
                moment_2.metadata.assetAccessContext
            else
                nil
        local v5 = if assetAccessContext == nil then
            nil
        else
            if assetAccessContext == "" then nil else HttpService:UrlEncode(assetAccessContext)

        if localContent ~= nil then
            v4 = localContent
        elseif not (assetId_2 > 0) then
            v4 = nil
        else
            v4 = Content.fromUri(if v5 == nil then getRbxThumb(ThumbnailType.Asset, assetId_2) else ("%*&accessContext=%*"):format(getRbxThumb(ThumbnailType.Asset, assetId_2), v5))
        end

        local edits_2 = moment_2.metadata.edits

        if not FFlagMomentsTTSFeedPlayback and edits_2 ~= nil and edits_2.ttsAudios ~= nil then
            v1 = table.clone(edits_2)
            v1.ttsAudios = nil
            edits_2 = v1
        end

        v1, v2 = getMediaContents(assetId_2, moment_2.metadata.captureType, v5)
        local v6 = {momentId = moment_2.momentId, content = localContent or v1}
        v6.preloadContent = if localContent ~= nil then nil else v2
        v6.posterContent = v4
        v6.captureType = moment_2.metadata.captureType
        v6.edits = edits_2

        if not FFlagMomentsTTSPendingPreviewPlayback
            or not FFlagMomentsTTSFeedPlayback
            or not u5
            or localContent == nil then
            v3 = nil
        elseif edits_2 ~= nil then
            local tts = edits_2.tts
            v3 = if tts == nil then
                nil
            else
                if tts.text == nil then nil else if tts.text ~= "" then tts else nil
        else
            v3 = nil
        end

        v6.localTts = v3

        return v6
    end

    return nil
end