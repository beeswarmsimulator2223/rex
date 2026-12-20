-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountUpgrade.AccountUpgrade.Hooks.useMarketingConsent
-- Decompile time: 110.68 ms

local AccountUpgrade = script:FindFirstAncestor("AccountUpgrade")
local Parent = AccountUpgrade.Parent
local React = require(Parent.React)
local Promise = require(Parent.Promise)
local LegallySensitiveContent = require(Parent.LegallySensitiveContent)
local AccountUpgradeAnalytics = require(AccountUpgrade.Analytics.AccountUpgradeAnalytics)

require(AccountUpgrade.AccountUpgradeFlow)
require(AccountUpgrade.AccountUpgradeSurface)
require(AccountUpgrade.FlowSpec)

local MarketingConsentOptInMethod = require(AccountUpgrade.MarketingConsentOptInMethod)
local getMarketingConsentOptInMethod = require(AccountUpgrade.Eligibility.getMarketingConsentOptInMethod)
local sendMarketingConsent = require(AccountUpgrade.Utils.sendMarketingConsent)
local FIntAccountUpgradeMarketingConsentMinimumAge = require(AccountUpgrade.Flags.FIntAccountUpgradeMarketingConsentMinimumAge)
local ConsentName = LegallySensitiveContent.ConsentName

local function noop() -- Line: 44
end

return function(a1)
    -- Line: 46
    -- upvalues: LegallySensitiveContent (val), ConsentName (val), React (val), Promise (val)
    -- upvalues: getMarketingConsentOptInMethod (val), MarketingConsentOptInMethod (val)
    -- upvalues: FIntAccountUpgradeMarketingConsentMinimumAge (val), AccountUpgradeAnalytics (val)
    -- upvalues: sendMarketingConsent (val), noop (val)
    -- types: a1: table
    local v1
    local flow = a1.flow
    local surface = a1.surface
    local birthday = a1.birthday
    local u7 = a1.spec.showsMarketingConsent == true
    local v2, v3 = LegallySensitiveContent.useLegallySensitiveContentAndActions(ConsentName.allowMarketingEmailCheckboxAccountUpgrade, "email-marketing-checkbox-during-account-upgrade")
    _, v1 = LegallySensitiveContent.useLegallySensitiveContentAndActions(ConsentName.allowMarketingEmailAutoOptInAccountUpgrade, "email-marketing-auto-opt-in-during-account-upgrade")
    local u25 = React.useRef(v3)
    u25.current = v3
    local u29 = React.useRef(v1)
    u29.current = v1
    local v4, u34 = React.useState(nil)
    local v5 = {u7}

    React.useEffect(
        function()
            -- Line: 69
            -- upvalues: u7 (val), Promise (upval), getMarketingConsentOptInMethod (upval), u34 (val)
            -- upvalues: MarketingConsentOptInMethod (upval)
            if not u7 then
                return nil
            end

            local v1 = getMarketingConsentOptInMethod
            local u10 = (Promise.try(v1)):andThen(
                u34,
                function() -- Line: 73; upvalues: u34 (upval), MarketingConsentOptInMethod (upval)
                    u34(MarketingConsentOptInMethod.None)
                end
            )

            return function() -- Line: 76; upvalues: u10 (val)
                u10:cancel()
            end
        end,
        v5
    )

    local u46 = u7

    if u46 then
        u46 = v4 == MarketingConsentOptInMethod.AutoOptIn
    end

    local v6 = false

    if birthday ~= nil then
        v6 = (birthday:GetAgeInYears()) < FIntAccountUpgradeMarketingConsentMinimumAge
    end

    local u59 = false

    if birthday ~= nil then
        u59 = not v6
    end

    local consent = v2.wordsOfConsent.consent
    local u77 = u7

    if u77 then
        u77 = false

        if v4 == MarketingConsentOptInMethod.Checkbox then
            u77 = false

            if consent ~= nil then
                u77 = consent ~= ""
            end
        end
    end

    local u82 = u77

    if u82 then
        u82 = not v6
    end

    local u86, u87 = React.useState(false)

    if not u82 and u86 then
        u87(false)
    end

    local v7 = {u77, flow, surface}
    React.useEffect(
        function() -- Line: 100; upvalues: u77 (val), AccountUpgradeAnalytics (upval), flow (val), surface (val)
            if u77 then
                AccountUpgradeAnalytics.reportMarketingConsentShown(flow, surface, false)
            end
        end,
        v7
    )

    v7 = {u82, u86, flow, surface}
    local v8 = {u59, u46, u77, u86, flow, surface}

    return {
        text = if not u77 then nil else consent,
        isChecked = u82 and u86,
        isDisabled = u77 and not u82,
        onToggled = React.useCallback(
            function()
                -- Line: 106
                -- upvalues: u82 (val), u86 (val), u87 (val), AccountUpgradeAnalytics (upval), flow (val), surface (val)
                if not u82 then
                    return
                end

                local v1 = not u86
                u87(v1)
                AccountUpgradeAnalytics.reportMarketingConsentToggled(flow, surface, v1)
            end,
            v7
        ),
        submit = React.useCallback(
            function()
                -- Line: 116
                -- upvalues: Promise (upval), u59 (val), u46 (val), sendMarketingConsent (upval), u29 (val), flow (val)
                -- upvalues: surface (val), AccountUpgradeAnalytics (upval), u77 (val), u86 (val), u25 (val)
                -- upvalues: noop (upval)
                (Promise.try(function()
                    -- Line: 118
                    -- upvalues: u59 (upval), u46 (upval), sendMarketingConsent (upval), u29 (upval), flow (upval)
                    -- upvalues: surface (upval), AccountUpgradeAnalytics (upval), u77 (upval), u86 (upval), u25 (upval)
                    if not u59 then
                        return
                    end

                    if u46 then
                        sendMarketingConsent(u29.current.getBase64EncodedAuditHeader, flow, surface)
                        AccountUpgradeAnalytics.reportMarketingConsentAutoOptIn(flow, surface)

                        return
                    end

                    if u77 then
                        if u86 then
                            sendMarketingConsent(u25.current.getBase64EncodedAuditHeader, flow, surface)
                        end

                        AccountUpgradeAnalytics.reportMarketingConsentSubmitted(flow, surface, u86)
                    end
                end)):catch(noop)
            end,
            v8
        ),
    }
end