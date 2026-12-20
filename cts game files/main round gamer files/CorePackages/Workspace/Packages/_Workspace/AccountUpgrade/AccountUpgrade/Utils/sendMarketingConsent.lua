-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountUpgrade.AccountUpgrade.Utils.sendMarketingConsent
-- Decompile time: 25.03 ms

local AccountUpgrade = script:FindFirstAncestor("AccountUpgrade")
local Parent = AccountUpgrade.Parent
local Promise = require(Parent.Promise)
local LegallySensitiveContent = require(Parent.LegallySensitiveContent)
local AccountUpgradeAnalytics = require(AccountUpgrade.Analytics.AccountUpgradeAnalytics)

require(AccountUpgrade.AccountUpgradeFlow)
require(AccountUpgrade.AccountUpgradeSurface)

local FIntAccountUpgradeMarketingConsentWriteDelayMs = require(AccountUpgrade.Flags.FIntAccountUpgradeMarketingConsentWriteDelayMs)
local UserSetting = LegallySensitiveContent.UserSetting
local u27 = {channelSettings = {{channelName = "Email", setting = "Enabled"}}}

local function noop() -- Line: 27
end

local function getStatusCode(a1) -- Line: 29
    if type(a1) == "table" then
        return a1.statusCode
    end

    return nil
end

local function getErrorMessage(a1) -- Line: 33
    if type(a1) == "table" and type(a1.message) == "string" then
        return a1.message
    end

    return (tostring(a1))
end

local function waitForWriteDelay()
    -- Line: 41
    -- upvalues: FIntAccountUpgradeMarketingConsentWriteDelayMs (val), Promise (val)
    if FIntAccountUpgradeMarketingConsentWriteDelayMs <= 0 then
        return Promise.resolve()
    end

    return Promise.delay(FIntAccountUpgradeMarketingConsentWriteDelayMs / 1000)
end

return function(a1, a2, a3)
    -- Line: 52
    -- upvalues: Promise (val), FIntAccountUpgradeMarketingConsentWriteDelayMs (val), LegallySensitiveContent (val)
    -- upvalues: UserSetting (val), u27 (val), AccountUpgradeAnalytics (val), noop (val)
    -- types: a1: function
    ((Promise.try(function()
        -- Line: 57
        -- upvalues: a1 (val), FIntAccountUpgradeMarketingConsentWriteDelayMs (upval), Promise (upval)
        -- upvalues: LegallySensitiveContent (upval), UserSetting (upval), u27 (upval)
        local u1 = a1()
        return (if not (FIntAccountUpgradeMarketingConsentWriteDelayMs <= 0) then Promise.delay(FIntAccountUpgradeMarketingConsentWriteDelayMs / 1000) else Promise.resolve()):andThen(function()
            -- Line: 59
            -- upvalues: LegallySensitiveContent (upval), UserSetting (upval), u27 (upval), u1 (val)
            return LegallySensitiveContent.updateUserSettingV2(UserSetting.allowPromotionalOffersNotifications, u27, u1)
        end)
    end)):andThen(
        function() -- Line: 67; upvalues: AccountUpgradeAnalytics (upval), a2 (val), a3 (val)
            AccountUpgradeAnalytics.reportMarketingConsentWriteSucceeded(a2, a3)
        end,
        function(a1) -- Line: 69; upvalues: AccountUpgradeAnalytics (upval), a2 (val), a3 (val)
            warn((("AccountUpgrade: marketing consent write failed, %*"):format(if type(a1) ~= "table" then tostring(a1) else if type(a1.message) ~= "string" then tostring(a1) else a1.message)))
            AccountUpgradeAnalytics.reportMarketingConsentWriteFailed(a2, a3, if type(a1) ~= "table" then nil else a1.statusCode)
        end
    )):catch(noop)
end