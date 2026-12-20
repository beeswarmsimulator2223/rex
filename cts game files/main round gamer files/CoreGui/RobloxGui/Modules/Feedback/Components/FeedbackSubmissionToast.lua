-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Feedback.Components.FeedbackSubmissionToast
-- Decompile time: 2.15 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local UIBlox = require(CorePackages.Packages.UIBlox)
local t = require(CorePackages.Packages.t)
local Toast = UIBlox.App.Dialog.Toast
local Images = UIBlox.App.ImageSet.Images
local withLocalization = require(CorePackages.Workspace.Packages.Localization).withLocalization
local v1 = Roact.PureComponent:extend("FeedbackSubmissionToast")
v1.validateProps = t.strictInterface({numFeedbackSubmissionAttempts = t.optional(t.number)})

function v1.render(a1) -- Line: 26; upvalues: Roact (val), withLocalization (val), Toast (val), Images (val)
    if a1.props.numFeedbackSubmissionAttempts == nil then
        return nil
    end

    return Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, ZIndex = 100, Size = UDim2.fromScale(1, 1)},
        {
            Toast = withLocalization({
                toastTitle = "CoreScripts.Feedback.SubmissionToastHeader",
                toastSubtitle = "CoreScripts.Feedback.SubmissionToastBody",
            })(function(a1_2)
                -- Line: 40
                -- upvalues: a1 (val), Roact (upval), Toast (upval), Images (upval)
                -- types: a1_2: table
                local toastTitle = a1_2.toastTitle
                local toastSubtitle = a1_2.toastSubtitle

                if a1.props.numFeedbackSubmissionAttempts % 2 == 0 then
                    toastTitle = a1_2.toastTitle .. " "
                    toastSubtitle = a1_2.toastSubtitle .. " "
                end

                return Roact.createElement(
                    Toast,
                    {
                        duration = 3,
                        toastContent = {
                            iconImage = Images["icons/status/success"],
                            toastTitle = toastTitle,
                            toastSubtitle = toastSubtitle,
                        },
                    }
                )
            end),
        }
    )
end

return RoactRodux.connect(
    function(a1) -- Line: 65
        return {numFeedbackSubmissionAttempts = a1.common.numFeedbackSubmissionAttempts}
    end,
    nil
)(v1)