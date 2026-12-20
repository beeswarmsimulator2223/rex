-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.PresetChat.normalizePresetCatalog
-- Decompile time: 2.23 ms

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local t = require(Parent.t)
local EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint = require(Parent.SharedFlags).EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint

require(script.Parent.Types)

local u28 = t.union(t.literal("Enabled"), t.literal("ReadOnly"), t.literal("Disabled"))
local interface = t.interface
local v1 = {}
local array = t.array
local interface_2 = t.interface
local v2 = {}
local v3 = if not EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint then "messages" else "contents"
local array_2 = t.array
local interface_3 = t.interface
local v4 = {}
local v5 = if not EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint then "value" else "text"
v4[v5] = t.string
v4.presetId = t.string
v2[v3] = (array_2(interface_3(v4)))
v1.categories = array(interface_2(v2))
local u66 = interface(v1)

return function(a1)
    -- Line: 26
    -- upvalues: EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint (val), u28 (val), u66 (val)
    local v1

    if type(a1) ~= "table" then
        return nil
    end

    local status = if not EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint then
        a1.accessLevel
    else
        a1.status

    if not u28(status) then
        return nil
    end

    local version = a1.version

    if not EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint and status ~= "Disabled" then
        if type(version) == "string" and version ~= "" then
            v1 = {}

            if type(a1.categoryGroups) == "table" then
                for i, j in a1.categoryGroups do
                    if u66(j) then
                        table.insert(v1, j)
                    end
                end
            end

            return {
                accessLevel = status,
                categoryGroups = v1,
                version = if type(version) ~= "string" then "" else version,
            }
        end

        return nil
    end

    v1 = {}

    if type(a1.categoryGroups) == "table" then
        for k, n in a1.categoryGroups do
            if u66(n) then
                table.insert(v1, n)
            end
        end
    end

    return {
        accessLevel = status,
        categoryGroups = v1,
        version = if type(version) ~= "string" then "" else version,
    }
end