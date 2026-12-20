-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatLineReporting.ChatLineReporting.Components.ChatLineReportModalWindow
-- Decompile time: 2.70 ms

local Parent = script:FindFirstAncestor("ChatLineReporting").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local UIBlox = require(Parent.UIBlox)
local ButtonStack = UIBlox.App.Button.ButtonStack
local HeaderBar = UIBlox.App.Bar.HeaderBar
local IconButton = Foundation.IconButton
local ModalWindow = UIBlox.App.Dialog.Modal.ModalWindow
local View = Foundation.View

return function(a1)
    -- Line: 38
    -- upvalues: React (val), ModalWindow (val), View (val), HeaderBar (val), IconButton (val), ButtonStack (val)
    -- types: a1: table
    local v1 = not not a1.buttonStackProps
    return React.createElement(
        ModalWindow,
        {
            isFullHeight = false,
            screenSize = a1.screenSize,
            position = a1.position,
            anchorPoint = a1.anchorPoint,
        },
        {
            Content = React.createElement(
                View,
                {
                    tag = {
                        ["size-full-0 auto-y col"] = true,
                        ["padding-bottom-small"] = not v1,
                        ["padding-bottom-xxlarge"] = v1,
                    },
                },
                {
                    TitleContainer = React.createElement(
                        HeaderBar,
                        {
                            backgroundTransparency = 1,
                            margin = 10,
                            title = a1.title,
                            renderLeft = function() -- Line: 56; upvalues: React (upval), IconButton (upval), a1 (val)
                                return React.createElement(
                                    IconButton,
                                    {
                                        icon = "icons/navigation/close",
                                        onActivated = a1.onCloseClicked,
                                    }
                                )
                            end,
                            renderRight = function() -- Line: 62; upvalues: React (upval), IconButton (upval), a1 (val)
                                return React.createElement(
                                    IconButton,
                                    {icon = "icons/actions/info", onActivated = a1.onInfoClicked}
                                )
                            end,
                        }
                    ),
                    Underline = React.createElement(
                        View,
                        {tag = "size-full-0 stroke-standard stroke-default", LayoutOrder = 1}
                    ),
                    MiddleContent = React.createElement(
                        View,
                        {tag = "size-full-0 auto-y padding-x-xxlarge", LayoutOrder = 2},
                        a1.children
                    ),
                    Buttons = v1
                        and React.createElement(
                            View,
                            {tag = "size-full-0 padding-x-xxlarge auto-y", LayoutOrder = 3},
                            React.createElement(ButtonStack, a1.buttonStackProps)
                        ),
                }
            ),
        }
    )
end