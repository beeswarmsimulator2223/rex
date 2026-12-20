-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Localization.Localization.Hooks.useAbbreviatedNumberLocalization
-- Decompile time: 3.30 ms

local Localization = script:FindFirstAncestor("Localization")
local Parent = Localization.Parent
local LocalizationService = game:GetService("LocalizationService")
local React = require(Parent.React)
local abbreviateCount = require(Localization.abbreviateCount)
local LocalizationRoactContext = require(Localization.LocalizationRoactContext)
local useSignal = (require(Parent.RoactUtils)).Hooks.useSignal

return function(a1)
    -- Line: 13
    -- upvalues: React (val), LocalizationRoactContext (val), LocalizationService (val), useSignal (val)
    -- upvalues: abbreviateCount (val)
    -- types: a1: number?
    local u4 = React.useContext(LocalizationRoactContext)
    local u9, u10 = React.useState(LocalizationService.RobloxLocaleId)
    local v1 = {u4}

    useSignal(
        u4.changed,
        (React.useCallback(
            function(a1) -- Line: 18; upvalues: u4 (val), u9 (val), u10 (val)
                local v1 = u4:GetLocale()

                if v1 ~= u9 then
                    u10(v1)
                end
            end,
            v1
        ))
    )

    return React.useMemo(
        function() -- Line: 27; upvalues: a1 (val), abbreviateCount (upval), u9 (val)
            if a1 == nil then
                return nil
            end

            return abbreviateCount(a1, u9)
        end,
        {a1, u9}
    )
end