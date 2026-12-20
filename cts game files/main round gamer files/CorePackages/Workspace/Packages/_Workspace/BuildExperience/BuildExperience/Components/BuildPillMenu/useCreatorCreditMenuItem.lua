-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.BuildPillMenu.useCreatorCreditMenuItem
-- Decompile time: 6.17 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local LocalizationService = game:GetService("LocalizationService")
local Foundation = require(Parent.Foundation)
local NumberLocalization = require(Parent.Localization).NumberLocalization
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local getCreatorCreditStore = (require(Parent.DataHydration.CreatorCredit)).getCreatorCreditStore
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local IconName = Foundation.Enums.IconName

local function formatNumber(a1)
    -- Line: 32
    -- upvalues: NumberLocalization (val), LocalizationService (val)
    -- types: a1: number
    return NumberLocalization.localize(string.format("%.0f", (math.floor(a1))), LocalizationService.RobloxLocaleId)
end

return {
    ITEM_ID = "creator-credit-ai-usage",
    useCreatorCreditMenuItem = function(a1)
        -- Line: 40
        -- upvalues: React (val), getCreatorCreditStore (val), SignalsReact (val), useLocalization (val)
        -- upvalues: LocalizationStrings (val), NumberLocalization (val), LocalizationService (val), IconName (val)
        -- types: a1: table?
        local v1
        local onOpenCreatorCreditPage = if a1 == nil then nil else a1.onOpenCreatorCreditPage
        local v2 = {onOpenCreatorCreditPage}
        local v3 = React.useCallback(
            function() -- Line: 43; upvalues: onOpenCreatorCreditPage (val)
                if onOpenCreatorCreditPage then
                    onOpenCreatorCreditPage()
                end
            end,
            v2
        )
        local u12 = getCreatorCreditStore(false)
        local v4 = {u12}
        local u22 = SignalsReact.useSignalState(
            (React.useMemo(
                function() -- Line: 54; upvalues: u12 (val)
                    return u12.getQuotaSummary()
                end,
                v4
            )).data
        )
        local v5 = {menuItem = LocalizationStrings.CREATOR_CREDIT_MENU_ITEM}

        if u22 == nil then
            v1 = nil
        elseif u22.freeTrialPctUsed < 100 or not u22.limitSettings.additionalUsageEnabled then
            v1 = {LocalizationStrings.CREATOR_CREDIT_PERCENT_USED}
            v1.PERCENT = math.clamp(math.floor(u22.freeTrialPctUsed + 0.5), 0, 100)
        elseif not u22.limitSettings.dailyLimitSet then
            v1 = {LocalizationStrings.CREATOR_CREDIT_USAGE_USED}
            v1.USED = NumberLocalization.localize(string.format("%.0f", (math.floor(u22.robuxSpentToday))), LocalizationService.RobloxLocaleId)
        else
            v1 = {LocalizationStrings.CREATOR_CREDIT_ROBUX_USAGE}
            v1.USED = NumberLocalization.localize(string.format("%.0f", (math.floor(u22.robuxSpentToday))), LocalizationService.RobloxLocaleId)
            v1.LIMIT = NumberLocalization.localize(string.format("%.0f", (math.floor(u22.limitSettings.dailyLimit))), LocalizationService.RobloxLocaleId)
        end

        v5.usage = v1
        local u97 = useLocalization(v5)
        local menuItem = u97.menuItem
        local v6 = {u22, u97, menuItem}

        return {
            item = React.useMemo(
                function() -- Line: 78; upvalues: u22 (val), IconName (upval), u97 (val), menuItem (val)
                    local v1 = nil

                    if u22 ~= nil then
                        local additionalUsageEnabled = false

                        if 100 <= u22.freeTrialPctUsed then
                            additionalUsageEnabled = u22.limitSettings.additionalUsageEnabled
                        end

                        v1 = {
                            type = "Badge",
                            icon = if not additionalUsageEnabled then nil else IconName.Robux,
                            text = u97.usage or "",
                        }
                    end

                    return {id = "creator-credit-ai-usage", text = menuItem, trailing = v1}
                end,
                v6
            ),
            activate = v3,
        }
    end,
}