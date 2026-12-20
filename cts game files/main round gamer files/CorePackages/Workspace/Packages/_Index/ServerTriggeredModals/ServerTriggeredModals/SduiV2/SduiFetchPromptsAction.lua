-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ServerTriggeredModals.ServerTriggeredModals.SduiV2.SduiFetchPromptsAction
-- Decompile time: 15.42 ms

local Parent = script:FindFirstAncestor("ServerTriggeredModals").Parent
local CentralOverlay = require(Parent.CentralOverlay)
local NotificationsUpsell = require(Parent.NotificationsUpsell)
local Promise = require(Parent.Promise)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local SharedFlags = require(Parent.SharedFlags)
local fetchPrompts = require(script.Parent.fetchPrompts)
local PromptsEntryPoint = require(script.Parent.PromptsEntryPoint)
local PromptStyle = require(script.Parent.PromptStyle)
local getEntryPointSurfaceConfig = require(script.Parent.PromptsHandler.getEntryPointSurfaceConfig)
local CentralOverlayType = RobloxAppEnums.CentralOverlayType
local SetCentralOverlay = CentralOverlay.Actions.SetCentralOverlay
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local SduiLoadTimer = SduiSharedUtilities.SduiLoadTimer
local FFlagPromptsImpressionUsesTitle = SharedFlags.FFlagPromptsImpressionUsesTitle
local FFlagSduiAllowNoConfigsBuilt = SharedFlags.FFlagSduiAllowNoConfigsBuilt
local u62 = game:DefineFastInt("FetchPromptsActionTimeoutMs", 2000)
local u63 = {}
u63[PromptsEntryPoint.AppEventRsvpGoing] = PromptsEntryPoint.AppEventRsvpGoing
local u66 = {}

function u66._buildPushPermissionClientAttributes() -- Line: 66; upvalues: NotificationsUpsell (val)
    return NotificationsUpsell.PushPermissionClientAttributes.build()
end

local function reportInvalidParam(a1, a2, a3)
    -- Line: 70
    -- upvalues: SduiErrorType (val)
    -- types: a2: string, a3: string?
    a1.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {name = "FetchPrompts", message = a2, propName = a3},
        a1.appPage
    )
end

local function readClientAttributes(a1) -- Line: 78
    local v1

    if a1 == nil then
        return {}
    end

    if typeof(a1) ~= "table" then
        return nil
    end

    local v2 = {}
    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        v1 = typeof(j)

        if typeof(i) ~= "string" then
            return nil
        end

        if v1 ~= "string" and v1 ~= "number" and v1 ~= "boolean" then
            return nil
        end

        v2[i] = (tostring(j))
    end

    return v2
end

local function getAttributes(a1, a2) -- Line: 96; upvalues: Promise (val), u66 (val); types: a1: table, a2: boolean
    if not a2 then
        return Promise.resolve(a1)
    end

    return (u66._buildPushPermissionClientAttributes()):andThen(function(a1_2)
        -- Line: 101
        -- upvalues: a1 (val)
        -- types: a1_2: table
        if next(a1_2) == nil then
            return nil
        end

        local v1 = table.clone(a1)

        for i, j in a1_2 do
            v1[i] = j
        end

        return v1
    end)
end

local function findStoredEntry(a1, a2) -- Line: 114; upvalues: getSduiApiStore (val); types: a1: string, a2: string
    local v1 = getSduiApiStore().getData(a1).data(false)

    if v1 == nil then
        return nil
    end

    for i, j in v1 do
        if typeof(j) == "table" and j.identifier == a2 then
            return j
        end
    end

    return nil
end

local function isPromptModalOpen(a1, a2) -- Line: 127; upvalues: CentralOverlayType (val); types: a2: string
    local u2 = false
    a1.dependencies.dispatch(function(a1) -- Line: 129; upvalues: u2 (ref), CentralOverlayType (upval), a2 (val)
        local CentralOverlay = a1:getState().CentralOverlay
        local v1 = false

        if CentralOverlay ~= nil then
            v1 = false

            if CentralOverlay.OverlayType == CentralOverlayType.SduiPromptModal then
                v1 = false

                if CentralOverlay.Arguments ~= nil then
                    v1 = CentralOverlay.Arguments.configKey == a2
                end
            end
        end

        u2 = v1
    end)

    return u2
