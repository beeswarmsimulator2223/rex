-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Utils.AppStorageUtilities
-- Decompile time: 13.53 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local AuthLocalStorageKeys = require(AuthCommon.Enums.AuthLocalStorageKeys)
local AppStorageService = game:GetService("AppStorageService")
local HttpService = game:GetService("HttpService")
local GetFFlagEnableMultiPageSignup = require(Parent.SharedFlags).GetFFlagEnableMultiPageSignup

require(AuthCommon.Utils.PreviousAccountEntry)

local GameParams = (require(Parent.ExperienceService)).GameParams
local u33 = {}

function u33.setRobloxLocaleId(a1) -- Line: 20; upvalues: AppStorageService (val), AuthLocalStorageKeys (val)
    AppStorageService:SetItem(AuthLocalStorageKeys.RobloxLocaleId, a1)
end

function u33.setGameLocaleId(a1) -- Line: 25; upvalues: AppStorageService (val), AuthLocalStorageKeys (val)
    AppStorageService:SetItem(AuthLocalStorageKeys.GameLocaleId, a1)
end

function u33.getAuthenticatedTheme() -- Line: 29; upvalues: AppStorageService (val), AuthLocalStorageKeys (val)
    return AppStorageService:GetItem(AuthLocalStorageKeys.AuthenticatedTheme)
end

function u33.setAuthenticatedTheme(a1) -- Line: 33; upvalues: AppStorageService (val), AuthLocalStorageKeys (val)
    AppStorageService:SetItem(AuthLocalStorageKeys.AuthenticatedTheme, a1)
end

function u33.getAccountBlob() -- Line: 37; upvalues: AppStorageService (val), AuthLocalStorageKeys (val)
    if game:GetEngineFeature("AccountSwitchFeatureEnabled") then
        return AppStorageService:GetItem(AuthLocalStorageKeys.AccountBlob) or ""
    end

    return ""
end

function u33.setAccountBlob(a1) -- Line: 44; upvalues: AppStorageService (val), AuthLocalStorageKeys (val)
    if game:GetEngineFeature("AccountSwitchFeatureEnabled") then
        AppStorageService:SetItem(AuthLocalStorageKeys.AccountBlob, a1 or "")
    end
end

function u33.getDefaultUsername() -- Line: 50; upvalues: AppStorageService (val), AuthLocalStorageKeys (val)
    return AppStorageService:GetItem(AuthLocalStorageKeys.CredentialValue)
end

function u33.getSignupActionRequired() -- Line: 54; upvalues: AppStorageService (val), AuthLocalStorageKeys (val)
    return AppStorageService:GetItem(AuthLocalStorageKeys.SignupActionRequired)
end

function u33.setSignupActionRequired(a1) -- Line: 58; upvalues: AppStorageService (val), AuthLocalStorageKeys (val)
    AppStorageService:SetItem(AuthLocalStorageKeys.SignupActionRequired, a1)
end

function u33.getAccountSwitcherMetadataMap()
    -- Line: 62
    -- upvalues: AppStorageService (val), AuthLocalStorageKeys (val)
    if game:GetEngineFeature("AccountSwitcherMetadataMapKeyAvailable") then
        return AppStorageService:GetItem(AuthLocalStorageKeys.AccountSwitcherMetadataMap) or ""
    end

    return ""
end

function u33.setAccountSwitcherMetadataMap(a1)
    -- Line: 69
    -- upvalues: AppStorageService (val), AuthLocalStorageKeys (val)
    if game:GetEngineFeature("AccountSwitcherMetadataMapKeyAvailable") then
        AppStorageService:SetItem(AuthLocalStorageKeys.AccountSwitcherMetadataMap, a1 or "")
    end
end

