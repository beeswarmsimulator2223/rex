-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.Stores.fetchPlayerLocalizationChoice
-- Decompile time: 0.74 ms

local ProgressLoading = script:FindFirstAncestor("ProgressLoading")
local createNetworking = require(ProgressLoading.createNetworking)
local buildPlayerLocalizationChoiceUrl = require(script.Parent.buildPlayerLocalizationChoiceUrl)

return function(a1)
    -- Line: 6
    -- upvalues: buildPlayerLocalizationChoiceUrl (val), createNetworking (val)
    -- types: a1: string
    return createNetworking(buildPlayerLocalizationChoiceUrl(a1), "GET")
end