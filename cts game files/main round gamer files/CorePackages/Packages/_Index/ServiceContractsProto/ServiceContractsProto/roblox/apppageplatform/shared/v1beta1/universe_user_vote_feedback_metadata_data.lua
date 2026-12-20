-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.universe_user_vote_feedback_metadata_data
-- Decompile time: 25.69 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local u19 = {}

require(script.Parent.custom_options)

local u25 = {}
u25.__index = u25

function u25.new(a1) -- Line: 225; upvalues: u25 (val); types: a1: table?
    local v1 = {
        capabilities = if a1 == nil then nil else if a1.capabilities ~= nil then a1.capabilities else nil,
    }
    v1.categories = if a1 == nil then {} else if a1.categories ~= nil then a1.categories else {}
    v1.comment = if a1 == nil then nil else if a1.comment ~= nil then a1.comment else nil
    v1.metadata = if a1 == nil then nil else if a1.metadata ~= nil then a1.metadata else nil

    return (setmetatable(v1, u25))
end

function u25:encode() -- Line: 236; upvalues: proto (val)
    local v1, v2, v3
    local v4 = buffer.create(0)
    local v5 = 0

    if self.capabilities ~= nil then
        v1 = self.capabilities:encode()
        v2, v3 = proto.writeTag(v4, v5, 1, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    if self.categories ~= nil and #self.categories > 0 then
        local v6, v7, v8

        for i, j in self.categories do
            v7 = j:encode()
            v8, v6 = proto.writeTag(v4, v5, 2, proto.wireTypes.lengthDelimited)
            v8, v6 = proto.writeBuffer(v8, v6, v7, buffer.len(v7))
            v4 = v8
            v5 = v6
        end
    end

    if self.comment ~= nil then
        v1 = self.comment:encode()
        v2, v3 = proto.writeTag(v4, v5, 3, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    if self.metadata ~= nil then
        v1 = self.metadata:encode()
        v2, v3 = proto.writeTag(v4, v5, 4, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    v1 = buffer.create(v5)
    buffer.copy(v1, 0, v4, 0, v5)

    return v1
end

function u25.decode(a1) -- Line: 271; upvalues: u25 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u25.new()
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
            v6.capabilities = u19.UniverseUserVoteFeedbackMetadataData_Capabilities.decode(v4)
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5

            table.insert(v6.categories, (u19.UniverseUserVoteFeedbackMetadataData_Category.decode(v4)))
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.comment = u19.UniverseUserVoteFeedbackMetadataData_Comment.decode(v4)
        elseif v1 ~= 4 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.metadata = u19.UniverseUserVoteFeedbackMetadataData_Metadata.decode(v4)
        end
    end

    return v6
end

function u25:jsonEncode() -- Line: 329
    local v1 = {}

    if self.capabilities ~= nil then
        v1.capabilities = self.capabilities:jsonEncode()
    end

    if self.categories ~= nil then
        local v2 = #self.categories

        if v2 > 0 then
            v2 = {}

            for i, j in self.categories do
                table.insert(v2, (j:jsonEncode()))
            end

            v1.categories = v2
        end
    end

    if self.comment ~= nil then
        v1.comment = self.comment:jsonEncode()
    end

    if self.metadata ~= nil then
        v1.metadata = self.metadata:jsonEncode()
    end

    return v1
end

function u25.jsonDecode(a1) -- Line: 355; upvalues: u25 (val), u19 (val); types: a1: table
    local v1 = u25.new()

    if a1.capabilities ~= nil then
        v1.capabilities = u19.UniverseUserVoteFeedbackMetadataData_Capabilities.jsonDecode(a1.capabilities)
    end

    if a1.categories ~= nil then
        local v2 = {}

        for i, j in a1.categories do
            table.insert(v2, (u19.UniverseUserVoteFeedbackMetadataData_Category.jsonDecode(j)))
        end

        v1.categories = v2
    end

    if a1.comment ~= nil then
        v1.comment = u19.UniverseUserVoteFeedbackMetadataData_Comment.jsonDecode(a1.comment)
    end

    if a1.metadata ~= nil then
        v1.metadata = u19.UniverseUserVoteFeedbackMetadataData_Metadata.jsonDecode(a1.metadata)
    end

    return v1
end

u25.descriptor = {
    name = "UniverseUserVoteFeedbackMetadataData",
    fullName = "roblox.apppageplatform.shared.v1beta1.UniverseUserVoteFeedbackMetadataData",
}
u19.UniverseUserVoteFeedbackMetadataData = u25

typeRegistry.default:register(u19.UniverseUserVoteFeedbackMetadataData)

local u37 = {}
u37.__index = u37

function u37.new(a1) -- Line: 400; upvalues: u37 (val); types: a1: table?
    local v1 = {
        can_submit_review = if a1 == nil then
            false
        else
            if a1.can_submit_review ~= nil then a1.can_submit_review else false,
    }
    v1.can_submit_comment = if a1 == nil then
        false
    else
        if a1.can_submit_comment ~= nil then a1.can_submit_comment else false
    v1.can_submit_category_options = if a1 == nil then
        nil
    else
        if a1.can_submit_category_options ~= nil then a1.can_submit_category_options else nil

    return (setmetatable(v1, u37))
end

function u37:encode() -- Line: 419; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.can_submit_review then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, if not self.can_submit_review then 0 else 1)
        v3 = v1
        v4 = v2
    end

    if self.can_submit_comment then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, if not self.can_submit_comment then 0 else 1)
        v3 = v1
        v4 = v2
    end

    if self.can_submit_category_options ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, if not self.can_submit_category_options then 0 else 1)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u37.decode(a1) -- Line: 445; upvalues: u37 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u37.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 ~= proto.wireTypes.varint then
            if v2 == proto.wireTypes.lengthDelimited then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            elseif v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.can_submit_review = v4
        elseif v1 == 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.can_submit_comment = v4
        elseif v1 ~= 3 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.can_submit_category_options = v4
        end
    end

    return v6
