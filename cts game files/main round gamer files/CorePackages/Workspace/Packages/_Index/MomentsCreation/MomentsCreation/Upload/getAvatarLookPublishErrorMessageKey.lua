-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Upload.getAvatarLookPublishErrorMessageKey
-- Decompile time: 0.63 ms

local u0 = {
    [10] = "Feature.Avatar.Message.LookApiInvalidOwnership",
    [14] = "Feature.Avatar.Message.LookApiInvalidOutfit",
    [15] = "Feature.Avatar.Message.LookApiAvatarHashModerated",
    [33] = "Feature.Avatar.Message.LookApiUnownedEmote",
    [34] = "Feature.Avatar.Message.LookApiUnownedBackground",
    [35] = "Feature.Avatar.Message.LookApiPlusIneligibleBackground",
    [36] = "Feature.Avatar.Message.LookApiItemNotPubliclyVisible",
    [37] = "Feature.Avatar.Message.LookApiInvalidEmoteOrBackground",
}
return function(a1) -- Line: 13; upvalues: u0 (val); types: a1: number?
    if a1 == nil then
        return nil
    end

    return u0[a1]
end