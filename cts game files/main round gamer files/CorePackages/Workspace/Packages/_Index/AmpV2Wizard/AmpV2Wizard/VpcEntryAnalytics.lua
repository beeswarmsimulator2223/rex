-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.VpcEntryAnalytics
-- Decompile time: 6.57 ms

local AmpV2Wizard = script:FindFirstAncestor("AmpV2Wizard")
local Parent = AmpV2Wizard.Parent
local React = require(Parent.React)
local AuthAnalytics = require(Parent.AuthAnalytics)
local authButtonClick = AuthAnalytics.Events.authButtonClick
local authFormInteraction = AuthAnalytics.Events.authFormInteraction
local authModalShown = AuthAnalytics.Events.authModalShown
local authMsgShown = AuthAnalytics.Events.authMsgShown
local authPageload = AuthAnalytics.Events.authPageload

require(AmpV2Wizard.Types)

local OdpAnalytics = require(AmpV2Wizard.OdpAnalytics)
local OdpAnalyticsConstants = require(AmpV2Wizard.OdpAnalyticsConstants)
local u31 = {WizardLaunch = "ampWizard", Prologue = "odpPrologue", RemoteParentRequest = "remoteParentEmailRequest"}
local v1 = {associatedText = "Ask my parent", btn = OdpAnalyticsConstants.Buttons.AskParent}
local v2 = {associatedText = "X icon", btn = OdpAnalyticsConstants.Buttons.Close}
local u42 = {}
u42.odpAndRemote = {
    ODP = {associatedText = "Ask in person", btn = OdpAnalyticsConstants.Buttons.AskInPerson},
    Remote = {associatedText = "Send an email", btn = OdpAnalyticsConstants.Buttons.EmailParent},
    Cancel = v2,
}
u42.remoteOnly = {Remote = v1, Cancel = v2}
u42.odpOnly = {ODP = v1, Cancel = v2}

local function buildState(a1, a2, a3, a4)
    -- Line: 94
    -- upvalues: OdpAnalytics (val)
    -- types: a1: string?, a2: string?, a3: string?, a4: string?
    return OdpAnalytics.joinTokens({a1, a2, OdpAnalytics.childUserId(), a3, a4})
end

