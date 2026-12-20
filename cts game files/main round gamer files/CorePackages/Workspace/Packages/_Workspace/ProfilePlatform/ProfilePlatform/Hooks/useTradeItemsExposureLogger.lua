-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Hooks.useTradeItemsExposureLogger
-- Decompile time: 2.34 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local Enums = require(ProfilePlatform.Common.Enums)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local useHasPaidTradingAccess = require(ProfilePlatform.Hooks.useHasPaidTradingAccess)
local logTradeItemsExposureIfEligible = require(ProfilePlatform.Utils.logTradeItemsExposureIfEligible)

return function()
    -- Line: 12
    -- upvalues: useProfileWrapperContext (val), Enums (val), useLocalUserId (val), useHasPaidTradingAccess (val)
    -- upvalues: React (val), logTradeItemsExposureIfEligible (val)
    local v1 = useProfileWrapperContext()
    local profileId = v1.profileId
    local u8 = v1.profileType == Enums.ProfileTypes.User
    local u13 = tostring((useLocalUserId()))
    local u16 = useHasPaidTradingAccess(u13)
    local u24 = useHasPaidTradingAccess(if not u8 then nil else profileId)

    return React.useCallback(
        function()
            -- Line: 21
            -- upvalues: u8 (val), logTradeItemsExposureIfEligible (upval), profileId (val), u13 (val), u16 (val)
            -- upvalues: u24 (val)
            if not u8 then
                return
            end

            logTradeItemsExposureIfEligible({
                profileId = tostring(profileId),
                localUserId = u13,
                localHasPaidTradingAccess = u16,
                otherHasPaidTradingAccess = u24,
            })
        end,
        {profileId, u13, u16, u24, u8}
    )
end