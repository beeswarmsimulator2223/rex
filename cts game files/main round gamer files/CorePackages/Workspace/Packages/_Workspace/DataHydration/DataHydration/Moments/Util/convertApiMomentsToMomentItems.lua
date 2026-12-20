-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.Util.convertApiMomentsToMomentItems
-- Decompile time: 35.55 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local MomentsTypes = require(Parent.MomentsTypes)
local SharedFlags = require(Parent.SharedFlags)
local FFlagMomentsServeEDPVideos = SharedFlags.FFlagMomentsServeEDPVideos
local GetFFlagMomentsRenderPostAssets = require(Parent.MomentsCommon.GetFFlagMomentsRenderPostAssets)

require(DataHydration.Moments.MomentsStoreTypes)

local convertApiMomentComments = require(DataHydration.Moments.Util.convertApiMomentComments)
local FFlagMomentsStickerOverlayNormalization = require(DataHydration.Moments.FFlagMomentsStickerOverlayNormalization)
local FFlagMomentsComments = SharedFlags.FFlagMomentsComments
local FFlagMomentsCommentsIxpEnabled = SharedFlags.FFlagMomentsCommentsIxpEnabled
local FFlagProfileMomentSceneOutfitPoster = SharedFlags.FFlagProfileMomentSceneOutfitPoster
local FFlagEnableMomentsCommentReporting = SharedFlags.FFlagEnableMomentsCommentReporting
local FFlagMomentsRenderAvatarPostsInFeed = SharedFlags.FFlagMomentsRenderAvatarPostsInFeed
local MomentStatus = MomentsTypes.Enums.MomentStatus
local BuilderSansMedium = Enum.Font.BuilderSansMedium
local u42 = Color3.new(0, 0, 0)
local Center = Enum.TextXAlignment.Center
local u47 = UDim2.fromScale(0.5, 0.5)

local function toCaptureType(a1) -- Line: 35; types: a1: string?
    if a1 == "Screenshot" then
        return Enum.CaptureType.Screenshot
    end

    return Enum.CaptureType.Video
end

local function toMomentStatus(a1) -- Line: 43; upvalues: MomentStatus (val); types: a1: string?
    if a1 == MomentStatus.Deleted then
        return MomentStatus.Deleted
    end

    return MomentStatus.Public
end

local function toMomentEntityType(a1) -- Line: 51; upvalues: FFlagMomentsServeEDPVideos (val); types: a1: string?
    if a1 ~= "experience" and a1 ~= "ad" then
        if FFlagMomentsServeEDPVideos and a1 == "edpVideo" then
            return a1
        end

        return nil
    end

    return a1
end

local function toEnumItem(a1, a2, a3) -- Line: 61
    if typeof(a2) == "EnumItem" then
        return a2
    end

    if type(a2) ~= "string" then
        return a3
    end

    local u13 = (string.match(a2, "([^%.]+)$")) or a2
    local success, err = pcall(function() -- Line: 70; upvalues: a1 (val), u13 (val)
        return a1[u13]
    end)

    if success and err ~= nil then
        return err
    end

    return a3
end

local function toColor3(a1) -- Line: 79; upvalues: u42 (val)
    if typeof(a1) == "Color3" then
        return a1
    end

    if type(a1) ~= "table" then
        return u42
    end

    local R = a1.R or a1.r or a1.Red or a1.red or a1[1]
    local G = a1.G or a1.g or a1.Green or a1.green or a1[2]
    local B = a1.B or a1.b or a1.Blue or a1.blue or a1[3]

    if type(R) == "number" and type(G) == "number" and type(B) == "number" then
        if not (R > 1) and not (G > 1) and not (B > 1) then
            return Color3.new(R, G, B)
        end

        return Color3.fromRGB(R, G, B)
    end

    return u42
end

