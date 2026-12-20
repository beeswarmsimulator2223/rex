-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TrustAndSafety.Components.Toast
-- Decompile time: 1.86 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local UIBlox = require(CorePackages.Packages.UIBlox)
local t = require(CorePackages.Packages.t)
local Toast = UIBlox.App.Dialog.Toast
local Images = UIBlox.App.ImageSet.Images
local v1 = Roact.PureComponent:extend("Toast")
v1.validateProps = t.strictInterface({
    toastTitle = t.optional(t.string),
    toastSubtitle = t.optional(t.string),
})

function v1.render(a1) -- Line: 18; upvalues: Roact (val), Toast (val), Images (val)
    if not a1.props.toastTitle then
        return nil
    end

    return Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, ZIndex = 100, Size = UDim2.fromScale(1, 1)},
        {
            Toast = Roact.createElement(
                Toast,
                {
                    duration = 3,
                    toastContent = {
                        iconImage = Images["icons/status/success"],
                        toastTitle = a1.props.toastTitle,
                        toastSubtitle = a1.props.toastSubtitle,
                    },
                }
            ),
        }
    )
end

return RoactRodux.UNSTABLE_connect2(
    function(a1, a2) -- Line: 38
        return {
            toastTitle = a1.common.toastTitle,
            toastSubtitle = a1.common.toastSubtitle,
        }
    end,
    nil
)(v1)