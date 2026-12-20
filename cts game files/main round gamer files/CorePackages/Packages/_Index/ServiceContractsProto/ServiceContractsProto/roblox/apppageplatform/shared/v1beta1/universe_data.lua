-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.universe_data
-- Decompile time: 23.42 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local v1 = {}

require(script.Parent.custom_options)

local u25 = {}
u25.__index = u25

function u25.new(a1) -- Line: 121; upvalues: u25 (val); types: a1: table?
    local v1 = {id = if a1 == nil then nil else if a1.id ~= nil then a1.id else nil}
    v1.name = if a1 == nil then nil else if a1.name ~= nil then a1.name else nil
    v1.description = if a1 == nil then
        nil
    else
        if a1.description ~= nil then a1.description else nil
    v1.root_place_id = if a1 == nil then
        nil
    else
        if a1.root_place_id ~= nil then a1.root_place_id else nil
    v1.creator_type = if a1 == nil then
        nil
    else
        if a1.creator_type ~= nil then a1.creator_type else nil
    v1.creator_id = if a1 == nil then nil else if a1.creator_id ~= nil then a1.creator_id else nil
    v1.player_count = if a1 == nil then
        nil
    else
        if a1.player_count ~= nil then a1.player_count else nil
    v1.total_up_votes = if a1 == nil then
        nil
    else
        if a1.total_up_votes ~= nil then a1.total_up_votes else nil
    v1.total_down_votes = if a1 == nil then
        nil
    else
        if a1.total_down_votes ~= nil then a1.total_down_votes else nil
    v1.is_voice_supported = if a1 == nil then
        nil
    else
        if a1.is_voice_supported ~= nil then a1.is_voice_supported else nil
    v1.is_camera_supported = if a1 == nil then
        nil
    else
        if a1.is_camera_supported ~= nil then a1.is_camera_supported else nil
    v1.localized_fiat_price = if a1 == nil then
        nil
    else
        if a1.localized_fiat_price ~= nil then a1.localized_fiat_price else nil
    v1.genre_l1 = if a1 == nil then nil else if a1.genre_l1 ~= nil then a1.genre_l1 else nil
    v1.genre_l2 = if a1 == nil then nil else if a1.genre_l2 ~= nil then a1.genre_l2 else nil
    v1.maximum_server_size = if a1 == nil then
        nil
    else
        if a1.maximum_server_size ~= nil then a1.maximum_server_size else nil
    v1.created_date = if a1 == nil then
        nil
    else
        if a1.created_date ~= nil then a1.created_date else nil
    v1.updated_date = if a1 == nil then
        nil
    else
        if a1.updated_date ~= nil then a1.updated_date else nil
    v1.favorite_count = if a1 == nil then
        nil
    else
        if a1.favorite_count ~= nil then a1.favorite_count else nil
    v1.total_visits = if a1 == nil then
        nil
    else
        if a1.total_visits ~= nil then a1.total_visits else nil
    v1.canonical_url_path = if a1 == nil then
        nil
    else
        if a1.canonical_url_path ~= nil then a1.canonical_url_path else nil
    v1.game_minimum_age = if a1 == nil then
        nil
    else
        if a1.game_minimum_age ~= nil then a1.game_minimum_age else nil
    v1.game_age_display_name = if a1 == nil then
        nil
    else
        if a1.game_age_display_name ~= nil then a1.game_age_display_name else nil
    v1.content_maturity = if a1 == nil then
        nil
    else
        if a1.content_maturity ~= nil then a1.content_maturity else nil
    v1.is_officially_licensed = if a1 == nil then
        nil
    else
        if a1.is_officially_licensed ~= nil then a1.is_officially_licensed else nil
    v1.refund_policy_text = if a1 == nil then
        nil
    else
        if a1.refund_policy_text ~= nil then a1.refund_policy_text else nil
    v1.refund_article_id = if a1 == nil then
        nil
    else
        if a1.refund_article_id ~= nil then a1.refund_article_id else nil
    v1.preview_video_id = if a1 == nil then
        nil
    else
        if a1.preview_video_id ~= nil then a1.preview_video_id else nil
    v1.creation_source = if a1 == nil then
        nil
    else
        if a1.creation_source ~= nil then a1.creation_source else nil
    v1.promotional_text = if a1 == nil then
        nil
    else
        if a1.promotional_text ~= nil then a1.promotional_text else nil
    v1.moment_video_asset_id = if a1 == nil then
        nil
    else
        if a1.moment_video_asset_id ~= nil then a1.moment_video_asset_id else nil
    v1.is_community_licensed = if a1 == nil then
        nil
    else
        if a1.is_community_licensed ~= nil then a1.is_community_licensed else nil
    v1.summary = if a1 == nil then nil else if a1.summary ~= nil then a1.summary else nil
    v1.tags = if a1 == nil then {} else if a1.tags ~= nil then a1.tags else {}
    v1.rating_authority = if a1 == nil then
        nil
    else
        if a1.rating_authority ~= nil then a1.rating_authority else nil
    v1.age_rating_display_text = if a1 == nil then
        nil
    else
        if a1.age_rating_display_text ~= nil then a1.age_rating_display_text else nil
    v1.rating_minimized_icon_content_id = if a1 == nil then
        nil
    else
        if a1.rating_minimized_icon_content_id ~= nil then a1.rating_minimized_icon_content_id else nil
    v1.rating_descriptors = if a1 == nil then
        {}
    else
        if a1.rating_descriptors ~= nil then a1.rating_descriptors else {}
    v1.interactive_elements = if a1 == nil then
        {}
    else
        if a1.interactive_elements ~= nil then a1.interactive_elements else {}
    v1.rating_full_icon_content_id = if a1 == nil then
        nil
    else
        if a1.rating_full_icon_content_id ~= nil then a1.rating_full_icon_content_id else nil
    v1.rating_minimized_icon_aspect_ratio = if a1 == nil then
        nil
    else
        if a1.rating_minimized_icon_aspect_ratio ~= nil then
            a1.rating_minimized_icon_aspect_ratio
        else
            nil
    v1.rating_full_icon_aspect_ratio = if a1 == nil then
        nil
    else
        if a1.rating_full_icon_aspect_ratio ~= nil then a1.rating_full_icon_aspect_ratio else nil

    return (setmetatable(v1, u25))