end

local function openModalIfNoOverlay(a1, a2)
    -- Line: 140
    -- upvalues: SetCentralOverlay (val), CentralOverlayType (val)
    -- types: a2: table
    local u2 = false
    a1.dependencies.dispatch(function(a1)
        -- Line: 142
        -- upvalues: SetCentralOverlay (upval), CentralOverlayType (upval), a2 (val), u2 (ref)
        local CentralOverlay = a1:getState().CentralOverlay

        if CentralOverlay ~= nil and CentralOverlay.OverlayType ~= nil then
            return
        end

        a1:dispatch((SetCentralOverlay(CentralOverlayType.SduiPromptModal, a2)))

        u2 = true
    end)

    return u2
end

local function fetchAndOpen(a1, a2, a3, a4, a5)
    -- Line: 153
    -- upvalues: Promise (val), u66 (val), fetchPrompts (val), FFlagSduiAllowNoConfigsBuilt (val), SduiLoadTimer (val)
    -- upvalues: PromptStyle (val), findStoredEntry (val), FFlagPromptsImpressionUsesTitle (val)
    -- upvalues: SetCentralOverlay (val), CentralOverlayType (val), SduiErrorType (val), u62 (val)
    -- types: a3: table, a4: boolean
    local configKey = a2.configKey
    return Promise.race({
        ((if a4 then (u66._buildPushPermissionClientAttributes()):andThen(function(a1)
            -- Line: 101
            -- upvalues: a3 (val)
            -- types: a1: table
            if next(a1) == nil then
                return nil
            end

            local v1 = table.clone(a3)

            for i, j in a1 do
                v1[i] = j
            end

            return v1
        end) else Promise.resolve(a3)):andThen(function(a1_2)
            -- Line: 162
            -- upvalues: fetchPrompts (upval), a1 (val), a2 (val), configKey (val), FFlagSduiAllowNoConfigsBuilt (upval)
            -- upvalues: SduiLoadTimer (upval), PromptStyle (upval), Promise (upval), findStoredEntry (upval), a5 (val)
            -- upvalues: FFlagPromptsImpressionUsesTitle (upval), SetCentralOverlay (upval), CentralOverlayType (upval)
            if a1_2 == nil then
                return false
            end

            local u2 = nil

            return ((fetchPrompts(
                {
                    clearOnEmptyResponse = true,
                    entryPoint = a1,
                    surfaceKey = a2.surfaceKey,
                    configKey = configKey,
                    allowNoConfigsBuilt = if not FFlagSduiAllowNoConfigsBuilt then nil else true,
                    loadTimer = SduiLoadTimer.createLoadTimer(configKey),
                    clientAttributes = a1_2,
                    promptStyles = {PromptStyle.Modal},
                },
                true,
                function(a1) -- Line: 180; upvalues: PromptStyle (upval), u2 (ref); types: a1: table
                    for i, j in a1 do
                        if j.category == PromptStyle.Modal and j.identifier ~= nil then
                            u2 = j.identifier
                            return
                        end
                    end
                end
            )):andThen(function()
                -- Line: 188
                -- upvalues: u2 (ref), Promise (upval), findStoredEntry (upval), configKey (upval), a5 (upval)
                -- upvalues: a2 (upval), FFlagPromptsImpressionUsesTitle (upval), SetCentralOverlay (upval)
                -- upvalues: CentralOverlayType (upval)
                local u0 = u2

                if u0 == nil then
                    return false
                end

                return (Promise.new(function(a1) -- Line: 194
                    task.defer(a1)
                end)):andThen(function()
                    -- Line: 196
                    -- upvalues: findStoredEntry (upval), configKey (upval), u0 (val), a5 (upval), a2 (upval)
                    -- upvalues: FFlagPromptsImpressionUsesTitle (upval), SetCentralOverlay (upval)
                    -- upvalues: CentralOverlayType (upval)
                    local v1 = findStoredEntry(configKey, u0)

                    if v1 ~= nil
                        and v1.robloxComponentType ~= nil
                        and v1.config ~= nil
                        and v1.title ~= nil then
                        local v2 = a5
                        local u8 = {configKey = configKey}
                        local appPage = a5.appPage or a2.appPage
                        u8.appPage = appPage
                        u8.modalId = u0
                        local title = if not FFlagPromptsImpressionUsesTitle then
                            v1.robloxComponentType
                        else
                            v1.title
                        u8.modalType = title
                        local u23 = false

                        v2.dependencies.dispatch(function(a1)
                            -- Line: 142
                            -- upvalues: SetCentralOverlay (upval), CentralOverlayType (upval), u8 (val), u23 (ref)
                            local CentralOverlay = a1:getState().CentralOverlay

                            if CentralOverlay ~= nil and CentralOverlay.OverlayType ~= nil then
                                return
                            end

                            a1:dispatch((SetCentralOverlay(CentralOverlayType.SduiPromptModal, u8)))

                            u23 = true
                        end)

                        return u23
                    end

                    return false
                end)
            end))
        end)):catch(function(a1) -- Line: 215; upvalues: a5 (val), SduiErrorType (upval)
            a5.dependencies.logger.reportError(
                SduiErrorType.ActionNetworkRequestFailed,
                {
                    name = "FetchPrompts",
                    message = ("Prompts request failed: %*"):format((tostring(a1))),
                },
                a5.appPage
            )
            return false
        end),
        (Promise.new(function(a1, a2, a3) -- Line: 222; upvalues: u62 (upval)
            local u8 = task.delay(u62 / 1000, a1, false)
            a3(function() -- Line: 224; upvalues: u8 (val)
                task.cancel(u8)
            end)
        end)),
    })
