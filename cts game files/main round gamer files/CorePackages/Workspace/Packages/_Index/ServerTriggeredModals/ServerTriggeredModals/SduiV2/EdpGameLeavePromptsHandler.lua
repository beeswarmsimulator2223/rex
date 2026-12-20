-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ServerTriggeredModals.ServerTriggeredModals.SduiV2.EdpGameLeavePromptsHandler
-- Decompile time: 6.88 ms

local Parent = script:FindFirstAncestor("ServerTriggeredModals").Parent
local React = require(Parent.React)
local MessageBus = require(Parent.MessageBus).MessageBus
local t = require(Parent.t)
local UniversalAppPolicy = require(Parent.UniversalAppPolicy)
local PromptsHandler = require(script.Parent.PromptsHandler).PromptsHandler
local PromptsEntryPoint = require(script.Parent.PromptsEntryPoint)
local isPinShortcutAvailable = require(script.Parent.isPinShortcutAvailable)
local isCustomAppEntryPointAutoJoinAvailable = require(script.Parent.isCustomAppEntryPointAutoJoinAvailable)
local isRecentInstall = require(script.Parent.isRecentInstall)
local getOsInfo = require(script.Parent.getOsInfo)
local consumeCoplaySession = require(script.Parent.consumeCoplaySession)
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local getAppFeaturePolicies = UniversalAppPolicy.getAppFeaturePolicies
local SharedFlags = require(Parent.SharedFlags)
local FFlagEdpGameLeavePromptsPassPinShortcutAvailable = require(Parent.SharedFlags).FFlagEdpGameLeavePromptsPassPinShortcutAvailable
local FFlagEdpGameLeavePromptsPassCustomAppEntryPointAutoJoin = require(Parent.SharedFlags).FFlagEdpGameLeavePromptsPassCustomAppEntryPointAutoJoin
local FFlagAddPinExperienceTargetDestinationGUACPolicy = SharedFlags.FFlagAddPinExperienceTargetDestinationGUACPolicy
local u77 = game:DefineFastFlag("AvoidShowingMobileUpsellDialogOnDesktopHackyLuaFix", false)
local u83 = game:DefineFastFlag("PassInPinShortcutTargetDestinationToUpsellResolver", false)
local FFlagEdpGameLeavePromptsPassIsRecentInstall = SharedFlags.FFlagEdpGameLeavePromptsPassIsRecentInstall
local FFlagEdpGameLeavePromptsPassOsVersion = SharedFlags.FFlagEdpGameLeavePromptsPassOsVersion
local FFlagEdpGameLeavePromptsPassIsCoplaySession = SharedFlags.FFlagEdpGameLeavePromptsPassIsCoplaySession