end

function u37:jsonEncode() -- Line: 500
    local v1 = {}

    if self.can_submit_review then
        v1.canSubmitReview = self.can_submit_review
    end

    if self.can_submit_comment then
        v1.canSubmitComment = self.can_submit_comment
    end

    if self.can_submit_category_options ~= nil then
        v1.canSubmitCategoryOptions = self.can_submit_category_options
    end

    return v1
end

function u37.jsonDecode(a1) -- Line: 520; upvalues: u37 (val); types: a1: table
    local v1 = u37.new()

    if a1.can_submit_review ~= nil then
        v1.can_submit_review = a1.can_submit_review
    end

    if a1.canSubmitReview ~= nil then
        v1.can_submit_review = a1.canSubmitReview
    end

    if a1.can_submit_comment ~= nil then
        v1.can_submit_comment = a1.can_submit_comment
    end

    if a1.canSubmitComment ~= nil then
        v1.can_submit_comment = a1.canSubmitComment
    end

    if a1.can_submit_category_options ~= nil then
        v1.can_submit_category_options = a1.can_submit_category_options
    end

    if a1.canSubmitCategoryOptions ~= nil then
        v1.can_submit_category_options = a1.canSubmitCategoryOptions
    end

    return v1
end

u37.descriptor = {
    name = "UniverseUserVoteFeedbackMetadataData_Capabilities",
    fullName = "roblox.apppageplatform.shared.v1beta1.Capabilities",
}
u19.UniverseUserVoteFeedbackMetadataData_Capabilities = u37

typeRegistry.default:register(u19.UniverseUserVoteFeedbackMetadataData_Capabilities)

local u49 = {}
u49.__index = u49

function u49.new(a1) -- Line: 567; upvalues: u49 (val); types: a1: table?
    local v1 = {type = if a1 == nil then "" else if a1.type ~= nil then a1.type else ""}
    v1.label = if a1 == nil then "" else if a1.label ~= nil then a1.label else ""
    v1.allows_multiple_selections = if a1 == nil then
        false
    else
        if a1.allows_multiple_selections ~= nil then a1.allows_multiple_selections else false
    v1.options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {}

    return (setmetatable(v1, u49))
