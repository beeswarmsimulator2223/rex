-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Utils.deriveMomentFromPost
-- Decompile time: 47.23 ms

local Parent = script:FindFirstAncestor("Moments").Parent
require(Parent.MomentsTypes)

local SharedFlags = require(Parent.SharedFlags)
local FFlagMomentsAvatarLookTryOn = SharedFlags.FFlagMomentsAvatarLookTryOn
local FFlagMomentsRenderAvatarPostsInFeed = SharedFlags.FFlagMomentsRenderAvatarPostsInFeed
local u14 = {
    TEXT_X_ALIGNMENT_LEFT = Enum.TextXAlignment.Left,
    TEXT_X_ALIGNMENT_CENTER = Enum.TextXAlignment.Center,
    TEXT_X_ALIGNMENT_RIGHT = Enum.TextXAlignment.Right,
}

local function toEnumFont(a1) -- Line: 21
    if type(a1) ~= "string" then
        return nil
    end

    local v1 = string.match(a1, "^ENUMERATED_FONT_(.+)$")

    if v1 ~= nil and v1 ~= "INVALID" then
        local u9 = {}

        for i in string.gmatch(v1, "[^_]+") do
            table.insert(u9, (string.upper((string.sub(i, 1, 1)))) .. (string.lower((string.sub(i, 2)))))
        end

        local success, err = pcall(function() -- Line: 33; upvalues: u9 (val)
            return Enum.Font[table.concat(u9)]
        end)

        if success then
            return err
        end

        return nil
    end

    return nil
end

local function durationSeconds(a1) -- Line: 39
    if a1 == nil then
        return 0
    end

    return (a1.seconds or 0) + (a1.nanos or 0) / 1000000000
end

local function toTrim(a1) -- Line: 46
    local v1

    if a1 == nil then
        return nil
    end

    local offset_duration = a1.offset_duration
    local v2 = if offset_duration ~= nil then
        (offset_duration.seconds or 0) + (offset_duration.nanos or 0) / 1000000000
    else
        0
    local duration = a1.duration

    if (if duration ~= nil then (duration.seconds or 0) + (duration.nanos or 0) / 1000000000 else 0)
        <= 0 then
        return nil
    end

    return {startTime = v2, endTime = v2 + v1}
end

local function toTextOverlay(a1, a2, a3) -- Line: 61; upvalues: toEnumFont (val), u14 (val)
    local transform = a1.transform
    local v1 = if transform == nil then
        UDim2.fromScale(0.5, 0.5)
    else
        if transform.position == nil then
            UDim2.fromScale(0.5, 0.5)
        else
            UDim2.fromScale(transform.position.x, transform.position.y)
    local font_source = if a2.font == nil then nil else a2.font.font_source
    local v2 = if font_source == nil then
        nil
    else
        if font_source.type ~= "enumerated_font" then nil else toEnumFont(font_source.value)
    local font_color = a2.font_color
    local v3 = {position = v1}
    v3.rotation = if transform == nil then 0 else transform.rotation
    v3.scale = if transform == nil then 1 else if transform.scale == 0 then 1 else transform.scale
    v3.text = a2.text
    local v4 = {font = v2 or a3 or Enum.Font.BuilderSansMedium}
    local v5 = if font_color == nil then
        Color3.new(0, 0, 0)
    else
        Color3.new(font_color.r, font_color.g, font_color.b)
    v4.fontColor = v5
    v4.fontSize = if not (0 < a2.font_size) then 16 else a2.font_size
    local Center = u14[a2.text_x_alignment] or Enum.TextXAlignment.Center
    v4.textXAlignment = Center
    v3.textOverlayStyle = v4
    v3.zIndex = if type(a1.z_index) ~= "number" then
        1
    else
        if not (0 < a1.z_index) then 1 else a1.z_index

    return v3
end

local function musicStartTime(a1, a2) -- Line: 92
    local source_trim = if a2.source_trim == nil then a1.time_range else a2.source_trim

    if source_trim == nil then
        return 0
    end

    local offset_duration = source_trim.offset_duration

    if offset_duration == nil then
        return 0
    end

    return (offset_duration.seconds or 0) + (offset_duration.nanos or 0) / 1000000000
end