end

function u25.encode(a1) -- Line: 194; upvalues: proto (val)
    local v1, v2, v3, v4
    local v5 = buffer.create(0)
    local v6 = 0

    if a1.id ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 1, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, a1.id)
        v5 = v1
        v6 = v2
    end

    if a1.name ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.name)
        v5 = v1
        v6 = v2
    end

    if a1.description ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 3, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.description)
        v5 = v1
        v6 = v2
    end

    if a1.root_place_id ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 4, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, a1.root_place_id)
        v5 = v1
        v6 = v2
    end

    if a1.creator_type ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 5, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.creator_type)
        v5 = v1
        v6 = v2
    end

    if a1.creator_id ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 6, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, a1.creator_id)
        v5 = v1
        v6 = v2
    end

    if a1.player_count ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 7, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, a1.player_count)
        v5 = v1
        v6 = v2
    end

    if a1.total_up_votes ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 8, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, a1.total_up_votes)
        v5 = v1
        v6 = v2
    end

    if a1.total_down_votes ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 9, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, a1.total_down_votes)
        v5 = v1
        v6 = v2
    end

    if a1.is_voice_supported ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 10, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, if not a1.is_voice_supported then 0 else 1)
        v5 = v1
        v6 = v2
    end

    if a1.is_camera_supported ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 11, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, if not a1.is_camera_supported then 0 else 1)
        v5 = v1
        v6 = v2
    end

    if a1.localized_fiat_price ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 12, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.localized_fiat_price)
        v5 = v1
        v6 = v2
    end

    if a1.genre_l1 ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 13, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.genre_l1)
        v5 = v1
        v6 = v2
    end

    if a1.genre_l2 ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 14, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.genre_l2)
        v5 = v1
        v6 = v2
    end

    if a1.maximum_server_size ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 15, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, a1.maximum_server_size)
        v5 = v1
        v6 = v2
    end

    if a1.created_date ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 16, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.created_date)
        v5 = v1
        v6 = v2
    end

    if a1.updated_date ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 17, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.updated_date)
        v5 = v1
        v6 = v2
    end

    if a1.favorite_count ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 18, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, a1.favorite_count)
        v5 = v1
        v6 = v2
    end

    if a1.total_visits ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 19, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, a1.total_visits)
        v5 = v1
        v6 = v2
    end

    if a1.canonical_url_path ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 20, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.canonical_url_path)
        v5 = v1
        v6 = v2
    end

    if a1.game_minimum_age ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 21, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, a1.game_minimum_age)
        v5 = v1
        v6 = v2
    end

    if a1.game_age_display_name ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 22, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.game_age_display_name)
        v5 = v1
        v6 = v2
    end

    if a1.content_maturity ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 23, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.content_maturity)
        v5 = v1
        v6 = v2
    end

    if a1.is_officially_licensed ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 24, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, if not a1.is_officially_licensed then 0 else 1)
        v5 = v1
        v6 = v2
    end

    if a1.refund_policy_text ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 25, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.refund_policy_text)
        v5 = v1
        v6 = v2
    end

    if a1.refund_article_id ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 26, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.refund_article_id)
        v5 = v1
        v6 = v2
    end

    if a1.preview_video_id ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 27, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, a1.preview_video_id)
        v5 = v1
        v6 = v2
    end

    if a1.creation_source ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 28, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.creation_source)
        v5 = v1
        v6 = v2
    end

    if a1.promotional_text ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 29, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.promotional_text)
        v5 = v1
        v6 = v2
    end

    if a1.moment_video_asset_id ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 30, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, a1.moment_video_asset_id)
        v5 = v1
        v6 = v2
    end

    if a1.is_community_licensed ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 31, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, if not a1.is_community_licensed then 0 else 1)
        v5 = v1
        v6 = v2
    end

    if a1.summary ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 32, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.summary)
        v5 = v1
        v6 = v2
    end

    if a1.tags ~= nil and #a1.tags > 0 then
        for i, j in a1.tags do
            v3, v4 = proto.writeTag(v5, v6, 33, proto.wireTypes.lengthDelimited)
            v3, v4 = proto.writeString(v3, v4, j)
            v5 = v3
            v6 = v4
        end
    end

    if a1.rating_authority ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 34, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.rating_authority)
        v5 = v1
        v6 = v2
    end

    if a1.age_rating_display_text ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 35, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.age_rating_display_text)
        v5 = v1
        v6 = v2
    end

    if a1.rating_minimized_icon_content_id ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 36, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.rating_minimized_icon_content_id)
        v5 = v1
        v6 = v2
    end

    if a1.rating_descriptors ~= nil and #a1.rating_descriptors > 0 then
        for k, n in a1.rating_descriptors do
            v3, v4 = proto.writeTag(v5, v6, 37, proto.wireTypes.lengthDelimited)
            v3, v4 = proto.writeString(v3, v4, n)
            v5 = v3
            v6 = v4
        end
    end

    if a1.interactive_elements ~= nil and #a1.interactive_elements > 0 then
        for m, i5 in a1.interactive_elements do
            v3, v4 = proto.writeTag(v5, v6, 38, proto.wireTypes.lengthDelimited)
            v3, v4 = proto.writeString(v3, v4, i5)
            v5 = v3
            v6 = v4
        end
    end

    if a1.rating_full_icon_content_id ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 39, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.rating_full_icon_content_id)
        v5 = v1
        v6 = v2
    end

    if a1.rating_minimized_icon_aspect_ratio ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 40, proto.wireTypes.i32)
        v1, v2 = proto.writeFloat(v1, v2, a1.rating_minimized_icon_aspect_ratio)
        v5 = v1
        v6 = v2
    end

    if a1.rating_full_icon_aspect_ratio ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 41, proto.wireTypes.i32)
        v1, v2 = proto.writeFloat(v1, v2, a1.rating_full_icon_aspect_ratio)
        v5 = v1
        v6 = v2
    end

    v1 = buffer.create(v6)
    buffer.copy(v1, 0, v5, 0, v6)

    return v1
