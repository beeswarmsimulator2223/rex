-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.PresetChat.presetCatalogToExpressionCatalog
-- Decompile time: 1.41 ms

local Parent = (script:FindFirstAncestor("ChatUIPrimitives")).Parent
local EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint = require(Parent.SharedFlags).EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint

require(script.Parent.Types)
require(script.Parent.Parent.UniversalMessage.Types)

local presetMessageToContent = require(script.Parent.presetMessageToContent)

local function accessLevelToStatus(a1) -- Line: 23
    if a1 == "Enabled" then
        return "enabled"
    end

    return "disabled"
end

local function presetCategoryToExpressionCategory(a1)
    -- Line: 30
    -- upvalues: EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint (val), presetMessageToContent (val)
    local v1
    local contents = if not EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint then
        a1.messages
    else
        a1.contents
    local v2 = {}

    for i, j in contents do
        v1 = presetMessageToContent.presetMessageToExpressionItem(j)

        if v1 ~= nil then
            table.insert(v2, v1)
        end
    end

    return {categoryId = a1.categoryId, name = a1.name, items = v2}
end

local function presetCategoryGroupToExpressionGroup(a1)
    -- Line: 50
    -- upvalues: presetCategoryToExpressionCategory (val)
    local v1 = {}

    for i, j in a1.categories do
        table.insert(v1, (presetCategoryToExpressionCategory(j)))
    end

    return {categoryGroupId = a1.categoryGroupId, name = a1.name, categories = v1}
end

return function(a1) -- Line: 62; upvalues: presetCategoryGroupToExpressionGroup (val)
    local v1 = {}

    for i, j in a1.categoryGroups do
        table.insert(v1, (presetCategoryGroupToExpressionGroup(j)))
    end

    return {
        status = if a1.accessLevel ~= "Enabled" then "disabled" else "enabled",
        categoryGroups = v1,
        version = a1.version,
    }
end