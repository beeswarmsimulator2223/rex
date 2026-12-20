-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Common.findFirstImageInMedia
-- Decompile time: 0.89 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
require(VirtualEvents.Parent.GraphQLServer)

return function(a1) -- Line: 15; types: a1: table
    for i, j in a1 do
        if j.assetType == "Image" and j.imageId then
            return ("rbxassetid://%s"):format(j.imageId)
        end
    end

    return nil
end