end

function u66.handler(a1, a2, a3)
    -- Line: 231
    -- upvalues: SduiErrorType (val), u63 (val), getEntryPointSurfaceConfig (val), readClientAttributes (val)
    -- upvalues: getSduiApiStore (val), CentralOverlayType (val), fetchAndOpen (val)
    local v1
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {name = "FetchPrompts", message = "Missing actionParams"},
            a3.appPage
        )
        return
    end

    assert(actionParams, "actionParams must exist")

    local onSettled = actionParams.onSettled
    local entryPoint = actionParams.entryPoint

    if (if typeof(entryPoint) ~= "string" then nil else u63[entryPoint]) == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                name = "FetchPrompts",
                propName = "entryPoint",
                message = ("Invalid entryPoint: %*"):format((tostring(entryPoint))),
            },
            a3.appPage
        )

        if typeof(onSettled) == "function" then
            onSettled(false)
        end

        return
    end

    local success, err = pcall(getEntryPointSurfaceConfig, v1)

    if not success then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                name = "FetchPrompts",
                propName = "entryPoint",
                message = ("No surface config for entryPoint: %*"):format(v1),
            },
            a3.appPage
        )

        if typeof(onSettled) == "function" then
            onSettled(false)
        end

        return
    end

    local v2 = readClientAttributes(actionParams.clientAttributes)

    if v2 == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {name = "FetchPrompts", message = "Invalid clientAttributes", propName = "clientAttributes"},
            a3.appPage
        )

        if typeof(onSettled) == "function" then
            onSettled(false)
        end

        return
    end

    if getSduiApiStore().isInFlight(err.configKey) then
        return
    end

    local configKey = err.configKey
    local u102 = false

    a3.dependencies.dispatch(function(a1)
        -- Line: 129
        -- upvalues: u102 (ref), CentralOverlayType (upval), configKey (val)
        local CentralOverlay = a1:getState().CentralOverlay
        local v1 = false

        if CentralOverlay ~= nil then
            v1 = false

            if CentralOverlay.OverlayType == CentralOverlayType.SduiPromptModal then
                v1 = false

                if CentralOverlay.Arguments ~= nil then
                    v1 = CentralOverlay.Arguments.configKey == configKey
                end
            end
        end

        u102 = v1
    end)

    local v3 = u102

    if v3 then
        return
    end

    ;(fetchAndOpen(v1, err, v2, actionParams.includePushPermissionClientAttributes == true, a3)):andThen(function(a1)
        -- Line: 244
        -- upvalues: onSettled (val)
        -- types: a1: boolean
        if typeof(onSettled) == "function" then
            onSettled(a1)
        end
    end)
end

return u66