function u33.setAccountSwitchStartupQueryParams(a1) -- Line: 75; upvalues: HttpService (val), u33 (val)
    if typeof(a1) == "table" then
        a1 = HttpService:JSONEncode(a1)
    end

    if game:GetEngineFeature("AccountSwitcherMetadataMapKeyAvailable") then
        local v1
        local v2 = u33.getAccountSwitcherMetadataMap()

        if v2 == nil then
            v1 = {AccountSwitchStartupQueryParams = a1}
        elseif v2 ~= "" then
            v1 = HttpService:JSONDecode(v2)
            v1.AccountSwitchStartupQueryParams = a1
        else
            v1 = {AccountSwitchStartupQueryParams = a1}
        end

        u33.setAccountSwitcherMetadataMap(HttpService:JSONEncode(v1))
    end
end

function u33.clearAccountSwitchStartupGameParams() -- Line: 96; upvalues: u33 (val)
    u33.setAccountSwitchStartupQueryParams("")
end

function u33.getAccountSwitchStartupGameParams()
    -- Line: 100
    -- upvalues: u33 (val), HttpService (val), GameParams (val)
    if not game:GetEngineFeature("AccountSwitcherMetadataMapKeyAvailable") then
        return nil
    end

    local v1 = u33.getAccountSwitcherMetadataMap()

    if v1 ~= nil and v1 ~= "" then
        local v2 = HttpService:JSONDecode(v1)

        if v2 ~= nil
            and v2 ~= ""
            and next(v2) ~= nil
            and next(v2) ~= ""
            and v2.AccountSwitchTargetUsername ~= nil then
            local AccountSwitchStartupQueryParams = v2.AccountSwitchStartupQueryParams

            if AccountSwitchStartupQueryParams ~= nil and AccountSwitchStartupQueryParams ~= "" then
                local v3, v4
                local v5 = HttpService:JSONDecode(AccountSwitchStartupQueryParams)

                local function v6(a1) -- Line: 124; types: a1: string
                    local v1 = tonumber(a1)

                    if v1 then
                        return v1
                    end

                    if a1 == "true" then
                        return true
                    end

                    if a1 == "false" then
                        return false
                    end

                    return a1
                end

                local v7 = GameParams.fromParams(v5)

                for k, v in pairs(v5) do
                    v4 = tonumber(v)
                    v3 = if not v4 then
                        if v ~= "true" then if v ~= "false" then v else false else true
                    else
                        v4
                    v7[k] = v3
                end

                return v7
            end

            return nil
        end

        return nil
    end

    return nil
end

function u33.getAccountSwitchTargetUsername() -- Line: 154; upvalues: u33 (val), HttpService (val)
    if not game:GetEngineFeature("AccountSwitcherMetadataMapKeyAvailable") then
        return ""
    end

    local v1 = u33.getAccountSwitcherMetadataMap()

    if v1 ~= nil and v1 ~= "" then
        local v2 = HttpService:JSONDecode(v1)

        if v2 ~= nil
            and v2 ~= ""
            and next(v2) ~= nil
            and next(v2) ~= ""
            and v2.AccountSwitchTargetUsername ~= nil then
            return v2.AccountSwitchTargetUsername
        end

        return ""
    end

    return ""
end

function u33.setAccountSwitchTargetUsername(a1) -- Line: 175; upvalues: u33 (val), HttpService (val)
    if game:GetEngineFeature("AccountSwitcherMetadataMapKeyAvailable") then
        local v1
        local v2 = u33.getAccountSwitcherMetadataMap()

        if v2 == nil then
            v1 = {AccountSwitchTargetUsername = a1}
        elseif v2 ~= "" then
            v1 = HttpService:JSONDecode(v2)
            v1.AccountSwitchTargetUsername = a1
        else
            v1 = {AccountSwitchTargetUsername = a1}
        end

        u33.setAccountSwitcherMetadataMap(HttpService:JSONEncode(v1))
    end
end

