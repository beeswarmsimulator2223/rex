-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SettingsService.SettingsService.SettingsService
-- Decompile time: 9.16 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local LocalizationService = game:GetService("LocalizationService")
local Signals = require(Parent.Signals)

require(Parent_2.Types)

local SettingEnum = require(Parent_2.SettingEnum)
local ValueChangedSignal = require(Parent_2.ValueChangedSignal)
local Localization = (require(Parent.InExperienceLocales)).Localization
local u24 = {}
u24.__index = u24

function u24.new() -- Line: 72; upvalues: LocalizationService (val), Localization (val), u24 (val)
    return (setmetatable(
        {
            _localization = Localization.new(LocalizationService.RobloxLocaleId),
            _settings = {},
            _signals = {},
            _disposables = {},
        },
        u24
    ))
end

function u24.registerSetting(a1, a2) -- Line: 82; upvalues: Signals (val), SettingEnum (val)
    a1._disposables[a2.id] = {}

    if a2.alreadyLocalized == nil then
        a2.alreadyLocalized = true
    end

    local u10, v1 = Signals.createSignal(true)

    if a2.onAvailabilityChanged then
        table.insert(
            a1._disposables[a2.id],
            (Signals.createEffect(function(a1) -- Line: 93; upvalues: u10 (val), a2 (val)
                a2.onAvailabilityChanged((u10(a1)))
            end))
        )
    end

    if a2.initialAvailability ~= nil then
        v1(a2.initialAvailability)
    end

    local u33, v2 = Signals.createSignal(true)

    if a2.onVisibilityChanged then
        table.insert(
            a1._disposables[a2.id],
            (Signals.createEffect(function(a1) -- Line: 106; upvalues: u33 (val), a2 (val)
                a2.onVisibilityChanged((u33(a1)))
            end))
        )
    end

    if a2.initialVisibility ~= nil then
        v2(a2.initialVisibility)
    end

    a1._signals[a2.id] = {availability = u10, setAvailability = v1, visibility = u33, setVisibility = v2}
    a2.subscribeAvailable = u10
    a2.subscribeVisible = u33

    if not a2.alreadyLocalized then
        a2.label = a1:_updateLocalization(a2.label)
        a2.description = a1:_updateLocalization(a2.description)
    end

    local v3 = a2

    if v3.field_type == SettingEnum.Selector then
        v3 = a1:_registerSelector(v3)
    elseif v3.field_type == SettingEnum.Slider then
        v3 = a1:_registerSlider(v3)
    elseif v3.field_type == SettingEnum.Dropdown then
        v3 = a1:_registerDropdown(v3)
    elseif v3.field_type == SettingEnum.TextButton then
        v3 = a1:_registerTextButton(v3)
    elseif v3.field_type ~= SettingEnum.Toggle then
        error((tostring(v3.field_type)) .. " is not a valid field_type")
    else
        v3 = a1:_registerToggle(v3)
    end

    a1._settings[v3.id] = v3

    return v3
end

function u24:setting(a2) -- Line: 147
    if not self._settings[a2] then
        error("No setting registered with id: " .. a2)
    end

    return self._settings[a2]
end

function u24.updateSetting(a1, a2, a3) -- Line: 154; types: a1: table, a3: table
    local v1 = "No setting registered with id: " .. a2
    assert(typeof((a1:setting(a2))) == "table", v1)

    if a3.available ~= nil then
        a1._signals[a2].setAvailability(a3.available)
    end

    if a3.visible ~= nil then
        a1._signals[a2].setVisibility(a3.visible)
    end
end

function u24.disconnect(a1) -- Line: 164
    local v1 = nil
    local v2 = nil
    local v3 = a1

    for i, j in a1._disposables, v1, v2 do
        for k, n in j do
            n()
        end
    end

    v3._disposables = {}
    v3._signals = {}
    v3._settings = {}
end

function u24:_updateLocalization(a2) -- Line: 176
    if a2 == nil then
        return nil
    end

    local _localization = self._localization

    if typeof(a2) == "string" then
        return _localization:Format(a2)
    end

    return _localization:Format(a2.key, a2.args)
end

function u24._registerToggle(a1, a2) -- Line: 188
    return a2
end

function u24:_registerOptions(a2, a3) -- Line: 193; types: self: table, a2: boolean, a3: table
    local initialAvailability
    local v1, v2, v3 = a3, a2, self

    for i, v in ipairs(a3) do
        if not v2 then
            v.text = v3:_updateLocalization(v.text)
        end

        initialAvailability = if v.initialAvailability == nil then true else v.initialAvailability

        if v.onAvailabilityChanged then
            v.onAvailabilityChanged(initialAvailability)
        end
    end

    return v1
end

function u24:_registerSlider(a2) -- Line: 212
    if not a2.alreadyLocalized then
        a2.sliderLeftLabel = self:_updateLocalization(a2.sliderLeftLabel)
        a2.sliderRightLabel = self:_updateLocalization(a2.sliderRightLabel)
    end

    return a2
end

function u24:_registerTextButton(a2) -- Line: 221
    if not a2.alreadyLocalized then
        a2.text = self:_updateLocalization(a2.text)
    end

    return a2
end

function u24:_registerDropdown(a2) -- Line: 233; upvalues: ValueChangedSignal (val)
    if not a2.alreadyLocalized then
        a2.placeholder = self:_updateLocalization(a2.placeholder)
    end

    local onMenuOpenChange = a2.onMenuOpenChange or ValueChangedSignal.new(nil)
    a2.onMenuOpenChange = onMenuOpenChange
    a2.options = self:_registerOptions(a2.alreadyLocalized, a2.options)

    return a2
end

function u24:_registerSelector(a2) -- Line: 243
    if not a2.alreadyLocalized then
        a2.placeholder = self:_updateLocalization(a2.placeholder)
    end

    a2.options = self:_registerOptions(a2.alreadyLocalized, a2.options)

    return a2
end

return u24