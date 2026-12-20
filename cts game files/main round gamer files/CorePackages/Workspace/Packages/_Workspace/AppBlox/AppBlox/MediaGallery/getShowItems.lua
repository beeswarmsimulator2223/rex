-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.MediaGallery.getShowItems
-- Decompile time: 2.65 ms

local Parent = (script:FindFirstAncestor("AppBlox")).Parent
local Cryo = require(Parent.Cryo)

return function(a1) -- Line: 6; upvalues: Cryo (val)
    local v1 = {}
    local v2 = {}

    for i, v in ipairs(a1.items) do
        if not v.isYouTubeVideo then
            table.insert(
                v2,
                (Cryo.Dictionary.join(
                    v,
                    {originalIndex = i}
                ))
            )
        else
            table.insert(
                v1,
                (Cryo.Dictionary.join(
                    v,
                    {originalIndex = i}
                ))
            )
        end
    end

    local v3 = Cryo.List.join(v1, v2)
    local numberOfThumbnails = a1.numberOfThumbnails

    if numberOfThumbnails then
        for i2 = #v3 + 1, numberOfThumbnails do
            v3[i2] = {}
        end
    end

    return v3, #v1, #v2
end