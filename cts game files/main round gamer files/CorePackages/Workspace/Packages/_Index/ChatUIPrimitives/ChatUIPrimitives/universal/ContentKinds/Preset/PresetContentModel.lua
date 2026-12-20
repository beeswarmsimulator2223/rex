-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.ContentKinds.Preset.PresetContentModel
-- Decompile time: 0.81 ms

require(script.Parent.Parent.Parent.Types)
require(script.Parent.PresetTypes)

local u12 = {}

function u12.detailFromPreset(a1, a2, a3) -- Line: 12; types: a1: string, a2: string, a3: string?
    return {fallbackText = a2, presetId = a1, presetVersion = a3, displayText = a2}
end

function u12.fromPreset(a1, a2, a3) -- Line: 26; upvalues: u12 (val); types: a1: string, a2: string, a3: string?
    return {preset = u12.detailFromPreset(a1, a2, a3)}
end

function u12.draftFromPreset(a1, a2) -- Line: 38; types: a1: string, a2: string
    return {preset = {presetId = a1, displayText = a2}}
end

function u12.getDetail(a1) -- Line: 49
    return a1.preset
end

function u12.getDraft(a1) -- Line: 53
    return a1.preset
end

function u12.fromDraft(a1) -- Line: 60; upvalues: u12 (val)
    local v1 = u12.getDraft(a1)

    if v1 == nil then
        return nil
    end

    return u12.fromPreset(v1.presetId, v1.displayText, nil)
end

return u12