-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.marketplace_catalog_category_data
-- Decompile time: 19.31 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local v1 = {}
local u20 = {}
u20.__index = u20

function u20.new(a1) -- Line: 77; upvalues: u20 (val); types: a1: table?
    local v1 = {id = if a1 == nil then "" else if a1.id ~= nil then a1.id else ""}
    v1.title = if a1 == nil then "" else if a1.title ~= nil then a1.title else ""
    v1.name = if a1 == nil then "" else if a1.name ~= nil then a1.name else ""
    v1.taxonomy_id = if a1 == nil then
        ""
    else
        if a1.taxonomy_id ~= nil then a1.taxonomy_id else ""
    v1.buttons_enabled = if a1 == nil then
        {}
    else
        if a1.buttons_enabled ~= nil then a1.buttons_enabled else {}
    v1.subcategories = if a1 == nil then
        {}
    else
        if a1.subcategories ~= nil then a1.subcategories else {}
    v1.default_subcategory_id = if a1 == nil then
        ""
    else
        if a1.default_subcategory_id ~= nil then a1.default_subcategory_id else ""
    v1.asset_types = if a1 == nil then
        {}
    else
        if a1.asset_types ~= nil then a1.asset_types else {}
    v1.bundle_types = if a1 == nil then
        {}
    else
        if a1.bundle_types ~= nil then a1.bundle_types else {}
    v1.can_animate_camera_based_mood = if a1 == nil then
        false
    else
        if a1.can_animate_camera_based_mood ~= nil then a1.can_animate_camera_based_mood else false
    v1.camera_focus = if a1 == nil then
        ""
    else
        if a1.camera_focus ~= nil then a1.camera_focus else ""
    v1.camera_zoom_radius = if a1 == nil then
        0
    else
        if a1.camera_zoom_radius ~= nil then a1.camera_zoom_radius else 0
    v1.tile_type = if a1 == nil then "" else if a1.tile_type ~= nil then a1.tile_type else ""
    v1.looks_widget_context_for_organic_content = if a1 == nil then
        ""
    else
        if a1.looks_widget_context_for_organic_content ~= nil then
            a1.looks_widget_context_for_organic_content
        else
            ""
    v1.time_to_refresh = if a1 == nil then
        0
    else
        if a1.time_to_refresh ~= nil then a1.time_to_refresh else 0
    v1.category_id = if a1 == nil then 0 else if a1.category_id ~= nil then a1.category_id else 0
    v1.subcategory_id = if a1 == nil then
        0
    else
        if a1.subcategory_id ~= nil then a1.subcategory_id else 0

    return (setmetatable(v1, u20))
end