function u33.getAccountSwitchStatus() -- Line: 191; upvalues: u33 (val), HttpService (val)
    if not game:GetEngineFeature("AccountSwitcherMetadataMapKeyAvailable") then
        return ""
    end

    local v1 = u33.getAccountSwitcherMetadataMap()

    if v1 ~= nil and v1 ~= "" then
        local v2 = HttpService:JSONDecode(v1)

        if v2 ~= nil
            and v2 ~= ""
            and next(v2) ~= nil
            and next(v2) ~= ""
            and v2.AccountSwitchStatus ~= nil then
            return v2.AccountSwitchStatus
        end

        return ""
    end

    return ""
end

function u33.setAccountSwitchStatus(a1) -- Line: 213; upvalues: u33 (val), HttpService (val)
    if game:GetEngineFeature("AccountSwitcherMetadataMapKeyAvailable") then
        local v1
        local v2 = u33.getAccountSwitcherMetadataMap()

        if v2 == nil then
            v1 = {AccountSwitchStatus = a1}
        elseif v2 ~= "" then
            v1 = HttpService:JSONDecode(v2)
            v1.AccountSwitchStatus = a1
        else
            v1 = {AccountSwitchStatus = a1}
        end

        u33.setAccountSwitcherMetadataMap(HttpService:JSONEncode(v1))
    end
end

function u33.getMultipageSignupMetadataMap()
    -- Line: 229
    -- upvalues: AppStorageService (val), AuthLocalStorageKeys (val)
    return AppStorageService:GetItem(AuthLocalStorageKeys.MultipageSignupMetadataMap) or ""
end

function u33.setMultipageSignupMetadataMap(a1)
    -- Line: 233
    -- upvalues: AppStorageService (val), AuthLocalStorageKeys (val)
    AppStorageService:SetItem(AuthLocalStorageKeys.MultipageSignupMetadataMap, a1 or "")
end

function u33.getIncompleteSignupUserId() -- Line: 237; upvalues: u33 (val), HttpService (val)
    local v1 = u33.getMultipageSignupMetadataMap()

    if v1 ~= nil and v1 ~= "" then
        local v2 = HttpService:JSONDecode(v1)

        if v2 ~= nil
            and v2 ~= ""
            and next(v2) ~= nil
            and next(v2) ~= ""
            and v2.IncompleteSignupUserId ~= nil then
            return v2.IncompleteSignupUserId
        end

        return ""
    end

    return ""
end

function u33.setIncompleteSignupUserId(a1)
    -- Line: 255
    -- upvalues: GetFFlagEnableMultiPageSignup (val), u33 (val), HttpService (val)
    -- types: a1: string
    if GetFFlagEnableMultiPageSignup() then
        local v1
        local v2 = u33.getMultipageSignupMetadataMap()

        if v2 == nil then
            v1 = {IncompleteSignupUserId = a1}
        elseif v2 ~= "" then
            v1 = HttpService:JSONDecode(v2)
            v1.IncompleteSignupUserId = a1
        else
            v1 = {IncompleteSignupUserId = a1}
        end

        u33.setMultipageSignupMetadataMap(HttpService:JSONEncode(v1))
    end
end

function u33.getIncompleteSignupUsername() -- Line: 271; upvalues: u33 (val), HttpService (val)
    local v1 = u33.getMultipageSignupMetadataMap()

    if v1 ~= nil and v1 ~= "" then
        local v2 = HttpService:JSONDecode(v1)

        if v2 ~= nil
            and v2 ~= ""
            and next(v2) ~= nil
            and next(v2) ~= ""
            and v2.IncompleteSignupUsername ~= nil then
            return v2.IncompleteSignupUsername
        end

        return ""
    end

    return ""
end

function u33.setIncompleteSignupUsername(a1)
    -- Line: 289
    -- upvalues: GetFFlagEnableMultiPageSignup (val), u33 (val), HttpService (val)
    -- types: a1: string
    if GetFFlagEnableMultiPageSignup() then
        local v1
        local v2 = u33.getMultipageSignupMetadataMap()

        if v2 == nil then
            v1 = {IncompleteSignupUsername = a1}
        elseif v2 ~= "" then
            v1 = HttpService:JSONDecode(v2)
            v1.IncompleteSignupUsername = a1
        else
            v1 = {IncompleteSignupUsername = a1}
        end

        u33.setMultipageSignupMetadataMap(HttpService:JSONEncode(v1))
    end
