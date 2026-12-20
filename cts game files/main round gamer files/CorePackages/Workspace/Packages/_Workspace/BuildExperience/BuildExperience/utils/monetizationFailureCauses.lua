-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.monetizationFailureCauses
-- Decompile time: 0.90 ms

local u0 = {
    imageInReview = "The generated image is still under review.",
    imagePreparing = "The generated image is still being prepared.",
    imageTooLarge = "The generated image exceeds the 5 MB limit.",
    imageTimedOut = "The generated image could not be downloaded in time.",
    imageFailed = "The generated image could not be downloaded.",
    moderated = "Roblox moderation altered this product's text.",
    noUniverse = "No universe is associated with this session.",
}
return {
    MESSAGES = u0,
    classify = function(a1) -- Line: 26; upvalues: u0 (val); types: a1: string?
        if a1 == nil then
            return nil
        end

        for i, j in u0 do
            if string.find(a1, j, 1, true) ~= nil then
                return i
            end
        end

        return nil
    end,
}