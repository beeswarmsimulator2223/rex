-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Shell.EventHub
-- Decompile time: 2.14 ms

local u0 = {}

local function createListener(a1, a2) -- Line: 6
    return {id = a1, callback = a2}
end

return {
    addEventListener = function(a1, a2, a3, a4) -- Line: 18; upvalues: u0 (val)
        if u0[a2] == nil then
            u0[a2] = {}
        end

        table.insert(
            u0[a2],
            {id = a3, callback = a4}
        )
    end,
    removeEventListener = function(a1, a2, a3) -- Line: 26; upvalues: u0 (val)
        if u0[a2] == nil then
            return
        end

        for i, v in ipairs(u0[a2]) do
            if v ~= nil and v.id == a3 then
                table.remove(u0[a2], i)
            end
        end
    end,
    removeCallbackFromEvent = function(a1, a2, a3, a4) -- Line: 40; upvalues: u0 (val)
        if u0[a2] == nil then
            return
        end

        for i, v in ipairs(u0[a2]) do
            if v ~= nil and v.id == a3 and v.callback == a4 then
                table.remove(u0[a2], i)
                return
            end
        end
    end,
    dispatchEvent = function(a1, a2, ...) -- Line: 56; upvalues: u0 (val)
        if u0[a2] == nil then
            return
        end

        for i, v in ipairs(u0[a2]) do
            v.callback(...)
        end
    end,
    Notifications = {
        AuthenticationSuccess = "rbxNotificationAuthenticationSuccess",
        GameJoin = "rbxNotificationGameJoin",
        OpenGames = "rbxNotificationOpenGames",
        OpenGameDetail = "rbxNotificationOpenGameDetail",
        OpenGameGenre = "rbxNotificationOpenGameGenre",
        OpenBadgeScreen = "rbxNotificationOpenBadgeScreen",
        OpenSettingsScreen = "rbxNotificationOpenSettingsScreen",
        OpenSearchScreen = "rbxNotificationOpenSearchScreen",
        OpenStoreScreen = "rbxNotificationOpenStoreScreen",
        OpenAvatarEditorScreen = "rbxNotificationOpenAvatarEditorScreen",
        OpenAccountSettingsScreen = "rbxNotificationOpenAccountSettingsScreen",
        NavigateToEquippedAvatar = "rbxNotificationNavigateToEquippedAvatar",
        NavigateToRobuxScreen = "rbxNotificationNavigateToRobuxScreen",
        RobuxCatalogPurchaseInitiated = "rbxRobuxCatalogPurchaseInitiated",
        DonnedDifferentPackage = "rbxDonnedDifferentPackage",
        VotedOnPlace = "rbxVotedOnPlace",
        AvatarEquipBegin = "rbxAvatarEquipBegin",
        DonnedDifferentOutfit = "rbxDonnedDifferentOutfit",
        AvatarEquipSuccess = "rbxAvatarEquipSuccess",
        AvatarPurchaseBegin = "rbxAvatarPurchaseBegin",
        AvatarPurchaseSuccess = "rbxAvatarPurchaseSuccess",
        FavoriteToggle = "rbxFavoriteToggle",
        PlayedGamesChanged = "rbxPlayedGamesChanged",
        UnlockedUGC = "rbxNotificationUnlockedUGC",
        SetGamesHints = "rbxNotificationSetGamesHints",
        CharacterEquipped = "CharacterEquipped",
        CharacterUpdated = "CharacterUpdated",
        HardwareBundleGranted = "HardwareBundleGranted",
    },
}