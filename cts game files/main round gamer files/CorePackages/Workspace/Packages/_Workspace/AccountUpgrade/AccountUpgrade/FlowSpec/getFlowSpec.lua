-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountUpgrade.AccountUpgrade.FlowSpec.getFlowSpec
-- Decompile time: 3.79 ms

local AccountUpgrade = script:FindFirstAncestor("AccountUpgrade")
local AccountUpgradeField = require(AccountUpgrade.AccountUpgradeField)
local AccountUpgradeFlow = require(AccountUpgrade.AccountUpgradeFlow)
local u11 = {}
u11[AccountUpgradeFlow.Pioneer] = {
    canDismiss = true,
    signsOutOnDismiss = false,
    upgradeType = "Pioneer",
    titleTextKey = "Authentication.SignUp.Header.SetUpYourRobloxAccount",
    subtitleTextKey = "Authentication.SignUp.Subtitle.YourProgressCarriesOver",
    submitTextKey = "Authentication.Login.Action.Save",
    requiredFields = {
        AccountUpgradeField.Birthday,
        AccountUpgradeField.Username,
        AccountUpgradeField.Password,
    },
    optionalFields = {AccountUpgradeField.Email, AccountUpgradeField.Gender},
}
u11[AccountUpgradeFlow.PioneerU13] = {
    canDismiss = false,
    signsOutOnDismiss = false,
    upgradeType = "PioneerU13",
    titleTextKey = "Authentication.SignUp.Header.SetUpYourRobloxAccount",
    subtitleTextKey = "Authentication.SignUp.Subtitle.YourProgressCarriesOver",
    submitTextKey = "Authentication.Login.Action.Save",
    requiredFields = {AccountUpgradeField.Username, AccountUpgradeField.Password},
    optionalFields = {AccountUpgradeField.Gender},
}
u11[AccountUpgradeFlow.OAuth] = {
    canDismiss = true,
    signsOutOnDismiss = true,
    upgradeType = "OAuth",
    titleTextKey = "Authentication.SignUp.Header.OneLastThing",
    subtitleTextKey = "Authentication.SignUp.Subtitle.AddYourBirthday",
    submitTextKey = "Authentication.SignUp.Action.CreateAccountSentenceCase",
    legalTextKey = "Authentication.SignUp.Description.SignUpAgreement.CreateAnAccount",
    fitsDialogToContent = true,
    showsMarketingConsent = true,
    requiredFields = {AccountUpgradeField.Birthday, AccountUpgradeField.Username},
    optionalFields = {AccountUpgradeField.Gender},
}
u11[AccountUpgradeFlow.Signup] = {
    canDismiss = true,
    signsOutOnDismiss = false,
    upgradeType = "Signup",
    titleTextKey = "Authentication.SignUp.Action.CreateAccountSentenceCase",
    submitTextKey = "Authentication.SignUp.Action.Create",
    legalTextKey = "Authentication.SignUp.Description.SignUpAgreement.CreateAnAccount",
    linkedAccountLegalTextKey = "Authentication.SignUp.Description.VerificationLinkingText.VariableButtonName",
    boldFieldLabels = true,
    capturesAuditContent = true,
    hostReportsSubmit = true,
    requiredFields = {
        AccountUpgradeField.Birthday,
        AccountUpgradeField.Username,
        AccountUpgradeField.Password,
    },
    optionalFields = {AccountUpgradeField.Gender},
}

return function(a1) -- Line: 119; upvalues: u11 (val)
    return u11[a1]
end