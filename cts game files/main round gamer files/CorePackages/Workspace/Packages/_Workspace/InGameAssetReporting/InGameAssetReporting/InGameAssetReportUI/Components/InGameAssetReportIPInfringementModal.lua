-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InGameAssetReporting.InGameAssetReporting.InGameAssetReportUI.Components.InGameAssetReportIPInfringementModal
-- Decompile time: 6.31 ms

local Parent = script:FindFirstAncestor("InGameAssetReporting").Parent
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local UIBlox = require(Parent.UIBlox)
local Localization = require(Parent.Localization)
local Foundation = require(Parent.Foundation)
local Text = Foundation.Text
local View = Foundation.View
local useLocalization = Localization.Hooks.useLocalization
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local u33 = {stiffness = 400, damping = 40, mass = 1}

return function(a1)
    -- Line: 31
    -- upvalues: React (val), useLocalization (val), ReactOtter (val), u33 (val), View (val), Text (val)
    -- upvalues: InteractiveAlert (val), ButtonType (val)
    -- types: a1: table
    local u4, u5 = React.useState(true)
    local u8 = useLocalization({
        yourReportCode = "Feature.ReportAbuse.Label.YourReportCode",
        ipInfringementModalText = "Feature.ReportAbuse.Description.IpInfringementReportModal",
        reportCompleteClose = "Feature.ReportAbuse.Action.Close",
        thankYouIpInfringementReport = "Feature.ReportAbuse.Title.SelectInSceneIpReport",
    })
    local v1, u14 = ReactOtter.useAnimatedBinding(
        1,
        function() -- Line: 40; upvalues: u4 (val), a1 (val)
            if not u4 then
                a1.onClose()
            end
        end
    )
    local v2 = {u4}
    local u20 = React.useMemo(
        function() -- Line: 47; upvalues: u4 (val)
            if u4 then
                return 0
            end

            return 1
        end,
        v2
    )
    local v3 = {u20}

    React.useEffect(
        function() -- Line: 51; upvalues: u14 (val), ReactOtter (upval), u20 (val), u33 (upval)
            u14(ReactOtter.spring(u20, u33))
        end,
        v3
    )

    v3 = {u5}
    local v4 = React.useCallback(
        function() -- Line: 55; upvalues: u5 (val)
            u5(false)
        end,
        v3
    )

    return React.createElement(
        "TextButton",
        {
            AutoButtonColor = false,
            BorderSizePixel = 0,
            BackgroundTransparency = v1:map(function(a1) -- Line: 85; types: a1: number
                return a1 + 0.3
            end),
            BackgroundColor3 = Color3.fromHex("#000000"),
            Size = UDim2.new(1, 0, 1, 0),
            Text = "",
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            [React.Event.Activated] = v4,
            ["ZIndex"] = 10,
        },
        {
            Alert = React.createElement(
                InteractiveAlert,
                {
                    richText = true,
                    screenSize = a1.screenSize,
                    title = u8.thankYouIpInfringementReport,
                    middleContent = React.useCallback(
                        function()
                            -- Line: 59
                            -- upvalues: React (upval), View (upval), Text (upval), u8 (val), a1 (val)
                            return React.createElement(
                                View,
                                {tag = "auto-xy col gap-small align-x-center"},
                                {
                                    text1 = React.createElement(
                                        Text,
                                        {
                                            tag = "auto-xy text-title-medium content-default text-align-x-center",
                                            LayoutOrder = 1,
                                            Text = u8.yourReportCode,
                                        }
                                    ),
                                    text2 = React.createElement(
                                        Text,
                                        {
                                            tag = "auto-xy text-heading-medium content-emphasis text-align-x-center",
                                            LayoutOrder = 2,
                                            Text = a1.reportCode,
                                        }
                                    ),
                                    text3 = React.createElement(
                                        Text,
                                        {
                                            tag = "auto-xy text-body-medium content-default text-align-x-center text-wrap",
                                            RichText = true,
                                            LayoutOrder = 3,
                                            Text = u8.ipInfringementModalText,
                                        }
                                    ),
                                }
                            )
                        end,
                        {a1.reportCode}
                    ),
                    anchorPoint = Vector2.new(0.5, 0.5),
                    position = v1:map(function(a1) -- Line: 102
                        return (UDim2.new(0.5, 0, 0.5, 0)):Lerp(UDim2.new(0.5, 0, -0.5, 0), a1)
                    end),
                    buttonStackInfo = {
                        buttons = {
                            {
                                buttonType = ButtonType.PrimarySystem,
                                props = {onActivated = v4, text = u8.reportCompleteClose},
                            },
                        },
                    },
                }
            ),
        }
    )
end