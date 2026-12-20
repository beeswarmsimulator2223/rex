-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GamePlayButton.GamePlayButton
-- Decompile time: 2.51 ms

require(script.PlayButtonTypes)
require(script.usePlayButtonState)

local FFlagEnablePlayWithRewardComponent = (require(script.Parent.SharedFlags)).FFlagEnablePlayWithRewardComponent

return {
    Flags = require(script.Flags),
    FetchGamePlayButtonData = require(script.FetchGamePlayButtonData),
    delayedAmpWizardCompletionCallbackOverride = require(script.PlayButtonLaunchChecks.delayedAmpWizardCompletionCallbackOverride),
    LegacyPlayButtonContainer = require(script.LegacyPlayButtonContainer),
    PlayButton = require(script.PlayButton),
    PlusEarlyAccessUpsellBanner = require(script.PlusEarlyAccessUpsellBanner),
    useEarlyAccessCaption = require(script.EarlyAccess.useEarlyAccessCaption),
    PlayButtonView = require(script.PlayButtonView),
    PlayButtonReferralSource = require(script.PlayButtonReferralSource),
    PlayButtonStates = require(script.PlayButtonStates),
    PlayButtonUpsellDialog = require(script.PlayButtonUpsellDialog),
    useOnPlayButtonCallback = require(script.useOnPlayButtonCallback),
    useOnPlaySquadButtonCallback = require(script.useOnPlaySquadButtonCallback),
    usePlayButtonState = require(script.usePlayButtonState),
    usePlayButtonContextualMessage = require(script.usePlayButtonContextualMessage),
    PlayButtonContextualMessageImpressionsDetector = require(script.PlayButtonContextualMessageImpressionsDetector),
    usePlayButtonLaunchGame = if not FFlagEnablePlayWithRewardComponent then
        nil
    else
        require(script.PlayButtonLaunchChecks.usePlayButtonLaunchGame),
    LaunchUnlessNotPlayable = require(script.LaunchUnlessNotPlayable),
    ["jest.config"] = script["jest.config"],
}