local function getTtsAssetAccessContext(a1, a2) -- Line: 97; types: a2: number
    if a1 ~= nil and a1.ttsAudios ~= nil then
        for i, j in a1.ttsAudios do
            if j.assetId == a2 then
                return j.assetAccessContext
            end
        end

        return nil
    end

    return nil
end

local function applyPostMetadata(a1, a2) -- Line: 109
    if a2 == nil then
        return
    end

    if a2.caption ~= nil and a2.caption ~= "" then
        a1.description = a2.caption
    end

    if a2.total_duration ~= nil then
        local total_duration = a2.total_duration
        a1.assetTotalDuration = if total_duration ~= nil then
            (total_duration.seconds or 0) + (total_duration.nanos or 0) / 1000000000
        else
            0
    end

    if a2.origin ~= nil and a2.origin ~= 0 and a2.origin ~= "POST_ORIGIN_INVALID" then
        a1.hasAuthoritativePartnerUploadType = true
        a1.partnerUploadType = if a2.origin ~= "POST_ORIGIN_INFLUENCER_UPLOAD" then nil else "influencer"
    end
end

return function(a1, a2)
    -- Line: 127
    -- upvalues: FFlagMomentsRenderAvatarPostsInFeed (val), toTextOverlay (val), FFlagMomentsAvatarLookTryOn (val)
    -- upvalues: applyPostMetadata (val)
    local Video, assetAccessContext, assetId, asset_id, asset_id_2, captureType, content, content_2, duration, edits,
        font, offset_duration, offset_duration_2, offset_duration_3, slots, source_trim, stickerOverlays, tracks,
        trim, ttsAudios, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, value,
        value_3, value_4
    local dispatch = 0

    while true do
        if dispatch < 91 then
            if dispatch < 85 then
                if dispatch < 3 then
                    if dispatch < 1 then
                        v8 = table.clone(a1.metadata)
                        edits = v8.edits
                        v16 = {}
                        dispatch = if edits == nil then 2 else 1
                    else
                        stickerOverlays = if dispatch < 2 then edits.stickerOverlays else nil
                        dispatch = 3
                    end
                elseif dispatch < 4 then
                    v16.stickerOverlays = stickerOverlays
                    v17 = {}
                    v18 = {}
                    asset_id = nil
                    Video = nil
                    v19 = false
                    tracks = a2.tracks
                    dispatch = if tracks then 5 else 4
                elseif dispatch < 5 then
                    tracks = {}
                    dispatch = 5
                else
                    v4 = nil
                    v5 = nil
                    local dispatchExit = nil
                    v2, v1 = a2, a1

                    for i10, i11 in tracks, v4, v5 do
                        local dispatch2 = 6

                        while true do
                            if dispatch2 < 7 then
                                slots = i11.slots
                                dispatch2 = if slots then 8 else 7
                            else
                                if not (dispatch2 < 8) then
                                    v6 = nil
                                    v7 = nil
                                    local dispatchExit2 = nil

                                    for i12, i13 in slots, v6, v7 do
                                        local dispatch3 = 9

                                        while true do
                                            if dispatch3 < 44 then
                                                if dispatch3 < 26 then
                                                    if dispatch3 < 17 then
                                                        if dispatch3 < 13 then
                                                            if dispatch3 < 11 then
                                                                if dispatch3 < 10 then
                                                                    content = i13.content

                                                                    if content == nil then
                                                                        break
                                                                    else
                                                                        dispatch3 = 10
                                                                    end
                                                                else
                                                                    dispatch3 = if content.type
                                                                        ~= "visual" then
                                                                        43
                                                                    else
                                                                        11
                                                                end
                                                            elseif dispatch3 < 12 then
                                                                value = content.value
                                                                content_2 = value.content

                                                                if content_2 == nil then
                                                                    break
                                                                else
                                                                    dispatch3 = 12
                                                                end
                                                            else
                                                                dispatch3 = if content_2.type ~= "video" then
                                                                    27
                                                                else
                                                                    13
                                                            end
                                                        elseif dispatch3 < 15 then
                                                            dispatch3 = if dispatch3 < 14 then
                                                                if asset_id ~= nil then 27 else 14
                                                            else
                                                                if not (0 < content_2.value.asset_id) then
                                                                    27
                                                                else
                                                                    15
                                                        elseif dispatch3 < 16 then
                                                            asset_id = content_2.value.asset_id
                                                            Video = Enum.CaptureType.Video
                                                            trim = content_2.value.trim
                                                            dispatch3 = if trim ~= nil then 17 else 16
                                                        else
                                                            v10 = nil
                                                            dispatch3 = 26
                                                        end
                                                    elseif dispatch3 < 21 then
                                                        if dispatch3 < 19 then
                                                            if dispatch3 < 18 then
                                                                offset_duration = trim.offset_duration
                                                                dispatch3 = if offset_duration ~= nil then
                                                                    19
                                                                else
                                                                    18
                                                            else
                                                                v12 = 0
                                                                dispatch3 = 20
                                                            end
                                                        elseif dispatch3 < 20 then
                                                            v12 = (offset_duration.seconds or 0)
                                                                + (offset_duration.nanos or 0) / 1000000000
                                                            dispatch3 = 20
                                                        else
                                                            duration = trim.duration
                                                            dispatch3 = if duration ~= nil then 22 else 21
                                                        end
                                                    elseif dispatch3 < 23 then
                                                        v13 = if dispatch3 < 22 then
                                                            0
                                                        else
                                                            (duration.seconds or 0)
                                                                + (duration.nanos or 0) / 1000000000
                                                        dispatch3 = 23
                                                    elseif dispatch3 < 24 then
                                                        dispatch3 = if not (v13 <= 0) then 25 else 24
                                                    else
                                                        v10 = if dispatch3 < 25 then
                                                            nil
                                                        else
                                                            {startTime = v12, endTime = v12 + v13}
                                                        dispatch3 = 26
                                                    end
                                                elseif dispatch3 < 35 then
                                                    if dispatch3 < 30 then
                                                        if not (dispatch3 < 28) then
                                                            dispatch3 = if dispatch3 < 29 then
                                                                if asset_id ~= nil then 31 else 29
                                                            else
                                                                if not (0 < content_2.value.asset_id) then
                                                                    31
                                                                else
                                                                    30
                                                        elseif dispatch3 < 27 then
                                                            v16.trim = v10
                                                            break
                                                        else
                                                            dispatch3 = if content_2.type ~= "image" then
                                                                31
                                                            else
                                                                28
                                                        end
                                                    elseif dispatch3 < 32 then
                                                        if dispatch3 < 31 then
                                                            asset_id = content_2.value.asset_id
                                                            Video = Enum.CaptureType.Screenshot
                                                            break
                                                        else
                                                            dispatch3 = if not FFlagMomentsRenderAvatarPostsInFeed then
                                                                34
                                                            else
                                                                32
                                                        end
                                                    elseif dispatch3 < 33 then
                                                        dispatch3 = if content_2.type ~= "scene" then
                                                            34
                                                        else
                                                            33
                                                    elseif dispatch3 < 34 then
                                                        v19 = true
                                                        break
                                                    elseif content_2.type ~= "text_label" then
                                                        break
                                                    else
                                                        dispatch3 = 35
                                                    end
                                                elseif dispatch3 < 39 then
                                                    if dispatch3 < 37 then
                                                        if dispatch3 < 36 then
                                                            v10 = #v17 + 1
                                                            dispatch3 = if edits == nil then 38 else 36
                                                        else
                                                            dispatch3 = if edits.textOverlays == nil then
                                                                38
                                                            else
                                                                37
                                                        end
                                                    else
                                                        v11 = if dispatch3 < 38 then
                                                            edits.textOverlays[v10]
                                                        else
                                                            nil
                                                        dispatch3 = 39
                                                    end
                                                elseif dispatch3 < 41 then
                                                    if dispatch3 < 40 then
                                                        dispatch3 = if v11 == nil then 41 else 40
                                                    else
                                                        font = v11.textOverlayStyle.font
                                                        dispatch3 = 42
                                                    end
                                                elseif dispatch3 < 42 then
                                                    font = nil
                                                    dispatch3 = 42
                                                elseif dispatch3 < 43 then
                                                    table.insert(v17, (toTextOverlay(value, content_2.value, font)))
                                                    break
                                                else
                                                    dispatch3 = if content.type ~= "audio" then 74 else 44
                                                end
                                            elseif dispatch3 < 62 then
                                                if dispatch3 < 53 then
                                                    if dispatch3 < 48 then
                                                        if dispatch3 < 46 then
                                                            if dispatch3 < 45 then
                                                                value_3 = content.value
                                                                dispatch3 = if value_3.audio_type
                                                                    ~= "AUDIO_TYPE_MUSIC" then
                                                                    56
                                                                else
                                                                    45
                                                            else
                                                                dispatch3 = if v16.music ~= nil then
                                                                    56
                                                                else
                                                                    46
                                                            end
                                                        elseif dispatch3 < 47 then
                                                            dispatch3 = if not (0 < value_3.asset_id) then
                                                                56
                                                            else
                                                                47
                                                        else
                                                            v9 = {assetId = value_3.asset_id}
                                                            dispatch3 = if value_3.source_trim == nil then
                                                                49
                                                            else
                                                                48
                                                        end
                                                    elseif dispatch3 < 50 then
                                                        source_trim = if dispatch3 < 49 then
                                                            value_3.source_trim
                                                        else
                                                            i13.time_range
                                                        dispatch3 = 50
                                                    elseif dispatch3 < 51 then
                                                        dispatch3 = if source_trim == nil then 54 else 51
                                                    elseif dispatch3 < 52 then
                                                        offset_duration_2 = source_trim.offset_duration
                                                        dispatch3 = if offset_duration_2 ~= nil then 53 else 52
                                                    else
                                                        v10 = 0
                                                        dispatch3 = 55
                                                    end
                                                elseif dispatch3 < 57 then
                                                    if dispatch3 < 55 then
                                                        v10 = if dispatch3 < 54 then
                                                            (offset_duration_2.seconds or 0)
                                                                + (offset_duration_2.nanos or 0) / 1000000000
                                                        else
                                                            0
                                                        dispatch3 = 55
                                                    elseif dispatch3 < 56 then
                                                        v9.startTime = v10
                                                        v16.music = v9
                                                        break
                                                    elseif value_3.audio_type ~= "AUDIO_TYPE_TTS" then
                                                        break
                                                    else
                                                        dispatch3 = 57
                                                    end
                                                elseif dispatch3 < 59 then
                                                    if dispatch3 < 58 then
                                                        if value_3.context == nil then
                                                            break
                                                        else
                                                            dispatch3 = 58
                                                        end
                                                    elseif value_3.context.type ~= "tts" then
                                                        break
                                                    else
                                                        dispatch3 = 59
                                                    end
                                                elseif dispatch3 < 60 then
                                                    if not (0 < value_3.asset_id) then
                                                        break
                                                    else
                                                        dispatch3 = 60
                                                    end
                                                elseif dispatch3 < 61 then
                                                    value_4 = value_3.context.value
                                                    v12 = {text = value_4.text, voiceId = value_4.voice_id}
                                                    dispatch3 = if i13.time_range == nil then 64 else 61
                                                else
                                                    offset_duration_3 = i13.time_range.offset_duration
                                                    dispatch3 = if offset_duration_3 ~= nil then 63 else 62
                                                end
                                            elseif dispatch3 < 74 then
                                                if dispatch3 < 66 then
                                                    if dispatch3 < 64 then
                                                        v13 = if dispatch3 < 63 then
                                                            0
                                                        else
                                                            (offset_duration_3.seconds or 0)
                                                                + (offset_duration_3.nanos or 0) / 1000000000
                                                        dispatch3 = 65
                                                    elseif dispatch3 < 65 then
                                                        v13 = 0
                                                        dispatch3 = 65
                                                    else
                                                        v12.startTime = v13
                                                        v12.assetId = value_3.asset_id
                                                        asset_id_2 = value_3.asset_id
                                                        dispatch3 = if edits == nil then 67 else 66
                                                    end
                                                elseif dispatch3 < 68 then
                                                    if dispatch3 < 67 then
                                                        dispatch3 = if edits.ttsAudios ~= nil then 68 else 67
                                                    else
                                                        assetAccessContext = nil
                                                        dispatch3 = 73
                                                    end
                                                elseif dispatch3 < 72 then
                                                    ttsAudios = edits.ttsAudios
                                                    v14 = nil
                                                    v15 = nil
                                                    local dispatchExit3 = nil

                                                    for i14, i15 in ttsAudios, v14, v15 do
                                                        local dispatch4 = 69

                                                        while true do
                                                            if not (dispatch4 < 70) then
                                                                assetAccessContext = i15.assetAccessContext
                                                                dispatchExit3 = 73
                                                                break
                                                            end

                                                            if i15.assetId ~= asset_id_2 then
                                                                break
                                                            else
                                                                dispatch4 = 70
                                                            end
                                                        end

                                                        if dispatchExit3 then
                                                            break
                                                        end
                                                    end

                                                    dispatch3 = if dispatchExit3 == 73 then 73 else 72
                                                else
                                                    if not (dispatch3 < 73) then
                                                        v12.assetAccessContext = assetAccessContext
                                                        table.insert(v18, v12)
                                                        break
                                                    end

                                                    assetAccessContext = nil
                                                    dispatch3 = 73
                                                end
                                            elseif dispatch3 < 78 then
                                                if dispatch3 < 76 then
                                                    dispatch3 = if dispatch3 < 75 then
                                                        if content.type ~= "experience_annotation" then
                                                            79
                                                        else
                                                            75
                                                    else
                                                        if not (0 < content.value.universe_id) then
                                                            77
                                                        else
                                                            76
                                                elseif dispatch3 < 77 then
                                                    v8.universeId = content.value.universe_id
                                                    dispatch3 = 77
                                                elseif not (0 < content.value.place_id) then
                                                    break
                                                else
                                                    dispatch3 = 78
                                                end
                                            elseif dispatch3 < 80 then
                                                if dispatch3 < 79 then
                                                    v8.placeId = content.value.place_id
                                                    break
                                                elseif not FFlagMomentsAvatarLookTryOn then
                                                    break
                                                else
                                                    dispatch3 = 80
                                                end
                                            elseif not (dispatch3 < 81) then
                                                if not (dispatch3 < 82) then
                                                    v8.outfitId = content.value.outfit_id
                                                    break
                                                end

                                                if not (0 < content.value.outfit_id) then
                                                    break
                                                else
                                                    dispatch3 = 82
                                                end
                                            elseif content.type ~= "avatar_annotation" then
                                                break
                                            else
                                                dispatch3 = 81
                                            end
                                        end

                                        if dispatchExit2 then
                                            break
                                        end
                                    end

                                    if not dispatchExit2 then end

                                    break
                                end

                                slots = {}
                                dispatch2 = 8
                            end
                        end

                        if dispatchExit then
                            break
                        end
                    end

                    dispatch = 85
                end
            elseif dispatch < 88 then
                dispatch = if dispatch < 86 then
                    if asset_id == nil then 87 else 86
                else
                    if dispatch < 87 then
                        if Video ~= nil then 90 else 87
                    else
                        if not FFlagMomentsRenderAvatarPostsInFeed then 89 else 88
            elseif dispatch < 89 then
                dispatch = if v19 then 90 else 89
            elseif dispatch < 90 then
                return nil
            else
                dispatch = if not (#v17 > 0) then 92 else 91
            end
        elseif dispatch < 97 then
            if dispatch < 94 then
                if dispatch < 92 then
                    v16.textOverlays = v17
                    dispatch = 92
                elseif dispatch < 93 then
                    dispatch = if not (#v18 > 0) then 94 else 93
                else
                    v16.ttsAudios = v18
                    dispatch = 94
                end
            elseif dispatch < 95 then
                applyPostMetadata(v8, v2.metadata)

                dispatch = if not FFlagMomentsRenderAvatarPostsInFeed then 97 else 95
            elseif dispatch < 96 then
                dispatch = if Video ~= nil then 97 else 96
            else
                captureType = v8.captureType
                dispatch = 98
            end
        elseif dispatch < 100 then
            if dispatch < 98 then
                captureType = Video
                dispatch = 98
            elseif dispatch < 99 then
                v8.captureType = captureType
                v8.edits = v16
                v3 = table.clone(v1)
                dispatch = if not FFlagMomentsRenderAvatarPostsInFeed then 101 else 99
            else
                dispatch = if asset_id ~= nil then 101 else 100
            end
        else
            if dispatch < 101 then
                assetId = v1.assetId
            else
                if not (dispatch < 102) then
                    v3.assetId = assetId
                    v3.metadata = v8

                    return v3
                end

                assetId = asset_id
            end

            dispatch = 102
        end
    end
end