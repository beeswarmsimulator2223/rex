-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.PresetChat.normalizeExpressionCatalog
-- Decompile time: 5.50 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint = require(Parent.SharedFlags).EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint

require(ChatUIPrimitives.UniversalMessage.Types)

local function mapPreset(a1, a2, a3) -- Line: 16
    if type(a1) == "string" and a1 ~= "" and type(a2) == "string" then
        local v1 = {kind = "preset", presetId = a1, text = a2}

        if type(a3) == "string" then
            v1.presetVersion = a3
        end

        return {content = v1}
    end

    return nil
end

local function mapEmoji(a1) -- Line: 34
    local emoteId = a1.emoteId

    if type(emoteId) == "string" and emoteId ~= "" then
        local v1 = {kind = "emoji", emojiId = emoteId}

        if type(a1.unicode) == "string" then
            v1.unicode = a1.unicode
        end

        if type(a1.name) == "string" then
            v1.name = a1.name
        end

        return {content = v1}
    end

    return nil
end

local function mapContentsItem(a1) -- Line: 55; upvalues: mapPreset (val), mapEmoji (val)
    if type(a1) ~= "table" then
        return nil
    end

    if a1.kind == "Preset" then
        return (mapPreset(a1.presetId, a1.text, a1.presetVersion))
    end

    if a1.kind == "Emoji" then
        return (mapEmoji(a1))
    end

    return nil
end

local function mapMessageItem(a1) -- Line: 68; upvalues: mapPreset (val)
    if type(a1) ~= "table" then
        return nil
    end

    return (mapPreset(a1.presetId, a1.value, nil))
end

local function mapCategory(a1)
    -- Line: 75
    -- upvalues: EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint (val), mapPreset (val), mapEmoji (val)
    if type(a1) ~= "table" then
        return nil
    end

    local categoryId = a1.categoryId

    if type(categoryId) == "string" and categoryId ~= "" then
        local v1
        local contents = if not EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint then
            a1.messages
        else
            a1.contents

        if type(contents) ~= "table" then
            return nil
        end

        local v2 = {}
        local v3 = nil
        local v4 = nil

        for i, j in contents, v3, v4 do
            v1 = if not EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint then
                if type(j) == "table" then mapPreset(j.presetId, j.value, nil) else nil
            else
                if type(j) == "table" then
                    if j.kind ~= "Preset" then
                        if j.kind ~= "Emoji" then nil else mapEmoji(j)
                    else
                        mapPreset(j.presetId, j.text, j.presetVersion)
                else
                    nil

            if v1 ~= nil then
                table.insert(v2, v1)
            end
        end

        if #v2 == 0 then
            return nil
        end

        local v5 = {categoryId = categoryId, items = v2}
        local name = a1.name

        if type(name) == "string" then
            v5.name = name
        end

        return v5
    end

    return nil
end

local function mapGroup(a1) -- Line: 113; upvalues: mapCategory (val)
    if type(a1) ~= "table" then
        return nil
    end

    local categoryGroupId = a1.categoryGroupId

    if type(categoryGroupId) == "string" and categoryGroupId ~= "" then
        local v1

        if type(a1.categories) ~= "table" then
            return nil
        end

        local v2 = {}

        for i, j in a1.categories do
            v1 = mapCategory(j)

            if v1 ~= nil then
                table.insert(v2, v1)
            end
        end

        if #v2 == 0 then
            return nil
        end

        local v3 = {categoryGroupId = categoryGroupId, categories = v2}
        local name = a1.name

        if type(name) == "string" then
            v3.name = name
        end

        local footerText = a1.footerText

        if type(footerText) == "string" and footerText ~= "" then
            v3.footerText = footerText
        end

        return v3
    end

    return nil
end

local function statusFromAccessLevel(a1) -- Line: 151; types: a1: string
    if a1 == "Enabled" then
        return "enabled"
    end

    if a1 ~= "ReadOnly" and a1 ~= "Disabled" then
        return nil
    end

    return "disabled"
end

return function(a1)
    -- Line: 161
    -- upvalues: EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint (val), mapGroup (val)
    local v1, v2, v3

    if type(a1) ~= "table" then
        return nil
    end

    local status = if not EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint then
        a1.accessLevel
    else
        a1.status

    if type(status) ~= "string" then
        return nil
    end

    if (if status ~= "Enabled" then
        if status == "ReadOnly" then "disabled" else if status ~= "Disabled" then nil else "disabled"
    else
        "enabled")
        == nil then
        return nil
    end

    local version = a1.version

    if not EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint and status ~= "Disabled" then
        if type(version) == "string" and version ~= "" then
            v3 = {}

            if type(a1.categoryGroups) == "table" then
                for i, j in a1.categoryGroups do
                    v1 = mapGroup(j)

                    if v1 ~= nil then
                        table.insert(v3, v1)
                    end
                end
            end

            return {
                status = v2,
                categoryGroups = v3,
                version = if type(version) ~= "string" then "" else version,
            }
        end

        return nil
    end

    v3 = {}

    if type(a1.categoryGroups) == "table" then
        for k, n in a1.categoryGroups do
            v1 = mapGroup(n)

            if v1 ~= nil then
                table.insert(v3, v1)
            end
        end
    end

    return {
        status = v2,
        categoryGroups = v3,
        version = if type(version) ~= "string" then "" else version,
    }
end