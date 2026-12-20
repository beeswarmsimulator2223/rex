-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.experimental_prop_types
-- Decompile time: 41.94 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local v1 = {}
local prop_types = require(script.Parent.prop_types)
local prop_types_engine = require(script.Parent.prop_types_engine)
local u30 = {}
u30.__index = u30

function u30.new(a1) -- Line: 162; upvalues: u30 (val); types: a1: table?
    local v1 = {
        prop_builder = if a1 == nil then nil else if a1.prop_builder ~= nil then a1.prop_builder else nil,
    }
    v1.oneof_prop = if a1 == nil then nil else if a1.oneof_prop ~= nil then a1.oneof_prop else nil

    return (setmetatable(v1, u30))
end

function u30:encode() -- Line: 169; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.prop_builder ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 1000, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.prop_builder)
        v3 = v1
        v4 = v2
    end

    if self.oneof_prop ~= nil then
        local v5

        if self.oneof_prop.type == "string_prop" then
            v1 = self.oneof_prop.value:encode()
            v2, v5 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
            v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
            v3 = v2
            v4 = v5
        elseif self.oneof_prop.type == "int32_prop" then
            v1 = self.oneof_prop.value:encode()
            v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
            v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
            v3 = v2
            v4 = v5
        elseif self.oneof_prop.type == "int64_prop" then
            v1 = self.oneof_prop.value:encode()
            v2, v5 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
            v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
            v3 = v2
            v4 = v5
        elseif self.oneof_prop.type == "float_prop" then
            v1 = self.oneof_prop.value:encode()
            v2, v5 = proto.writeTag(v3, v4, 4, proto.wireTypes.lengthDelimited)
            v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
            v3 = v2
            v4 = v5
        elseif self.oneof_prop.type == "double_prop" then
            v1 = self.oneof_prop.value:encode()
            v2, v5 = proto.writeTag(v3, v4, 5, proto.wireTypes.lengthDelimited)
            v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
            v3 = v2
            v4 = v5
        elseif self.oneof_prop.type == "bool_prop" then
            v1 = self.oneof_prop.value:encode()
            v2, v5 = proto.writeTag(v3, v4, 6, proto.wireTypes.lengthDelimited)
            v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
            v3 = v2
            v4 = v5
        elseif self.oneof_prop.type == "struct_prop" then
            v1 = self.oneof_prop.value:encode()
            v2, v5 = proto.writeTag(v3, v4, 7, proto.wireTypes.lengthDelimited)
            v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
            v3 = v2
            v4 = v5
        elseif self.oneof_prop.type == "array_of_struct_prop" then
            v1 = self.oneof_prop.value:encode()
            v2, v5 = proto.writeTag(v3, v4, 8, proto.wireTypes.lengthDelimited)
            v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
            v3 = v2
            v4 = v5
        elseif self.oneof_prop.type == "string_array_prop" then
            v1 = self.oneof_prop.value:encode()
            v2, v5 = proto.writeTag(v3, v4, 9, proto.wireTypes.lengthDelimited)
            v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
            v3 = v2
            v4 = v5
        elseif self.oneof_prop.type == "image_string_prop" then
            v1 = self.oneof_prop.value:encode()
            v2, v5 = proto.writeTag(v3, v4, 10, proto.wireTypes.lengthDelimited)
            v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
            v3 = v2
            v4 = v5
        elseif self.oneof_prop.type == "image_set_prop" then
            v1 = self.oneof_prop.value:encode()
            v2, v5 = proto.writeTag(v3, v4, 11, proto.wireTypes.lengthDelimited)
            v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
            v3 = v2
            v4 = v5
        elseif self.oneof_prop.type == "icon_prop" then
            v1 = self.oneof_prop.value:encode()
            v2, v5 = proto.writeTag(v3, v4, 12, proto.wireTypes.lengthDelimited)
            v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
            v3 = v2
            v4 = v5
        elseif self.oneof_prop.type == "icon_size_prop" then
            v1 = self.oneof_prop.value:encode()
            v2, v5 = proto.writeTag(v3, v4, 13, proto.wireTypes.lengthDelimited)
            v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
            v3 = v2
            v4 = v5
        elseif self.oneof_prop.type == "foundation_icon_config_prop" then
            v1 = self.oneof_prop.value:encode()
            v2, v5 = proto.writeTag(v3, v4, 14, proto.wireTypes.lengthDelimited)
            v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
            v3 = v2
            v4 = v5
        elseif self.oneof_prop.type == "color_prop" then
            v1 = self.oneof_prop.value:encode()
            v2, v5 = proto.writeTag(v3, v4, 15, proto.wireTypes.lengthDelimited)
            v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
            v3 = v2
            v4 = v5
        elseif self.oneof_prop.type == "color_style_prop" then
            v1 = self.oneof_prop.value:encode()
            v2, v5 = proto.writeTag(v3, v4, 16, proto.wireTypes.lengthDelimited)
            v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
            v3 = v2
            v4 = v5
        elseif self.oneof_prop.type == "gradient_prop" then
            v1 = self.oneof_prop.value:encode()
            v2, v5 = proto.writeTag(v3, v4, 17, proto.wireTypes.lengthDelimited)
            v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
            v3 = v2
            v4 = v5
        elseif self.oneof_prop.type == "typography_prop" then
            v1 = self.oneof_prop.value:encode()
            v2, v5 = proto.writeTag(v3, v4, 18, proto.wireTypes.lengthDelimited)
            v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
            v3 = v2
            v4 = v5
        elseif self.oneof_prop.type == "typography_font_prop" then
            v1 = self.oneof_prop.value:encode()
            v2, v5 = proto.writeTag(v3, v4, 19, proto.wireTypes.lengthDelimited)
            v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
            v3 = v2
            v4 = v5
        elseif self.oneof_prop.type == "udim_prop" then
            v1 = self.oneof_prop.value:encode()
            v2, v5 = proto.writeTag(v3, v4, 20, proto.wireTypes.lengthDelimited)
            v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
            v3 = v2
            v4 = v5
        elseif self.oneof_prop.type == "udim2_prop" then
            v1 = self.oneof_prop.value:encode()
            v2, v5 = proto.writeTag(v3, v4, 21, proto.wireTypes.lengthDelimited)
            v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
            v3 = v2
            v4 = v5
        elseif self.oneof_prop.type == "vector2_prop" then
            v1 = self.oneof_prop.value:encode()
            v2, v5 = proto.writeTag(v3, v4, 22, proto.wireTypes.lengthDelimited)
            v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
            v3 = v2
            v4 = v5
        elseif self.oneof_prop.type == "ui_scaled_float_prop" then
            v1 = self.oneof_prop.value:encode()
            v2, v5 = proto.writeTag(v3, v4, 23, proto.wireTypes.lengthDelimited)
            v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
            v3 = v2
            v4 = v5
        elseif self.oneof_prop.type == "ui_scaled_udim_prop" then
            v1 = self.oneof_prop.value:encode()
            v2, v5 = proto.writeTag(v3, v4, 24, proto.wireTypes.lengthDelimited)
            v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
            v3 = v2
            v4 = v5
        elseif self.oneof_prop.type == "ui_scaled_udim2_prop" then
            v1 = self.oneof_prop.value:encode()
            v2, v5 = proto.writeTag(v3, v4, 25, proto.wireTypes.lengthDelimited)
            v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
            v3 = v2
            v4 = v5
        elseif self.oneof_prop.type == "fill_behavior_prop" then
            v1 = self.oneof_prop.value:encode()
            v2, v5 = proto.writeTag(v3, v4, 26, proto.wireTypes.lengthDelimited)
            v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
            v3 = v2
            v4 = v5
        elseif self.oneof_prop.type == "input_size_prop" then
            v1 = self.oneof_prop.value:encode()
            v2, v5 = proto.writeTag(v3, v4, 27, proto.wireTypes.lengthDelimited)
            v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
            v3 = v2
            v4 = v5
        elseif self.oneof_prop.type == "automatic_size_prop" then
            v1 = self.oneof_prop.value:encode()
            v2, v5 = proto.writeTag(v3, v4, 28, proto.wireTypes.lengthDelimited)
            v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
            v3 = v2
            v4 = v5
        elseif self.oneof_prop.type == "text_truncate_prop" then
            v1 = self.oneof_prop.value:encode()
            v2, v5 = proto.writeTag(v3, v4, 29, proto.wireTypes.lengthDelimited)
            v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
            v3 = v2
            v4 = v5
        elseif self.oneof_prop.type == "text_x_alignment_prop" then
            v1 = self.oneof_prop.value:encode()
            v2, v5 = proto.writeTag(v3, v4, 30, proto.wireTypes.lengthDelimited)
            v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
            v3 = v2
            v4 = v5
        elseif self.oneof_prop.type == "text_y_alignment_prop" then
            v1 = self.oneof_prop.value:encode()
            v2, v5 = proto.writeTag(v3, v4, 31, proto.wireTypes.lengthDelimited)
            v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
            v3 = v2
            v4 = v5
        elseif self.oneof_prop.type == "ui_flex_mode_prop" then
            v1 = self.oneof_prop.value:encode()
            v2, v5 = proto.writeTag(v3, v4, 32, proto.wireTypes.lengthDelimited)
            v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
            v3 = v2
            v4 = v5
        elseif self.oneof_prop.type == "scale_type_prop" then
            v1 = self.oneof_prop.value:encode()
            v2, v5 = proto.writeTag(v3, v4, 33, proto.wireTypes.lengthDelimited)
            v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
            v3 = v2
            v4 = v5
        elseif self.oneof_prop.type == "resampler_mode_prop" then
            v1 = self.oneof_prop.value:encode()
            v2, v5 = proto.writeTag(v3, v4, 34, proto.wireTypes.lengthDelimited)
            v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
            v3 = v2
            v4 = v5
        elseif self.oneof_prop.type == "size_constraint_prop" then
            v1 = self.oneof_prop.value:encode()
            v2, v5 = proto.writeTag(v3, v4, 35, proto.wireTypes.lengthDelimited)
            v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
            v3 = v2
            v4 = v5
        elseif self.oneof_prop.type == "selection_behavior_prop" then
            v1 = self.oneof_prop.value:encode()
            v2, v5 = proto.writeTag(v3, v4, 36, proto.wireTypes.lengthDelimited)
            v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
            v3 = v2
            v4 = v5
        elseif self.oneof_prop.type == "key_code_prop" then
            v1 = self.oneof_prop.value:encode()
            v2, v5 = proto.writeTag(v3, v4, 37, proto.wireTypes.lengthDelimited)
            v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
            v3 = v2
            v4 = v5
        end
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u30.decode(a1)
    -- Line: 335
    -- upvalues: u30 (val), proto (val), prop_types (val), prop_types_engine (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u30.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.oneof_prop = {type = "string_prop", value = prop_types.StringProp.decode(v4)}
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.oneof_prop = {type = "int32_prop", value = prop_types.Int32Prop.decode(v4)}
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.oneof_prop = {type = "int64_prop", value = prop_types.Int64Prop.decode(v4)}
        elseif v1 == 4 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.oneof_prop = {type = "float_prop", value = prop_types.FloatProp.decode(v4)}
        elseif v1 == 5 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.oneof_prop = {type = "double_prop", value = prop_types.DoubleProp.decode(v4)}
        elseif v1 == 6 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.oneof_prop = {type = "bool_prop", value = prop_types.BoolProp.decode(v4)}
        elseif v1 == 7 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.oneof_prop = {type = "struct_prop", value = prop_types.StructProp.decode(v4)}
        elseif v1 == 8 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.oneof_prop = {
                type = "array_of_struct_prop",
                value = prop_types.ArrayOfStructProp.decode(v4),
            }
        elseif v1 == 9 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.oneof_prop = {type = "string_array_prop", value = prop_types.StringArrayProp.decode(v4)}
        elseif v1 == 10 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.oneof_prop = {type = "image_string_prop", value = prop_types.ImageStringProp.decode(v4)}
        elseif v1 == 11 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.oneof_prop = {type = "image_set_prop", value = prop_types.ImageSetProp.decode(v4)}
        elseif v1 == 12 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.oneof_prop = {type = "icon_prop", value = prop_types.IconProp.decode(v4)}
        elseif v1 == 13 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.oneof_prop = {type = "icon_size_prop", value = prop_types.IconSizeProp.decode(v4)}
        elseif v1 == 14 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.oneof_prop = {
                type = "foundation_icon_config_prop",
                value = prop_types.FoundationIconConfigProp.decode(v4),
            }
        elseif v1 == 15 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.oneof_prop = {type = "color_prop", value = prop_types.ColorProp.decode(v4)}
        elseif v1 == 16 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.oneof_prop = {type = "color_style_prop", value = prop_types.ColorStyleProp.decode(v4)}
        elseif v1 == 17 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.oneof_prop = {type = "gradient_prop", value = prop_types.GradientProp.decode(v4)}
        elseif v1 == 18 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.oneof_prop = {type = "typography_prop", value = prop_types.TypographyProp.decode(v4)}
        elseif v1 == 19 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.oneof_prop = {
                type = "typography_font_prop",
                value = prop_types.TypographyFontProp.decode(v4),
            }
        elseif v1 == 20 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.oneof_prop = {type = "udim_prop", value = prop_types.UDimProp.decode(v4)}
        elseif v1 == 21 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.oneof_prop = {type = "udim2_prop", value = prop_types.UDim2Prop.decode(v4)}
        elseif v1 == 22 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.oneof_prop = {type = "vector2_prop", value = prop_types.Vector2Prop.decode(v4)}
        elseif v1 == 23 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.oneof_prop = {
                type = "ui_scaled_float_prop",
                value = prop_types.UiScaledFloatProp.decode(v4),
            }
        elseif v1 == 24 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.oneof_prop = {
                type = "ui_scaled_udim_prop",
                value = prop_types.UiScaledUDimProp.decode(v4),
            }
        elseif v1 == 25 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.oneof_prop = {
                type = "ui_scaled_udim2_prop",
                value = prop_types.UiScaledUDim2Prop.decode(v4),
            }
        elseif v1 == 26 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.oneof_prop = {
                type = "fill_behavior_prop",
                value = prop_types.FillBehaviorProp.decode(v4),
            }
        elseif v1 == 27 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.oneof_prop = {type = "input_size_prop", value = prop_types.InputSizeProp.decode(v4)}
        elseif v1 == 28 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.oneof_prop = {
                type = "automatic_size_prop",
                value = prop_types_engine.AutomaticSizeProp.decode(v4),
            }
        elseif v1 == 29 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.oneof_prop = {
                type = "text_truncate_prop",
                value = prop_types_engine.TextTruncateProp.decode(v4),
            }
        elseif v1 == 30 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.oneof_prop = {
                type = "text_x_alignment_prop",
                value = prop_types_engine.TextXAlignmentProp.decode(v4),
            }
        elseif v1 == 31 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.oneof_prop = {
                type = "text_y_alignment_prop",
                value = prop_types_engine.TextYAlignmentProp.decode(v4),
            }
        elseif v1 == 32 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.oneof_prop = {
                type = "ui_flex_mode_prop",
                value = prop_types_engine.UIFlexModeProp.decode(v4),
            }
        elseif v1 == 33 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.oneof_prop = {
                type = "scale_type_prop",
                value = prop_types_engine.ScaleTypeProp.decode(v4),
            }
        elseif v1 == 34 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.oneof_prop = {
                type = "resampler_mode_prop",
                value = prop_types_engine.ResamplerModeProp.decode(v4),
            }
        elseif v1 == 35 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.oneof_prop = {
                type = "size_constraint_prop",
                value = prop_types_engine.SizeConstraintProp.decode(v4),
            }
        elseif v1 == 36 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.oneof_prop = {
                type = "selection_behavior_prop",
                value = prop_types_engine.SelectionBehaviorProp.decode(v4),
            }
        elseif v1 == 37 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.oneof_prop = {type = "key_code_prop", value = prop_types_engine.KeyCodeProp.decode(v4)}
        elseif v1 ~= 1000 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.prop_builder = buffer.tostring(v4)
        end
    end

    return v6
end

function u30:jsonEncode() -- Line: 688
    local v1 = {}

    if self.prop_builder ~= nil then
        v1.propBuilder = self.prop_builder
    end

    if self.oneof_prop ~= nil then
        if self.oneof_prop.type == "string_prop" then
            v1.stringProp = self.oneof_prop.value:jsonEncode()
            return v1
        end

        if self.oneof_prop.type == "int32_prop" then
            v1.int32Prop = self.oneof_prop.value:jsonEncode()
            return v1
        end

        if self.oneof_prop.type == "int64_prop" then
            v1.int64Prop = self.oneof_prop.value:jsonEncode()
            return v1
        end

        if self.oneof_prop.type == "float_prop" then
            v1.floatProp = self.oneof_prop.value:jsonEncode()
            return v1
        end

        if self.oneof_prop.type == "double_prop" then
            v1.doubleProp = self.oneof_prop.value:jsonEncode()
            return v1
        end

        if self.oneof_prop.type == "bool_prop" then
            v1.boolProp = self.oneof_prop.value:jsonEncode()
            return v1
        end

        if self.oneof_prop.type == "struct_prop" then
            v1.structProp = self.oneof_prop.value:jsonEncode()
            return v1
        end

        if self.oneof_prop.type == "array_of_struct_prop" then
            v1.arrayOfStructProp = self.oneof_prop.value:jsonEncode()
            return v1
        end

        if self.oneof_prop.type == "string_array_prop" then
            v1.stringArrayProp = self.oneof_prop.value:jsonEncode()
            return v1
        end

        if self.oneof_prop.type == "image_string_prop" then
            v1.imageStringProp = self.oneof_prop.value:jsonEncode()
            return v1
        end

        if self.oneof_prop.type == "image_set_prop" then
            v1.imageSetProp = self.oneof_prop.value:jsonEncode()
            return v1
        end

        if self.oneof_prop.type == "icon_prop" then
            v1.iconProp = self.oneof_prop.value:jsonEncode()
            return v1
        end

        if self.oneof_prop.type == "icon_size_prop" then
            v1.iconSizeProp = self.oneof_prop.value:jsonEncode()
            return v1
        end

        if self.oneof_prop.type == "foundation_icon_config_prop" then
            v1.foundationIconConfigProp = self.oneof_prop.value:jsonEncode()
            return v1
        end

        if self.oneof_prop.type == "color_prop" then
            v1.colorProp = self.oneof_prop.value:jsonEncode()
            return v1
        end

        if self.oneof_prop.type == "color_style_prop" then
            v1.colorStyleProp = self.oneof_prop.value:jsonEncode()
            return v1
        end

        if self.oneof_prop.type == "gradient_prop" then
            v1.gradientProp = self.oneof_prop.value:jsonEncode()
            return v1
        end

        if self.oneof_prop.type == "typography_prop" then
            v1.typographyProp = self.oneof_prop.value:jsonEncode()
            return v1
        end

        if self.oneof_prop.type == "typography_font_prop" then
            v1.typographyFontProp = self.oneof_prop.value:jsonEncode()
            return v1
        end

        if self.oneof_prop.type == "udim_prop" then
            v1.udimProp = self.oneof_prop.value:jsonEncode()
            return v1
        end

        if self.oneof_prop.type == "udim2_prop" then
            v1.udim2Prop = self.oneof_prop.value:jsonEncode()
            return v1
        end

        if self.oneof_prop.type == "vector2_prop" then
            v1.vector2Prop = self.oneof_prop.value:jsonEncode()
            return v1
        end

        if self.oneof_prop.type == "ui_scaled_float_prop" then
            v1.uiScaledFloatProp = self.oneof_prop.value:jsonEncode()
            return v1
        end

        if self.oneof_prop.type == "ui_scaled_udim_prop" then
            v1.uiScaledUdimProp = self.oneof_prop.value:jsonEncode()
            return v1
        end

        if self.oneof_prop.type == "ui_scaled_udim2_prop" then
            v1.uiScaledUdim2Prop = self.oneof_prop.value:jsonEncode()
            return v1
        end

        if self.oneof_prop.type == "fill_behavior_prop" then
            v1.fillBehaviorProp = self.oneof_prop.value:jsonEncode()
            return v1
        end

        if self.oneof_prop.type == "input_size_prop" then
            v1.inputSizeProp = self.oneof_prop.value:jsonEncode()
            return v1
        end

        if self.oneof_prop.type == "automatic_size_prop" then
            v1.automaticSizeProp = self.oneof_prop.value:jsonEncode()
            return v1
        end

        if self.oneof_prop.type == "text_truncate_prop" then
            v1.textTruncateProp = self.oneof_prop.value:jsonEncode()
            return v1
        end

        if self.oneof_prop.type == "text_x_alignment_prop" then
            v1.textXAlignmentProp = self.oneof_prop.value:jsonEncode()
            return v1
        end

        if self.oneof_prop.type == "text_y_alignment_prop" then
            v1.textYAlignmentProp = self.oneof_prop.value:jsonEncode()
            return v1
        end

        if self.oneof_prop.type == "ui_flex_mode_prop" then
            v1.uiFlexModeProp = self.oneof_prop.value:jsonEncode()
            return v1
        end

        if self.oneof_prop.type == "scale_type_prop" then
            v1.scaleTypeProp = self.oneof_prop.value:jsonEncode()
            return v1
        end

        if self.oneof_prop.type == "resampler_mode_prop" then
            v1.resamplerModeProp = self.oneof_prop.value:jsonEncode()
            return v1
        end

        if self.oneof_prop.type == "size_constraint_prop" then
            v1.sizeConstraintProp = self.oneof_prop.value:jsonEncode()
            return v1
        end

        if self.oneof_prop.type == "selection_behavior_prop" then
            v1.selectionBehaviorProp = self.oneof_prop.value:jsonEncode()
            return v1
        end

        if self.oneof_prop.type == "key_code_prop" then
            v1.keyCodeProp = self.oneof_prop.value:jsonEncode()
        end
    end

    return v1
end

function u30.jsonDecode(a1)
    -- Line: 776
    -- upvalues: u30 (val), prop_types (val), prop_types_engine (val)
    -- types: a1: table
    local v1 = u30.new()

    if a1.prop_builder ~= nil then
        v1.prop_builder = a1.prop_builder
    end

    if a1.propBuilder ~= nil then
        v1.prop_builder = a1.propBuilder
    end

    if a1.string_prop ~= nil then
        v1.oneof_prop = {
            type = "string_prop",
            value = prop_types.StringProp.jsonDecode(a1.string_prop),
        }
    end

    if a1.stringProp ~= nil then
        v1.oneof_prop = {
            type = "string_prop",
            value = prop_types.StringProp.jsonDecode(a1.stringProp),
        }
    end

    if a1.int32_prop ~= nil then
        v1.oneof_prop = {
            type = "int32_prop",
            value = prop_types.Int32Prop.jsonDecode(a1.int32_prop),
        }
    end

    if a1.int32Prop ~= nil then
        v1.oneof_prop = {
            type = "int32_prop",
            value = prop_types.Int32Prop.jsonDecode(a1.int32Prop),
        }
    end

    if a1.int64_prop ~= nil then
        v1.oneof_prop = {
            type = "int64_prop",
            value = prop_types.Int64Prop.jsonDecode(a1.int64_prop),
        }
    end

    if a1.int64Prop ~= nil then
        v1.oneof_prop = {
            type = "int64_prop",
            value = prop_types.Int64Prop.jsonDecode(a1.int64Prop),
        }
    end

    if a1.float_prop ~= nil then
        v1.oneof_prop = {
            type = "float_prop",
            value = prop_types.FloatProp.jsonDecode(a1.float_prop),
        }
    end

    if a1.floatProp ~= nil then
        v1.oneof_prop = {
            type = "float_prop",
            value = prop_types.FloatProp.jsonDecode(a1.floatProp),
        }
    end

    if a1.double_prop ~= nil then
        v1.oneof_prop = {
            type = "double_prop",
            value = prop_types.DoubleProp.jsonDecode(a1.double_prop),
        }
    end

    if a1.doubleProp ~= nil then
        v1.oneof_prop = {
            type = "double_prop",
            value = prop_types.DoubleProp.jsonDecode(a1.doubleProp),
        }
    end

    if a1.bool_prop ~= nil then
        v1.oneof_prop = {type = "bool_prop", value = prop_types.BoolProp.jsonDecode(a1.bool_prop)}
    end

    if a1.boolProp ~= nil then
        v1.oneof_prop = {type = "bool_prop", value = prop_types.BoolProp.jsonDecode(a1.boolProp)}
    end

    if a1.struct_prop ~= nil then
        v1.oneof_prop = {
            type = "struct_prop",
            value = prop_types.StructProp.jsonDecode(a1.struct_prop),
        }
    end

    if a1.structProp ~= nil then
        v1.oneof_prop = {
            type = "struct_prop",
            value = prop_types.StructProp.jsonDecode(a1.structProp),
        }
    end

    if a1.array_of_struct_prop ~= nil then
        v1.oneof_prop = {
            type = "array_of_struct_prop",
            value = prop_types.ArrayOfStructProp.jsonDecode(a1.array_of_struct_prop),
        }
    end

    if a1.arrayOfStructProp ~= nil then
        v1.oneof_prop = {
            type = "array_of_struct_prop",
            value = prop_types.ArrayOfStructProp.jsonDecode(a1.arrayOfStructProp),
        }
    end

    if a1.string_array_prop ~= nil then
        v1.oneof_prop = {
            type = "string_array_prop",
            value = prop_types.StringArrayProp.jsonDecode(a1.string_array_prop),
        }
    end

    if a1.stringArrayProp ~= nil then
        v1.oneof_prop = {
            type = "string_array_prop",
            value = prop_types.StringArrayProp.jsonDecode(a1.stringArrayProp),
        }
    end

    if a1.image_string_prop ~= nil then
        v1.oneof_prop = {
            type = "image_string_prop",
            value = prop_types.ImageStringProp.jsonDecode(a1.image_string_prop),
        }
    end

    if a1.imageStringProp ~= nil then
        v1.oneof_prop = {
            type = "image_string_prop",
            value = prop_types.ImageStringProp.jsonDecode(a1.imageStringProp),
        }
    end

    if a1.image_set_prop ~= nil then
        v1.oneof_prop = {
            type = "image_set_prop",
            value = prop_types.ImageSetProp.jsonDecode(a1.image_set_prop),
        }
    end

    if a1.imageSetProp ~= nil then
        v1.oneof_prop = {
            type = "image_set_prop",
            value = prop_types.ImageSetProp.jsonDecode(a1.imageSetProp),
        }
    end

    if a1.icon_prop ~= nil then
        v1.oneof_prop = {type = "icon_prop", value = prop_types.IconProp.jsonDecode(a1.icon_prop)}
    end

    if a1.iconProp ~= nil then
        v1.oneof_prop = {type = "icon_prop", value = prop_types.IconProp.jsonDecode(a1.iconProp)}
    end

    if a1.icon_size_prop ~= nil then
        v1.oneof_prop = {
            type = "icon_size_prop",
            value = prop_types.IconSizeProp.jsonDecode(a1.icon_size_prop),
        }
    end

    if a1.iconSizeProp ~= nil then
        v1.oneof_prop = {
            type = "icon_size_prop",
            value = prop_types.IconSizeProp.jsonDecode(a1.iconSizeProp),
        }
    end

    if a1.foundation_icon_config_prop ~= nil then
        v1.oneof_prop = {
            type = "foundation_icon_config_prop",
            value = prop_types.FoundationIconConfigProp.jsonDecode(a1.foundation_icon_config_prop),
        }
    end

    if a1.foundationIconConfigProp ~= nil then
        v1.oneof_prop = {
            type = "foundation_icon_config_prop",
            value = prop_types.FoundationIconConfigProp.jsonDecode(a1.foundationIconConfigProp),
        }
    end

    if a1.color_prop ~= nil then
        v1.oneof_prop = {
            type = "color_prop",
            value = prop_types.ColorProp.jsonDecode(a1.color_prop),
        }
    end

    if a1.colorProp ~= nil then
        v1.oneof_prop = {
            type = "color_prop",
            value = prop_types.ColorProp.jsonDecode(a1.colorProp),
        }
    end

    if a1.color_style_prop ~= nil then
        v1.oneof_prop = {
            type = "color_style_prop",
            value = prop_types.ColorStyleProp.jsonDecode(a1.color_style_prop),
        }
    end

    if a1.colorStyleProp ~= nil then
        v1.oneof_prop = {
            type = "color_style_prop",
            value = prop_types.ColorStyleProp.jsonDecode(a1.colorStyleProp),
        }
    end

    if a1.gradient_prop ~= nil then
        v1.oneof_prop = {
            type = "gradient_prop",
            value = prop_types.GradientProp.jsonDecode(a1.gradient_prop),
        }
    end

    if a1.gradientProp ~= nil then
        v1.oneof_prop = {
            type = "gradient_prop",
            value = prop_types.GradientProp.jsonDecode(a1.gradientProp),
        }
    end

    if a1.typography_prop ~= nil then
        v1.oneof_prop = {
            type = "typography_prop",
            value = prop_types.TypographyProp.jsonDecode(a1.typography_prop),
        }
    end

    if a1.typographyProp ~= nil then
        v1.oneof_prop = {
            type = "typography_prop",
            value = prop_types.TypographyProp.jsonDecode(a1.typographyProp),
        }
    end

    if a1.typography_font_prop ~= nil then
        v1.oneof_prop = {
            type = "typography_font_prop",
            value = prop_types.TypographyFontProp.jsonDecode(a1.typography_font_prop),
        }
    end

    if a1.typographyFontProp ~= nil then
        v1.oneof_prop = {
            type = "typography_font_prop",
            value = prop_types.TypographyFontProp.jsonDecode(a1.typographyFontProp),
        }
    end

    if a1.udim_prop ~= nil then
        v1.oneof_prop = {type = "udim_prop", value = prop_types.UDimProp.jsonDecode(a1.udim_prop)}
    end

    if a1.udimProp ~= nil then
        v1.oneof_prop = {type = "udim_prop", value = prop_types.UDimProp.jsonDecode(a1.udimProp)}
    end

    if a1.udim2_prop ~= nil then
        v1.oneof_prop = {
            type = "udim2_prop",
            value = prop_types.UDim2Prop.jsonDecode(a1.udim2_prop),
        }
    end

    if a1.udim2Prop ~= nil then
        v1.oneof_prop = {
            type = "udim2_prop",
            value = prop_types.UDim2Prop.jsonDecode(a1.udim2Prop),
        }
    end

    if a1.vector2_prop ~= nil then
        v1.oneof_prop = {
            type = "vector2_prop",
            value = prop_types.Vector2Prop.jsonDecode(a1.vector2_prop),
        }
    end

    if a1.vector2Prop ~= nil then
        v1.oneof_prop = {
            type = "vector2_prop",
            value = prop_types.Vector2Prop.jsonDecode(a1.vector2Prop),
        }
    end

    if a1.ui_scaled_float_prop ~= nil then
        v1.oneof_prop = {
            type = "ui_scaled_float_prop",
            value = prop_types.UiScaledFloatProp.jsonDecode(a1.ui_scaled_float_prop),
        }
    end

    if a1.uiScaledFloatProp ~= nil then
        v1.oneof_prop = {
            type = "ui_scaled_float_prop",
            value = prop_types.UiScaledFloatProp.jsonDecode(a1.uiScaledFloatProp),
        }
    end

    if a1.ui_scaled_udim_prop ~= nil then
        v1.oneof_prop = {
            type = "ui_scaled_udim_prop",
            value = prop_types.UiScaledUDimProp.jsonDecode(a1.ui_scaled_udim_prop),
        }
    end

    if a1.uiScaledUdimProp ~= nil then
        v1.oneof_prop = {
            type = "ui_scaled_udim_prop",
            value = prop_types.UiScaledUDimProp.jsonDecode(a1.uiScaledUdimProp),
        }
    end

    if a1.ui_scaled_udim2_prop ~= nil then
        v1.oneof_prop = {
            type = "ui_scaled_udim2_prop",
            value = prop_types.UiScaledUDim2Prop.jsonDecode(a1.ui_scaled_udim2_prop),
        }
    end

    if a1.uiScaledUdim2Prop ~= nil then
        v1.oneof_prop = {
            type = "ui_scaled_udim2_prop",
            value = prop_types.UiScaledUDim2Prop.jsonDecode(a1.uiScaledUdim2Prop),
        }
    end

    if a1.fill_behavior_prop ~= nil then
        v1.oneof_prop = {
            type = "fill_behavior_prop",
            value = prop_types.FillBehaviorProp.jsonDecode(a1.fill_behavior_prop),
        }
    end

    if a1.fillBehaviorProp ~= nil then
        v1.oneof_prop = {
            type = "fill_behavior_prop",
            value = prop_types.FillBehaviorProp.jsonDecode(a1.fillBehaviorProp),
        }
    end

    if a1.input_size_prop ~= nil then
        v1.oneof_prop = {
            type = "input_size_prop",
            value = prop_types.InputSizeProp.jsonDecode(a1.input_size_prop),
        }
    end

    if a1.inputSizeProp ~= nil then
        v1.oneof_prop = {
            type = "input_size_prop",
            value = prop_types.InputSizeProp.jsonDecode(a1.inputSizeProp),
        }
    end

    if a1.automatic_size_prop ~= nil then
        v1.oneof_prop = {
            type = "automatic_size_prop",
            value = prop_types_engine.AutomaticSizeProp.jsonDecode(a1.automatic_size_prop),
        }
    end

    if a1.automaticSizeProp ~= nil then
        v1.oneof_prop = {
            type = "automatic_size_prop",
            value = prop_types_engine.AutomaticSizeProp.jsonDecode(a1.automaticSizeProp),
        }
    end

    if a1.text_truncate_prop ~= nil then
        v1.oneof_prop = {
            type = "text_truncate_prop",
            value = prop_types_engine.TextTruncateProp.jsonDecode(a1.text_truncate_prop),
        }
    end

    if a1.textTruncateProp ~= nil then
        v1.oneof_prop = {
            type = "text_truncate_prop",
            value = prop_types_engine.TextTruncateProp.jsonDecode(a1.textTruncateProp),
        }
    end

    if a1.text_x_alignment_prop ~= nil then
        v1.oneof_prop = {
            type = "text_x_alignment_prop",
            value = prop_types_engine.TextXAlignmentProp.jsonDecode(a1.text_x_alignment_prop),
        }
    end

    if a1.textXAlignmentProp ~= nil then
        v1.oneof_prop = {
            type = "text_x_alignment_prop",
            value = prop_types_engine.TextXAlignmentProp.jsonDecode(a1.textXAlignmentProp),
        }
    end

    if a1.text_y_alignment_prop ~= nil then
        v1.oneof_prop = {
            type = "text_y_alignment_prop",
            value = prop_types_engine.TextYAlignmentProp.jsonDecode(a1.text_y_alignment_prop),
        }
    end

    if a1.textYAlignmentProp ~= nil then
        v1.oneof_prop = {
            type = "text_y_alignment_prop",
            value = prop_types_engine.TextYAlignmentProp.jsonDecode(a1.textYAlignmentProp),
        }
    end

    if a1.ui_flex_mode_prop ~= nil then
        v1.oneof_prop = {
            type = "ui_flex_mode_prop",
            value = prop_types_engine.UIFlexModeProp.jsonDecode(a1.ui_flex_mode_prop),
        }
    end

    if a1.uiFlexModeProp ~= nil then
        v1.oneof_prop = {
            type = "ui_flex_mode_prop",
            value = prop_types_engine.UIFlexModeProp.jsonDecode(a1.uiFlexModeProp),
        }
    end

    if a1.scale_type_prop ~= nil then
        v1.oneof_prop = {
            type = "scale_type_prop",
            value = prop_types_engine.ScaleTypeProp.jsonDecode(a1.scale_type_prop),
        }
    end

    if a1.scaleTypeProp ~= nil then
        v1.oneof_prop = {
            type = "scale_type_prop",
            value = prop_types_engine.ScaleTypeProp.jsonDecode(a1.scaleTypeProp),
        }
    end

    if a1.resampler_mode_prop ~= nil then
        v1.oneof_prop = {
            type = "resampler_mode_prop",
            value = prop_types_engine.ResamplerModeProp.jsonDecode(a1.resampler_mode_prop),
        }
    end

    if a1.resamplerModeProp ~= nil then
        v1.oneof_prop = {
            type = "resampler_mode_prop",
            value = prop_types_engine.ResamplerModeProp.jsonDecode(a1.resamplerModeProp),
        }
    end

    if a1.size_constraint_prop ~= nil then
        v1.oneof_prop = {
            type = "size_constraint_prop",
            value = prop_types_engine.SizeConstraintProp.jsonDecode(a1.size_constraint_prop),
        }
    end

    if a1.sizeConstraintProp ~= nil then
        v1.oneof_prop = {
            type = "size_constraint_prop",
            value = prop_types_engine.SizeConstraintProp.jsonDecode(a1.sizeConstraintProp),
        }
    end

    if a1.selection_behavior_prop ~= nil then
        v1.oneof_prop = {
            type = "selection_behavior_prop",
            value = prop_types_engine.SelectionBehaviorProp.jsonDecode(a1.selection_behavior_prop),
        }
    end

    if a1.selectionBehaviorProp ~= nil then
        v1.oneof_prop = {
            type = "selection_behavior_prop",
            value = prop_types_engine.SelectionBehaviorProp.jsonDecode(a1.selectionBehaviorProp),
        }
    end

    if a1.key_code_prop ~= nil then
        v1.oneof_prop = {
            type = "key_code_prop",
            value = prop_types_engine.KeyCodeProp.jsonDecode(a1.key_code_prop),
        }
    end

    if a1.keyCodeProp ~= nil then
        v1.oneof_prop = {
            type = "key_code_prop",
            value = prop_types_engine.KeyCodeProp.jsonDecode(a1.keyCodeProp),
        }
    end

    return v1
end

u30.descriptor = {name = "ExperimentalProp", fullName = "roblox.apppageplatform.shared.v1beta1.ExperimentalProp"}
v1.ExperimentalProp = u30

typeRegistry.default:register(v1.ExperimentalProp)

return {ExperimentalProp = v1.ExperimentalProp}