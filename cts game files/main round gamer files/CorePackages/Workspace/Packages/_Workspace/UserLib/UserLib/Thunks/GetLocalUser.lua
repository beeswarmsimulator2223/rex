-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserLib.UserLib.Thunks.GetLocalUser
-- Decompile time: 7.73 ms

local Players = game:GetService("Players")
local UserLib = script:FindFirstAncestor("UserLib")
local Parent = UserLib.Parent
local mutedError = require(Parent.Loggers).mutedError
local isPlayerVerified = require(UserLib.Utils.isPlayerVerified)
local Actions = require(UserLib.Actions)
local AddUser = Actions.AddUser
local SetLocalUserId = Actions.SetLocalUserId
local SetUserMembershipType = Actions.SetUserMembershipType
local SetUserHasRobloxSubscription = Actions.SetUserHasRobloxSubscription
local SetLocalUserUnder13 = Actions.SetLocalUserUnder13
local UserModel = require(UserLib.Models).UserModel
local SharedFlags = require(Parent.SharedFlags)
local FFlagEnableBlackbirdCheck = SharedFlags.FFlagEnableBlackbirdCheck
local FFlagUseSignalsForIsLocalUserUnder13 = SharedFlags.FFlagUseSignalsForIsLocalUserUnder13
local GetIsLocalUserUnder13Store = if not FFlagUseSignalsForIsLocalUserUnder13 then
    nil
else
    require(UserLib.Stores.GetIsLocalUserUnder13Store)

local function getHasRobloxSubscription(a1) -- Line: 24; upvalues: FFlagEnableBlackbirdCheck (val), mutedError (val)
    if not FFlagEnableBlackbirdCheck or not game:GetEngineFeature("ReadHasRobloxSubscriptionLua") then
        return false
    end

    local success, err = pcall(function() -- Line: 31; upvalues: a1 (val)
        return a1.HasRobloxSubscription
    end)

    if not success then
        mutedError("[GetLocalUser] Failed to read HasRobloxSubscription: " .. tostring(err))
    end

    return success and err == true
end

return function()
    -- Line: 40
    -- upvalues: Players (val), UserModel (val), isPlayerVerified (val), AddUser (val), SetLocalUserId (val)
    -- upvalues: SetUserMembershipType (val), FFlagEnableBlackbirdCheck (val), SetUserHasRobloxSubscription (val)
    -- upvalues: getHasRobloxSubscription (val), FFlagUseSignalsForIsLocalUserUnder13 (val)
    -- upvalues: GetIsLocalUserUnder13Store (val), SetLocalUserUnder13 (val)
    return function(a1)
        -- Line: 41
        -- upvalues: Players (upval), UserModel (upval), isPlayerVerified (upval), AddUser (upval)
        -- upvalues: SetLocalUserId (upval), SetUserMembershipType (upval), FFlagEnableBlackbirdCheck (upval)
        -- upvalues: SetUserHasRobloxSubscription (upval), getHasRobloxSubscription (upval)
        -- upvalues: FFlagUseSignalsForIsLocalUserUnder13 (upval), GetIsLocalUserUnder13Store (upval)
        -- upvalues: SetLocalUserUnder13 (upval)
        local LocalPlayer = Players.LocalPlayer
        local v1 = tostring(LocalPlayer.UserId)
        local v2 = UserModel.fromDataTable({
            isFriend = false,
            id = v1,
            name = LocalPlayer.Name,
            displayName = LocalPlayer.displayName,
            hasVerifiedBadge = isPlayerVerified(LocalPlayer),
        })

        a1:dispatch((AddUser(v2)))
        a1:dispatch((SetLocalUserId(v1)))
        a1:dispatch((SetUserMembershipType(v1, LocalPlayer.MembershipType)))

        if FFlagEnableBlackbirdCheck then
            a1:dispatch((SetUserHasRobloxSubscription(v1, (getHasRobloxSubscription(LocalPlayer)))))
        end

        if FFlagUseSignalsForIsLocalUserUnder13 then
            GetIsLocalUserUnder13Store(false).setIsLocalUserUnder13(LocalPlayer:GetUnder13())
            return
        end

        a1:dispatch((SetLocalUserUnder13((LocalPlayer:GetUnder13()))))
    end
end