end

function u49:encode() -- Line: 580; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.type ~= nil and self.type ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.type)
        v3 = v1
        v4 = v2
    end

    if self.label ~= nil and self.label ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.label)
        v3 = v1
        v4 = v2
    end

    if self.allows_multiple_selections then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, if not self.allows_multiple_selections then 0 else 1)
        v3 = v1
        v4 = v2
    end

    if self.options ~= nil and #self.options > 0 then
        local v5, v6, v7

        for i, j in self.options do
            v6 = j:encode()
            v7, v5 = proto.writeTag(v3, v4, 4, proto.wireTypes.lengthDelimited)
            v7, v5 = proto.writeBuffer(v7, v5, v6, buffer.len(v6))
            v3 = v7
            v4 = v5
        end
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u49.decode(a1) -- Line: 614; upvalues: u49 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u49.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 ~= proto.wireTypes.varint then
            if v2 ~= proto.wireTypes.lengthDelimited then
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
                v6.type = buffer.tostring(v4)
            elseif v1 == 2 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.label = buffer.tostring(v4)
            elseif v1 ~= 4 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5

                table.insert(v6.options, (u19.UniverseUserVoteFeedbackMetadataData_Category_Option.decode(v4)))
            end
        elseif v1 ~= 3 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.allows_multiple_selections = v4
        end
    end

    return v6
end

function u49:jsonEncode() -- Line: 677
    local v1 = {}

    if self.type ~= nil and self.type ~= "" then
        v1.type = self.type
    end

    if self.label ~= nil and self.label ~= "" then
        v1.label = self.label
    end

    if self.allows_multiple_selections then
        v1.allowsMultipleSelections = self.allows_multiple_selections
    end

    if self.options ~= nil then
        local v2 = #self.options

        if v2 > 0 then
            v2 = {}

            for i, j in self.options do
                table.insert(v2, (j:jsonEncode()))
            end

            v1.options = v2
        end
    end

    return v1
end

function u49.jsonDecode(a1) -- Line: 705; upvalues: u49 (val), u19 (val); types: a1: table
    local v1 = u49.new()

    if a1.type ~= nil then
        v1.type = a1.type
    end

    if a1.label ~= nil then
        v1.label = a1.label
    end

    if a1.allows_multiple_selections ~= nil then
        v1.allows_multiple_selections = a1.allows_multiple_selections
    end

    if a1.allowsMultipleSelections ~= nil then
        v1.allows_multiple_selections = a1.allowsMultipleSelections
    end

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.UniverseUserVoteFeedbackMetadataData_Category_Option.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u49.descriptor = {
    name = "UniverseUserVoteFeedbackMetadataData_Category",
    fullName = "roblox.apppageplatform.shared.v1beta1.Category",
}
u19.UniverseUserVoteFeedbackMetadataData_Category = u49

typeRegistry.default:register(u19.UniverseUserVoteFeedbackMetadataData_Category)

local u61 = {}
u61.__index = u61

function u61.new(a1) -- Line: 753; upvalues: u61 (val); types: a1: table?
    local v1 = {id = if a1 == nil then "" else if a1.id ~= nil then a1.id else ""}
    v1.label = if a1 == nil then "" else if a1.label ~= nil then a1.label else ""

    return (setmetatable(v1, u61))
end

function u61:encode() -- Line: 765; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.id ~= nil and self.id ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.id)
        v3 = v1
        v4 = v2
    end

    if self.label ~= nil and self.label ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.label)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u61.decode(a1) -- Line: 786; upvalues: u61 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u61.new()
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
            v6.id = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.label = buffer.tostring(v4)
        end
    end

    return v6
end

function u61:jsonEncode() -- Line: 836
    local v1 = {}

    if self.id ~= nil and self.id ~= "" then
        v1.id = self.id
    end

    if self.label ~= nil and self.label ~= "" then
        v1.label = self.label
    end

    return v1
