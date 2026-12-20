-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.RatingDisplay.getRatingBadgeContent
-- Decompile time: 4.04 ms

local Parent = (script:FindFirstAncestor("ProgressLoading")).Parent
require(Parent.DataHydration.ExperienceGuidelines)
require(script.Parent.RatingBadgeView)

local function toIcon(a1) -- Line: 11
    local contentId = if type(a1) ~= "table" then nil else a1.contentId
    local aspectRatio = if type(a1) ~= "table" then nil else a1.aspectRatio

    if type(contentId) == "string"
        and contentId ~= ""
        and type(aspectRatio) == "number"
        and aspectRatio > 0 then
        return {image = contentId, aspectRatio = aspectRatio}
    end

    return nil
end

local function appendStrings(a1, a2) -- Line: 20; types: a1: table, a2: table?
    if type(a2) ~= "table" then
        return
    end

    for i, j in a2 do
        if type(j) == "string" and j ~= "" then
            table.insert(a1, j)
        end
    end
end

return function(a1, a2) -- Line: 31; upvalues: appendStrings (val), toIcon (val); types: a2: string
    local rating = if not a1 then nil else a1.rating

    if a1 and type(rating) == "string" and rating ~= "" then
        local v1 = {}
        appendStrings(v1, a1.localizedDescriptorStrings)

        local iarc = a1.iarc
        appendStrings(v1, if type(iarc) ~= "table" then nil else iarc.interactiveElementsStrings)

        return {
            title = rating,
            description = if not (#v1 > 0) then nil else table.concat(v1, a2),
            icon = toIcon(a1.minimizedIconVariant),
        }
    end

    return nil
end