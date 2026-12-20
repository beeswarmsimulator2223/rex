-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.Overlays.resolveIarcRatingIcon
-- Decompile time: 1.95 ms

local Parent = (script:FindFirstAncestor("GameTile")).Parent
require(Parent.DataHydration)

local function toIcon(a1, a2, a3) -- Line: 14; types: a1: string?, a2: number?, a3: boolean
    if type(a1) == "string" and a1 ~= "" and type(a2) == "number" and a2 > 0 then
        return {contentId = a1, aspectRatio = a2, isMinimized = a3}
    end

    return nil
end

return function(a1, a2) -- Line: 21; types: a2: boolean?
    if a1 and type(a1.ageRatingDisplayText) == "string" and a1.ageRatingDisplayText ~= "" then
        local ratingFullIconContentId = a1.ratingFullIconContentId
        local ratingFullIconAspectRatio = a1.ratingFullIconAspectRatio
        local v1 = if type(ratingFullIconContentId) ~= "string"
            or ratingFullIconContentId == ""
                or type(ratingFullIconAspectRatio) ~= "number" or not (ratingFullIconAspectRatio > 0) then
            nil
        else
            {
                isMinimized = false,
                contentId = ratingFullIconContentId,
                aspectRatio = ratingFullIconAspectRatio,
            }
        local ratingMinimizedIconContentId = a1.ratingMinimizedIconContentId
        local ratingMinimizedIconAspectRatio = a1.ratingMinimizedIconAspectRatio
        local v2 = if type(ratingMinimizedIconContentId) ~= "string"
            or ratingMinimizedIconContentId == ""
                or type(ratingMinimizedIconAspectRatio) ~= "number"
                    or not (ratingMinimizedIconAspectRatio > 0) then
            nil
        else
            {
                isMinimized = true,
                contentId = ratingMinimizedIconContentId,
                aspectRatio = ratingMinimizedIconAspectRatio,
            }

        if a2 then
            return v2 or v1
        end

        return v1 or v2
    end

    return nil
end