end

function u61.jsonDecode(a1) -- Line: 852; upvalues: u61 (val); types: a1: table
    local v1 = u61.new()

    if a1.id ~= nil then
        v1.id = a1.id
    end

    if a1.label ~= nil then
        v1.label = a1.label
    end

    return v1
end

u61.descriptor = {
    name = "UniverseUserVoteFeedbackMetadataData_Category_Option",
    fullName = "roblox.apppageplatform.shared.v1beta1.Option",
}
u19.UniverseUserVoteFeedbackMetadataData_Category_Option = u61

typeRegistry.default:register(u19.UniverseUserVoteFeedbackMetadataData_Category_Option)

local u73 = {}
u73.__index = u73

function u73.new(a1) -- Line: 883; upvalues: u73 (val); types: a1: table?
    local v1 = {label = if a1 == nil then "" else if a1.label ~= nil then a1.label else ""}
    v1.placeholder_text = if a1 == nil then
        ""
    else
        if a1.placeholder_text ~= nil then a1.placeholder_text else ""
    v1.minimum_length = if a1 == nil then
        0
    else
        if a1.minimum_length ~= nil then a1.minimum_length else 0
    v1.maximum_length = if a1 == nil then
        0
    else
        if a1.maximum_length ~= nil then a1.maximum_length else 0

    return (setmetatable(v1, u73))
end

function u73:encode() -- Line: 894; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.label ~= nil and self.label ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.label)
        v3 = v1
        v4 = v2
    end

    if self.placeholder_text ~= nil and self.placeholder_text ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.placeholder_text)
        v3 = v1
        v4 = v2
    end

    if self.minimum_length ~= nil and self.minimum_length ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.minimum_length)
        v3 = v1
        v4 = v2
    end

    if self.maximum_length ~= nil and self.maximum_length ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 4, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.maximum_length)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u73.decode(a1) -- Line: 925; upvalues: u73 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u73.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 ~= proto.wireTypes.varint then
            if v2 ~= proto.wireTypes.lengthDelimited then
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
                v6.label = buffer.tostring(v4)
            elseif v1 ~= 2 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.placeholder_text = buffer.tostring(v4)
            end
        elseif v1 == 3 then
            v4, v5 = proto.readVarIntI32(v8, v7)
            v7 = v5
            v6.minimum_length = v4
        elseif v1 ~= 4 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v7 = v5
            v6.maximum_length = v4
        end
    end

    return v6
end

function u73:jsonEncode() -- Line: 985
    local v1 = {}

    if self.label ~= nil and self.label ~= "" then
        v1.label = self.label
    end

    if self.placeholder_text ~= nil and self.placeholder_text ~= "" then
        v1.placeholderText = self.placeholder_text
    end

    if self.minimum_length ~= nil and self.minimum_length ~= 0 then
        v1.minimumLength = self.minimum_length
    end

    if self.maximum_length ~= nil and self.maximum_length ~= 0 then
        v1.maximumLength = self.maximum_length
    end

    return v1
end

function u73.jsonDecode(a1) -- Line: 1009; upvalues: u73 (val); types: a1: table
    local v1 = u73.new()

    if a1.label ~= nil then
        v1.label = a1.label
    end

    if a1.placeholder_text ~= nil then
        v1.placeholder_text = a1.placeholder_text
    end

    if a1.placeholderText ~= nil then
        v1.placeholder_text = a1.placeholderText
    end

    if a1.minimum_length ~= nil then
        v1.minimum_length = a1.minimum_length
    end

    if a1.minimumLength ~= nil then
        v1.minimum_length = a1.minimumLength
    end

    if a1.maximum_length ~= nil then
        v1.maximum_length = a1.maximum_length
    end

    if a1.maximumLength ~= nil then
        v1.maximum_length = a1.maximumLength
    end

    return v1
end

u73.descriptor = {
    name = "UniverseUserVoteFeedbackMetadataData_Comment",
    fullName = "roblox.apppageplatform.shared.v1beta1.Comment",
}
u19.UniverseUserVoteFeedbackMetadataData_Comment = u73

