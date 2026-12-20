-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.ChromeShared.Service.ShortcutService
-- Decompile time: 8.99 ms

local ChromeShared = script:FindFirstAncestor("ChromeShared")
local ChromeUtils = require(ChromeShared.Service.ChromeUtils)
local CorePackages = game:GetService("CorePackages")
local ContextActionService = game:GetService("ContextActionService")
local UserInputService = game:GetService("UserInputService")
local LocalizationService = game:GetService("LocalizationService")
local u37 = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization.new(LocalizationService.RobloxLocaleId)
local AppCommonLib = require(CorePackages.Workspace.Packages.AppCommonLib)

require(CorePackages.Workspace.Packages.Chrome)

local Signal = AppCommonLib.Signal
local AvailabilitySignal = ChromeUtils.AvailabilitySignal
local AvailabilitySignalState = ChromeUtils.AvailabilitySignalState
local FFlagGamepadIconSupportCheck = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagGamepadIconSupportCheck
local u57 = {}
u57.__index = u57

local function _handleShortcutEvent(a1) -- Line: 79; types: a1: table
    return function(a1_2, a2, a3) -- Line: 80; upvalues: a1 (val); types: a1_2: string, a3: userdata
        if a2 ~= Enum.UserInputState.Begin then
            return Enum.ContextActionResult.Pass
        end

        for i, j in a1._shortcuts do
            if j.actionName and j.actionName == a1_2 then
                return a1:activateShortcut(i) or Enum.ContextActionResult.Sink
            end
        end

        return Enum.ContextActionResult.Pass
    end
end

function u57.new() -- Line: 94; upvalues: Signal (val), u57 (val)
    return (setmetatable(
        {
            _shortcuts = {},
            _shortcutBarList = {},
            _shortcutBarHiddenOverrides = {},
            onShortcutBarChanged = Signal.new(),
            _boundShortcuts = {},
        },
        u57
    ))
end

function u57.registerShortcut(a1, a2)
    -- Line: 108
    -- upvalues: u37 (val), AvailabilitySignal (val), AvailabilitySignalState (val), UserInputService (val)
    if a1._shortcuts[a2.id] then
        warn(string.format("shortcut " .. a2.id .. " already registered", debug.traceback()))
    end

    if a2.label then
        a2.label = u37:Format(a2.label)
    end

    a2.displayPriority = a2.displayPriority or 0

    if a2.availability == nil then
        a2.availability = AvailabilitySignal.new(AvailabilitySignalState.Available)
    end

    a2.availability:connect(function() -- Line: 122; upvalues: a1 (val), a2 (val)
        a1:shortcutChanged(a2)
    end)

    a2.icon = UserInputService:GetImageForKeyCode(a2.keyCode)
    a1._shortcuts[a2.id] = a2
end

function u57:activateShortcut(a2) -- Line: 131
    if self._shortcuts[a2] then
        local v1 = self._shortcuts[a2]

        if v1.activated then
            return v1.activated()
        end
    end

    return nil
end

function u57:shortcutChanged(a2) -- Line: 142
    self:updateShortcutBar((self:getCurrentShortcutBar()))
end

function u57:updateShortcutBar(a2) -- Line: 146
    self:_unbindAllShortcuts()

    self._currentShortcutBar = a2

    if self._shortcutBarHidden then
        self.onShortcutBarChanged:fire(nil)
        return
    end

    self.onShortcutBarChanged:fire(a2)

    if a2 and self._shortcutBarList[a2] then
        self:_bindShortcutBar(a2)
    end
end

function u57.configureShortcutBar(a1, a2, a3) -- Line: 161
    a1._shortcutBarList[a2] = a3
end

function u57.setShortcutBar(a1, a2) -- Line: 165
    if a1._currentShortcutBar ~= a2 then
        a1:updateShortcutBar(a2)
    end
end