end

function u25.decode(a1) -- Line: 414; upvalues: u25 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u25.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 ~= proto.wireTypes.varint then
            if v2 ~= proto.wireTypes.lengthDelimited then
                if v2 ~= proto.wireTypes.i32 then
                    if v2 ~= proto.wireTypes.i64 then
                        error("Unsupported wire type: " .. v2)
                    else
                        v4, v5 = proto.readFixed64(v8, v7)
                        v7 = v5
                    end
                elseif v1 == 40 then
                    v4, v5 = proto.readFloat(v8, v7)
                    v7 = v5
                    v6.rating_minimized_icon_aspect_ratio = v4
                elseif v1 ~= 41 then
                    v4, v5 = proto.readFixed32(v8, v7)
                    v7 = v5
                else
                    v4, v5 = proto.readFloat(v8, v7)
                    v7 = v5
                    v6.rating_full_icon_aspect_ratio = v4
                end
            elseif v1 == 2 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.name = buffer.tostring(v4)
            elseif v1 == 3 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.description = buffer.tostring(v4)
            elseif v1 == 5 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.creator_type = buffer.tostring(v4)
            elseif v1 == 12 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.localized_fiat_price = buffer.tostring(v4)
            elseif v1 == 13 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.genre_l1 = buffer.tostring(v4)
            elseif v1 == 14 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.genre_l2 = buffer.tostring(v4)
            elseif v1 == 16 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.created_date = buffer.tostring(v4)
            elseif v1 == 17 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.updated_date = buffer.tostring(v4)
            elseif v1 == 20 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.canonical_url_path = buffer.tostring(v4)
            elseif v1 == 22 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.game_age_display_name = buffer.tostring(v4)
            elseif v1 == 23 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.content_maturity = buffer.tostring(v4)
            elseif v1 == 25 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.refund_policy_text = buffer.tostring(v4)
            elseif v1 == 26 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.refund_article_id = buffer.tostring(v4)
            elseif v1 == 28 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.creation_source = buffer.tostring(v4)
            elseif v1 == 29 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.promotional_text = buffer.tostring(v4)
            elseif v1 == 32 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.summary = buffer.tostring(v4)
            elseif v1 == 33 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5

                table.insert(v6.tags, (buffer.tostring(v4)))
            elseif v1 == 34 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.rating_authority = buffer.tostring(v4)
            elseif v1 == 35 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.age_rating_display_text = buffer.tostring(v4)
            elseif v1 == 36 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.rating_minimized_icon_content_id = buffer.tostring(v4)
            elseif v1 == 37 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5

                table.insert(v6.rating_descriptors, (buffer.tostring(v4)))
            elseif v1 == 38 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5

                table.insert(v6.interactive_elements, (buffer.tostring(v4)))
            elseif v1 ~= 39 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.rating_full_icon_content_id = buffer.tostring(v4)
            end
        elseif v1 == 1 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.id = v4
        elseif v1 == 4 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.root_place_id = v4
        elseif v1 == 6 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.creator_id = v4
        elseif v1 == 7 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.player_count = v4
        elseif v1 == 8 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.total_up_votes = v4
        elseif v1 == 9 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.total_down_votes = v4
        elseif v1 == 10 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.is_voice_supported = v4
        elseif v1 == 11 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.is_camera_supported = v4
        elseif v1 == 15 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.maximum_server_size = v4
        elseif v1 == 18 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.favorite_count = v4
        elseif v1 == 19 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.total_visits = v4
        elseif v1 == 21 then
            v4, v5 = proto.readVarIntI32(v8, v7)
            v7 = v5
            v6.game_minimum_age = v4
        elseif v1 == 24 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.is_officially_licensed = v4
        elseif v1 == 27 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.preview_video_id = v4
        elseif v1 == 30 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.moment_video_asset_id = v4
        elseif v1 ~= 31 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.is_community_licensed = v4
        end
    end

    return v6