local function toUDim2(a1) -- Line: 100; upvalues: u47 (val)
    if typeof(a1) == "UDim2" then
        return a1
    end

    if type(a1) ~= "table" then
        return u47
    end

    if type(a1[1]) == "number" and type(a1[2]) == "number" then
        return UDim2.fromScale(a1[1], a1[2])
    end

    local X = a1.X or a1.x
    local Y = a1.Y or a1.y

    if type(X) == "table" and type(Y) == "table" then
        return UDim2.new(X.Scale or X.scale or 0, X.Offset or X.offset or 0, Y.Scale or Y.scale or 0, Y.Offset or Y.offset or 0)
    end

    return UDim2.new(a1.XScale or a1.xScale or a1.scaleX or a1[1] or 0.5, a1.XOffset or a1.xOffset or a1.offsetX or a1[2] or 0, a1.YScale or a1.yScale or a1.scaleY or a1[3] or 0.5, a1.YOffset or a1.yOffset or a1.offsetY or a1[4] or 0)
end

local function normalizeTextOverlayEdit(a1)
    -- Line: 131
    -- upvalues: toUDim2 (val), toEnumItem (val), BuilderSansMedium (val), toColor3 (val), Center (val)
    if type(a1) ~= "table" then
        return nil
    end

    local textOverlayStyle = a1.textOverlayStyle or {}

    return {
        position = toUDim2(a1.position),
        rotation = if type(a1.rotation) ~= "number" then 0 else a1.rotation,
        scale = if type(a1.scale) ~= "number" then 1 else a1.scale,
        text = if type(a1.text) ~= "string" then "" else a1.text,
        textOverlayStyle = {
            font = toEnumItem(Enum.Font, textOverlayStyle.font, BuilderSansMedium),
            fontColor = toColor3(textOverlayStyle.fontColor),
            fontSize = if type(textOverlayStyle.fontSize) ~= "number" then 16 else textOverlayStyle.fontSize,
            textXAlignment = toEnumItem(Enum.TextXAlignment, textOverlayStyle.textXAlignment, Center),
        },
        zIndex = if type(a1.zIndex) ~= "number" then 1 else a1.zIndex,
    }
end

local function normalizeStickerOverlayEdit(a1) -- Line: 154; upvalues: toUDim2 (val)
    if type(a1) ~= "table" then
        return nil
    end

    if type(a1.stickerURI) == "string" and a1.stickerURI ~= "" then
        return {
            position = toUDim2(a1.position),
            rotation = if type(a1.rotation) ~= "number" then 0 else a1.rotation,
            scale = if type(a1.scale) ~= "number" then 1 else a1.scale,
            stickerSize = if type(a1.stickerSize) ~= "number" then 1 else a1.stickerSize,
            stickerURI = if type(a1.stickerURI) ~= "string" then "" else a1.stickerURI,
            zIndex = if type(a1.zIndex) ~= "number" then 1 else a1.zIndex,
        }
    end

    return nil
end

local function normalizeTtsEdit(a1) -- Line: 173
    if type(a1) ~= "table" then
        return nil
    end

    local v1 = tonumber(a1.assetId)

    if v1 ~= nil and not (v1 <= 0) then
        return {
            text = if type(a1.text) ~= "string" then "" else a1.text,
            voiceId = if type(a1.voiceId) ~= "number" then 0 else a1.voiceId,
            startTime = if type(a1.startTime) ~= "number" then 0 else a1.startTime,
            assetId = v1,
            assetAccessContext = if type(a1.assetAccessContext) ~= "string" then nil else a1.assetAccessContext,
        }
    end

    return nil
end

local function normalizeCaptureEdits(a1)
    -- Line: 191
    -- upvalues: normalizeTextOverlayEdit (val), FFlagMomentsStickerOverlayNormalization (val)
    -- upvalues: normalizeStickerOverlayEdit (val), normalizeTtsEdit (val)
    local v1, v2

    if a1 == nil then
        return nil
    end

    local v3 = nil

    if type(a1.textOverlays) == "table" then
        local v4
        v1 = {}

        for i, j in a1.textOverlays do
            v4 = normalizeTextOverlayEdit(j)

            if v4 ~= nil then
                table.insert(v1, v4)
            end
        end

        if #v1 > 0 then
            v3 = v1
        end
    end

    v1 = nil

    if FFlagMomentsStickerOverlayNormalization() and type(a1.stickerOverlays) == "table" then
        local v5
        v2 = {}

        for k, n in a1.stickerOverlays do
            v5 = normalizeStickerOverlayEdit(n)

            if v5 ~= nil then
                table.insert(v2, v5)
            end
        end

        if #v2 > 0 then
            v1 = v2
        end
    end

    v2 = nil

    if type(a1.ttsAudios) == "table" then
        local v6
        local v7 = {}

        for m, i5 in a1.ttsAudios do
            v6 = normalizeTtsEdit(i5)

            if v6 ~= nil then
                table.insert(v7, v6)
            end
        end

        if #v7 > 0 then
            v2 = v7
        end
    end

    return {
        trim = a1.trim,
        music = a1.music,
        ttsAudios = v2,
        textOverlays = v3,
        stickerOverlays = v1,
    }
