-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AmpUpsell.AmpUpsell.Components.Upsells.IdentityVerification.ProgressChecklist
-- Decompile time: 2.68 ms

local AmpUpsell = script:FindFirstAncestor("AmpUpsell")
local Parent = AmpUpsell.Parent
local React = require(Parent.React)
local ProgressTile = require(script.Parent.ProgressTile)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local IDVStep = (require(AmpUpsell.Common.Enums)).IDVStep

return function(a1)
    -- Line: 15
    -- upvalues: useLocalization (val), IDVStep (val), React (val), ProgressTile (val)
    -- types: a1: table
    local v1 = useLocalization({
        connectedMobile = "Verification.Identity.Label.ConnectingToMobile",
        verifyingYou = "Verification.Identity.Label.VerifyingYou",
        waitingForResults = "Verification.Identity.Label.VerificationWaitingForResults",
        updatingRbxProfile = "Verification.Identity.Label.UpdatingRoblox",
    })
    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, a1.entryHeight * 4),
            LayoutOrder = a1.layoutOrder,
        },
        {
            UIListLayout = React.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                }
            ),
            MobileCheck = React.createElement(
                ProgressTile,
                {
                    layoutOrder = 1,
                    frameHeight = a1.entryHeight,
                    finished = IDVStep.ConnectedMobile <= a1.latestStepCompleted,
                    progressText = v1.connectedMobile,
                }
            ),
            VerifiedCheck = React.createElement(
                ProgressTile,
                {
                    layoutOrder = 2,
                    frameHeight = a1.entryHeight,
                    finished = IDVStep.Verified <= a1.latestStepCompleted,
                    progressText = v1.verifyingYou,
                }
            ),
            GotResultsCheck = React.createElement(
                ProgressTile,
                {
                    layoutOrder = 3,
                    frameHeight = a1.entryHeight,
                    finished = IDVStep.GotResults <= a1.latestStepCompleted,
                    progressText = v1.waitingForResults,
                }
            ),
            UpdateProfileCheck = React.createElement(
                ProgressTile,
                {
                    layoutOrder = 4,
                    frameHeight = a1.entryHeight,
                    finished = IDVStep.UpdatedRobloxProfile <= a1.latestStepCompleted,
                    progressText = v1.updatingRbxProfile,
                }
            ),
        }
    )
end