function u20.encode(a1) -- Line: 108; upvalues: proto (val)
    local v1, v2, v3, v4
    local v5 = buffer.create(0)
    local v6 = 0

    if a1.id ~= nil and a1.id ~= "" then
        v1, v2 = proto.writeTag(v5, v6, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.id)
        v5 = v1
        v6 = v2
    end

    if a1.title ~= nil and a1.title ~= "" then
        v1, v2 = proto.writeTag(v5, v6, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.title)
        v5 = v1
        v6 = v2
    end

    if a1.name ~= nil and a1.name ~= "" then
        v1, v2 = proto.writeTag(v5, v6, 3, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.name)
        v5 = v1
        v6 = v2
    end

    if a1.taxonomy_id ~= nil and a1.taxonomy_id ~= "" then
        v1, v2 = proto.writeTag(v5, v6, 4, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.taxonomy_id)
        v5 = v1
        v6 = v2
    end

    if a1.buttons_enabled ~= nil and #a1.buttons_enabled > 0 then
        for i, j in a1.buttons_enabled do
            v3, v4 = proto.writeTag(v5, v6, 5, proto.wireTypes.lengthDelimited)
            v3, v4 = proto.writeString(v3, v4, j)
            v5 = v3
            v6 = v4
        end
    end

    if a1.subcategories ~= nil and #a1.subcategories > 0 then
        for k, n in a1.subcategories do
            v3, v4 = proto.writeTag(v5, v6, 6, proto.wireTypes.lengthDelimited)
            v3, v4 = proto.writeString(v3, v4, n)
            v5 = v3
            v6 = v4
        end
    end

    if a1.default_subcategory_id ~= nil and a1.default_subcategory_id ~= "" then
        v1, v2 = proto.writeTag(v5, v6, 7, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.default_subcategory_id)
        v5 = v1
        v6 = v2
    end

    if a1.asset_types ~= nil and #a1.asset_types > 0 then
        for m, i5 in a1.asset_types do
            v3, v4 = proto.writeTag(v5, v6, 8, proto.wireTypes.lengthDelimited)
            v3, v4 = proto.writeString(v3, v4, i5)
            v5 = v3
            v6 = v4
        end
    end

    if a1.bundle_types ~= nil and #a1.bundle_types > 0 then
        for i6, i7 in a1.bundle_types do
            v3, v4 = proto.writeTag(v5, v6, 9, proto.wireTypes.lengthDelimited)
            v3, v4 = proto.writeString(v3, v4, i7)
            v5 = v3
            v6 = v4
        end
    end

    if a1.can_animate_camera_based_mood then
        v1, v2 = proto.writeTag(v5, v6, 10, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, if not a1.can_animate_camera_based_mood then 0 else 1)
        v5 = v1
        v6 = v2
    end

    if a1.camera_focus ~= nil and a1.camera_focus ~= "" then
        v1, v2 = proto.writeTag(v5, v6, 11, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.camera_focus)
        v5 = v1
        v6 = v2
    end

    if a1.camera_zoom_radius ~= nil and a1.camera_zoom_radius ~= 0 then
        v1, v2 = proto.writeTag(v5, v6, 12, proto.wireTypes.i32)
        v1, v2 = proto.writeFloat(v1, v2, a1.camera_zoom_radius)
        v5 = v1
        v6 = v2
    end

    if a1.tile_type ~= nil and a1.tile_type ~= "" then
        v1, v2 = proto.writeTag(v5, v6, 13, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.tile_type)
        v5 = v1
        v6 = v2
    end

    if a1.looks_widget_context_for_organic_content ~= nil
        and a1.looks_widget_context_for_organic_content ~= "" then
        v1, v2 = proto.writeTag(v5, v6, 14, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.looks_widget_context_for_organic_content)
        v5 = v1
        v6 = v2
    end

    if a1.time_to_refresh ~= nil and a1.time_to_refresh ~= 0 then
        v1, v2 = proto.writeTag(v5, v6, 15, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, a1.time_to_refresh)
        v5 = v1
        v6 = v2
    end

    if a1.category_id ~= nil and a1.category_id ~= 0 then
        v1, v2 = proto.writeTag(v5, v6, 16, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, a1.category_id)
        v5 = v1
        v6 = v2
    end

    if a1.subcategory_id ~= nil and a1.subcategory_id ~= 0 then
        v1, v2 = proto.writeTag(v5, v6, 17, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, a1.subcategory_id)
        v5 = v1
        v6 = v2
    end

    v1 = buffer.create(v6)
    buffer.copy(v1, 0, v5, 0, v6)

    return v1
end

function u20.decode(a1) -- Line: 213; upvalues: u20 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u20.new()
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
                elseif v1 ~= 12 then
                    v4, v5 = proto.readFixed32(v8, v7)
                    v7 = v5
                else
                    v4, v5 = proto.readFloat(v8, v7)
                    v7 = v5
                    v6.camera_zoom_radius = v4
                end
            elseif v1 == 1 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.id = buffer.tostring(v4)
            elseif v1 == 2 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.title = buffer.tostring(v4)
            elseif v1 == 3 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.name = buffer.tostring(v4)
            elseif v1 == 4 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.taxonomy_id = buffer.tostring(v4)
            elseif v1 == 5 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5

                table.insert(v6.buttons_enabled, (buffer.tostring(v4)))
            elseif v1 == 6 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5

                table.insert(v6.subcategories, (buffer.tostring(v4)))
            elseif v1 == 7 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.default_subcategory_id = buffer.tostring(v4)
            elseif v1 == 8 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5

                table.insert(v6.asset_types, (buffer.tostring(v4)))
            elseif v1 == 9 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5

                table.insert(v6.bundle_types, (buffer.tostring(v4)))
            elseif v1 == 11 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.camera_focus = buffer.tostring(v4)
            elseif v1 == 13 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.tile_type = buffer.tostring(v4)
            elseif v1 ~= 14 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.looks_widget_context_for_organic_content = buffer.tostring(v4)
            end
        elseif v1 == 10 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.can_animate_camera_based_mood = v4
        elseif v1 == 15 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.time_to_refresh = v4
        elseif v1 == 16 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.category_id = v4
        elseif v1 ~= 17 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.subcategory_id = v4
        end
    end

    return v6