return function(a1)
    -- Line: 48
    -- upvalues: React (val), isPinShortcutAvailable (val)
    -- upvalues: FFlagEdpGameLeavePromptsPassCustomAppEntryPointAutoJoin (val)
    -- upvalues: isCustomAppEntryPointAutoJoinAvailable (val), FFlagEdpGameLeavePromptsPassOsVersion (val)
    -- upvalues: getOsInfo (val), FFlagEdpGameLeavePromptsPassIsRecentInstall (val), useLocalUserId (val)
    -- upvalues: FFlagAddPinExperienceTargetDestinationGUACPolicy (val), getAppFeaturePolicies (val)
    -- upvalues: FFlagEdpGameLeavePromptsPassPinShortcutAvailable (val), u77 (val), isRecentInstall (val)
    -- upvalues: FFlagEdpGameLeavePromptsPassIsCoplaySession (val), u83 (val), MessageBus (val), t (val)
    -- upvalues: consumeCoplaySession (val), PromptsHandler (val), PromptsEntryPoint (val)
    -- types: a1: table
    local v1, u5 = React.useState({count = 0})
    local count = v1.count
    local coplaySession = v1.coplaySession
    local u12 = React.useMemo(
        isPinShortcutAvailable,
        {}
    )
    local u17 = React.useMemo(
        function()
            -- Line: 55
            -- upvalues: FFlagEdpGameLeavePromptsPassCustomAppEntryPointAutoJoin (upval)
            -- upvalues: isCustomAppEntryPointAutoJoinAvailable (upval)
            return FFlagEdpGameLeavePromptsPassCustomAppEntryPointAutoJoin
                and isCustomAppEntryPointAutoJoinAvailable()
        end,
        {}
    )
    local u24 = if not FFlagEdpGameLeavePromptsPassOsVersion then nil else React.useMemo(
        getOsInfo,
        {}
    )
    local u28 = if not FFlagEdpGameLeavePromptsPassIsRecentInstall then nil else useLocalUserId()
    local u34 = if not FFlagAddPinExperienceTargetDestinationGUACPolicy then
        "HomeScreen"
    else
        getAppFeaturePolicies().getPinExperienceTargetDestination()
    local useMemo_2 = React.useMemo
    local v2 = {a1.universeId, u12, u17, u34, u28, count, coplaySession}
    local v3 = useMemo_2(
        function()
            -- Line: 67
            -- upvalues: a1 (val), FFlagEdpGameLeavePromptsPassPinShortcutAvailable (upval), u77 (upval)
            -- upvalues: FFlagAddPinExperienceTargetDestinationGUACPolicy (upval), u34 (val), u12 (val)
            -- upvalues: FFlagEdpGameLeavePromptsPassCustomAppEntryPointAutoJoin (upval), u17 (val)
            -- upvalues: FFlagEdpGameLeavePromptsPassOsVersion (upval), u24 (val)
            -- upvalues: FFlagEdpGameLeavePromptsPassIsRecentInstall (upval), count (val), isRecentInstall (upval)
            -- upvalues: u28 (val), FFlagEdpGameLeavePromptsPassIsCoplaySession (upval), coplaySession (val)
            -- upvalues: u83 (upval), getAppFeaturePolicies (upval)
            if a1.universeId == nil then
                return nil
            end

            local v1 = {universeId = a1.universeId}

            if FFlagEdpGameLeavePromptsPassPinShortcutAvailable then
                if not u77 or not FFlagAddPinExperienceTargetDestinationGUACPolicy or u34 ~= "Desktop" then
                    v1.isPinnedShortcutAvailable = tostring(u12)
                else
                    v1.isPinnedShortcutAvailableDesktop = tostring(u12)
                    v1.isPinnedShortcutAvailable = "false"
                end
            end

            if FFlagEdpGameLeavePromptsPassCustomAppEntryPointAutoJoin then
                v1.isCustomAppEntryPointAutoJoinAvailable = tostring(u17)
            end

            if FFlagEdpGameLeavePromptsPassOsVersion and u24 ~= nil then
                v1.osName = u24.osName
                v1.osMajorVersion = u24.osMajorVersion
            end

            if FFlagEdpGameLeavePromptsPassIsRecentInstall and count > 0 then
                v1.isRecentInstall = tostring((isRecentInstall(u28)))
            end

            if FFlagEdpGameLeavePromptsPassIsCoplaySession and count > 0 then
                local isCoplaySession = false

                if coplaySession ~= nil then
                    isCoplaySession = false

                    if coplaySession.universeId == v1.universeId then
                        isCoplaySession = coplaySession.isCoplaySession
                    end
                end

                v1.isCoplaySession = tostring(isCoplaySession)
            end

            if u83 and FFlagAddPinExperienceTargetDestinationGUACPolicy then
                v1.pinnedShortcutTargetDestination = getAppFeaturePolicies().getPinExperienceTargetDestination()
            end

            return v1
        end,
        v2
    )
    local useEffect = React.useEffect
    local v4 = {u12, a1.universeId}

    useEffect(
        function()
            -- Line: 132
            -- upvalues: a1 (val), FFlagEdpGameLeavePromptsPassPinShortcutAvailable (upval), u12 (val)
            -- upvalues: MessageBus (upval), t (upval), FFlagEdpGameLeavePromptsPassIsCoplaySession (upval)
            -- upvalues: consumeCoplaySession (upval), u5 (val)
            if a1.universeId == nil then
                return
            end

            if not FFlagEdpGameLeavePromptsPassPinShortcutAvailable and not u12 then
                return
            end

            local u7 = MessageBus.Subscriber.new()
            local u12_2 = MessageBus.getMessageId("Game", "onGameLeave")

            u7:subscribe(
                {mid = u12_2, validateParams = t.table},
                function()
                    -- Line: 145
                    -- upvalues: a1 (upval), FFlagEdpGameLeavePromptsPassIsCoplaySession (upval)
                    -- upvalues: consumeCoplaySession (upval), u5 (upval)
                    local u7
                    local universeId = a1.universeId

                    if not FFlagEdpGameLeavePromptsPassIsCoplaySession then
                        u7 = nil
                    else
                        u7 = {universeId = universeId}
                        u7.isCoplaySession = consumeCoplaySession(universeId)
                    end

                    u5(function(a1) -- Line: 150; upvalues: u7 (val); types: a1: table
                        return {count = a1.count + 1, coplaySession = u7}
                    end)
                end
            )

            return function() -- Line: 155; upvalues: u7 (val), u12_2 (val)
                u7:unsubscribeWithMsgId(u12_2)
            end
        end,
        v4
    )

    if count ~= 0 and v3 ~= nil then
        if not FFlagEdpGameLeavePromptsPassPinShortcutAvailable and not u12 then
            return nil
        end

        return React.createElement(
            PromptsHandler,
            {
                key = "EdpPrompts" .. tostring(count),
                entryPoint = PromptsEntryPoint.ExperienceDetailsPageSessionEnd,
                clientAttributes = v3,
            }
        )
    end

    return nil
end