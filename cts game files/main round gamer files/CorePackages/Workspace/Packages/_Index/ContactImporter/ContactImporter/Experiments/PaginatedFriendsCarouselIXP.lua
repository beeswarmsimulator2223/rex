-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.Experiments.PaginatedFriendsCarouselIXP
-- Decompile time: 0.89 ms

local Parent = script.Parent.Parent.Parent
local RoactAppExperiment = require(Parent.RoactAppExperiment)
local SharedFlags = require(Parent.SharedFlags)
local useUserExperiment = RoactAppExperiment.useUserExperiment
local FStringPaginatedCarouselExperimentLayer = SharedFlags.FStringPaginatedCarouselExperimentLayer

return {
    usePaginatedFriendsCarouselExperiment = function() -- Line: 11; upvalues: useUserExperiment (val), FStringPaginatedCarouselExperimentLayer (val)
        return true,
            (useUserExperiment(
                {FStringPaginatedCarouselExperimentLayer},
                function(a1) -- Line: 14; upvalues: FStringPaginatedCarouselExperimentLayer (upval)
                    local v1 = a1[FStringPaginatedCarouselExperimentLayer] or {}
                    return v1.friendsSortVariant
                end
            ))
    end,
}