end

function u20.jsonEncode(a1) -- Line: 336; upvalues: proto (val)
    local v1
    local v2 = {}

    if a1.id ~= nil and a1.id ~= "" then
        v2.id = a1.id
    end

    if a1.title ~= nil and a1.title ~= "" then
        v2.title = a1.title
    end

    if a1.name ~= nil and a1.name ~= "" then
        v2.name = a1.name
    end

    if a1.taxonomy_id ~= nil and a1.taxonomy_id ~= "" then
        v2.taxonomyId = a1.taxonomy_id
    end

    if a1.buttons_enabled ~= nil then
        v1 = #a1.buttons_enabled

        if v1 > 0 then
            v1 = {}

            for i, j in a1.buttons_enabled do
                table.insert(v1, j)
            end

            v2.buttonsEnabled = v1
        end
    end

    if a1.subcategories ~= nil then
        v1 = #a1.subcategories

        if v1 > 0 then
            v1 = {}

            for k, n in a1.subcategories do
                table.insert(v1, n)
            end

            v2.subcategories = v1
        end
    end

    if a1.default_subcategory_id ~= nil and a1.default_subcategory_id ~= "" then
        v2.defaultSubcategoryId = a1.default_subcategory_id
    end

    if a1.asset_types ~= nil then
        v1 = #a1.asset_types

        if v1 > 0 then
            v1 = {}

            for m, i5 in a1.asset_types do
                table.insert(v1, i5)
            end

            v2.assetTypes = v1
        end
    end

    if a1.bundle_types ~= nil then
        v1 = #a1.bundle_types

        if v1 > 0 then
            v1 = {}

            for i6, i7 in a1.bundle_types do
                table.insert(v1, i7)
            end

            v2.bundleTypes = v1
        end
    end

    if a1.can_animate_camera_based_mood then
        v2.canAnimateCameraBasedMood = a1.can_animate_camera_based_mood
    end

    if a1.camera_focus ~= nil and a1.camera_focus ~= "" then
        v2.cameraFocus = a1.camera_focus
    end

    if a1.camera_zoom_radius ~= nil and a1.camera_zoom_radius ~= 0 then
        v2.cameraZoomRadius = proto.json.serializeNumber(a1.camera_zoom_radius)
    end

    if a1.tile_type ~= nil and a1.tile_type ~= "" then
        v2.tileType = a1.tile_type
    end

    if a1.looks_widget_context_for_organic_content ~= nil
        and a1.looks_widget_context_for_organic_content ~= "" then
        v2.looksWidgetContextForOrganicContent = a1.looks_widget_context_for_organic_content
    end

    if a1.time_to_refresh ~= nil and a1.time_to_refresh ~= 0 then
        v2.timeToRefresh = a1.time_to_refresh
    end

    if a1.category_id ~= nil and a1.category_id ~= 0 then
        v2.categoryId = a1.category_id
    end

    if a1.subcategory_id ~= nil and a1.subcategory_id ~= 0 then
        v2.subcategoryId = a1.subcategory_id
    end

    return v2
end

