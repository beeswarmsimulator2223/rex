-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VirtualEventsState.VirtualEventsState.Models.ExperienceDetailsModel
-- Decompile time: 1.14 ms

return {
    mock = function(a1) -- Line: 41; types: a1: number?
        return {
            rootPlaceId = -2,
            name = "Experience name",
            description = "Experience description",
            sourceName = "Source name",
            sourceDescription = "Source description",
            price = 0,
            isGenreEnforced = false,
            copyingAllowed = false,
            playing = 0,
            visits = 0,
            maxPlayers = 10,
            studioAccessToApisAllowed = false,
            universeAvatarType = "MorphR6",
            genre = "",
            isAllGenre = false,
            isFavoritedByUser = false,
            favoritedCount = 0,
            id = a1 or -1,
            creator = {
                id = -3,
                name = "CreatorName",
                type = "User",
                isRNVAccount = false,
                hasVerifiedBadge = false,
            },
            allowedGearGenres = {},
            allowedGearCategories = {},
            created = DateTime.now():ToIsoDate(),
            updated = DateTime.now():ToIsoDate(),
        }
    end,
}