-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Lib.SafeAppStorageService
-- Decompile time: 1.34 ms

local AppStorageService = game:GetService("AppStorageService")
local u7 = _G.__DEV__ or false
local u8 = {}

return {
    getItem = function(a1, a2)
        -- Line: 25
        -- upvalues: u7 (val), u8 (ref), AppStorageService (val)
        -- types: a1: string, a2: boolean?
        if not u7 and not a2 then
            local success, err = pcall(function() -- Line: 30; upvalues: AppStorageService (upval), a1 (val)
                return AppStorageService:GetItem(a1)
            end)

            if success then
                return err
            end

            return u8[a1] or ""
        end

        return u8[a1] or ""
    end,
    setItem = function(a1, a2, a3)
        -- Line: 42
        -- upvalues: u7 (val), u8 (ref), AppStorageService (val)
        -- types: a1: string, a2: string, a3: boolean?
        if not u7 and not a3 then
            if not pcall(function() -- Line: 48; upvalues: AppStorageService (upval), a1 (val), a2 (val)
                AppStorageService:SetItem(a1, a2)
            end) then
                u8[a1] = a2
            end

            return
        end

        u8[a1] = a2
    end,
    flush = function() -- Line: 56; upvalues: AppStorageService (val)
        pcall(function() -- Line: 57; upvalues: AppStorageService (upval)
            AppStorageService:Flush()
        end)
    end,
    _resetMemStorageForTesting = function(a1) -- Line: 20; upvalues: u8 (ref); types: a1: table?
        u8 = a1 or {}
    end,
}