end

function u25.jsonEncode(a1) -- Line: 657; upvalues: proto (val)
    local v1
    local v2 = {}

    if a1.id ~= nil then
        v2.id = a1.id
    end

    if a1.name ~= nil then
        v2.name = a1.name
    end

    if a1.description ~= nil then
        v2.description = a1.description
    end

    if a1.root_place_id ~= nil then
        v2.rootPlaceId = a1.root_place_id
    end

    if a1.creator_type ~= nil then
        v2.creatorType = a1.creator_type
    end

    if a1.creator_id ~= nil then
        v2.creatorId = a1.creator_id
    end

    if a1.player_count ~= nil then
        v2.playerCount = a1.player_count
    end

    if a1.total_up_votes ~= nil then
        v2.totalUpVotes = a1.total_up_votes
    end

    if a1.total_down_votes ~= nil then
        v2.totalDownVotes = a1.total_down_votes
    end

    if a1.is_voice_supported ~= nil then
        v2.isVoiceSupported = a1.is_voice_supported
    end

    if a1.is_camera_supported ~= nil then
        v2.isCameraSupported = a1.is_camera_supported
    end

    if a1.localized_fiat_price ~= nil then
        v2.localizedFiatPrice = a1.localized_fiat_price
    end

    if a1.genre_l1 ~= nil then
        v2.genreL1 = a1.genre_l1
    end

    if a1.genre_l2 ~= nil then
        v2.genreL2 = a1.genre_l2
    end

    if a1.maximum_server_size ~= nil then
        v2.maximumServerSize = a1.maximum_server_size
    end

    if a1.created_date ~= nil then
        v2.createdDate = a1.created_date
    end

    if a1.updated_date ~= nil then
        v2.updatedDate = a1.updated_date
    end

    if a1.favorite_count ~= nil then
        v2.favoriteCount = a1.favorite_count
    end

    if a1.total_visits ~= nil then
        v2.totalVisits = a1.total_visits
    end

    if a1.canonical_url_path ~= nil then
        v2.canonicalUrlPath = a1.canonical_url_path
    end

    if a1.game_minimum_age ~= nil then
        v2.gameMinimumAge = a1.game_minimum_age
    end

    if a1.game_age_display_name ~= nil then
        v2.gameAgeDisplayName = a1.game_age_display_name
    end

    if a1.content_maturity ~= nil then
        v2.contentMaturity = a1.content_maturity
    end

    if a1.is_officially_licensed ~= nil then
        v2.isOfficiallyLicensed = a1.is_officially_licensed
    end

    if a1.refund_policy_text ~= nil then
        v2.refundPolicyText = a1.refund_policy_text
    end

    if a1.refund_article_id ~= nil then
        v2.refundArticleId = a1.refund_article_id
    end

    if a1.preview_video_id ~= nil then
        v2.previewVideoId = a1.preview_video_id
    end

    if a1.creation_source ~= nil then
        v2.creationSource = a1.creation_source
    end

    if a1.promotional_text ~= nil then
        v2.promotionalText = a1.promotional_text
    end

    if a1.moment_video_asset_id ~= nil then
        v2.momentVideoAssetId = a1.moment_video_asset_id
    end

    if a1.is_community_licensed ~= nil then
        v2.isCommunityLicensed = a1.is_community_licensed
    end

    if a1.summary ~= nil then
        v2.summary = a1.summary
    end

    if a1.tags ~= nil then
        v1 = #a1.tags

        if v1 > 0 then
            v1 = {}

            for i, j in a1.tags do
                table.insert(v1, j)
            end

            v2.tags = v1
        end
    end

    if a1.rating_authority ~= nil then
        v2.ratingAuthority = a1.rating_authority
    end

    if a1.age_rating_display_text ~= nil then
        v2.ageRatingDisplayText = a1.age_rating_display_text
    end

    if a1.rating_minimized_icon_content_id ~= nil then
        v2.ratingMinimizedIconContentId = a1.rating_minimized_icon_content_id
    end

    if a1.rating_descriptors ~= nil then
        v1 = #a1.rating_descriptors

        if v1 > 0 then
            v1 = {}

            for k, n in a1.rating_descriptors do
                table.insert(v1, n)
            end

            v2.ratingDescriptors = v1
        end
    end

    if a1.interactive_elements ~= nil then
        v1 = #a1.interactive_elements

        if v1 > 0 then
            v1 = {}

            for m, i5 in a1.interactive_elements do
                table.insert(v1, i5)
            end

            v2.interactiveElements = v1
        end
    end

    if a1.rating_full_icon_content_id ~= nil then
        v2.ratingFullIconContentId = a1.rating_full_icon_content_id
    end

    if a1.rating_minimized_icon_aspect_ratio ~= nil then
        v2.ratingMinimizedIconAspectRatio = proto.json.serializeNumber(a1.rating_minimized_icon_aspect_ratio)
    end

    if a1.rating_full_icon_aspect_ratio ~= nil then
        v2.ratingFullIconAspectRatio = proto.json.serializeNumber(a1.rating_full_icon_aspect_ratio)
    end

    return v2
