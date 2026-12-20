-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InGameAssetReporting.InGameAssetReporting.InGameAssetReportUI.Components.InGameAssetIPInfringementErrorModal
-- Decompile time: 7.88 ms

local InGameAssetReporting = script:FindFirstAncestor("InGameAssetReporting")
local Parent = InGameAssetReporting.Parent
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local UIBlox = require(Parent.UIBlox)
local withLocalization = require(Parent.Localization).withLocalization
local Constants = require(InGameAssetReporting.InGameAssetReportUI.Resources.Constants)
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local IpErrorCodes = Constants.IpErrorCodes
local v1 = {
    titleKey = "Feature.ReportAbuse.Heading.IpNoReportableContent",
    descriptionKey = "Feature.ReportAbuse.Description.IpNoReportableContent",
    showReportExperience = true,
}
local u34 = {
    titleKey = "InGame.CommonUI.Title.Error",
    descriptionKey = "Feature.ReportAbuse.Description.IpGenericError",
    showReportExperience = false,
}
local u35 = {
    [IpErrorCodes.ClientNoAssetsExtracted] = v1,
    [IpErrorCodes.NoEligibleContents] = v1,
    [IpErrorCodes.Unknown] = u34,
}
local u39 = {stiffness = 400, damping = 40, mass = 1}

return React.memo(function(a1)
    -- Line: 49
    -- upvalues: React (val), ReactOtter (val), u39 (val), u35 (val), u34 (val), withLocalization (val)
    -- upvalues: ButtonType (val), InteractiveAlert (val)
    -- types: a1: table
    local u4, u5 = React.useState(true)
    local u10, u11 = ReactOtter.useAnimatedBinding(
        1,
        function() -- Line: 52; upvalues: u4 (val), a1 (val)
            if not u4 then
                a1.onBack()
            end
        end
    )
    local v1 = {u4}
    local u17 = React.useMemo(
        function() -- Line: 59; upvalues: u4 (val)
            if u4 then
                return 0
            end

            return 1
        end,
        v1
    )
    local v2 = {u17}

    React.useEffect(
        function() -- Line: 63; upvalues: u11 (val), ReactOtter (upval), u17 (val), u39 (upval)
            u11(ReactOtter.spring(u17, u39))
        end,
        v2
    )

    v2 = {u5}
    local u29 = React.useCallback(
        function() -- Line: 67; upvalues: u5 (val)
            u5(false)
        end,
        v2
    )
    local u37 = if not a1.errorCode then
        u34
    else
        if not u35[a1.errorCode] then u34 else u35[a1.errorCode]

    return withLocalization({
        errorBack = "Feature.ReportAbuse.Action.ErrorModalGoBack",
        reportExperience = "Feature.ReportAbuse.Action.IpReportExperience",
        title = u37.titleKey,
        description = u37.descriptionKey,
    })(function(a1_2)
        -- Line: 80
        -- upvalues: u37 (val), a1 (val), ButtonType (upval), u29 (val), React (upval), u10 (val)
        -- upvalues: InteractiveAlert (upval)
        local v1 = {}

        if not u37.showReportExperience or not a1.onReportExperience then
            table.insert(
                v1,
                {
                    buttonType = ButtonType.PrimarySystem,
                    props = {onActivated = u29, text = a1_2.errorBack},
                }
            )
        else
            table.insert(
                v1,
                {
                    buttonType = ButtonType.PrimarySystem,
                    props = {
                        onActivated = a1.onReportExperience,
                        text = a1_2.reportExperience,
                        isLoading = a1.isReportExperienceLoading,
                        isDisabled = a1.isReportExperienceLoading,
                    },
                }
            )

            table.insert(
                v1,
                {
                    buttonType = ButtonType.Secondary,
                    props = {onActivated = u29, text = a1_2.errorBack},
                }
            )
        end

        return React.createElement(
            "TextButton",
            {
                AutoButtonColor = false,
                BorderSizePixel = 0,
                BackgroundTransparency = u10:map(function(a1) -- Line: 113; types: a1: number
                    return a1 + 0.3
                end),
                BackgroundColor3 = Color3.fromHex("#000000"),
                Size = UDim2.new(1, 0, 1, 0),
                Text = "",
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                [React.Event.Activated] = u29,
                ["ZIndex"] = 10,
            },
            {
                Alert = React.createElement(
                    InteractiveAlert,
                    {
                        screenSize = a1.screenSize,
                        title = a1_2.title,
                        bodyText = a1_2.description,
                        anchorPoint = Vector2.new(0.5, 0.5),
                        position = u10:map(function(a1) -- Line: 129
                            return (UDim2.new(0.5, 0, 0.5, 0)):Lerp(UDim2.new(0.5, 0, -0.5, 0), a1)
                        end),
                        buttonStackInfo = {buttons = v1},
                    }
                ),
            }
        )
    end)
end)