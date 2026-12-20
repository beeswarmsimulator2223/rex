-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Utils.shouldUseRecycledInlineLayout
-- Decompile time: 1.21 ms

local function hasCustomRenderers(a1) -- Line: 12; types: a1: table
    local v1 = true
    local _next = next
    local Renderers = a1.Renderers or {}

    if _next(Renderers) == nil then
        local _next_2 = next
        local AdditionalFeatureRenderers = a1.AdditionalFeatureRenderers or {}
        v1 = _next_2(AdditionalFeatureRenderers) ~= nil
    end

    return v1
end

return function(a1, a2) -- Line: 22; upvalues: hasCustomRenderers (val); types: a1: table, a2: table
    if a1.__inlineLayout ~= nil then
        return a1.__inlineLayout == "recycled", false
    end

    if not a2.FFlagMarkdownRecycledInlineLayout then
        return false, false
    end

    if not a1.ForceRecycledInlineLayout and hasCustomRenderers(a1) then
        return false, a1.ForceRecycledInlineLayout == nil
    end

    return true, false
end