end

local function reactionTotal(a1) -- Line: 248
    if a1 ~= nil and a1.counts ~= nil then
        local v1 = 0

        for i, j in a1.counts do
            v1 = v1 + j
        end

        return v1
    end

    return nil
end

local function convertApiMomentToMomentItem(a1)
    -- Line: 261
    -- upvalues: FFlagMomentsRenderAvatarPostsInFeed (val), FFlagMomentsServeEDPVideos (val)
    -- upvalues: normalizeCaptureEdits (val), MomentStatus (val), FFlagEnableMomentsCommentReporting (val)
    -- upvalues: GetFFlagMomentsRenderPostAssets (val), FFlagMomentsComments (val), FFlagMomentsCommentsIxpEnabled (val)
    -- upvalues: convertApiMomentComments (val), FFlagProfileMomentSceneOutfitPoster (val)
    local captionedAssetMoment = a1.captionedAssetMoment
    local postAssetId = if not FFlagMomentsRenderAvatarPostsInFeed then
        nil
    else
        if a1.postAsset == nil then nil else a1.postAsset.postAssetId
    local v1 = FFlagMomentsRenderAvatarPostsInFeed

    if v1 then
        if captionedAssetMoment == nil then
            v1 = false

            if a1.entityType == "avatar" then
                v1 = false

                if typeof(postAssetId) == "number" then
                    v1 = postAssetId > 0
                end
            end
        elseif captionedAssetMoment.captureType == "Avatar" then
            v1 = false

            if typeof(postAssetId) == "number" then
                v1 = postAssetId > 0
            end
        else
            v1 = false

            if a1.entityType == "avatar" then
                v1 = false

                if typeof(postAssetId) == "number" then
                    v1 = postAssetId > 0
                end
            end
        end
    end

    if FFlagMomentsRenderAvatarPostsInFeed and captionedAssetMoment == nil and v1 then
        captionedAssetMoment = {assetId = 0, captureType = "Avatar"}
    end

    local owner = a1.owner
    local v2 = if not FFlagMomentsServeEDPVideos then nil else a1.entityType == "edpVideo"
    local id = if not FFlagMomentsServeEDPVideos or not v2 then
        a1.entityId or a1.id
    else
        a1.id
            or (if captionedAssetMoment == nil or captionedAssetMoment.assetId == nil then
                nil
            else
                tostring(captionedAssetMoment.assetId))
    local feedItemId = a1.feedItemId

    if captionedAssetMoment ~= nil and captionedAssetMoment.assetId ~= nil then
        local Deleted, entityType, experienceCta, experienceId, postAsset, reactions, status, v3, v4, v5, v6, v7

        if FFlagMomentsServeEDPVideos and v2 then
            if id ~= nil and feedItemId ~= nil and feedItemId ~= "" then
                experienceCta = if a1.primaryCta == nil then nil else a1.primaryCta.experienceCta
                experienceId = if not FFlagMomentsServeEDPVideos then
                    nil
                else
                    if experienceCta ~= nil then
                        experienceCta.experienceId
                    else
                        if not v2 then nil else tonumber(a1.entityId)
                v3 = normalizeCaptureEdits(if captionedAssetMoment.captureType ~= "Screenshot" then captionedAssetMoment.videoCaptureEdits else captionedAssetMoment.screenshotCaptureEdits)
                status = captionedAssetMoment.status or a1.status
                Deleted = if status ~= MomentStatus.Deleted then
                    MomentStatus.Public
                else
                    MomentStatus.Deleted
                v4 = {assetId = captionedAssetMoment.assetId}
                v4.channelId = if not FFlagEnableMomentsCommentReporting then
                    nil
                else
                    if type(a1.channelId) ~= "string" then
                        nil
                    else
                        if a1.channelId == "" then nil else a1.channelId
                v4.creatorId = if not FFlagMomentsServeEDPVideos then
                    owner.id
                else
                    if owner == nil then 0 else if owner.id == nil then 0 else owner.id
                v4.isModerated = captionedAssetMoment.isModerated
                v5 = {
                    assetToken = captionedAssetMoment.assetToken,
                    assetTotalDuration = captionedAssetMoment.assetTotalDuration,
                    assetAccessContext = captionedAssetMoment.assetAccessContext,
                }
                v5.captureType = if captionedAssetMoment.captureType ~= "Screenshot" then
                    Enum.CaptureType.Video
                else
                    Enum.CaptureType.Screenshot
                v5.description = captionedAssetMoment.caption
                v5.edits = v3
                v5.experienceName = if experienceCta == nil then nil else experienceCta.experienceName
                reactions = a1.reactions

                if reactions == nil then
                    v6 = nil
                elseif reactions.counts ~= nil then
                    v7 = 0

                    for i, j in reactions.counts do
                        v7 = v7 + j
                    end

                    v6 = v7
                else
                    v6 = nil
                end

                v5.likeCount = v6
                v5.partnerUploadType = captionedAssetMoment.partnerUploadType
                v5.placeId = if experienceCta == nil then nil else experienceCta.placeId
                v5.universeId = if not FFlagMomentsServeEDPVideos then
                    if experienceCta == nil then nil else experienceCta.experienceId
                else
                    experienceId
                v4.metadata = v5

                if not FFlagMomentsServeEDPVideos then
                    v5 = nil
                else
                    entityType = a1.entityType
                    v5 = if entityType == "experience" then
                        entityType
                    else
                        if entityType ~= "ad" then
                            if not FFlagMomentsServeEDPVideos then
                                nil
                            else
                                if entityType ~= "edpVideo" then nil else entityType
                        else
                            entityType
                end

                v4.entityType = v5
                v4.momentId = id
                v4.postAsset = if not FFlagMomentsRenderAvatarPostsInFeed then
                    if not GetFFlagMomentsRenderPostAssets()
                        or a1.postAsset == nil or a1.postAsset.postAssetId == nil then
                        nil
                    else
                        {postAssetId = a1.postAsset.postAssetId}
                else
                    if v1 then
                        {isAvatar = true, postAssetId = postAssetId}
                    else
                        if not GetFFlagMomentsRenderPostAssets()
                            or a1.postAsset == nil or a1.postAsset.postAssetId == nil then
                            nil
                        else
                            {postAssetId = a1.postAsset.postAssetId}
                v5 = {feedItemId = feedItemId, tracingId = a1.feedSessionId}
                v4.recommendationMetadata = v5
                v4.status = Deleted

                if type(a1.feedCreatedTime) == "string" and a1.feedCreatedTime ~= "" then
                    v4.createdAt = a1.feedCreatedTime
                end

                if FFlagMomentsComments or FFlagMomentsCommentsIxpEnabled then
                    v5 = convertApiMomentComments(a1.comments)

                    if v5 ~= nil then
                        v4.comments = v5
                    end
                end

                if FFlagProfileMomentSceneOutfitPoster and captionedAssetMoment.captureType == "Avatar" then
                    v4.metadata.isMomentScene = true
                    postAsset = a1.postAsset

                    if v4.postAsset == nil and postAsset ~= nil and postAsset.postAssetId ~= nil then
                        v4.postAsset = {postAssetId = postAsset.postAssetId}
                    end
                end

                return v4
            end

            return nil
        end

        if owner ~= nil
            and owner.id ~= nil
            and id ~= nil
            and feedItemId ~= nil
            and feedItemId ~= "" then
            experienceCta = if a1.primaryCta == nil then nil else a1.primaryCta.experienceCta
            experienceId = if not FFlagMomentsServeEDPVideos then
                nil
            else
                if experienceCta ~= nil then
                    experienceCta.experienceId
                else
                    if not v2 then nil else tonumber(a1.entityId)
            v3 = normalizeCaptureEdits(if captionedAssetMoment.captureType ~= "Screenshot" then captionedAssetMoment.videoCaptureEdits else captionedAssetMoment.screenshotCaptureEdits)
            status = captionedAssetMoment.status or a1.status
            Deleted = if status ~= MomentStatus.Deleted then
                MomentStatus.Public
            else
                MomentStatus.Deleted
            v4 = {assetId = captionedAssetMoment.assetId}
            v4.channelId = if not FFlagEnableMomentsCommentReporting then
                nil
            else
                if type(a1.channelId) ~= "string" then
                    nil
                else
                    if a1.channelId == "" then nil else a1.channelId
            v4.creatorId = if not FFlagMomentsServeEDPVideos then
                owner.id
            else
                if owner == nil then 0 else if owner.id == nil then 0 else owner.id
            v4.isModerated = captionedAssetMoment.isModerated
            v5 = {
                assetToken = captionedAssetMoment.assetToken,
                assetTotalDuration = captionedAssetMoment.assetTotalDuration,
                assetAccessContext = captionedAssetMoment.assetAccessContext,
            }
            v5.captureType = if captionedAssetMoment.captureType ~= "Screenshot" then
                Enum.CaptureType.Video
            else
                Enum.CaptureType.Screenshot
            v5.description = captionedAssetMoment.caption
            v5.edits = v3
            v5.experienceName = if experienceCta == nil then nil else experienceCta.experienceName
            reactions = a1.reactions

            if reactions == nil then
                v6 = nil
            elseif reactions.counts ~= nil then
                v7 = 0

                for k, n in reactions.counts do
                    v7 = v7 + n
                end

                v6 = v7
            else
                v6 = nil
            end

            v5.likeCount = v6
            v5.partnerUploadType = captionedAssetMoment.partnerUploadType
            v5.placeId = if experienceCta == nil then nil else experienceCta.placeId
            v5.universeId = if not FFlagMomentsServeEDPVideos then
                if experienceCta == nil then nil else experienceCta.experienceId
            else
                experienceId
            v4.metadata = v5

            if not FFlagMomentsServeEDPVideos then
                v5 = nil
            else
                entityType = a1.entityType
                v5 = if entityType == "experience" then
                    entityType
                else
                    if entityType ~= "ad" then
                        if not FFlagMomentsServeEDPVideos then
                            nil
                        else
                            if entityType ~= "edpVideo" then nil else entityType
                    else
                        entityType
            end

            v4.entityType = v5
            v4.momentId = id
            v4.postAsset = if not FFlagMomentsRenderAvatarPostsInFeed then
                if not GetFFlagMomentsRenderPostAssets()
                    or a1.postAsset == nil or a1.postAsset.postAssetId == nil then
                    nil
                else
                    {postAssetId = a1.postAsset.postAssetId}
            else
                if v1 then
                    {isAvatar = true, postAssetId = postAssetId}
                else
                    if not GetFFlagMomentsRenderPostAssets()
                        or a1.postAsset == nil or a1.postAsset.postAssetId == nil then
                        nil
                    else
                        {postAssetId = a1.postAsset.postAssetId}
            v5 = {feedItemId = feedItemId, tracingId = a1.feedSessionId}
            v4.recommendationMetadata = v5
            v4.status = Deleted

            if type(a1.feedCreatedTime) == "string" and a1.feedCreatedTime ~= "" then
                v4.createdAt = a1.feedCreatedTime
            end

            if FFlagMomentsComments or FFlagMomentsCommentsIxpEnabled then
                v5 = convertApiMomentComments(a1.comments)

                if v5 ~= nil then
                    v4.comments = v5
                end
            end

            if FFlagProfileMomentSceneOutfitPoster and captionedAssetMoment.captureType == "Avatar" then
                v4.metadata.isMomentScene = true
                postAsset = a1.postAsset

                if v4.postAsset == nil and postAsset ~= nil and postAsset.postAssetId ~= nil then
                    v4.postAsset = {postAssetId = postAsset.postAssetId}
                end
            end

            return v4
        end
    end

    return nil
end

return function(a1) -- Line: 380; upvalues: convertApiMomentToMomentItem (val); types: a1: table?
    local v1
    local v2 = {}

    if a1 == nil then
        return v2
    end

    for i, v in ipairs(a1) do
        v1 = convertApiMomentToMomentItem(v)

        if v1 ~= nil then
            table.insert(v2, v1)
        end
    end

    return v2
end