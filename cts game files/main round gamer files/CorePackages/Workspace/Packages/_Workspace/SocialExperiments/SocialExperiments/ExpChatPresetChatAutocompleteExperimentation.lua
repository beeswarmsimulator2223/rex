-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialExperiments.SocialExperiments.ExpChatPresetChatAutocompleteExperimentation
-- Decompile time: 3.77 ms

local Parent = (script:FindFirstAncestor("SocialExperiments")).Parent
local ExperimentCacheManager = require(Parent.ExperimentCacheManager).ExperimentCacheManager
local u15 = game:DefineFastString("ExpChatPresetChatAutocompleteExperimentLayer", "UniverseChat.PresetChatAutocomplete")
local u21 = game:DefineFastString("ExpChatPresetChatAutocompleteVariable", "AutocompleteEnabled")
local u27 = game:DefineFastString("ExpChatPresetChatAutocompleteSearchModeVariable", "AutocompleteSearchMode")
local u33 = game:DefineFastString("ExpChatPresetChatAutocompleteMinQueryLengthVariable", "AutocompleteMinQueryLength")
local u39 = game:DefineFastInt("ExpChatPresetAutocompleteRegularIxpOverride", 0)
local u45 = game:DefineFastInt("ExpChatPresetAutocompleteSearchModeOverride", -1)
local u51 = game:DefineFastInt("ExpChatPresetAutocompleteMinQueryLengthOverride", 0)
local u52 = false

local function getAutocompleteAssignment() -- Line: 38; upvalues: ExperimentCacheManager (val), u15 (val), u21 (val)
    local v1 = ExperimentCacheManager.default:getLayerVariables(u15)

    if v1 and v1[u21] ~= nil then
        return v1[u21]
    end

    return nil
end

return {
    isEnabled = function() -- Line: 49; upvalues: u39 (val), ExperimentCacheManager (val), u15 (val), u21 (val)
        if u39 == 1 then
            return true
        end

        if u39 == 2 then
            return false
        end

        local v1 = ExperimentCacheManager.default:getLayerVariables(u15)
        local v2 = if not v1 then nil else if v1[u21] == nil then nil else v1[u21]
        v1 = true

        if v2 ~= true then
            v1 = v2 == 1
        end

        return v1
    end,
    getSearchVariant = function()
        -- Line: 66
        -- upvalues: ExperimentCacheManager (val), u15 (val), u45 (val), u27 (val), u51 (val), u33 (val)
        local v1 = ExperimentCacheManager.default:getLayerVariables(u15) or {}
        local v2 = if not (u45 >= 0) then tonumber(v1[u27]) else u45
        local v3 = if not (u51 > 0) then tonumber(v1[u33]) else u51

        if v3 ~= nil and v3 < 1 then
            v3 = nil
        end

        return {mode = v2, minQueryLength = v3}
    end,
    logExposure = function() -- Line: 95; upvalues: u52 (ref), ExperimentCacheManager (val), u15 (val), u21 (val)
        if not u52 then
            local v1 = u15
            local v2 = ExperimentCacheManager.default:getLayerVariables(v1)

            if (if not v2 then nil else if v2[u21] == nil then nil else v2[u21]) ~= nil then
                u52 = true
                pcall(function() -- Line: 103; upvalues: ExperimentCacheManager (upval), u15 (upval)
                    local v1 = u15
                    ExperimentCacheManager.default:logLayerExposure(v1)
                end)
            end
        end
    end,
}