local function createVpcEntryAnalytics(a1, a2, a3, a4)
    -- Line: 132
    -- upvalues: OdpAnalyticsConstants (val), OdpAnalytics (val), authButtonClick (val), authModalShown (val), u42 (val)
    -- upvalues: authFormInteraction (val), u31 (val), authMsgShown (val)
    -- types: a2: string?, a3: string?, a4: string?
    local u7 = if a1 == nil then nil else a1[OdpAnalyticsConstants.AGE_GROUP_KEY]

    local function prologueState(a1)
        -- Line: 139
        -- upvalues: OdpAnalytics (upval), a2 (val), u7 (val), a3 (val)
        -- types: a1: string
        return OdpAnalytics.joinTokens({
            OdpAnalytics.joinTokens({a2, u7, OdpAnalytics.childUserId(), a3, nil}),
            a1,
        })
    end

    local u23 = OdpAnalytics.joinTokens({a2, u7, OdpAnalytics.childUserId(), a3, a4})

    local function remoteButtonClick(a1, a2)
        -- Line: 143
        -- upvalues: authButtonClick (upval), u23 (val)
        -- types: a1: string, a2: string
        authButtonClick("remoteParentEmailRequest", a1, u23, nil, nil, nil, nil, a2)
    end

    return {
        prologueShown = function(a1)
            -- Line: 148
            -- upvalues: authModalShown (upval), OdpAnalytics (upval), a2 (val), u7 (val), a3 (val)
            -- types: a1: string
            authModalShown(
                "odpPrologue",
                OdpAnalytics.joinTokens({
                    OdpAnalytics.joinTokens({a2, u7, OdpAnalytics.childUserId(), a3, nil}),
                    a1,
                }),
                "askParent",
                nil,
                "Ask your parent - You need parent approval to {takeChildAction}."
            )
        end,
        prologueButtonClick = function(a1, a2_2)
            -- Line: 157
            -- upvalues: u42 (upval), authButtonClick (upval), OdpAnalytics (upval), a2 (val), u7 (val), a3 (val)
            -- types: a1: string, a2_2: string
            local v1
            local v2 = u42[a2_2]

            if (if v2 == nil then nil else v2[a1]) == nil then
                return
            end

            authButtonClick(
                "odpPrologue",
                v1.btn,
                OdpAnalytics.joinTokens({
                    OdpAnalytics.joinTokens({a2, u7, OdpAnalytics.childUserId(), a3, nil}),
                    a2_2,
                }),
                nil,
                nil,
                nil,
                nil,
                v1.associatedText
            )
        end,
        remoteEmailShown = function() -- Line: 174; upvalues: authModalShown (upval), u23 (val)
            authModalShown("remoteParentEmailRequest", u23, "emailModal", nil, "Enter parent's email - Ask your parents to help you with this step. We'll send an email to your parent to verify their age and link them to your account. Parents, after linking, you'll get access to parental controls and insights on your child's screen time, spending, and more.")
        end,
        remoteEmailEntered = function() -- Line: 183; upvalues: authFormInteraction (upval), u23 (val)
            authFormInteraction("remoteParentEmailRequest", "email", u23, nil, nil, "Parent's email")
        end,
        remoteEmailSubmit = function() -- Line: 193; upvalues: authButtonClick (upval), u31 (upval), u23 (val)
            authButtonClick(u31.RemoteParentRequest, "submit", u23, nil, nil, nil, nil, "Send Email")
        end,
        remoteRequestSent = function() -- Line: 196; upvalues: authMsgShown (upval), u23 (val)
            authMsgShown("remoteParentEmailRequest", u23, "requestSent", nil, "Email sent")
        end,
        remoteRequestOk = function() -- Line: 199; upvalues: authButtonClick (upval), u31 (upval), u23 (val)
            authButtonClick(u31.RemoteParentRequest, "ok", u23, nil, nil, nil, nil, "Email sent > OK")
        end,
        remoteRequestError = function(a1) -- Line: 202; upvalues: authMsgShown (upval), u23 (val); types: a1: string?
            authMsgShown("remoteParentEmailRequest", u23, "errorMessage", a1 or "unknown")
        end,
        remoteRequestRetry = function() -- Line: 205; upvalues: authButtonClick (upval), u31 (upval), u23 (val)
            authButtonClick(u31.RemoteParentRequest, "retry", u23, nil, nil, nil, nil, "Something went wrong > Retry")
        end,
        remoteRequestCancel = function()
            -- Line: 208
            -- upvalues: OdpAnalyticsConstants (upval), authButtonClick (upval), u31 (upval), u23 (val)
            local Cancel = OdpAnalyticsConstants.Buttons.Cancel
            authButtonClick(u31.RemoteParentRequest, Cancel, u23, nil, nil, nil, nil, "Something went wrong > Cancel")
        end,
        remoteRequestClose = function()
            -- Line: 211
            -- upvalues: OdpAnalyticsConstants (upval), authButtonClick (upval), u31 (upval), u23 (val)
            local Close = OdpAnalyticsConstants.Buttons.Close
            authButtonClick(u31.RemoteParentRequest, Close, u23, nil, nil, nil, nil, "X icon")
        end,
    }
end

return {
    getPrologueType = function(a1, a2) -- Line: 104; types: a1: number, a2: string?
        if a1 ~= 1 then
            return "odpAndRemote"
        end

        if a2 == "ODP" then
            return "odpOnly"
        end

        return "remoteOnly"
    end,
    sendWizardLaunch = function(a1, a2, a3, a4, a5, a6)
        -- Line: 111
        -- upvalues: OdpAnalyticsConstants (val), OdpAnalytics (val), authPageload (val)
        -- types: a2: string?, a3: string?, a4: string?, a5: string?, a6: string?
        authPageload(
            "ampWizard",
            OdpAnalytics.joinTokens({
                a2,
                if a1 == nil then nil else a1[OdpAnalyticsConstants.AGE_GROUP_KEY],
                OdpAnalytics.childUserId(),
                a3,
                a4,
                a5,
                a6,
            }),
            nil,
            nil,
            nil,
            "AMP wizard launch"
        )
    end,
    createVpcEntryAnalytics = createVpcEntryAnalytics,
    useVpcEntryAnalytics = function(a1, a2) -- Line: 217; upvalues: React (val), createVpcEntryAnalytics (val); types: a2: string?
        local surface = a1.analytics.surface
        return React.useMemo(
            function() -- Line: 219; upvalues: createVpcEntryAnalytics (upval), a1 (val), surface (val), a2 (val)
                return (createVpcEntryAnalytics(a1.analyticsStrings, a1.analyticsSessionId, surface, a2))
            end,
            {a1.analyticsStrings, a1.analyticsSessionId, surface, a2}
        )
    end,
}