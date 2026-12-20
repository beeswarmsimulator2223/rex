-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Generic.Hooks.useRobuxText
-- Decompile time: 1.32 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local formatNumber = require(Parent_2.Utility.formatNumber)
local LocalizationService = game:GetService("LocalizationService")
local Foundation = require(Parent.Foundation)
local Enums = Foundation.Enums
local getIconRichText = Foundation.Utility.getIconRichText

function useRobuxText(a1)
    -- Line: 10
    -- upvalues: React (val), formatNumber (val), LocalizationService (val), getIconRichText (val), Enums (val)
    -- types: a1: number?
    return (React.useMemo(
        function()
            -- Line: 11
            -- upvalues: formatNumber (upval), LocalizationService (upval), a1 (val), getIconRichText (upval)
            -- upvalues: Enums (upval)
            local v1 = formatNumber(LocalizationService.RobloxLocaleId, a1 or 0)
            return (("%* %*"):format(getIconRichText(Enums.IconName.Robux), v1))
        end,
        {a1, LocalizationService.RobloxLocaleId}
    ))
end

return useRobuxText