-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Components.EventNotificationsModal
-- Decompile time: 6.58 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local React = require(VirtualEvents.Parent.React)
local UIBlox = require(VirtualEvents.Parent.UIBlox)
local useSelector = require(VirtualEvents.Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useNavigation = require(VirtualEvents.Parent.Navigation).useNavigation
local useLocalization = require(VirtualEvents.Parent.Localization).Hooks.useLocalization
local useStyle = UIBlox.Core.Style.useStyle
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local PartialPageModal = UIBlox.App.Dialog.Modal.PartialPageModal
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local u48 = UDim.new(0, 24)
local u52 = UDim.new(0, 12)

local function selectScreenSize(a1) -- Line: 17
    return a1.ScreenSize
end

return function(a1)
    -- Line: 26
    -- upvalues: useStyle (val), useNavigation (val), useSelector (val), selectScreenSize (val), useLocalization (val)
    -- upvalues: React (val), PartialPageModal (val), ButtonType (val), u48 (val), u52 (val), StyledTextLabel (val)
    -- types: a1: table
    local v1 = useStyle()
    local u4 = useNavigation()
    local v2 = useSelector(selectScreenSize)
    local v3 = useLocalization({
        title = "Feature.VirtualEvents.EnableNotificationsModalTitle",
        body = "Feature.VirtualEvents.EnableNotificationsModalBody",
        notNow = "Feature.VirtualEvents.NotNowButton",
        getNotified = "Feature.VirtualEvents.GetNotifiedButton",
    })
    local useCallback = React.useCallback
    local v4 = {a1.onClose, u4}
    local u17 = useCallback(
        function() -- Line: 38; upvalues: a1 (val), u4 (val)
            if a1.onClose then
                a1.onClose()
            end

            u4.goBack()
        end,
        v4
    )

    return React.createElement(
        PartialPageModal,
        {
            position = UDim2.fromScale(0.5, 0.5),
            anchorPoint = Vector2.new(0.5, 0.5),
            title = v3.title,
            screenSize = v2,
            buttonStackProps = {
                buttons = {
                    {
                        buttonType = ButtonType.Secondary,
                        props = {onActivated = u17, text = v3.notNow},
                    },
                    {
                        buttonType = ButtonType.PrimarySystem,
                        props = {
                            onActivated = React.useCallback(
                                function() -- Line: 46; upvalues: a1 (val), u17 (val)
                                    if a1.onConfirm then
                                        a1.onConfirm()
                                    end

                                    u17()
                                end,
                                {a1.onConfirm, u17}
                            ),
                            text = v3.getNotified,
                        },
                    },
                },
            },
            contentPadding = u48,
            onCloseClicked = u17,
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
                        {
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            Padding = u52,
                        }
                    ),
                    Padding = React.createElement(
                        "UIPadding",
                        {PaddingTop = u52 + u52, PaddingBottom = u52}
                    ),
                    Body = React.createElement(
                        StyledTextLabel,
                        {
                            fluidSizing = false,
                            text = v3.body,
                            textXAlignment = Enum.TextXAlignment.Center,
                            fontStyle = v1.Font.Body,
                            colorStyle = v1.Theme.TextMuted,
                            size = UDim2.fromScale(1, 0),
                            automaticSize = Enum.AutomaticSize.Y,
                        }
                    ),
                }
            ),
        }
    )
end