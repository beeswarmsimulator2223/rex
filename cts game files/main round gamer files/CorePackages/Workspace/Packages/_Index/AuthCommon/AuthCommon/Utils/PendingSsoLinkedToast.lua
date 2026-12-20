-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Utils.PendingSsoLinkedToast
-- Decompile time: 11.24 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local HttpService = game:GetService("HttpService")
local AppStorageUtilities = require(AuthCommon.Utils.AppStorageUtilities)
local u14 = {google = true, apple = true}

local function isStringKeyed(a1) -- Line: 23; types: a1: table
    for i in a1 do
        if type(i) ~= "string" then
            return false
        end
    end

    return true
end

local function readMetadataMap() -- Line: 33; upvalues: AppStorageUtilities (val), HttpService (val)
    local success, err = pcall(function() -- Line: 34; upvalues: AppStorageUtilities (upval), HttpService (upval)
        local v1 = AppStorageUtilities.getAccountSwitcherMetadataMap()

        if v1 ~= nil and v1 ~= "" then
            return HttpService:JSONDecode(v1)
        end

        return {}
    end)

    if success and type(err) == "table" then
        for i in err do
            if type(i) ~= "string" then
                if false then
                    return err
                end

                return nil
            end
        end

        if true then
            return err
        end
    end

    return nil
end

local function writeMetadataMap(a1)
    -- Line: 48
    -- upvalues: AppStorageUtilities (val), HttpService (val)
    -- types: a1: table
    pcall(function() -- Line: 49; upvalues: AppStorageUtilities (upval), a1 (val), HttpService (upval)
        AppStorageUtilities.setAccountSwitcherMetadataMap(if next(a1) ~= nil then HttpService:JSONEncode(a1) else "")
        AppStorageUtilities.flush()
    end)
end

local function toFreshProvider(a1) -- Line: 75; upvalues: u14 (val)
    if type(a1) ~= "table" then
        return nil
    end

    local provider = a1.provider
    local queuedAt = a1.queuedAt

    if type(provider) == "string" and u14[provider] and type(queuedAt) == "number" then
        local v1 = os.time() - queuedAt

        if not (v1 < 0) and not (v1 > 600) then
            return provider
        end

        return nil
    end

    return nil
end

