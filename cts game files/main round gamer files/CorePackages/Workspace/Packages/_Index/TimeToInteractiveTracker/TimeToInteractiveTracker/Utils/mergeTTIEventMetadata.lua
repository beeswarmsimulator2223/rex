-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TimeToInteractiveTracker.TimeToInteractiveTracker.Utils.mergeTTIEventMetadata
-- Decompile time: 0.73 ms

require(script.Parent.Parent.Stores.types)
return function(a1, a2) -- Line: 6
    local v1 = table.clone(a1)

    for i, j in a2 do
        v1[i] = j
    end

    return v1
end