-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Thunks.MakePlayerInfoRequests
-- Decompile time: 10.16 ms

local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local CorePackages = game:GetService("CorePackages")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local PlayerPermissionsModule = require(RobloxGui.Modules.PlayerPermissionsModule)
local BlockingUtility = require(CorePackages.Workspace.Packages.BlockingUtility)
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagBadgeVisibilitySettingEnabled = SharedFlags.FFlagBadgeVisibilitySettingEnabled
local FFlagReplacePlayerIconRoduxWithSignal = SharedFlags.FFlagReplacePlayerIconRoduxWithSignal
local u40 = game:DefineFastFlag("EnableBadgeCheckForUserCreator", false)
local PlayerIconInfoStore = require(CorePackages.Workspace.Packages.PlayerIconInfoStore).PlayerIconInfoStore
local Images = require(CorePackages.Packages.UIBlox).App.ImageSet.Images
local Parent = script.Parent.Parent
local u57 = {
    Admin = Images["icons/status/player/admin"],
    Intern = Images["icons/status/player/intern"],
    Star = Images["icons/status/player/videostar"],
}
local SetPlayerSpecialGroupIcon = require(Parent.Actions.SetPlayerSpecialGroupIcon)
local SetPlayerIsCreator = require(Parent.Actions.SetPlayerIsCreator)
local SetPlayerIsBlocked = require(Parent.Actions.SetPlayerIsBlocked)
local SetPlayerFriendStatus = require(Parent.Actions.SetPlayerFriendStatus)

local function dispatchIfPlayerExists(a1, a2, a3) -- Line: 40
    local players = (a1:getState()).players
    local v1 = false

    for i, v in ipairs(players) do
        if a2 == v then
            v1 = true
            break
        end
    end

    if v1 then
        a1:dispatch(a3)
    end
end

local function isInExperienceNameEnabled(a1) -- Line: 54; upvalues: PlayerPermissionsModule (val)
    if PlayerPermissionsModule.IsPlayerInExperienceNameEnabledAsync(a1) then
        return true
    end

    return false
end

local function getGroupsPermissionsInfo(a1, a2)
    -- Line: 61
    -- upvalues: FFlagBadgeVisibilitySettingEnabled (val), PlayerPermissionsModule (val), u57 (val)
    -- upvalues: FFlagReplacePlayerIconRoduxWithSignal (val), PlayerIconInfoStore (val), dispatchIfPlayerExists (val)
    -- upvalues: SetPlayerSpecialGroupIcon (val)
    local v1

    if FFlagBadgeVisibilitySettingEnabled then
        local Admin = nil

        if PlayerPermissionsModule.IsPlayerAdminAsync(a2) then
            Admin = u57.Admin
        elseif PlayerPermissionsModule.IsPlayerStarAsync(a2) then
            Admin = u57.Star
        elseif PlayerPermissionsModule.IsPlayerInternAsync(a2) then
            Admin = u57.Intern
        end

        if not Admin then
            return
        end

        if not FFlagReplacePlayerIconRoduxWithSignal then
            dispatchIfPlayerExists(a1, a2, SetPlayerSpecialGroupIcon(a2, not not not PlayerPermissionsModule.IsPlayerInExperienceNameEnabledAsync(a2) and Admin or nil))
            return
        end

        local v2 = PlayerIconInfoStore.getPlayerIconInfoReactive(a2.UserId)(false)
        PlayerIconInfoStore.setPlayerIconInfo(
            a2.UserId,
            {
                isPlaceOwner = v2.isPlaceOwner,
                avatarIcon = v2.avatarIcon,
                specialGroupIcon = Admin,
            }
        )

        return
    end

    if PlayerPermissionsModule.IsPlayerAdminAsync(a2) then
        if FFlagReplacePlayerIconRoduxWithSignal then
            v1 = PlayerIconInfoStore.getPlayerIconInfoReactive(a2.UserId)(false)
            PlayerIconInfoStore.setPlayerIconInfo(
                a2.UserId,
                {
                    isPlaceOwner = v1.isPlaceOwner,
                    avatarIcon = v1.avatarIcon,
                    specialGroupIcon = u57.Admin,
                }
            )

            return
        end

        if not not PlayerPermissionsModule.IsPlayerInExperienceNameEnabledAsync(a2) then
            return
        end

        dispatchIfPlayerExists(a1, a2, SetPlayerSpecialGroupIcon(a2, u57.Admin))

        return
    end

    if PlayerPermissionsModule.IsPlayerStarAsync(a2) then
        if FFlagReplacePlayerIconRoduxWithSignal then
            v1 = PlayerIconInfoStore.getPlayerIconInfoReactive(a2.UserId)(false)
            PlayerIconInfoStore.setPlayerIconInfo(
                a2.UserId,
                {
                    isPlaceOwner = v1.isPlaceOwner,
                    avatarIcon = v1.avatarIcon,
                    specialGroupIcon = u57.Star,
                }
            )

            return
        end

        if not not PlayerPermissionsModule.IsPlayerInExperienceNameEnabledAsync(a2) then
            return
        end

        dispatchIfPlayerExists(a1, a2, SetPlayerSpecialGroupIcon(a2, u57.Star))

        return
    end

    if PlayerPermissionsModule.IsPlayerInternAsync(a2) then
        if FFlagReplacePlayerIconRoduxWithSignal then
            v1 = PlayerIconInfoStore.getPlayerIconInfoReactive(a2.UserId)(false)
            PlayerIconInfoStore.setPlayerIconInfo(
                a2.UserId,
                {
                    isPlaceOwner = v1.isPlaceOwner,
                    avatarIcon = v1.avatarIcon,
                    specialGroupIcon = u57.Intern,
                }
            )

            return
        end

        if not not not PlayerPermissionsModule.IsPlayerInExperienceNameEnabledAsync(a2) then
            dispatchIfPlayerExists(a1, a2, SetPlayerSpecialGroupIcon(a2, u57.Intern))
        end
    end
