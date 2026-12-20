-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useUserData
-- Decompile time: 8.08 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Signals = require(Parent.Signals)
local useSignalBinding = (require(Parent.SignalsReact)).useSignalBinding
local UserProfiles = require(Parent.UserProfiles)
local React = require(Parent.React)

require(AppChat.types)

local useFoundationPresence = require(script.Parent.useFoundationPresence)

local function createUserProfileNameGetter(a1, a2, a3) -- Line: 14; upvalues: Signals (val)
    return Signals.createComputed(function(a1_2) -- Line: 15; upvalues: a2 (val), a1 (val), a3 (val)
        if a2(a1_2) then
            return ""
        end

        local v1 = a1(a1_2)

        if v1.data and #v1.data ~= 0 then
            return a3(v1.data[1].names) or ""
        end

        return ""
    end)
end

return function(a1)
    -- Line: 28
    -- upvalues: UserProfiles (val), Signals (val), useSignalBinding (val), useFoundationPresence (val), React (val)
    -- types: a1: string
    local v1 = UserProfiles.Stores.UserProfileStore.get()
    local u10 = if not a1 or a1 == "" then nil else v1.fetchNamesByUserIds({a1})
    local u15 = Signals.createComputed(function(a1) -- Line: 31; upvalues: u10 (val)
        if not u10 then
            return true
        end

        return u10(a1).status ~= "success"
    end)
    local u18 = useSignalBinding(u15)

    local function u19(a1) -- Line: 40
        local v1 = a1.getDisplayName(false)
        local v2 = a1.getUsername(false)

        return v1 or v2
    end

    local u27 = useSignalBinding(
        (Signals.createComputed(function(a1) -- Line: 15; upvalues: u15 (val), u10 (val), u19 (val)
            if u15(a1) then
                return ""
            end

            local v1 = u10(a1)

            if v1.data and #v1.data ~= 0 then
                return u19(v1.data[1].names) or ""
            end

            return ""
        end))
    )

    local function u28(a1) -- Line: 47
        return a1.getUsername(false)
    end

    local u36 = useSignalBinding(
        (Signals.createComputed(function(a1) -- Line: 15; upvalues: u15 (val), u10 (val), u28 (val)
            if u15(a1) then
                return ""
            end

            local v1 = u10(a1)

            if v1.data and #v1.data ~= 0 then
                return u28(v1.data[1].names) or ""
            end

            return ""
        end))
    )

    local function u37(a1) -- Line: 52
        return a1.getCombinedName(false)
    end

    local u45 = useSignalBinding(
        (Signals.createComputed(function(a1) -- Line: 15; upvalues: u15 (val), u10 (val), u37 (val)
            if u15(a1) then
                return ""
            end

            local v1 = u10(a1)

            if v1.data and #v1.data ~= 0 then
                return u37(v1.data[1].names) or ""
            end

            return ""
        end))
    )
    local u50 = useFoundationPresence(a1)

    return React.useMemo(
        function() -- Line: 60; upvalues: u18 (val), a1 (val), u27 (val), u45 (val), u36 (val), u50 (val)
            return {
                isLoading = u18,
                id = tonumber(a1) or -1,
                displayName = u27,
                combinedName = u45,
                username = u36,
                presenceText = u50.presenceText,
                presence = u50.presence,
            }
        end,
        {a1, u50}
    )
end