return {
    queue = function(a1) -- Line: 57; upvalues: AppStorageUtilities (val), HttpService (val); types: a1: string
        local u26
        local success, err = pcall(function() -- Line: 34; upvalues: AppStorageUtilities (upval), HttpService (upval)
            local v1 = AppStorageUtilities.getAccountSwitcherMetadataMap()

            if v1 ~= nil and v1 ~= "" then
                return HttpService:JSONDecode(v1)
            end

            return {}
        end)

        if not success or type(err) ~= "table" then
            u26 = nil
        else
            for i in err do
                if type(i) ~= "string" then
                    u26 = nil

                    if u26 == nil then
                        return
                    end

                    u26.PendingSsoLinkedToast = {provider = a1, queuedAt = os.time()}
                    pcall(function()
                        -- Line: 49
                        -- upvalues: AppStorageUtilities (upval), u26 (val), HttpService (upval)
                        AppStorageUtilities.setAccountSwitcherMetadataMap(if next(u26) ~= nil then HttpService:JSONEncode(u26) else "")
                        AppStorageUtilities.flush()
                    end)

                    return
                end
            end

            u26 = err
        end

        if u26 == nil then
            return
        end

        u26.PendingSsoLinkedToast = {provider = a1, queuedAt = os.time()}
        pcall(function() -- Line: 49; upvalues: AppStorageUtilities (upval), u26 (val), HttpService (upval)
            AppStorageUtilities.setAccountSwitcherMetadataMap(if next(u26) ~= nil then HttpService:JSONEncode(u26) else "")
            AppStorageUtilities.flush()
        end)
    end,
    clear = function() -- Line: 66; upvalues: AppStorageUtilities (val), HttpService (val)
        local u25
        local success, err = pcall(function() -- Line: 34; upvalues: AppStorageUtilities (upval), HttpService (upval)
            local v1 = AppStorageUtilities.getAccountSwitcherMetadataMap()

            if v1 ~= nil and v1 ~= "" then
                return HttpService:JSONDecode(v1)
            end

            return {}
        end)

        if not success or type(err) ~= "table" then
            u25 = nil
        else
            for i in err do
                if type(i) ~= "string" then
                    u25 = nil

                    if u25 ~= nil and u25.PendingSsoLinkedToast ~= nil then
                        u25.PendingSsoLinkedToast = nil
                        pcall(function()
                            -- Line: 49
                            -- upvalues: AppStorageUtilities (upval), u25 (val), HttpService (upval)
                            AppStorageUtilities.setAccountSwitcherMetadataMap(if next(u25) ~= nil then HttpService:JSONEncode(u25) else "")
                            AppStorageUtilities.flush()
                        end)

                        return
                    end

                    return
                end
            end

            u25 = err
        end

        if u25 ~= nil and u25.PendingSsoLinkedToast ~= nil then
            u25.PendingSsoLinkedToast = nil
            pcall(function() -- Line: 49; upvalues: AppStorageUtilities (upval), u25 (val), HttpService (upval)
                AppStorageUtilities.setAccountSwitcherMetadataMap(if next(u25) ~= nil then HttpService:JSONEncode(u25) else "")
                AppStorageUtilities.flush()
            end)
        end
    end,
    consume = function() -- Line: 92; upvalues: AppStorageUtilities (val), HttpService (val), u14 (val)
        local PendingSsoLinkedToast, err_2, provider, queuedAt, success_2, u56, v1, v2
        local success, err = pcall(function() -- Line: 34; upvalues: AppStorageUtilities (upval), HttpService (upval)
            local v1 = AppStorageUtilities.getAccountSwitcherMetadataMap()

            if v1 ~= nil and v1 ~= "" then
                return HttpService:JSONDecode(v1)
            end

            return {}
        end)

        if not success or type(err) ~= "table" then
            v1 = nil
        else
            v2 = nil

            for i in err, v2 do
                if type(i) ~= "string" then
                    v1 = nil

                    if (if not v1 then nil else v1.PendingSsoLinkedToast) == nil then
                        return nil
                    end

                    success_2, err_2 = pcall(function()
                        -- Line: 34
                        -- upvalues: AppStorageUtilities (upval), HttpService (upval)
                        local v1 = AppStorageUtilities.getAccountSwitcherMetadataMap()

                        if v1 ~= nil and v1 ~= "" then
                            return HttpService:JSONDecode(v1)
                        end

                        return {}
                    end)

                    if not success_2 or type(err_2) ~= "table" then
                        u56 = nil
                    else
                        for j in err_2 do
                            if type(j) ~= "string" then
                                u56 = nil

                                if u56 ~= nil and u56.PendingSsoLinkedToast ~= nil then
                                    u56.PendingSsoLinkedToast = nil
                                    pcall(function()
                                        -- Line: 49
                                        -- upvalues: AppStorageUtilities (upval), u56 (val), HttpService (upval)
                                        AppStorageUtilities.setAccountSwitcherMetadataMap(if next(u56) ~= nil then HttpService:JSONEncode(u56) else "")
                                        AppStorageUtilities.flush()
                                    end)
                                end

                                if type(PendingSsoLinkedToast) ~= "table" then
                                    return nil
                                end

                                provider = PendingSsoLinkedToast.provider
                                queuedAt = PendingSsoLinkedToast.queuedAt

                                if type(provider) == "string"
                                    and u14[provider]
                                    and type(queuedAt) == "number" then
                                    v2 = os.time() - queuedAt

                                    if not (v2 < 0) and not (v2 > 600) then
                                        return provider
                                    end

                                    return nil
                                end

                                return nil
                            end
                        end

                        u56 = err_2
                    end

                    if u56 ~= nil and u56.PendingSsoLinkedToast ~= nil then
                        u56.PendingSsoLinkedToast = nil
                        pcall(function()
                            -- Line: 49
                            -- upvalues: AppStorageUtilities (upval), u56 (val), HttpService (upval)
                            AppStorageUtilities.setAccountSwitcherMetadataMap(if next(u56) ~= nil then HttpService:JSONEncode(u56) else "")
                            AppStorageUtilities.flush()
                        end)
                    end

                    if type(PendingSsoLinkedToast) ~= "table" then
                        return nil
                    end

                    provider = PendingSsoLinkedToast.provider
                    queuedAt = PendingSsoLinkedToast.queuedAt

                    if type(provider) == "string"
                        and u14[provider]
                        and type(queuedAt) == "number" then
                        v2 = os.time() - queuedAt

                        if not (v2 < 0) and not (v2 > 600) then
                            return provider
                        end

                        return nil
                    end

                    return nil
                end
            end

            v1 = err
        end

        if (if not v1 then nil else v1.PendingSsoLinkedToast) == nil then
            return nil
        end

        success_2, err_2 = pcall(function() -- Line: 34; upvalues: AppStorageUtilities (upval), HttpService (upval)
            local v1 = AppStorageUtilities.getAccountSwitcherMetadataMap()

            if v1 ~= nil and v1 ~= "" then
                return HttpService:JSONDecode(v1)
            end

            return {}
        end)

        if not success_2 or type(err_2) ~= "table" then
            u56 = nil
        else
            for k in err_2 do
                if type(k) ~= "string" then
                    u56 = nil

                    if u56 ~= nil and u56.PendingSsoLinkedToast ~= nil then
                        u56.PendingSsoLinkedToast = nil
                        pcall(function()
                            -- Line: 49
                            -- upvalues: AppStorageUtilities (upval), u56 (val), HttpService (upval)
                            AppStorageUtilities.setAccountSwitcherMetadataMap(if next(u56) ~= nil then HttpService:JSONEncode(u56) else "")
                            AppStorageUtilities.flush()
                        end)
                    end

                    if type(PendingSsoLinkedToast) ~= "table" then
                        return nil
                    end

                    provider = PendingSsoLinkedToast.provider
                    queuedAt = PendingSsoLinkedToast.queuedAt

                    if type(provider) == "string"
                        and u14[provider]
                        and type(queuedAt) == "number" then
                        v2 = os.time() - queuedAt

                        if not (v2 < 0) and not (v2 > 600) then
                            return provider
                        end

                        return nil
                    end

                    return nil
                end
            end

            u56 = err_2
        end

        if u56 ~= nil and u56.PendingSsoLinkedToast ~= nil then
            u56.PendingSsoLinkedToast = nil
            pcall(function() -- Line: 49; upvalues: AppStorageUtilities (upval), u56 (val), HttpService (upval)
                AppStorageUtilities.setAccountSwitcherMetadataMap(if next(u56) ~= nil then HttpService:JSONEncode(u56) else "")
                AppStorageUtilities.flush()
            end)
        end

        if type(PendingSsoLinkedToast) ~= "table" then
            return nil
        end

        provider = PendingSsoLinkedToast.provider
        queuedAt = PendingSsoLinkedToast.queuedAt

        if type(provider) == "string" and u14[provider] and type(queuedAt) == "number" then
            v2 = os.time() - queuedAt

            if not (v2 < 0) and not (v2 > 600) then
                return provider
            end

            return nil
        end

        return nil
    end,
}