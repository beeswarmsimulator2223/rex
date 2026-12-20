-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Hooks.useInspectPlayer
-- Decompile time: 1.57 ms

local Parent = script:FindFirstAncestor("AvatarExperienceInspectAndBuy").Parent
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local tutils = require(Parent.tutils)
local Players = game:GetService("Players")
local UserLib = require(Parent.UserLib)

local function selectPlayer(a1) -- Line: 13
    return {playerName = a1.playerName, playerId = a1.playerId}
end

return function()
    -- Line: 26
    -- upvalues: useSelector (val), selectPlayer (val), tutils (val), Players (val), UserLib (val)
    local v1 = useSelector(selectPlayer, tutils.deepEqual)
    local playerName = if not v1 then nil else v1.playerName
    local v2 = if not v1 then nil else tonumber(v1.playerId)
    local PlayerByUserId = v2 and Players:GetPlayerByUserId(v2)

    return {
        playerName = playerName,
        playerId = v2,
        hasVerifiedBadge = if not PlayerByUserId then false else UserLib.Utils.isPlayerVerified(PlayerByUserId),
    }
end