function u57.setHideShortcutBar(a1, a2, a3) -- Line: 171; types: a1: table, a3: boolean?
    if a1._shortcutBarHiddenOverrides[a2] ~= a3 then
        if not a3 then
            a1._shortcutBarHiddenOverrides[a2] = nil
        else
            a1._shortcutBarHiddenOverrides[a2] = a3
        end

        local v1 = false

        for k, v in pairs(a1._shortcutBarHiddenOverrides) do
            if v then
                v1 = true
                break
            end
        end

        a1._shortcutBarHidden = v1
        a1:updateShortcutBar(a1._currentShortcutBar)
    end
end

function u57.getHideShortcutBar(a1) -- Line: 192
    return a1._shortcutBarHidden
end

function u57.getShortcut(a1, a2) -- Line: 196
    return a1._shortcuts[a2]
end

function u57.getShortcutsFromBar(a1, a2, a3)
    -- Line: 200
    -- upvalues: AvailabilitySignalState (val), FFlagGamepadIconSupportCheck (val), UserInputService (val)
    local v1

    if not a2 then
        return {}
    end

    local v2 = {}
    local v3 = a1._shortcutBarList[a2]
    local v4 = nil
    local v5 = nil
    local v6 = a1

    for i, j in v3, v4, v5 do
        if v6._shortcuts[j] then
            v1 = v6._shortcuts[j]

            if (v1.availability:get()) ~= AvailabilitySignalState.Unavailable then
                if not FFlagGamepadIconSupportCheck
                    or UserInputService:GamepadSupports(UserInputService:GetLastInputType(), v1.keyCode) then
                    table.insert(v2, v1)
                end
            end
        else
            warn(string.format("shortcut " .. j .. " not found", debug.traceback()))
        end
    end

    return v2
end

function u57:getCurrentShortcutBar() -- Line: 229
    return self._currentShortcutBar
end

function u57:_bindShortcutBar(a2) -- Line: 233; upvalues: AvailabilitySignalState (val)
    local v1

    for i, j in self._shortcutBarList[a2] do
        v1 = self._shortcuts[j]

        if v1 and v1.actionName then
            self:_unbindShortcut(j)

            if (v1.availability:get()) ~= AvailabilitySignalState.Unavailable then
                self:_bindShortcut(j)
            end
        end
    end
end

function u57._unbindShortcutBar(a1, a2) -- Line: 247
    if a2 then
        local v1

        for i, j in a1._shortcutBarList[a2] do
            v1 = a1._shortcuts[j]

            if v1 and v1.actionName then
                a1:_unbindShortcut(j)
            end
        end
    end
end

function u57:_bindShortcut(a2) -- Line: 258; upvalues: ContextActionService (val)
    local v1 = self._shortcuts[a2]

    if v1 and v1.actionName then
        local actionName = v1.actionName
        local keyCode = v1.keyCode

        ContextActionService:BindCoreAction(
            actionName,
            function(a1, a2, a3) -- Line: 80; upvalues: self (val); types: a1: string, a3: userdata
                if a2 ~= Enum.UserInputState.Begin then
                    return Enum.ContextActionResult.Pass
                end

                for i, j in self._shortcuts do
                    if j.actionName and j.actionName == a1 then
                        return self:activateShortcut(i) or Enum.ContextActionResult.Sink
                    end
                end

                return Enum.ContextActionResult.Pass
            end,
            false,
            keyCode
        )

        self._boundShortcuts[v1.actionName] = true
    end
end

function u57:_unbindShortcut(a2) -- Line: 266; upvalues: ContextActionService (val)
    local v1 = self._shortcuts[a2]

    if v1 and v1.actionName then
        ContextActionService:UnbindCoreAction(v1.actionName)

        self._boundShortcuts[v1.actionName] = false
    end
end

function u57:_unbindAllShortcuts() -- Line: 274; upvalues: ContextActionService (val)
    for i, j in self._boundShortcuts do
        if j then
            ContextActionService:UnbindCoreAction(i)

            self._boundShortcuts[i] = false
        end
    end
end

return u57