function u20.jsonDecode(a1) -- Line: 429; upvalues: u20 (val), proto (val); types: a1: table
    local v1
    local v2 = u20.new()

    if a1.id ~= nil then
        v2.id = a1.id
    end

    if a1.title ~= nil then
        v2.title = a1.title
    end

    if a1.name ~= nil then
        v2.name = a1.name
    end

    if a1.taxonomy_id ~= nil then
        v2.taxonomy_id = a1.taxonomy_id
    end

    if a1.taxonomyId ~= nil then
        v2.taxonomy_id = a1.taxonomyId
    end

    if a1.buttons_enabled ~= nil then
        v1 = {}

        for i, j in a1.buttons_enabled do
            table.insert(v1, j)
        end

        v2.buttons_enabled = v1
    end

    if a1.buttonsEnabled ~= nil then
        v1 = {}

        for k, n in a1.buttonsEnabled do
            table.insert(v1, n)
        end

        v2.buttons_enabled = v1
    end

    if a1.subcategories ~= nil then
        v1 = {}

        for m, i5 in a1.subcategories do
            table.insert(v1, i5)
        end

        v2.subcategories = v1
    end

    if a1.default_subcategory_id ~= nil then
        v2.default_subcategory_id = a1.default_subcategory_id
    end

    if a1.defaultSubcategoryId ~= nil then
        v2.default_subcategory_id = a1.defaultSubcategoryId
    end

    if a1.asset_types ~= nil then
        v1 = {}

        for i6, i7 in a1.asset_types do
            table.insert(v1, i7)
        end

        v2.asset_types = v1
    end

    if a1.assetTypes ~= nil then
        v1 = {}

        for i8, i9 in a1.assetTypes do
            table.insert(v1, i9)
        end

        v2.asset_types = v1
    end

    if a1.bundle_types ~= nil then
        v1 = {}

        for i10, i11 in a1.bundle_types do
            table.insert(v1, i11)
        end

        v2.bundle_types = v1
    end

    if a1.bundleTypes ~= nil then
        v1 = {}

        for i12, i13 in a1.bundleTypes do
            table.insert(v1, i13)
        end

        v2.bundle_types = v1
    end

    if a1.can_animate_camera_based_mood ~= nil then
        v2.can_animate_camera_based_mood = a1.can_animate_camera_based_mood
    end

    if a1.canAnimateCameraBasedMood ~= nil then
        v2.can_animate_camera_based_mood = a1.canAnimateCameraBasedMood
    end

    if a1.camera_focus ~= nil then
        v2.camera_focus = a1.camera_focus
    end

    if a1.cameraFocus ~= nil then
        v2.camera_focus = a1.cameraFocus
    end

    if a1.camera_zoom_radius ~= nil then
        v2.camera_zoom_radius = proto.json.deserializeNumber(a1.camera_zoom_radius)
    end

    if a1.cameraZoomRadius ~= nil then
        v2.camera_zoom_radius = proto.json.deserializeNumber(a1.cameraZoomRadius)
    end

    if a1.tile_type ~= nil then
        v2.tile_type = a1.tile_type
    end

    if a1.tileType ~= nil then
        v2.tile_type = a1.tileType
    end

    if a1.looks_widget_context_for_organic_content ~= nil then
        v2.looks_widget_context_for_organic_content = a1.looks_widget_context_for_organic_content
    end

    if a1.looksWidgetContextForOrganicContent ~= nil then
        v2.looks_widget_context_for_organic_content = a1.looksWidgetContextForOrganicContent
    end

    if a1.time_to_refresh ~= nil then
        v2.time_to_refresh = a1.time_to_refresh
    end

    if a1.timeToRefresh ~= nil then
        v2.time_to_refresh = a1.timeToRefresh
    end

    if a1.category_id ~= nil then
        v2.category_id = a1.category_id
    end

    if a1.categoryId ~= nil then
        v2.category_id = a1.categoryId
    end

    if a1.subcategory_id ~= nil then
        v2.subcategory_id = a1.subcategory_id
    end

    if a1.subcategoryId ~= nil then
        v2.subcategory_id = a1.subcategoryId
    end

    return v2
end

u20.descriptor = {
    name = "MarketplaceCatalogCategoryData",
    fullName = "roblox.apppageplatform.shared.v1beta1.MarketplaceCatalogCategoryData",
}
v1.MarketplaceCatalogCategoryData = u20

typeRegistry.default:register(v1.MarketplaceCatalogCategoryData)

return {MarketplaceCatalogCategoryData = v1.MarketplaceCatalogCategoryData}