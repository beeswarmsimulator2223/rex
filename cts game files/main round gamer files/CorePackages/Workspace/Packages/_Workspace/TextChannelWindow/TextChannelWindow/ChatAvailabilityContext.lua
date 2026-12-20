-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.ChatAvailabilityContext
-- Decompile time: 5.58 ms

local Players = game:GetService("Players")
local Parent = script.Parent.Parent
local React = require(Parent.React)
local useEventConnection = require(Parent.ReactUtils).useEventConnection
local u15 = {
    GeoBlocked = "geoBlocked",
    SettingsDisabled = "settingsOff",
    SettingsDisabledVpc = "parentalConsent",
    AgeCheckVpc = "parentalConsent",
    AgeVerificationRequired = "ageVerification",
    IdVerificationRequired = "ageVerification",
    AgeCheckGateExperiment = "ageVerification",
    Ineligible = "viewOnly",
    NoOne = "viewOnly",
}
local u16 = {
    geoBlocked = {
        key = "CoreScripts.TextChat.ChatWindow.ChatDisabled.RegionUnavailable",
        fallback = "You can only view system messages here. Chat is not available in your region.",
    },
    settingsOff = {
        key = "CoreScripts.TextChat.ChatWindow.ChatDisabled.SettingOff",
        fallback = "You can only view system messages here. Update your Communication settings to turn on chat.",
    },
    parentalConsent = {
        key = "CoreScripts.TextChat.ChatWindow.ChatDisabled.AskForPermission",
        fallback = "You can only view system messages here. Ask your parent for permission to chat in Communication settings.",
    },
    ageVerification = {
        key = "CoreScripts.TextChat.ChatWindow.ChatDisabled.GetAnAgeCheck",
        fallback = "You can only view system messages here. Get an age check to chat.",
    },
    viewOnly = {
        key = "CoreScripts.TextChat.ChatWindow.ChatDisabled.OnlyViewSystemMessages",
        fallback = "You can only view system messages here.",
    },
}
local u26 = React.createContext({canChat = true})

return {
    Context = u26,
    Provider = function(a1)
        -- Line: 84
        -- upvalues: Players (val), React (val), useEventConnection (val), u15 (val), u16 (val), u26 (val)
        -- types: a1: table
        local subjectPlayer = a1.subjectPlayer

        if not subjectPlayer then
            subjectPlayer = Players.LocalPlayer
        end

        local u9, u10 = React.useState(function() -- Line: 87; upvalues: a1 (val), subjectPlayer (val)
            if a1.value ~= nil then
                return a1.value
            end

            if subjectPlayer then
                return subjectPlayer.ChatAvailabilityStatus
            end

            return "Enabled"
        end)
        useEventConnection(
            if a1.value ~= nil then nil else if not subjectPlayer then nil else subjectPlayer:GetPropertyChangedSignal("ChatAvailabilityStatus"),
            function() -- Line: 97; upvalues: subjectPlayer (val), u10 (val)
                if subjectPlayer then
                    u10(subjectPlayer.ChatAvailabilityStatus)
                end
            end,
            {}
        )

        local useEffect = React.useEffect
        local v1 = {a1.value}

        useEffect(
            function() -- Line: 107; upvalues: a1 (val), u10 (val)
                if a1.value ~= nil then
                    u10(a1.value)
                end
            end,
            v1
        )

        return React.createElement(
            u26.Provider,
            {
                value = React.useMemo(
                    function() -- Line: 114; upvalues: u9 (val), u15 (upval), u16 (upval)
                        local v1 = u15[u9]
                        local v2 = if not v1 then nil else u16[v1]

                        return {
                            canChat = v1 == nil,
                            reason = v1,
                            messageKey = if not v2 then nil else v2.key,
                            messageFallback = if not v2 then nil else v2.fallback,
                        }
                    end,
                    {u9}
                ),
            },
            a1.children
        )
    end,
    resolve = function(a1) -- Line: 54; upvalues: u15 (val), u16 (val); types: a1: string
        local v1 = u15[a1]
        local v2 = if not v1 then nil else u16[v1]

        return {
            canChat = v1 == nil,
            reason = v1,
            messageKey = if not v2 then nil else v2.key,
            messageFallback = if not v2 then nil else v2.fallback,
        }
    end,
    useLocalUserChatAvailability = function() -- Line: 123; upvalues: React (val), u26 (val)
        return React.useContext(u26)
    end,
}