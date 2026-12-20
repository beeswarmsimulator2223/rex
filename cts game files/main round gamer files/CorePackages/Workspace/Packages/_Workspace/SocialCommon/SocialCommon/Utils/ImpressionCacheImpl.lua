-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon.Utils.ImpressionCacheImpl
-- Decompile time: 12.58 ms

local AppStorageService = game:GetService("AppStorageService")
local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local Parent = (script:FindFirstAncestor("SocialCommon")).Parent
local Cryo = require(Parent.Cryo)

return function(a1)
    -- Line: 23
    -- upvalues: Players (val), AppStorageService (val), HttpService (val), Cryo (val)
    -- types: a1: table
    local isKeyAvailableInEngine = a1.isKeyAvailableInEngine
    local dismissedValue = a1.dismissedValue
    local appStorageKey = a1.appStorageKey
    local PlayersService = a1.PlayersService

    if not PlayersService then
        PlayersService = Players
    end

    local AppStorageService_2 = a1.AppStorageService

    if not AppStorageService_2 then
        AppStorageService_2 = AppStorageService
    end

    local function getLocalUserId() -- Line: 31; upvalues: PlayersService (val)
        local LocalPlayer = PlayersService.LocalPlayer

        if LocalPlayer and LocalPlayer.UserId and 0 < LocalPlayer.UserId then
            return (tostring(LocalPlayer.UserId))
        end

        return nil
    end

    local function updateStoredValue(a1)
        -- Line: 40
        -- upvalues: HttpService (upval), AppStorageService_2 (val), appStorageKey (val)
        -- types: a1: table
        local success, err = pcall(function() -- Line: 41; upvalues: HttpService (upval), a1 (val)
            return HttpService:JSONEncode(a1)
        end)

        if success then
            AppStorageService_2:SetItem(appStorageKey, err)
            AppStorageService_2:Flush()
        end
    end

    local function getStoredValue()
        -- Line: 50
        -- upvalues: AppStorageService_2 (val), appStorageKey (val), HttpService (upval)
        local u5 = (AppStorageService_2:GetItem(appStorageKey)) or ""
        local success, err = pcall(function() -- Line: 53; upvalues: HttpService (upval), u5 (val)
            return HttpService:JSONDecode(u5)
        end)

        if success and type(err) == "table" then
            return err
        end

        return nil
    end

    local function setImpressionCountPerUser(a1, a2)
        -- Line: 60
        -- upvalues: AppStorageService_2 (val), appStorageKey (val), HttpService (upval), Cryo (upval)
        -- types: a1: string, a2: number
        local u7 = (AppStorageService_2:GetItem(appStorageKey)) or ""
        local success, err = pcall(function() -- Line: 53; upvalues: HttpService (upval), u7 (val)
            return HttpService:JSONDecode(u7)
        end)
        local v1 = if not success then nil else if type(err) ~= "table" then nil else err
        local u32 = Cryo.Dictionary.join(
            v1 or {},
            {[a1] = a2}
        )
        local success_2, err_2 = pcall(function() -- Line: 41; upvalues: HttpService (upval), u32 (val)
            return HttpService:JSONEncode(u32)
        end)

        if success_2 then
            AppStorageService_2:SetItem(appStorageKey, err_2)
            AppStorageService_2:Flush()
        end
    end

    local function getImpressionCountPerUser(a1)
        -- Line: 68
        -- upvalues: AppStorageService_2 (val), appStorageKey (val), HttpService (upval)
        -- types: a1: string
        local u6 = (AppStorageService_2:GetItem(appStorageKey)) or ""
        local success, err = pcall(function() -- Line: 53; upvalues: HttpService (upval), u6 (val)
            return HttpService:JSONDecode(u6)
        end)
        local v1 = if not success then nil else if type(err) ~= "table" then nil else err

        return v1 and v1[a1] and tonumber(v1[a1]) or 0
    end

    local function setValue(a1)
        -- Line: 76
        -- upvalues: PlayersService (val), isKeyAvailableInEngine (val), setImpressionCountPerUser (val)
        -- types: a1: number
        local LocalPlayer = PlayersService.LocalPlayer
        local v1 = if not LocalPlayer
            or not LocalPlayer.UserId or not (0 < LocalPlayer.UserId) then
            nil
        else
            tostring(LocalPlayer.UserId)

        if isKeyAvailableInEngine and v1 then
            setImpressionCountPerUser(v1, a1)
        end
    end

    return {
        getValue = function()
            -- Line: 83
            -- upvalues: PlayersService (val), isKeyAvailableInEngine (val), AppStorageService_2 (val)
            -- upvalues: appStorageKey (val), HttpService (upval), dismissedValue (val)
            local LocalPlayer = PlayersService.LocalPlayer
            local v1 = if not LocalPlayer
                or not LocalPlayer.UserId or not (0 < LocalPlayer.UserId) then
                nil
            else
                tostring(LocalPlayer.UserId)

            if isKeyAvailableInEngine and v1 then
                local u17 = (AppStorageService_2:GetItem(appStorageKey)) or ""
                local success, err = pcall(function() -- Line: 53; upvalues: HttpService (upval), u17 (val)
                    return HttpService:JSONDecode(u17)
                end)
                local v2 = if not success then nil else if type(err) ~= "table" then nil else err

                return v2 and v2[v1] and tonumber(v2[v1]) or 0
            end

            return dismissedValue
        end,
        incrementValue = function()
            -- Line: 93
            -- upvalues: PlayersService (val), isKeyAvailableInEngine (val), AppStorageService_2 (val)
            -- upvalues: appStorageKey (val), HttpService (upval), dismissedValue (val), setImpressionCountPerUser (val)
            local v1
            local LocalPlayer = PlayersService.LocalPlayer
            local v2 = if not LocalPlayer
                or not LocalPlayer.UserId or not (0 < LocalPlayer.UserId) then
                nil
            else
                tostring(LocalPlayer.UserId)

            if not isKeyAvailableInEngine or not v2 then
                v1 = dismissedValue
            else
                local u17 = (AppStorageService_2:GetItem(appStorageKey)) or ""
                local success, err = pcall(function() -- Line: 53; upvalues: HttpService (upval), u17 (val)
                    return HttpService:JSONDecode(u17)
                end)
                local v3 = if not success then nil else if type(err) ~= "table" then nil else err
                v1 = v3 and v3[v2] and tonumber(v3[v2]) or 0
            end

            local v4 = v1 + 1
            local LocalPlayer_2 = PlayersService.LocalPlayer
            v1 = if not LocalPlayer_2
                or not LocalPlayer_2.UserId or not (0 < LocalPlayer_2.UserId) then
                nil
            else
                tostring(LocalPlayer_2.UserId)

            if isKeyAvailableInEngine and v1 then
                setImpressionCountPerUser(v1, v4)
            end
        end,
        dismissValue = function()
            -- Line: 97
            -- upvalues: dismissedValue (val), PlayersService (val), isKeyAvailableInEngine (val)
            -- upvalues: setImpressionCountPerUser (val)
            local LocalPlayer = PlayersService.LocalPlayer
            local v1 = if not LocalPlayer
                or not LocalPlayer.UserId or not (0 < LocalPlayer.UserId) then
                nil
            else
                tostring(LocalPlayer.UserId)

            if isKeyAvailableInEngine and v1 then
                setImpressionCountPerUser(v1, dismissedValue)
            end
        end,
    }
end