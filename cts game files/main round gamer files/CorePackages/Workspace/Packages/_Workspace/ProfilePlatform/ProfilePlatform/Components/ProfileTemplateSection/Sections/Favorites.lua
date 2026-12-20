-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.ProfileTemplateSection.Sections.Favorites
-- Decompile time: 9.39 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local DataHydration = require(Parent.DataHydration)

require(ProfilePlatform.Components.ProfileTemplateSection.Types)

return {
    robloxComponentType = "ProfileFavoritesCarousel",
    getInputData = function(a1) -- Line: 11; upvalues: DataHydration (val)
        local experiences, v1

        if typeof(if typeof(a1) ~= "table" then nil else a1.experiences) ~= "table" then
            return nil
        end

        local v2 = {}
        local v3 = {}

        for i, j in experiences do
            if j.universeId then
                v1 = tostring(j.universeId)
                table.insert(
                    v2,
                    {universe_id = v1}
                )

                table.insert(v3, v1)
            end
        end

        if #v2 == 0 then
            return nil
        end

        DataHydration.Game.getGameInfoStore(false).getAndFetchGameInfos(v3)
        DataHydration.Game.getVotesStore(false).getAndFetchVotes(v3)

        return {experiences = v2}
    end,
}