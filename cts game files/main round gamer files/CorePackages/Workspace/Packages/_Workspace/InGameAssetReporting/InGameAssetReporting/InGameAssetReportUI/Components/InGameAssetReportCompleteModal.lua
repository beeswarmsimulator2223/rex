-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InGameAssetReporting.InGameAssetReporting.InGameAssetReportUI.Components.InGameAssetReportCompleteModal
-- Decompile time: 4.77 ms

local Parent = script:FindFirstAncestor("InGameAssetReporting").Parent
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local UIBlox = require(Parent.UIBlox)
local withLocalization = (require(Parent.Localization)).withLocalization
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local u27 = {stiffness = 400, damping = 40, mass = 1}

return function(a1)
    -- Line: 24
    -- upvalues: React (val), ReactOtter (val), u27 (val), withLocalization (val), InteractiveAlert (val)
    -- upvalues: ButtonType (val)
    -- types: a1: table
    local u4, u5 = React.useState(true)
    local u10, u11 = ReactOtter.useAnimatedBinding(
        1,
        function() -- Line: 27; upvalues: u4 (val), a1 (val)
            if not u4 then
                a1.onClose()
            end
        end
    )
    local v1 = {u4}
    local u17 = React.useMemo(
        function() -- Line: 34; upvalues: u4 (val)
            if u4 then
                return 0
            end

            return 1
        end,
        v1
    )
    local v2 = {u17}

    React.useEffect(
        function() -- Line: 38; upvalues: u11 (val), ReactOtter (upval), u17 (val), u27 (upval)
            u11(ReactOtter.spring(u17, u27))
        end,
        v2
    )

    v2 = {u5}
    local u29 = React.useCallback(
        function() -- Line: 42; upvalues: u5 (val)
            u5(false)
        end,
        v2
    )

    return withLocalization({
        reportCompleteTitle = "Feature.ReportAbuse.Title.SelectInSceneThankYou",
        reportCompleteDescription = "Feature.ReportAbuse.Label.SelectInSceneComplete",
        reportCompleteClose = "Feature.ReportAbuse.Action.Close",
    })(function(a1_2)
        -- Line: 50
        -- upvalues: React (upval), u10 (val), u29 (val), InteractiveAlert (upval), a1 (val), ButtonType (upval)
        return React.createElement(
            "TextButton",
            {
                AutoButtonColor = false,
                BorderSizePixel = 0,
                BackgroundTransparency = u10:map(function(a1) -- Line: 54; types: a1: number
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
                        title = a1_2.reportCompleteTitle,
                        bodyText = a1_2.reportCompleteDescription,
                        anchorPoint = Vector2.new(0.5, 0.5),
                        position = u10:map(function(a1) -- Line: 70
                            return (UDim2.new(0.5, 0, 0.5, 0)):Lerp(UDim2.new(0.5, 0, -0.5, 0), a1)
                        end),
                        buttonStackInfo = {
                            buttons = {
                                {
                                    buttonType = ButtonType.PrimarySystem,
                                    props = {onActivated = u29, text = a1_2.reportCompleteClose},
                                },
                            },
                        },
                    }
                ),
            }
        )
    end)
end