end

function getMultiPageSignupKey(a1) -- Line: 305; upvalues: u33 (val), HttpService (val); types: a1: string
    local v1 = u33.getMultipageSignupMetadataMap()

    if v1 ~= nil and v1 ~= "" then
        local v2 = HttpService:JSONDecode(v1)

        if v2 ~= nil
            and v2 ~= ""
            and next(v2) ~= nil
            and next(v2) ~= ""
            and v2[a1] ~= nil then
            return v2[a1]
        end

        return ""
    end

    return ""
end

function setMultiPageSignupKey(a1, a2)
    -- Line: 317
    -- upvalues: u33 (val), HttpService (val)
    -- types: a1: string, a2: string
    if game:GetEngineFeature("MultipageSignupMetadataMapKeyAvailable") then
        local v1
        local v2 = u33.getMultipageSignupMetadataMap()

        if v2 == nil then
            v1 = {[a1] = a2}
        elseif v2 ~= "" then
            v1 = HttpService:JSONDecode(v2)
            v1[a1] = a2
        else
            v1 = {[a1] = a2}
        end

        u33.setMultipageSignupMetadataMap(HttpService:JSONEncode(v1))
    end
end

function u33.getPasskeySignupUsername() -- Line: 333
    return getMultiPageSignupKey("PasskeySignupName")
end

function u33.setPasskeySignupUsername(a1) -- Line: 337; types: a1: string
    setMultiPageSignupKey("PasskeySignupName", a1)
end

function u33.getPreviousAccountsList()
    -- Line: 341
    -- upvalues: AppStorageService (val), AuthLocalStorageKeys (val), HttpService (val)
    if not game:GetEngineFeature("PreviousAccountsListAvailable") then
        return {}
    end

    local v1 = AppStorageService:GetItem(AuthLocalStorageKeys.PreviousAccountsList) or ""

    if v1 == "" then
        return {}
    end

    return (HttpService:JSONDecode(v1))
end

function u33.setPreviousAccountsList(a1)
    -- Line: 355
    -- upvalues: HttpService (val), AppStorageService (val), AuthLocalStorageKeys (val)
    -- types: a1: table
    if game:GetEngineFeature("PreviousAccountsListAvailable") then
        AppStorageService:SetItem(AuthLocalStorageKeys.PreviousAccountsList, (HttpService:JSONEncode(a1)))
        AppStorageService:Flush()
    end
end

function u33.getLastSuccessfulSignInMethod()
    -- Line: 366
    -- upvalues: AppStorageService (val), AuthLocalStorageKeys (val)
    if game:GetEngineFeature("LastSuccessfulSignInMethodKeyAvailable") then
        return AppStorageService:GetItem(AuthLocalStorageKeys.LastSuccessfulSignInMethod)
    end

    return ""
end

function u33.setLastSuccessfulSignInMethod(a1)
    -- Line: 373
    -- upvalues: AppStorageService (val), AuthLocalStorageKeys (val)
    -- types: a1: string
    if game:GetEngineFeature("LastSuccessfulSignInMethodKeyAvailable") then
        AppStorageService:SetItem(AuthLocalStorageKeys.LastSuccessfulSignInMethod, a1)
    end
end

function u33.setDiscoveryClientFallbackCache(a1)
    -- Line: 379
    -- upvalues: AppStorageService (val), AuthLocalStorageKeys (val)
    -- types: a1: string
    if game:GetEngineFeature("UniversalAppDiscoveryClientFallbackCacheStorageKey") then
        AppStorageService:SetItem(AuthLocalStorageKeys.DiscoveryClientFallbackCache, a1)
    end
end

function u33.flush() -- Line: 385; upvalues: AppStorageService (val)
    AppStorageService:Flush()
end

return u33