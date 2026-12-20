-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.UniverseActivation.UniverseActivationStoreTypes
-- Decompile time: 0.64 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
require(DataHydration.DataHydrationTypes)

return {
    Audience = {
        Invalid = 0,
        Editors = 1,
        PlayTesters = 2,
        Friends = 3,
        Public = 4,
    },
}