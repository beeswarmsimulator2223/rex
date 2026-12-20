-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ServerTriggeredModals.ServerTriggeredModals.CheckForPrompts
-- Decompile time: 8.35 ms

local ServerTriggeredModals = script:FindFirstAncestor("ServerTriggeredModals")
local Parent = ServerTriggeredModals.Parent
local React = require(Parent.React)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local CentralOverlay = require(Parent.CentralOverlay)
local useSignalState = require(Parent.SignalsReact).useSignalState
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local RoactNavigation = require(Parent.RoactNavigation)
local SharedFlags = require(Parent.SharedFlags)
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local AppPage = RobloxAppEnums.AppPage
local CentralOverlayType = RobloxAppEnums.CentralOverlayType
local SetCentralOverlay = CentralOverlay.Actions.SetCentralOverlay
local SduiLoadTimer = SduiSharedUtilities.SduiLoadTimer
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local useModalSignalStore = require(ServerTriggeredModals.SignalStores.useModalSignalStore)
local EntryPoint = require(ServerTriggeredModals.EntryPoint)
local fetchPrompts = require(ServerTriggeredModals.SduiV2.fetchPrompts)
local PromptsEntryPoint = require(ServerTriggeredModals.SduiV2.PromptsEntryPoint)
local PromptStyle = require(ServerTriggeredModals.SduiV2.PromptStyle)
local usePromptEntries = require(ServerTriggeredModals.SduiV2.usePromptEntries)
local logPromptModalSkipped = require(ServerTriggeredModals.logPromptModalSkipped)
local FFlagSduiAllowNoConfigsBuilt = SharedFlags.FFlagSduiAllowNoConfigsBuilt
local FFlagEnableHomepagePromptsForModalsAndBanners = SharedFlags.FFlagEnableHomepagePromptsForModalsAndBanners
local FFlagPromptsImpressionUsesTitle = SharedFlags.FFlagPromptsImpressionUsesTitle
local FFlagSignalsNavP3hMisc = SharedFlags.FFlagSignalsNavP3hMisc
local withNavigationFocusIgnoringNavigation = if not FFlagSignalsNavP3hMisc then
    nil
else
    require(Parent.RobloxAppNavigation).withNavigationFocusIgnoringNavigation

local function isValidPromptEntry(a1) -- Line: 43; types: a1: table?
    local v1 = false

    if a1 ~= nil then
        v1 = false

        if a1.config ~= nil then
            v1 = false

            if a1.identifier ~= nil then
                v1 = false

                if a1.robloxComponentType ~= nil then
                    v1 = a1.title ~= nil
                end
            end
        end
    end

    return v1
end

local function CheckForPrompts(a1)
    -- Line: 51
    -- upvalues: useDispatch (val), useModalSignalStore (val), useSignalState (val), EntryPoint (val), React (val)
    -- upvalues: PromptsEntryPoint (val), FFlagSduiAllowNoConfigsBuilt (val), SduiLoadTimer (val), fetchPrompts (val)
    -- upvalues: FFlagEnableHomepagePromptsForModalsAndBanners (val), usePromptEntries (val), PromptStyle (val)
    -- upvalues: getSduiApiStore (val), logPromptModalSkipped (val), SetCentralOverlay (val), CentralOverlayType (val)
    -- upvalues: AppPage (val), FFlagPromptsImpressionUsesTitle (val)
    -- types: a1: table
    local u47
    local u2 = useDispatch()
    local u4 = useModalSignalStore()
    local u10 = useSignalState(u4.getMetadataGetter(EntryPoint.HomepageLaunch))
    local u16 = useSignalState(u4.getHasShownGetter(EntryPoint.HomepageLaunch))
    local isFocused = a1.isFocused
    local u22 = React.useMemo(
        function()
            -- Line: 58
            -- upvalues: PromptsEntryPoint (upval), FFlagSduiAllowNoConfigsBuilt (upval), SduiLoadTimer (upval)
            return {
                surfaceKey = "HomepagePrompts",
                configKey = "HomepagePrompts",
                clearOnEmptyResponse = true,
                entryPoint = PromptsEntryPoint.HomepageLaunch,
                allowNoConfigsBuilt = if not FFlagSduiAllowNoConfigsBuilt then nil else true,
                loadTimer = SduiLoadTimer.createLoadTimer("HomepagePrompts"),
            }
        end,
        {}
    )
    local v1 = {u22}

    React.useEffect(
        function() -- Line: 72; upvalues: fetchPrompts (upval), u22 (val)
            fetchPrompts(u22)
        end,
        v1
    )

    local u30 = nil

    if not FFlagEnableHomepagePromptsForModalsAndBanners then
        u47 = useSignalState(
            (React.useCallback(
                function(a1) -- Line: 83; upvalues: getSduiApiStore (upval)
                    local v1 = getSduiApiStore().getData("HomepagePrompts").data(a1)
                    return v1 and v1.HomepagePrompts
                end,
                {}
            ))
        )
    else
        u30 = usePromptEntries("HomepagePrompts", PromptStyle.Modal)
        u47 = u30[1]
    end

    local v2 = {u16, u10, isFocused, u2, u4, u47, u30}
    React.useEffect(
        function()
            -- Line: 91
            -- upvalues: u16 (val), logPromptModalSkipped (upval), EntryPoint (upval), u30 (ref), u47 (ref), u10 (val)
            -- upvalues: isFocused (val), u4 (val), u2 (val), SetCentralOverlay (upval), CentralOverlayType (upval)
            -- upvalues: AppPage (upval), FFlagPromptsImpressionUsesTitle (upval)
            local v1

            if u16 then
                v1 = u30 or {u47}
                logPromptModalSkipped.logAll(logPromptModalSkipped.Reason.AlreadyShown, EntryPoint.HomepageLaunch, v1)

                return
            end

            if u10 then
                v1 = u30 or {u47}
                logPromptModalSkipped.logAll(logPromptModalSkipped.Reason.LegacyMetadata, EntryPoint.HomepageLaunch, v1)

                return
            end

            if not isFocused then
                v1 = u30 or {u47}
                logPromptModalSkipped.logAll(logPromptModalSkipped.Reason.NotFocused, EntryPoint.HomepageLaunch, v1)

                return
            end

            local v2 = u47
            local v3 = false

            if v2 ~= nil then
                v3 = false

                if v2.config ~= nil then
                    v3 = false

                    if v2.identifier ~= nil then
                        v3 = false

                        if v2.robloxComponentType ~= nil then
                            v3 = v2.title ~= nil
                        end
                    end
                end
            end

            if not v3 then
                if u47 ~= nil then
                    logPromptModalSkipped.log(logPromptModalSkipped.Reason.IncompleteEntry, EntryPoint.HomepageLaunch, u47)
                end

                return
            end

            u4.setHasShown(EntryPoint.HomepageLaunch, true)
            logPromptModalSkipped.markShown(EntryPoint.HomepageLaunch, u47)

            local SduiPromptModal = CentralOverlayType.SduiPromptModal
            v1 = {
                configKey = "HomepagePrompts",
                appPage = AppPage.Home,
                modalId = u47.identifier,
            }
            local title = if not FFlagPromptsImpressionUsesTitle then
                u47.robloxComponentType
            else
                u47.title
            v1.modalType = title

            u2(SetCentralOverlay(SduiPromptModal, v1))
        end,
        v2
    )

    return nil
end

if FFlagSignalsNavP3hMisc then
    return withNavigationFocusIgnoringNavigation(CheckForPrompts)
end

return React.memo((RoactNavigation.withNavigationFocus(CheckForPrompts)))