-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Enums.ValueToAbuseCategory
-- Decompile time: 0.68 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local AbuseCategory = require(GenericAbuseReporting.Enums.AbuseCategory)

return {
    [0] = AbuseCategory.ABUSE_CATEGORY_INVALID,
    AbuseCategory.ABUSE_CATEGORY_SWEARING,
    AbuseCategory.ABUSE_CATEGORY_BULLYING,
    AbuseCategory.ABUSE_CATEGORY_SCAMMING,
    AbuseCategory.ABUSE_CATEGORY_DATING,
    AbuseCategory.ABUSE_CATEGORY_CHEATING,
    AbuseCategory.ABUSE_CATEGORY_INAPT_CONTENT,
    AbuseCategory.ABUSE_CATEGORY_INAPPROPRIATE_USERNAME,
    AbuseCategory.ABUSE_CATEGORY_OFFSITE_LINKS,
    AbuseCategory.ABUSE_CATEGORY_PERSONAL_QUESTION,
    AbuseCategory.ABUSE_CATEGORY_INAPPROPRIATE_LANGUAGE_PROFANITY_AND_ADULT_CONTENT,
    AbuseCategory.ABUSE_CATEGORY_EXPLOITING_CHEATING_SCAMMING,
    AbuseCategory.ABUSE_CATEGORY_ACCOUNT_THEFT,
    AbuseCategory.ABUSE_CATEGORY_REAL_LIFE_THREATS_AND_SUICIDE_THREATS,
    AbuseCategory.ABUSE_CATEGORY_INACCURATE_AGE_GUIDELINES,
    AbuseCategory.ABUSE_CATEGORY_OTHER,
    AbuseCategory.ABUSE_CATEGORY_SPAMMING,
    [18] = AbuseCategory.ABUSE_CATEGORY_HATE_SPEECH,
    [24] = AbuseCategory.ABUSE_CATEGORY_VIOLENCE_OR_TERRORISM,
}