-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Components.DisclaimerTextWithLinks
-- Decompile time: 3.13 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local LegalTextWithLinks = require(script.Parent.LegalTextWithLinks)
local useOpenDisclaimerLinks = require(AuthCommon.Hooks.useOpenDisclaimerLinks)
local RegisterAuditContent = require(AuthCommon.Components.RegisterAuditContent)
local RegisterAdditionalAuditContent = require(AuthCommon.Components.RegisterAdditionalAuditContent)
local u35 = {
    startTermsTag = "<a href=\"terms\">",
    endTermsTag = "</a>",
    startPrivacyTag = "<a href=\"privacy\">",
    endPrivacyTag = "</a>",
}

return function(a1)
    -- Line: 35
    -- upvalues: u35 (val), useLocalization (val), useOpenDisclaimerLinks (val), React (val), LegalTextWithLinks (val)
    -- upvalues: RegisterAuditContent (val), RegisterAdditionalAuditContent (val), UrlBuilder (val)
    -- types: a1: table
    local v1 = a1.enableAuditContentCapture == true
    local v2 = table.clone(u35)
    v2[1] = a1.textKey
    local v3 = useLocalization({text = v2, template = if not v1 then nil else a1.textKey})
    local u24 = useOpenDisclaimerLinks({ctx = a1.ctx, state = a1.state, origin = a1.origin})

    return React.createElement(
        React.Fragment,
        nil,
        {
            Text = React.createElement(
                LegalTextWithLinks,
                {
                    text = v3.text,
                    onLinkActivated = React.useCallback(
                        function(a1) -- Line: 51; upvalues: u24 (val); types: a1: string
                            if a1 == "terms" then
                                u24.openTerms()
                                return
                            end

                            if a1 == "privacy" then
                                u24.openPrivacy()
                            end
                        end,
                        {u24}
                    ),
                    LayoutOrder = a1.LayoutOrder,
                }
            ),
            TextAuditContent = if not v1 then
                nil
            else
                React.createElement(
                    RegisterAuditContent,
                    {
                        translationKey = a1.textKey,
                        translatedSourceString = v3.template,
                        parameters = u35,
                    }
                ),
            TermsLinkAuditContent = if not v1 then
                nil
            else
                React.createElement(
                    RegisterAdditionalAuditContent,
                    {
                        contentKey = "termsLink",
                        value = UrlBuilder.static.about.terms(),
                    }
                ),
            PrivacyLinkAuditContent = if not v1 then
                nil
            else
                React.createElement(
                    RegisterAdditionalAuditContent,
                    {
                        contentKey = "privacyLink",
                        value = UrlBuilder.static.about.privacy(),
                    }
                ),
        }
    )
end