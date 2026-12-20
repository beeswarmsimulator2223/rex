-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.ProfileActionBar.useDisabledReasonText
-- Decompile time: 1.96 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local Enums = require(ProfilePlatform.Common.Enums)
local u19 = {}
u19[Enums.DisabledReasons.BannedFromCommunity] = TextKeys.BannedFromGroup
u19[Enums.DisabledReasons.CommunityIsClosed] = TextKeys.GroupClosed
u19[Enums.DisabledReasons.MaxCommunitiesJoined] = TextKeys.PremiumMaxGroups
u19[Enums.DisabledReasons.AccountCreatedLessThanOneDay] = TextKeys.RequiresAccountTenureTooltipOneDay
u19[Enums.DisabledReasons.AccountCreatedLessThanThreeDays] = TextKeys.RequiresAccountTenureTooltipThreeDays
u19[Enums.DisabledReasons.AccountCreatedLessThanOneWeek] = TextKeys.RequiresAccountTenureTooltipOneWeek
u19[Enums.DisabledReasons.AccountCreatedLessThanOneMonth] = TextKeys.RequiresAccountTenureTooltipOneMonth
u19[Enums.DisabledReasons.AccountCreatedLessThanThreeMonths] = TextKeys.RequiresAccountTenureTooltipThreeMonths
u19[Enums.DisabledReasons.InsufficientVerificationLevelHigh] = nil
u19[Enums.DisabledReasons.InsufficientVerificationLevelMedium] = nil
u19[Enums.DisabledReasons.InsufficientVerificationLevelLow] = nil

return function(a1) -- Line: 24; upvalues: u19 (val), useLocalization (val)
    return useLocalization({disabledReasonText = if not a1 then nil else u19[a1]}).disabledReasonText
end