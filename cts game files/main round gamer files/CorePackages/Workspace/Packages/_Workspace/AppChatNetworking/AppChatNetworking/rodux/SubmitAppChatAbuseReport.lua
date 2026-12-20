-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChatNetworking.AppChatNetworking.rodux.SubmitAppChatAbuseReport
-- Decompile time: 1.26 ms

local Parent = (script:FindFirstAncestor("AppChatNetworking")).Parent
local Http = require(Parent.Http)
local u14 = {
    ABUSE_TYPE_PROFANITY = "ABUSE_CATEGORY_SWEARING",
    ABUSE_TYPE_PRIVACY_ASKING_FOR_PII = "ABUSE_CATEGORY_PERSONAL_QUESTION",
    ABUSE_TYPE_HARASSMENT = "ABUSE_CATEGORY_BULLYING",
    ABUSE_TYPE_DATING_AND_ROMANTIC_CONTENT = "ABUSE_CATEGORY_DATING",
    ABUSE_TYPE_CHEAT_AND_EXPLOITS = "ABUSE_CATEGORY_CHEATING",
    ABUSE_TYPE_SCAMMING = "ABUSE_CATEGORY_SCAMMING",
    ABUSE_TYPE_SEXUAL_CONTENT = "ABUSE_CATEGORY_INAPT_CONTENT",
    ABUSE_TYPE_REAL_LIFE_THREATS = "ABUSE_CATEGORY_REAL_LIFE_THREATS_AND_SUICIDE_THREATS",
    ABUSE_TYPE_OTHER = "ABUSE_CATEGORY_OTHER",
}

return (require(script.Parent.RoduxNetworking)).POST(
    script.Name,
    function(a1, a2) -- Line: 22; upvalues: Http (val), u14 (val); types: a2: table
        return (((a1(Http.Url.APIS_URL):path("abuse-reporting")):path("v1")):path("abuse-report")):body({
            abuseVector = "web_chat",
            targetType = "user",
            category = u14[a2.reportCategory] or "ABUSE_CATEGORY_OTHER",
            comment = if not (0 < (string.len(a2.comment))) then " " else a2.comment,
            custom = {COMMUNICATION_CHANNEL_ID = a2.conversationId},
            submitterId = a2.submitterUserId,
            targetIdStr = a2.reportedUserId,
        })
    end
)