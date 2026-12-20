-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Feedback.Components.buildImageFeedbackFields
-- Decompile time: 1.09 ms

local function parseAsset(a1) -- Line: 14; types: a1: string?
    if a1 == nil then
        return nil, ""
    end

    local v1 = string.match(a1, "rbxassetid://(%d+)")

    if v1 == nil then
        return nil, ""
    end

    return v1, string.match(a1, "version=(%d+)") or ""
end

return function(a1, a2, a3) -- Line: 31; types: a1: number, a2: string?, a3: string?
    local v1, v2, v3, v4, v5

    if a2 ~= nil then
        v3 = string.match(a2, "rbxassetid://(%d+)")

        if v3 ~= nil then
            v1 = v3
            v2 = string.match(a2, "version=(%d+)") or ""
        else
            v1 = nil
            v2 = ""
        end
    else
        v1 = nil
        v2 = ""
    end

    if v1 == nil then
        return nil
    end

    if a3 ~= nil then
        v5 = string.match(a3, "rbxassetid://(%d+)")

        if v5 ~= nil then
            v3 = v5
            v4 = string.match(a3, "version=(%d+)") or ""
        else
            v3 = nil
            v4 = ""
        end
    else
        v3 = nil
        v4 = ""
    end

    v5 = if v3 == nil then "" else v3 .. "#" .. v4

    return {
        identifier = a1 .. "#" .. v1 .. "#" .. v2,
        source = v1 .. "#" .. v2,
        translation = v5,
    }
end