end

function u25.jsonDecode(a1) -- Line: 839; upvalues: u25 (val), proto (val); types: a1: table
    local v1
    local v2 = u25.new()

    if a1.id ~= nil then
        v2.id = a1.id
    end

    if a1.name ~= nil then
        v2.name = a1.name
    end

    if a1.description ~= nil then
        v2.description = a1.description
    end

    if a1.root_place_id ~= nil then
        v2.root_place_id = a1.root_place_id
    end

    if a1.rootPlaceId ~= nil then
        v2.root_place_id = a1.rootPlaceId
    end

    if a1.creator_type ~= nil then
        v2.creator_type = a1.creator_type
    end

    if a1.creatorType ~= nil then
        v2.creator_type = a1.creatorType
    end

    if a1.creator_id ~= nil then
        v2.creator_id = a1.creator_id
    end

    if a1.creatorId ~= nil then
        v2.creator_id = a1.creatorId
    end

    if a1.player_count ~= nil then
        v2.player_count = a1.player_count
    end

    if a1.playerCount ~= nil then
        v2.player_count = a1.playerCount
    end

    if a1.total_up_votes ~= nil then
        v2.total_up_votes = a1.total_up_votes
    end

    if a1.totalUpVotes ~= nil then
        v2.total_up_votes = a1.totalUpVotes
    end

    if a1.total_down_votes ~= nil then
        v2.total_down_votes = a1.total_down_votes
    end

    if a1.totalDownVotes ~= nil then
        v2.total_down_votes = a1.totalDownVotes
    end

    if a1.is_voice_supported ~= nil then
        v2.is_voice_supported = a1.is_voice_supported
    end

    if a1.isVoiceSupported ~= nil then
        v2.is_voice_supported = a1.isVoiceSupported
    end

    if a1.is_camera_supported ~= nil then
        v2.is_camera_supported = a1.is_camera_supported
    end

    if a1.isCameraSupported ~= nil then
        v2.is_camera_supported = a1.isCameraSupported
    end

    if a1.localized_fiat_price ~= nil then
        v2.localized_fiat_price = a1.localized_fiat_price
    end

    if a1.localizedFiatPrice ~= nil then
        v2.localized_fiat_price = a1.localizedFiatPrice
    end

    if a1.genre_l1 ~= nil then
        v2.genre_l1 = a1.genre_l1
    end

    if a1.genreL1 ~= nil then
        v2.genre_l1 = a1.genreL1
    end

    if a1.genre_l2 ~= nil then
        v2.genre_l2 = a1.genre_l2
    end

    if a1.genreL2 ~= nil then
        v2.genre_l2 = a1.genreL2
    end

    if a1.maximum_server_size ~= nil then
        v2.maximum_server_size = a1.maximum_server_size
    end

    if a1.maximumServerSize ~= nil then
        v2.maximum_server_size = a1.maximumServerSize
    end

    if a1.created_date ~= nil then
        v2.created_date = a1.created_date
    end

    if a1.createdDate ~= nil then
        v2.created_date = a1.createdDate
    end

    if a1.updated_date ~= nil then
        v2.updated_date = a1.updated_date
    end

    if a1.updatedDate ~= nil then
        v2.updated_date = a1.updatedDate
    end

    if a1.favorite_count ~= nil then
        v2.favorite_count = a1.favorite_count
    end

    if a1.favoriteCount ~= nil then
        v2.favorite_count = a1.favoriteCount
    end

    if a1.total_visits ~= nil then
        v2.total_visits = a1.total_visits
    end

    if a1.totalVisits ~= nil then
        v2.total_visits = a1.totalVisits
    end

    if a1.canonical_url_path ~= nil then
        v2.canonical_url_path = a1.canonical_url_path
    end

    if a1.canonicalUrlPath ~= nil then
        v2.canonical_url_path = a1.canonicalUrlPath
    end

    if a1.game_minimum_age ~= nil then
        v2.game_minimum_age = a1.game_minimum_age
    end

    if a1.gameMinimumAge ~= nil then
        v2.game_minimum_age = a1.gameMinimumAge
    end

    if a1.game_age_display_name ~= nil then
        v2.game_age_display_name = a1.game_age_display_name
    end

    if a1.gameAgeDisplayName ~= nil then
        v2.game_age_display_name = a1.gameAgeDisplayName
    end

    if a1.content_maturity ~= nil then
        v2.content_maturity = a1.content_maturity
    end

    if a1.contentMaturity ~= nil then
        v2.content_maturity = a1.contentMaturity
    end

    if a1.is_officially_licensed ~= nil then
        v2.is_officially_licensed = a1.is_officially_licensed
    end

    if a1.isOfficiallyLicensed ~= nil then
        v2.is_officially_licensed = a1.isOfficiallyLicensed
    end

    if a1.refund_policy_text ~= nil then
        v2.refund_policy_text = a1.refund_policy_text
    end

    if a1.refundPolicyText ~= nil then
        v2.refund_policy_text = a1.refundPolicyText
    end

    if a1.refund_article_id ~= nil then
        v2.refund_article_id = a1.refund_article_id
    end

    if a1.refundArticleId ~= nil then
        v2.refund_article_id = a1.refundArticleId
    end

    if a1.preview_video_id ~= nil then
        v2.preview_video_id = a1.preview_video_id
    end

    if a1.previewVideoId ~= nil then
        v2.preview_video_id = a1.previewVideoId
    end

    if a1.creation_source ~= nil then
        v2.creation_source = a1.creation_source
    end

    if a1.creationSource ~= nil then
        v2.creation_source = a1.creationSource
    end

    if a1.promotional_text ~= nil then
        v2.promotional_text = a1.promotional_text
    end

    if a1.promotionalText ~= nil then
        v2.promotional_text = a1.promotionalText
    end

    if a1.moment_video_asset_id ~= nil then
        v2.moment_video_asset_id = a1.moment_video_asset_id
    end

    if a1.momentVideoAssetId ~= nil then
        v2.moment_video_asset_id = a1.momentVideoAssetId
    end

    if a1.is_community_licensed ~= nil then
        v2.is_community_licensed = a1.is_community_licensed
    end

    if a1.isCommunityLicensed ~= nil then
        v2.is_community_licensed = a1.isCommunityLicensed
    end

    if a1.summary ~= nil then
        v2.summary = a1.summary
    end

    if a1.tags ~= nil then
        v1 = {}

        for i, j in a1.tags do
            table.insert(v1, j)
        end

        v2.tags = v1
    end

    if a1.rating_authority ~= nil then
        v2.rating_authority = a1.rating_authority
    end

    if a1.ratingAuthority ~= nil then
        v2.rating_authority = a1.ratingAuthority
    end

    if a1.age_rating_display_text ~= nil then
        v2.age_rating_display_text = a1.age_rating_display_text
    end

    if a1.ageRatingDisplayText ~= nil then
        v2.age_rating_display_text = a1.ageRatingDisplayText
    end

    if a1.rating_minimized_icon_content_id ~= nil then
        v2.rating_minimized_icon_content_id = a1.rating_minimized_icon_content_id
    end

    if a1.ratingMinimizedIconContentId ~= nil then
        v2.rating_minimized_icon_content_id = a1.ratingMinimizedIconContentId
    end

    if a1.rating_descriptors ~= nil then
        v1 = {}

        for k, n in a1.rating_descriptors do
            table.insert(v1, n)
        end

        v2.rating_descriptors = v1
    end

    if a1.ratingDescriptors ~= nil then
        v1 = {}

        for m, i5 in a1.ratingDescriptors do
            table.insert(v1, i5)
        end

        v2.rating_descriptors = v1
    end

    if a1.interactive_elements ~= nil then
        v1 = {}

        for i6, i7 in a1.interactive_elements do
            table.insert(v1, i7)
        end

        v2.interactive_elements = v1
    end

    if a1.interactiveElements ~= nil then
        v1 = {}

        for i8, i9 in a1.interactiveElements do
            table.insert(v1, i9)
        end

        v2.interactive_elements = v1
    end

    if a1.rating_full_icon_content_id ~= nil then
        v2.rating_full_icon_content_id = a1.rating_full_icon_content_id
    end

    if a1.ratingFullIconContentId ~= nil then
        v2.rating_full_icon_content_id = a1.ratingFullIconContentId
    end

    if a1.rating_minimized_icon_aspect_ratio ~= nil then
        v2.rating_minimized_icon_aspect_ratio = proto.json.deserializeNumber(a1.rating_minimized_icon_aspect_ratio)
    end

    if a1.ratingMinimizedIconAspectRatio ~= nil then
        v2.rating_minimized_icon_aspect_ratio = proto.json.deserializeNumber(a1.ratingMinimizedIconAspectRatio)
    end

    if a1.rating_full_icon_aspect_ratio ~= nil then
        v2.rating_full_icon_aspect_ratio = proto.json.deserializeNumber(a1.rating_full_icon_aspect_ratio)
    end

    if a1.ratingFullIconAspectRatio ~= nil then
        v2.rating_full_icon_aspect_ratio = proto.json.deserializeNumber(a1.ratingFullIconAspectRatio)
    end

    return v2
end

u25.descriptor = {name = "UniverseData", fullName = "roblox.apppageplatform.shared.v1beta1.UniverseData"}
v1.UniverseData = u25

typeRegistry.default:register(v1.UniverseData)

return {UniverseData = v1.UniverseData}