-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleService.PeopleService.ButtonStores.FriendStatusStore
-- Decompile time: 8.34 ms

local Players = game:GetService("Players")
local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local Signals = require(Parent_2.Signals)
local PeopleUtility = require(Parent.PeopleUtility)
local ButtonVariant = require(Parent_2.Foundation).Enums.ButtonVariant
local PeopleBlockStatusStore = require(script.Parent.PeopleBlockStatusStore)

return ((function()
    -- Line: 31
    -- upvalues: Players (val), Signals (val), PeopleUtility (val), PeopleBlockStatusStore (val), ButtonVariant (val)
    local LocalPlayer = Players.LocalPlayer
    local u2 = {}
    local u3 = nil

    local function getCurrentFriendStatus(a1)
        -- Line: 42
        -- upvalues: LocalPlayer (val), Players (upval)
        -- types: a1: number
        if a1 and LocalPlayer then
            local success, err = pcall(function()
                -- Line: 47
                -- upvalues: Players (upval), a1 (val), LocalPlayer (upval)
                local PlayerByUserId = Players:GetPlayerByUserId(a1)

                if PlayerByUserId then
                    return LocalPlayer:GetFriendStatus(PlayerByUserId)
                end

                return Enum.FriendStatus.Unknown
            end)
            return success and err or Enum.FriendStatus.Unknown
        end

        return Enum.FriendStatus.Unknown
    end

    local function getFriendStatusSignal(a1)
        -- Line: 60
        -- upvalues: Signals (upval), u2 (ref), LocalPlayer (val), Players (upval)
        -- types: a1: number
        local Unknown

        if not a1 then
            return Signals.createSignal(Enum.FriendStatus.Unknown)
        end

        if u2[a1] then
            return u2[a1].getter
        end

        if not a1 then
            Unknown = Enum.FriendStatus.Unknown
        elseif LocalPlayer then
            local success, err = pcall(function()
                -- Line: 47
                -- upvalues: Players (upval), a1 (val), LocalPlayer (upval)
                local PlayerByUserId = Players:GetPlayerByUserId(a1)

                if PlayerByUserId then
                    return LocalPlayer:GetFriendStatus(PlayerByUserId)
                end

                return Enum.FriendStatus.Unknown
            end)
            Unknown = success and err or Enum.FriendStatus.Unknown
        else
            Unknown = Enum.FriendStatus.Unknown
        end

        local v1, v2 = Signals.createSignal(Unknown)
        u2[a1] = {getter = v1, setter = v2}

        return v1
    end

    local function onFriendStatusChanged(a1, a2) -- Line: 86; upvalues: u2 (ref); types: a1: userdata
        if u2[a1.UserId] then
            u2[a1.UserId].setter(a2)
        end
    end

    local function initializeFriendStatusListener()
        -- Line: 192
        -- upvalues: LocalPlayer (val), u3 (ref), onFriendStatusChanged (val)
        if LocalPlayer then
            u3 = LocalPlayer.FriendStatusChanged:Connect(onFriendStatusChanged)
        end
    end

    if LocalPlayer then
        u3 = (LocalPlayer.FriendStatusChanged:Connect(onFriendStatusChanged))
    end

    return {
        getShouldShowFriendButton = function(a1, a2)
            -- Line: 94
            -- upvalues: Signals (upval), PeopleUtility (upval), PeopleBlockStatusStore (upval)
            -- types: a1: number?, a2: userdata?
            return Signals.createComputed(function(a1_2)
                -- Line: 95
                -- upvalues: PeopleUtility (upval), a2 (val), a1 (val), PeopleBlockStatusStore (upval)
                if PeopleUtility.showPersonButtons(a2, a1) and a1 then
                    return not PeopleBlockStatusStore.getPlayerBlockStatus(a1)(a1_2)
                end

                return false
            end)
        end,
        getFriendButtonText = function(a1, a2)
            -- Line: 110
            -- upvalues: Signals (upval), getFriendStatusSignal (val)
            -- types: a1: number?, a2: table
            if not a1 then
                return Signals.createSignal(a2.addPerson)
            end

            return Signals.createComputed(function(a1_2)
                -- Line: 115
                -- upvalues: getFriendStatusSignal (upval), a1 (val), a2 (val)
                local v1 = getFriendStatusSignal(a1)(a1_2)

                if v1 == Enum.FriendStatus.Friend then
                    return a2.isFriend
                end

                if v1 == Enum.FriendStatus.FriendRequestSent then
                    return a2.requestSent
                end

                return a2.addPerson
            end)
        end,
        getFriendButtonVariant = function(a1)
            -- Line: 130
            -- upvalues: Signals (upval), ButtonVariant (upval), getFriendStatusSignal (val)
            -- types: a1: number?
            if not a1 then
                return Signals.createSignal(ButtonVariant.Subtle)
            end

            return Signals.createComputed(function(a1_2)
                -- Line: 135
                -- upvalues: getFriendStatusSignal (upval), a1 (val), ButtonVariant (upval)
                local v1 = getFriendStatusSignal(a1)(a1_2)

                if v1 ~= Enum.FriendStatus.Friend
                    and v1 ~= Enum.FriendStatus.FriendRequestSent then
                    return ButtonVariant.Subtle
                end

                return ButtonVariant.Text
            end)
        end,
        getFriendStatus = function(a1) -- Line: 147; upvalues: Signals (upval), getFriendStatusSignal (val); types: a1: number?
            if not a1 then
                return Signals.createSignal(false)
            end

            return Signals.createComputed(function(a1_2)
                -- Line: 152
                -- upvalues: getFriendStatusSignal (upval), a1 (val)
                return getFriendStatusSignal(a1)(a1_2) == Enum.FriendStatus.Friend
            end)
        end,
        getIsFriendButtonDisabled = function(a1) -- Line: 159; upvalues: Signals (upval), getFriendStatusSignal (val); types: a1: number?
            if not a1 then
                return Signals.createSignal(false)
            end

            return Signals.createComputed(function(a1_2)
                -- Line: 164
                -- upvalues: getFriendStatusSignal (upval), a1 (val)
                local v1 = getFriendStatusSignal(a1)(a1_2)
                local v2 = true

                if v1 ~= Enum.FriendStatus.Friend then
                    v2 = v1 == Enum.FriendStatus.FriendRequestSent
                end

                return v2
            end)
        end,
        getIsFriendButtonGrayedOut = function(a1) -- Line: 171; upvalues: Signals (upval), getFriendStatusSignal (val); types: a1: number?
            if not a1 then
                return Signals.createSignal(false)
            end

            return Signals.createComputed(function(a1_2)
                -- Line: 176
                -- upvalues: getFriendStatusSignal (upval), a1 (val)
                return getFriendStatusSignal(a1)(a1_2) == Enum.FriendStatus.FriendRequestSent
            end)
        end,
        sendFriendRequest = function(a1) -- Line: 183; upvalues: LocalPlayer (val); types: a1: userdata?
            if a1 and LocalPlayer then
                LocalPlayer:RequestFriendship(a1)
            end
        end,
        cleanup = function() -- Line: 199; upvalues: u3 (ref), u2 (ref)
            if u3 then
                u3:Disconnect()

                u3 = nil
            end

            u2 = {}
        end,
    }
end)())