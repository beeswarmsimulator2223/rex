-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.ChromeShared.Unibar.MenuTrailingBadge
-- Decompile time: 4.55 ms

local ChromeShared = script:FindFirstAncestor("ChromeShared")
local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local Foundation = require(CorePackages.Packages.Foundation)
local Badge = Foundation.Badge
local View = Foundation.View
local BadgeVariant = Foundation.Enums.BadgeVariant
local BadgeShape = Foundation.Enums.BadgeShape
local Signals = require(CorePackages.Packages.Signals)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local useLocalization = require(CorePackages.Workspace.Packages.Localization).Hooks.useLocalization
local FFlagEnableCustomTextInMenuTrailingBadge = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagEnableCustomTextInMenuTrailingBadge
local Service = require(ChromeShared.Service)
local LocalStore = require(ChromeShared.Service.LocalStore)

require(CorePackages.Workspace.Packages.Chrome)

local u59 = Signals.createSignal(nil)
local u60 = {}

local function hasBeenDismissed(a1, a2) -- Line: 81; upvalues: u60 (val), LocalStore (val); types: a1: string
    if u60[a1] then
        return true
    end

    local maxViewCount = a2.maxViewCount

    if maxViewCount <= 0 then
        return true
    end

    local v1 = LocalStore.getValue(a2.localStorageKey)

    return maxViewCount <= (if type(v1) ~= "number" then 0 else v1)
end

local function recordView(a1) -- Line: 99; upvalues: LocalStore (val)
    if a1.maxViewCount <= 0 then
        return
    end

    local v1 = LocalStore.getValue(a1.localStorageKey)
    LocalStore.storeForLocalPlayer(a1.localStorageKey, (if type(v1) ~= "number" then 0 else v1) + 1)
end

local function renderBadge(a1, a2)
    -- Line: 108
    -- upvalues: React (val), View (val), Badge (val), BadgeVariant (val), BadgeShape (val)
    -- types: a1: string, a2: number?
    return React.createElement(
        View,
        {tag = "auto-xy", LayoutOrder = a2},
        {
            Badge = React.createElement(
                Badge,
                {text = a1, variant = BadgeVariant.Emphasis, shape = BadgeShape.Box}
            ),
        }
    )
end

return function(a1)
    -- Line: 121
    -- upvalues: FFlagEnableCustomTextInMenuTrailingBadge (val), SignalsReact (val), u59 (val), React (val), u60 (val)
    -- upvalues: LocalStore (val), useLocalization (val), Service (val), renderBadge (val)
    -- types: a1: table
    local integrationId = a1.integrationId
    local config = a1.config
    local u11 = if not FFlagEnableCustomTextInMenuTrailingBadge then
        nil
    else
        SignalsReact.useSignalState(config.customText or u59)
    local u20, u21 = React.useState(function()
        -- Line: 141
        -- upvalues: integrationId (val), config (val), u60 (upval), LocalStore (upval), u11 (val)
        local v1

        if not u60[integrationId] then
            local maxViewCount = config.maxViewCount

            if not (maxViewCount <= 0) then
                local v2 = LocalStore.getValue(config.localStorageKey)
                v1 = maxViewCount <= (if type(v2) ~= "number" then 0 else v2)
            else
                v1 = true
            end
        else
            v1 = true
        end

        local v3 = not v1

        if v3 and u11 == nil then
            v1 = config

            if v1.maxViewCount <= 0 then
                return v3
            end

            local v4 = LocalStore.getValue(v1.localStorageKey)
            local v5 = if type(v4) ~= "number" then 0 else v4

            LocalStore.storeForLocalPlayer(v1.localStorageKey, v5 + 1)
        end

        return v3
    end)
    local v1 = useLocalization({text = "Feature.Catalog.Label.New"})
    local useEffect = React.useEffect
    local v2 = {integrationId, config.localStorageKey, config.maxViewCount, u20}

    useEffect(
        function()
            -- Line: 155
            -- upvalues: u20 (val), Service (upval), integrationId (val), u60 (upval), LocalStore (upval), config (val)
            -- upvalues: u21 (val)
            if not u20 then
                return
            end

            local u8 = (Service:onIntegrationActivated()):connect(function(a1)
                -- Line: 160
                -- upvalues: integrationId (upval), u60 (upval), LocalStore (upval), config (upval), u21 (upval)
                if a1 ~= integrationId then
                    return
                end

                u60[integrationId] = true
                LocalStore.storeForLocalPlayer(config.localStorageKey, config.maxViewCount)
                u21(false)
            end)

            return function() -- Line: 169; upvalues: u8 (val)
                u8:disconnect()
            end
        end,
        v2
    )

    if u11 ~= nil then
        return renderBadge(u11, a1.layoutOrder)
    end

    if not u20 then
        return nil
    end

    return renderBadge(v1.text, a1.layoutOrder)
end