end

local function getGameCreator(a1, a2)
    -- Line: 133
    -- upvalues: u40 (val), PlayerPermissionsModule (val), FFlagReplacePlayerIconRoduxWithSignal (val)
    -- upvalues: PlayerIconInfoStore (val), dispatchIfPlayerExists (val), SetPlayerIsCreator (val)
    if not u40 and game.CreatorType ~= Enum.CreatorType.Group then
        return
    end

    if PlayerPermissionsModule.CanPlayerManagePlaceAsync(a2) then
        if FFlagReplacePlayerIconRoduxWithSignal then
            local v1 = PlayerIconInfoStore.getPlayerIconInfoReactive(a2.UserId)(false)
            PlayerIconInfoStore.setPlayerIconInfo(
                a2.UserId,
                {
                    isPlaceOwner = true,
                    avatarIcon = v1.avatarIcon,
                    specialGroupIcon = v1.specialGroupIcon,
                }
            )

            return
        end

        if not not not PlayerPermissionsModule.IsPlayerInExperienceNameEnabledAsync(a2) then
            dispatchIfPlayerExists(a1, a2, SetPlayerIsCreator(a2, true))
        end
    end
end

local function getPlayerIsBlocked(a1, a2)
    -- Line: 155
    -- upvalues: BlockingUtility (val), dispatchIfPlayerExists (val), SetPlayerIsBlocked (val)
    if BlockingUtility:IsPlayerBlockedByUserId(a2.UserId) then
        dispatchIfPlayerExists(a1, a2, SetPlayerIsBlocked(a2, true))
    end
end

local function getPlayerFriendStatus(a1, a2)
    -- Line: 161
    -- upvalues: Players (val), dispatchIfPlayerExists (val), SetPlayerFriendStatus (val)
    if a2 ~= Players.LocalPlayer
        and a2.Parent == Players
        and Players.LocalPlayer.Parent == Players then
        dispatchIfPlayerExists(a1, a2, SetPlayerFriendStatus(a2, Players.LocalPlayer:GetFriendStatus(a2)))
    end
end

return function(a1)
    -- Line: 171
    -- upvalues: FFlagReplacePlayerIconRoduxWithSignal (val), PlayerPermissionsModule (val), PlayerIconInfoStore (val)
    -- upvalues: getGroupsPermissionsInfo (val), getGameCreator (val), getPlayerIsBlocked (val)
    -- upvalues: getPlayerFriendStatus (val)
    return function(a1_2)
        -- Line: 172
        -- upvalues: FFlagReplacePlayerIconRoduxWithSignal (upval), a1 (val), PlayerPermissionsModule (upval)
        -- upvalues: PlayerIconInfoStore (upval), getGroupsPermissionsInfo (upval), getGameCreator (upval)
        -- upvalues: getPlayerIsBlocked (upval), getPlayerFriendStatus (upval)
        if not FFlagReplacePlayerIconRoduxWithSignal then
            coroutine.wrap(getGroupsPermissionsInfo)(a1_2, a1)
            coroutine.wrap(getGameCreator)(a1_2, a1)
        else
            coroutine.wrap(function()
                -- Line: 174
                -- upvalues: a1 (upval), PlayerPermissionsModule (upval), PlayerIconInfoStore (upval)
                -- upvalues: getGroupsPermissionsInfo (upval), a1_2 (val), getGameCreator (upval)
                local v1 = a1

                if not not PlayerPermissionsModule.IsPlayerInExperienceNameEnabledAsync(v1) then
                    PlayerIconInfoStore.setPlayerIconInfo(
                        a1.UserId,
                        {isPlaceOwner = false}
                    )
                    return
                end

                coroutine.wrap(getGroupsPermissionsInfo)(a1_2, a1)
                coroutine.wrap(getGameCreator)(a1_2, a1)
            end)()
        end

        coroutine.wrap(getPlayerIsBlocked)(a1_2, a1)
        coroutine.wrap(getPlayerFriendStatus)(a1_2, a1)
    end
end