-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Storage.MomentsDraftStorage
-- Decompile time: 4.41 ms

local HttpService = game:GetService("HttpService")
local AppStorageService = game:GetService("AppStorageService")
local Players = game:GetService("Players")
local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent

require(Parent.MomentsTypes)

local MomentsDraftSerializer = require(MomentsCreation.Utils.MomentsDraftSerializer)
local getLocalUserId = require(MomentsCreation.Utils.getLocalUserId)
local FailureReason = require(MomentsCreation.Enums.FailureReason)
local u43 = require(Parent.Loggers).Logger:new("Moments.DraftStorage")
local u53 = game:DefineFastInt("MomentDraftTTLDays", 14) * 24 * 60 * 60 * 1000

return {
    save = function(a1)
        -- Line: 47
        -- upvalues: getLocalUserId (val), Players (val), u43 (val), MomentsDraftSerializer (val)
        -- upvalues: AppStorageService (val), HttpService (val)
        -- types: a1: table
        local v1 = getLocalUserId(Players)

        if v1 == nil then
            u43:debug("event=save_skipped reason=no_local_player")
            return false
        end

        local u10 = {
            userId = v1,
            captureRef = a1.captureRef,
            description = a1.description,
            commentsEnabled = a1.commentsEnabled,
            edits = a1.edits,
        }
        u10.lastSaveTime = DateTime.now().UnixTimestampMillis
        local success, err = pcall(function()
            -- Line: 64
            -- upvalues: MomentsDraftSerializer (upval), u10 (val), AppStorageService (upval), HttpService (upval)
            local v1 = MomentsDraftSerializer.serialize(u10)
            AppStorageService:SetItem("MomentsDraftStorage", (HttpService:JSONEncode(v1)))
            AppStorageService:Flush()
        end)

        if not success then
            u43:error("event=save_failed reason=app_storage_write_error error={}", (tostring(err)))
        end

        return success
    end,
    load = function()
        -- Line: 84
        -- upvalues: getLocalUserId (val), Players (val), u43 (val), AppStorageService (val), HttpService (val)
        -- upvalues: FailureReason (val), MomentsDraftSerializer (val), u53 (val)
        local v1 = getLocalUserId(Players)

        if v1 == nil then
            u43:debug("event=load_failed reason=no_local_player")
            return nil, nil
        end

        local success, err = pcall(function() -- Line: 91; upvalues: AppStorageService (upval)
            return AppStorageService:GetItem("MomentsDraftStorage")
        end)

        if not success then
            u43:debug("event=load_failed reason=app_storage_read_error")
            return nil, nil
        end

        if err ~= nil and err ~= "" then
            local success_2, err_2 = pcall(function() -- Line: 105; upvalues: HttpService (upval), err (val)
                return HttpService:JSONDecode(err)
            end)

            if success_2 and type(err_2) == "table" then
                local v2 = MomentsDraftSerializer.deserialize(err_2)

                if v2 == nil then
                    pcall(function() -- Line: 78; upvalues: AppStorageService (upval)
                        AppStorageService:SetItem("MomentsDraftStorage", "")
                        AppStorageService:Flush()
                    end)
                    return nil, FailureReason.CorruptShape
                end

                if v2.userId ~= v1 then
                    pcall(function() -- Line: 78; upvalues: AppStorageService (upval)
                        AppStorageService:SetItem("MomentsDraftStorage", "")
                        AppStorageService:Flush()
                    end)
                    return nil, FailureReason.WrongUser
                end

                if not (u53 < DateTime.now().UnixTimestampMillis - v2.lastSaveTime) then
                    return v2, nil
                end

                pcall(function() -- Line: 78; upvalues: AppStorageService (upval)
                    AppStorageService:SetItem("MomentsDraftStorage", "")
                    AppStorageService:Flush()
                end)

                return nil, FailureReason.ExpiredDraft
            end

            pcall(function() -- Line: 78; upvalues: AppStorageService (upval)
                AppStorageService:SetItem("MomentsDraftStorage", "")
                AppStorageService:Flush()
            end)

            return nil, FailureReason.CorruptShape
        end

        return nil, nil
    end,
    clear = function() -- Line: 77; upvalues: AppStorageService (val)
        pcall(function() -- Line: 78; upvalues: AppStorageService (upval)
            AppStorageService:SetItem("MomentsDraftStorage", "")
            AppStorageService:Flush()
        end)
    end,
}