typeRegistry.default:register(u19.UniverseUserVoteFeedbackMetadataData_Comment)

local u85 = {}
u85.__index = u85

function u85.new(a1) -- Line: 1059; upvalues: u85 (val); types: a1: table?
    local v1 = {
        disclaimer_label = if a1 == nil then "" else if a1.disclaimer_label ~= nil then a1.disclaimer_label else "",
    }
    v1.submit_button_label = if a1 == nil then
        ""
    else
        if a1.submit_button_label ~= nil then a1.submit_button_label else ""
    v1.form_title_label = if a1 == nil then
        ""
    else
        if a1.form_title_label ~= nil then a1.form_title_label else ""

    return (setmetatable(v1, u85))
end

function u85:encode() -- Line: 1071; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.disclaimer_label ~= nil and self.disclaimer_label ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.disclaimer_label)
        v3 = v1
        v4 = v2
    end

    if self.submit_button_label ~= nil and self.submit_button_label ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.submit_button_label)
        v3 = v1
        v4 = v2
    end

    if self.form_title_label ~= nil and self.form_title_label ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.form_title_label)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u85.decode(a1) -- Line: 1097; upvalues: u85 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u85.new()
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
            v6.disclaimer_label = buffer.tostring(v4)
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.submit_button_label = buffer.tostring(v4)
        elseif v1 ~= 3 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.form_title_label = buffer.tostring(v4)
        end
    end

    return v6
end

function u85:jsonEncode() -- Line: 1152
    local v1 = {}

    if self.disclaimer_label ~= nil and self.disclaimer_label ~= "" then
        v1.disclaimerLabel = self.disclaimer_label
    end

    if self.submit_button_label ~= nil and self.submit_button_label ~= "" then
        v1.submitButtonLabel = self.submit_button_label
    end

    if self.form_title_label ~= nil and self.form_title_label ~= "" then
        v1.formTitleLabel = self.form_title_label
    end

    return v1
end

function u85.jsonDecode(a1) -- Line: 1172; upvalues: u85 (val); types: a1: table
    local v1 = u85.new()

    if a1.disclaimer_label ~= nil then
        v1.disclaimer_label = a1.disclaimer_label
    end

    if a1.disclaimerLabel ~= nil then
        v1.disclaimer_label = a1.disclaimerLabel
    end

    if a1.submit_button_label ~= nil then
        v1.submit_button_label = a1.submit_button_label
    end

    if a1.submitButtonLabel ~= nil then
        v1.submit_button_label = a1.submitButtonLabel
    end

    if a1.form_title_label ~= nil then
        v1.form_title_label = a1.form_title_label
    end

    if a1.formTitleLabel ~= nil then
        v1.form_title_label = a1.formTitleLabel
    end

    return v1
end

u85.descriptor = {
    name = "UniverseUserVoteFeedbackMetadataData_Metadata",
    fullName = "roblox.apppageplatform.shared.v1beta1.Metadata",
}
u19.UniverseUserVoteFeedbackMetadataData_Metadata = u85

typeRegistry.default:register(u19.UniverseUserVoteFeedbackMetadataData_Metadata)

return {
    UniverseUserVoteFeedbackMetadataData = u19.UniverseUserVoteFeedbackMetadataData,
    UniverseUserVoteFeedbackMetadataData_Capabilities = u19.UniverseUserVoteFeedbackMetadataData_Capabilities,
    UniverseUserVoteFeedbackMetadataData_Category = u19.UniverseUserVoteFeedbackMetadataData_Category,
    UniverseUserVoteFeedbackMetadataData_Category_Option = u19.UniverseUserVoteFeedbackMetadataData_Category_Option,
    UniverseUserVoteFeedbackMetadataData_Comment = u19.UniverseUserVoteFeedbackMetadataData_Comment,
    UniverseUserVoteFeedbackMetadataData_Metadata = u19.UniverseUserVoteFeedbackMetadataData_Metadata,
}