-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Components.ShareEventModal
-- Decompile time: 15.13 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local React = require(VirtualEvents.Parent.React)
local UIBlox = require(VirtualEvents.Parent.UIBlox)
local useNavigation = require(VirtualEvents.Parent.Navigation).useNavigation
local useSelector = require(VirtualEvents.Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useLocalization = require(VirtualEvents.Parent.Localization).Hooks.useLocalization
local UrlBuilder = require(VirtualEvents.Parent.UrlBuilder).UrlBuilder
local SelectableTextLabel = require(script.Parent.SelectableTextLabel)
local u44 = UDim.new(0, 24)
local u48 = UDim.new(0, 8)
local u52 = UDim.new(0, 2)
local PartialPageModal = UIBlox.App.Dialog.Modal.PartialPageModal
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local Button = UIBlox.App.Button.Button
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local useStyle = UIBlox.Core.Style.useStyle

local function selectScreenSize(a1) -- Line: 28
    return a1.ScreenSize
end

return function(a1)
    -- Line: 32
    -- upvalues: useStyle (val), useSelector (val), selectScreenSize (val), useNavigation (val), React (val)
    -- upvalues: UrlBuilder (val), useLocalization (val), PartialPageModal (val), u44 (val), StyledTextLabel (val)
    -- upvalues: u52 (val), u48 (val), SelectableTextLabel (val), Button (val), ButtonType (val)
    -- types: a1: table
    local v1 = useStyle()
    local v2 = useSelector(selectScreenSize)
    local u7 = useNavigation()
    local useMemo = React.useMemo
    local v3 = {a1.virtualEventId}
    local u13 = useMemo(
        function() -- Line: 37; upvalues: UrlBuilder (upval), a1 (val)
            return UrlBuilder.virtualevents.appsflyer({eventId = a1.virtualEventId})
        end,
        v3
    )
    local v4 = useLocalization({
        title = "Feature.VirtualEvents.ShareModalTitle",
        body = "Feature.VirtualEvents.ShareModalBody",
        copyLink = "Feature.VirtualEvents.ShareModalLinkCopy",
        callToAction = "Feature.VirtualEvents.ShareModalCallToAction",
    })

    return React.createElement(
        PartialPageModal,
        {
            title = v4.title,
            screenSize = v2,
            contentPadding = u44,
            onCloseClicked = React.useCallback(
                function() -- Line: 50; upvalues: u7 (val), a1 (val)
                    u7.goBack()

                    if a1.onClose then
                        a1.onClose()
                    end
                end,
                {a1, u7}
            ),
        },
        {
            Wrapper = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(1, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                },
                {
                    Layout = React.createElement(
                        "UIListLayout",
                        {SortOrder = Enum.SortOrder.LayoutOrder, Padding = u44}
                    ),
                    Padding = React.createElement(
                        "UIPadding",
                        {PaddingTop = u44}
                    ),
                    Body = React.createElement(
                        StyledTextLabel,
                        {
                            layoutOrder = 1,
                            fluidSizing = false,
                            text = v4.body,
                            fontStyle = v1.Font.Body,
                            colorStyle = v1.Theme.TextMuted,
                            size = UDim2.new(1, 0, 0, 40),
                        }
                    ),
                    Deeplink = React.createElement(
                        "Frame",
                        {
                            LayoutOrder = 2,
                            BackgroundTransparency = 1,
                            AutomaticSize = Enum.AutomaticSize.XY,
                        },
                        {
                            Layout = React.createElement(
                                "UIListLayout",
                                {
                                    SortOrder = Enum.SortOrder.LayoutOrder,
                                    FillDirection = Enum.FillDirection.Horizontal,
                                    VerticalAlignment = Enum.VerticalAlignment.Center,
                                    Padding = u44,
                                }
                            ),
                            Field = React.createElement(
                                "Frame",
                                {
                                    LayoutOrder = 1,
                                    BackgroundTransparency = 1,
                                    Size = (UDim2.fromScale(0.8, 0)) - UDim2.fromOffset(u44.Offset, 0),
                                    AutomaticSize = Enum.AutomaticSize.Y,
                                    BackgroundColor3 = v1.Theme.UIMuted.Color,
                                },
                                {
                                    Corner = React.createElement(
                                        "UICorner",
                                        {CornerRadius = u52}
                                    ),
                                    Border = React.createElement(
                                        "UIStroke",
                                        {Color = v1.Theme.UIDefault.Color}
                                    ),
                                    Padding = React.createElement(
                                        "UIPadding",
                                        {
                                            PaddingTop = u48,
                                            PaddingRight = u48,
                                            PaddingBottom = u48,
                                            PaddingLeft = u48,
                                        }
                                    ),
                                    Label = React.createElement(
                                        SelectableTextLabel,
                                        {
                                            fontStyle = v1.Font.Body,
                                            colorStyle = v1.Theme.TextMuted,
                                            Size = UDim2.fromScale(1, 0),
                                            AutomaticSize = Enum.AutomaticSize.Y,
                                            Text = u13,
                                        }
                                    ),
                                }
                            ),
                            Action = React.createElement(
                                Button,
                                {
                                    layoutOrder = 2,
                                    buttonType = ButtonType.PrimarySystem,
                                    text = v4.copyLink,
                                    size = UDim2.new(0.2, 0, 0, 32),
                                    onActivated = React.useCallback(
                                        function() -- Line: 58; upvalues: a1 (val), u13 (val)
                                            if a1.onCopy then
                                                a1.onCopy(u13)
                                            end
                                        end,
                                        {u13, a1.onCopy}
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end