-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppStartup.AppStartup.Components.StartupMessage.StartupMessage
-- Decompile time: 3.90 ms

local Parent = script:FindFirstAncestor("AppStartup").Parent
local Dash = require(Parent.Dash)
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local Images = UIBlox.App.ImageSet.Images
local LinkButton = UIBlox.App.Button.LinkButton
local EngineFeature = game:GetEngineFeature("StartupMessageActionButtonEnabled")

return function(a1)
    -- Line: 44
    -- upvalues: EngineFeature (val), ButtonType (val), Dash (val), React (val), LinkButton (val)
    -- upvalues: InteractiveAlert (val), Images (val)
    -- types: a1: table
    local localizedStrings = a1.localizedStrings
    local message = a1.message
    local overlayColor = a1.overlayColor
    local onDismissed = a1.onDismissed
    local onActionButtonActivated = a1.onActionButtonActivated
    local screenSize = a1.screenSize
    local actionButtonText = if not EngineFeature then nil else localizedStrings.actionButtonText
    local v1 = nil

    if EngineFeature then
        local v2 = {}

        if actionButtonText then
            table.insert(
                v2,
                {
                    buttonType = ButtonType.PrimaryContextual,
                    props = {onActivated = onActionButtonActivated, text = actionButtonText},
                }
            )
        end

        if not message.isBlocking then
            local v3 = {}
            local Secondary = if not actionButtonText then
                ButtonType.PrimarySystem
            else
                ButtonType.Secondary
            v3.buttonType = Secondary
            v3.props = {onActivated = onDismissed, text = localizedStrings.buttonText}

            table.insert(v2, v3)
        end

        v1 = if not (#v2 > 0) then nil else {buttons = v2}
    end

    local u61 = Dash.map(
        a1.localizedLinks,
        function(a1_2) -- Line: 80; upvalues: React (upval), LinkButton (upval), a1 (val)
            return React.createElement(
                LinkButton,
                {
                    text = a1_2.label,
                    onActivated = function() -- Line: 83; upvalues: a1 (upval), a1_2 (val)
                        a1.onOpenUrl(a1_2.url, a1_2.label)
                    end,
                }
            )
        end
    )

    return React.createElement(
        "Frame",
        {
            Active = true,
            SelectionGroup = true,
            Size = UDim2.new(1, 0, 1, 0),
            Position = UDim2.new(0, 0, 0, 0),
            BackgroundTransparency = if not message.isBlocking then overlayColor.Transparency else 0,
            BackgroundColor3 = overlayColor.Color3,
            ref = a1.focusNavRef,
            SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
            SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
            SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
            SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
        },
        {
            InteractiveAlert = React.createElement(
                InteractiveAlert,
                {
                    screenSize = screenSize,
                    title = localizedStrings.titleText or "",
                    bodyText = localizedStrings.bodyText or "",
                    titleIcon = Images["icons/status/error_large"],
                    middleContent = function() -- Line: 107; upvalues: React (upval), Dash (upval), u61 (val)
                        return React.createElement(
                            "Frame",
                            {
                                BorderSizePixel = 0,
                                BackgroundTransparency = 1,
                                Size = UDim2.fromScale(1, 0),
                                AutomaticSize = Enum.AutomaticSize.Y,
                            },
                            Dash.append(
                                {
                                    UIListLayout = React.createElement(
                                        "UIListLayout",
                                        {
                                            SortOrder = Enum.SortOrder.LayoutOrder,
                                            FillDirection = Enum.FillDirection.Vertical,
                                            VerticalAlignment = Enum.VerticalAlignment.Top,
                                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                                        }
                                    ),
                                },
                                u61
                            )
                        )
                    end,
                    buttonStackInfo = if EngineFeature then
                        v1
                    else
                        if not message.isBlocking then
                            {
                                buttons = {
                                    {
                                        buttonType = ButtonType.PrimarySystem,
                                        props = {
                                            onActivated = onDismissed,
                                            text = localizedStrings.buttonText,
                                        },
                                    },
                                },
                            }
                        else
                            nil,
                }
            ),
        }
    )
end