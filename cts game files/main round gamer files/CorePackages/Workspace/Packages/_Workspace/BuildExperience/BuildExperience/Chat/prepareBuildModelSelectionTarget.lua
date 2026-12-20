-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.prepareBuildModelSelectionTarget
-- Decompile time: 1.01 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
require(BuildExperience.Chat.chatTypes)

local GetBuildModelSelectionStore = require(BuildExperience.Stores.GetBuildModelSelectionStore)

return function(a1) -- Line: 9; upvalues: GetBuildModelSelectionStore (val)
    if a1.isNewGameTarget ~= true then
        return a1
    end

    if a1.universeId ~= nil and 0 < a1.universeId then
        return a1
    end

    local v1 = GetBuildModelSelectionStore(false)

    if a1.modelSelectionDraftId ~= nil and v1.getDraft(a1.modelSelectionDraftId) ~= nil then
        return a1
    end

    local v2 = table.clone(a1)
    v2.modelSelectionDraftId = v1.createDraft()

    return v2
end