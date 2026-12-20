-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Thunks.HandleAuthTicket
-- Decompile time: 6.79 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local GuiService = game:GetService("GuiService")
local NotificationType = require(Parent.RobloxAppEnums).NotificationType
local Promise = require(Parent.Promise)
local ExperienceService = require(Parent.ExperienceService).ExperienceService
local GameParams = require(Parent.ExperienceService).GameParams
local SharedFlags = require(Parent.SharedFlags)
local FFlagEnableLuaAccountSwitch = SharedFlags.FFlagEnableLuaAccountSwitch
local FFlagLuaEnableLoginAndSignupDifferentiatedStatusValues = SharedFlags.FFlagLuaEnableLoginAndSignupDifferentiatedStatusValues
local FFlagGameJoinRatingContextParams = SharedFlags.FFlagGameJoinRatingContextParams
local AppStorageUtilities = require(AuthCommon.Utils.AppStorageUtilities)
local User = require(AuthCommon.Thunks.User)
local AccountSwitcherConstants = require(AuthCommon.Common.AccountSwitcherConstants)
local RedeemAuthenticationTicket = require(AuthCommon.Http.Requests.RedeemAuthenticationTicket)

local function castStringToInferredType(a1) -- Line: 22; types: a1: string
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

local function parsePlaceLauncherUrl(a1) -- Line: 41; types: a1: string?
    if a1 and a1 ~= "" then
        local v1, v2, v3
        local v4 = a1:gsub(
            "%%(%x%x)",
            function(a1) -- Line: 47
                return (string.char((tonumber(a1, 16))))
            end
        )
        local v5 = {}
        _, v3 = string.find(v4, "?")

        if not v3 then
            return v5
        end

        for i in string.gmatch(string.sub(v4, v3 + 1), "[^&]+") do
            v1, v2 = string.match(i, "([^=]+)=?(.*)")

            if v1 then
                v5[v1] = v2
            end
        end

        return v5
    end

    return {}
end

return function(a1, a2, a3, a4, a5)
    -- Line: 72
    -- upvalues: RedeemAuthenticationTicket (val), parsePlaceLauncherUrl (val), FFlagGameJoinRatingContextParams (val)
    -- upvalues: GameParams (val), AppStorageUtilities (val), User (val), FFlagEnableLuaAccountSwitch (val)
    -- upvalues: Promise (val), FFlagLuaEnableLoginAndSignupDifferentiatedStatusValues (val)
    -- upvalues: AccountSwitcherConstants (val), GuiService (val), NotificationType (val), ExperienceService (val)
    return ((RedeemAuthenticationTicket(a1, a2)):andThen(
        function(a1)
            -- Line: 74
            -- upvalues: parsePlaceLauncherUrl (upval), a3 (val), FFlagGameJoinRatingContextParams (upval)
            -- upvalues: GameParams (upval), AppStorageUtilities (upval), User (upval)
            -- upvalues: FFlagEnableLuaAccountSwitch (upval), Promise (upval), a5 (val)
            -- upvalues: FFlagLuaEnableLoginAndSignupDifferentiatedStatusValues (upval)
            -- upvalues: AccountSwitcherConstants (upval), GuiService (upval), NotificationType (upval), a4 (val)
            -- upvalues: ExperienceService (upval)
            local v1, v2
            local u86 = parsePlaceLauncherUrl(a3)

            if FFlagGameJoinRatingContextParams or game:GetEngineFeature("ExperienceJoinLaunchContext") then
                u86.showedMaturityRating = nil
                u86.universeId = nil
            end

            local v3 = tonumber(u86.placeId)

            if not v3 then
                return Promise.resolve()
            end

            local u81 = GameParams.fromPlaceId(v3)

            for k, v in pairs(u86) do
                if k ~= "placeId" then
                    v1 = tonumber(v)
                    v2 = if not v1 then
                        if v ~= "true" then if v ~= "false" then v else false else true
                    else
                        v1
                    u81[k] = v2
                end
            end

            local v4 = AppStorageUtilities.getAccountBlob()
            local v5 = User.fromLocalStorage().userId ~= -1

            if not FFlagEnableLuaAccountSwitch then
                return (Promise.resolve((a4()))):andThen(function()
                    -- Line: 109
                    -- upvalues: ExperienceService (upval), u81 (val)
                    ExperienceService:LaunchExperience(u81, "AuthTicket", nil)
                end)
            end

            if not v5 and v4 == "" then
                return (Promise.resolve((a4()))):andThen(function()
                    -- Line: 109
                    -- upvalues: ExperienceService (upval), u81 (val)
                    ExperienceService:LaunchExperience(u81, "AuthTicket", nil)
                end)
            end

            ;(Promise.resolve((a5()))):andThen(
                function()
                    -- Line: 95
                    -- upvalues: FFlagLuaEnableLoginAndSignupDifferentiatedStatusValues (upval)
                    -- upvalues: AccountSwitcherConstants (upval), AppStorageUtilities (upval), a1 (val), u86 (val)
                    -- upvalues: GuiService (upval), NotificationType (upval)
                    local AccountSwitcherSwitchedFromLoginStatus = if not FFlagLuaEnableLoginAndSignupDifferentiatedStatusValues then
                        AccountSwitcherConstants.AccountSwitcherSwitchedStatus
                    else
                        AccountSwitcherConstants.AccountSwitcherSwitchedFromLoginStatus
                    AppStorageUtilities.setAccountSwitchStatus(AccountSwitcherSwitchedFromLoginStatus)
                    AppStorageUtilities.setAccountBlob(a1.responseBody.accountBlob)
                    AppStorageUtilities.setAccountSwitchStartupQueryParams(u86)
                    AppStorageUtilities.flush()
                    GuiService:BroadcastNotification("", NotificationType.DID_SWITCH_ACCOUNT)
                end,
                function(a1) -- Line: 105
                    print("error: ", a1)
                end
            )

            return Promise.resolve()
        end,
        function(a1) -- Line: 116; upvalues: Promise (upval)
            return Promise.reject(a1)
        end
    ))
end