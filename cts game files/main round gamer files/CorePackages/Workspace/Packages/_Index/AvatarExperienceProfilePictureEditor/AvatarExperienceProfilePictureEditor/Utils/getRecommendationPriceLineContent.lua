-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Utils.getRecommendationPriceLineContent
-- Decompile time: 0.66 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")).Parent
require(Parent.AvatarExperienceUIKit)

return function(a1) -- Line: 19; types: a1: table
    local priceStatus = a1.priceStatus

    if typeof(priceStatus) == "string" and priceStatus ~= "" then
        return {type = "text", text = priceStatus}
    end

    local lowestPrice = a1.lowestPrice or a1.priceInRobux

    if lowestPrice ~= nil and not (lowestPrice <= 0) then
        return {type = "price", price = lowestPrice}
    end

    return {type = "text", text = a1.freeLabel}
end