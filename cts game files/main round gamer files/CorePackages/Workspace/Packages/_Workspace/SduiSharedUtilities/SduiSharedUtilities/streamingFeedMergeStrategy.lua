-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.streamingFeedMergeStrategy
-- Decompile time: 0.77 ms

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
require(SduiSharedUtilities.SduiIntegrationTypes)

return function(a1, a2, a3) -- Line: 9; types: a1: table
    if #a1 ~= 1 then
        return nil
    end

    if a1[1] ~= "entry_map" and a1[1] ~= "entry_order" then
        return nil
    end

    return "merge"
end