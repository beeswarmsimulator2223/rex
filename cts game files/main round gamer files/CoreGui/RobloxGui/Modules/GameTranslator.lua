-- Script path: game:GetService("CoreGui").RobloxGui.Modules.GameTranslator
-- Decompile time: 5.23 ms

local LocalizationService = game:GetService("LocalizationService")
local Players = game:GetService("Players")
local u10 = nil
local u11 = nil
local u12 = nil
local u13 = nil
local BindableEvent = Instance.new("BindableEvent")

local function handlePlayerOrLocaleChanged() -- Line: 11; upvalues: u11 (ref), u12 (ref), BindableEvent (val)
    if u11 and u11.LocaleId ~= u12 then
        u12 = u11.LocaleId
        BindableEvent:Fire(u12)
    end
end

local function reset() -- Line: 18; upvalues: u10 (ref), u11 (ref), u13 (ref)
    u10 = nil
    u11 = nil

    if u13 then
        u13:Disconnect()

        u13 = nil
    end
end

local function getTranslator()
    -- Line: 28
    -- upvalues: u10 (ref), u11 (ref), Players (val), LocalizationService (val), u12 (ref), BindableEvent (val)
    -- upvalues: u13 (ref), handlePlayerOrLocaleChanged (val)
    if not u10 then
        u11 = Players.LocalPlayer

        if u11 then
            u10 = LocalizationService:GetTranslatorForPlayer(u11)

            if u11 and u11.LocaleId ~= u12 then
                u12 = u11.LocaleId
                BindableEvent:Fire(u12)
            end

            u13 = (u11:GetPropertyChangedSignal("LocaleId")):Connect(handlePlayerOrLocaleChanged)
        end
    end

    return u10
end

local u20 = {}

local function unregisterGui(a1) -- Line: 43; upvalues: u20 (val)
    local v1 = u20[a1]

    if not v1 then
        return
    end

    v1.connection:Disconnect()

    u20[a1] = nil
end

local function makeAncestryChangedHandler(a1, a2) -- Line: 52; upvalues: u20 (val)
    return function(a1_2, a2_2) -- Line: 53; upvalues: a1 (val), a2 (val), u20 (upval)
        if game:IsAncestorOf(a1) then
            a2.hasBeenAdded = true
            return
        end

        if not a2.hasBeenAdded then
            return
        end

        local v1 = u20[a1]

        if not v1 then
            return
        end

        v1.connection:Disconnect()

        u20[a1] = nil
    end
end

local function updateRegistryInfo(a1, a2, a3) -- Line: 64
    a1.context = a2
    a1.text = a3
end

local function makeRegistryInfo(a1, a2, a3) -- Line: 69; upvalues: u20 (val)
    local u3 = {}
    u3.hasBeenAdded = game:IsAncestorOf(a1)
    u3.context = a2
    u3.text = a3
    u3.connection = a1.AncestryChanged:Connect(function(a1_2, a2)
        -- Line: 53
        -- upvalues: a1 (val), u3 (val), u20 (upval)
        if game:IsAncestorOf(a1) then
            u3.hasBeenAdded = true
            return
        end

        if not u3.hasBeenAdded then
            return
        end

        local v1 = u20[a1]

        if not v1 then
            return
        end

        v1.connection:Disconnect()

        u20[a1] = nil
    end)

    return u3
end

local function registerGui(a1, a2, a3) -- Line: 77; upvalues: u20 (val), makeRegistryInfo (val)
    if u20[a1] == nil then
        u20[a1] = (makeRegistryInfo(a1, a2, a3))
        return
    end

    local v1 = u20[a1]
    v1.context = a2
    v1.text = a3
end

;(Players:GetPropertyChangedSignal("LocalPlayer")):Connect(function()
    -- Line: 85
    -- upvalues: u10 (ref), u11 (ref), u13 (ref), Players (val), LocalizationService (val), u12 (ref)
    -- upvalues: BindableEvent (val), handlePlayerOrLocaleChanged (val)
    u10 = nil
    u11 = nil

    if u13 then
        u13:Disconnect()

        u13 = nil
    end

    if not u10 then
        u11 = Players.LocalPlayer

        if u11 then
            u10 = LocalizationService:GetTranslatorForPlayer(u11)

            if u11 and u11.LocaleId ~= u12 then
                u12 = u11.LocaleId
                BindableEvent:Fire(u12)
            end

            u13 = (u11:GetPropertyChangedSignal("LocaleId")):Connect(handlePlayerOrLocaleChanged)
        end
    end
end)

local u34 = {LocaleChanged = BindableEvent.Event}

function u34.TranslateGameText(a1, a2, a3)
    -- Line: 101
    -- upvalues: u10 (ref), u11 (ref), Players (val), LocalizationService (val), u12 (ref), BindableEvent (val)
    -- upvalues: u13 (ref), handlePlayerOrLocaleChanged (val)
    if not u10 then
        u11 = Players.LocalPlayer

        if u11 then
            u10 = LocalizationService:GetTranslatorForPlayer(u11)

            if u11 and u11.LocaleId ~= u12 then
                u12 = u11.LocaleId
                BindableEvent:Fire(u12)
            end

            u13 = (u11:GetPropertyChangedSignal("LocaleId")):Connect(handlePlayerOrLocaleChanged)
        end
    end

    local v1 = u10

    if v1 then
        return v1:RobloxOnlyTranslate(a2, a3)
    end

    return a3
end

LocalizationService.AutoTranslateWillRun:Connect(function() -- Line: 110; upvalues: u20 (val), u34 (val)
    for k, v in pairs(u20) do
        k.Text = u34:TranslateGameText(v.context, v.text)
    end
end)

function u34.TranslateAndRegister(a1, a2, a3, a4) -- Line: 118; upvalues: u20 (val), makeRegistryInfo (val)
    a2.Text = a1:TranslateGameText(a3, a4)

    if u20[a2] == nil then
        u20[a2] = (makeRegistryInfo(a2, a3, a4))
        return a4
    end

    local v1 = u20[a2]
    v1.context = a3
    v1.text = a4

    return a4
end

return u34