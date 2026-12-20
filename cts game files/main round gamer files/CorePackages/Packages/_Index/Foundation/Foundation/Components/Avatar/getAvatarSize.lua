-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Avatar.getAvatarSize
-- Decompile time: 1.05 ms

local Foundation = script:FindFirstAncestor("Foundation")
local AvatarSize = require(Foundation.Enums.AvatarSize)

require(Foundation.Providers.Style.Tokens)

return function(a1, a2, a3) -- Line: 9; upvalues: AvatarSize (val); types: a3: boolean
    local v1

    if a3 then
        v1 = {}
        v1[AvatarSize.XSmall] = a1.Size.Size_300
        v1[AvatarSize.Small] = a1.Size.Size_400
        v1[AvatarSize.Medium] = a1.Size.Size_500
        v1[AvatarSize.Large] = a1.Size.Size_600
        v1[AvatarSize.XLarge] = a1.Size.Size_600

        return v1[a2]
    end

    v1 = {}
    v1[AvatarSize.XSmall] = a1.Size.Size_600
    v1[AvatarSize.Small] = a1.Size.Size_800
    v1[AvatarSize.Medium] = a1.Size.Size_1000
    v1[AvatarSize.Large] = a1.Size.Size_1200
    v1[AvatarSize.XLarge] = a1.Size.Size_1400
    v1[AvatarSize.Pictogram] = a1.Size.Size_2400

    return v1[a2]
end