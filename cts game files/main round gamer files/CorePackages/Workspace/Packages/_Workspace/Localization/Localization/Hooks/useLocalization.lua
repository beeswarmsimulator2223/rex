-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Localization.Localization.Hooks.useLocalization
-- Decompile time: 2.20 ms

local Localization = script:FindFirstAncestor("Localization")
local Parent = Localization.Parent
local LocalizationService = game:GetService("LocalizationService")
local React = require(Parent.React)
local ArgCheck = require(Parent.ArgCheck)
local RobloxLocaleIdKey = require(Localization.RobloxLocaleIdKey)
local LocalizationRoactContext = require(Localization.LocalizationRoactContext)
local localizeStrings = require(Localization.localizeStrings)
local useSignal = (require(Parent.RoactUtils)).Hooks.useSignal

return function(a1)
    -- Line: 17
    -- upvalues: React (val), LocalizationRoactContext (val), LocalizationService (val), useSignal (val), ArgCheck (val)
    -- upvalues: localizeStrings (val), RobloxLocaleIdKey (val)
    -- types: a1: table
    local u4 = React.useContext(LocalizationRoactContext)
    local u9, u10 = React.useState(LocalizationService.RobloxLocaleId)
    local v1 = {u4}

    useSignal(
        u4.changed,
        (React.useCallback(
            function(a1) -- Line: 22; upvalues: u4 (val), u9 (val), u10 (val)
                local v1 = u4:GetLocale()

                if v1 ~= u9 then
                    u10(v1)
                end
            end,
            v1
        ))
    )

    ArgCheck.isType(a1, "table", "LocalizationConsumer.props.stringsToBeLocalized")

    local v2 = localizeStrings(u4, a1)
    v2[RobloxLocaleIdKey] = u9

    return v2
end