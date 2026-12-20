-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Components.EventNotFoundModal
-- Decompile time: 2.57 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local React = require(VirtualEvents.Parent.React)
local UIBlox = require(VirtualEvents.Parent.UIBlox)
local useSelector = require(VirtualEvents.Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useLocalization = (require(VirtualEvents.Parent.Localization)).Hooks.useLocalization
local PartialPageModal = UIBlox.App.Dialog.Modal.PartialPageModal
local EmptyState = UIBlox.App.Indicator.EmptyState

local function selectScreenSize(a1) -- Line: 11
    return a1.ScreenSize
end

return function(a1)
    -- Line: 19
    -- upvalues: useSelector (val), selectScreenSize (val), useLocalization (val), React (val), PartialPageModal (val)
    -- upvalues: EmptyState (val)
    -- types: a1: table
    return React.createElement(
        PartialPageModal,
        {
            position = UDim2.fromScale(0.5, 0.5),
            anchorPoint = Vector2.new(0.5, 0.5),
            screenSize = (useSelector(selectScreenSize)) - Vector2.new(40, 0),
            contentPadding = UDim.new(0, 24),
            onCloseClicked = a1.onClose,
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
                    Padding = React.createElement(
                        "UIPadding",
                        {
                            PaddingTop = UDim.new(0, 80),
                            PaddingBottom = UDim.new(0, 20),
                        }
                    ),
                    EventNotFound = React.createElement(
                        EmptyState,
                        {
                            text = (useLocalization({notFound = "Feature.VirtualEvents.EventNotFound"})).notFound,
                        }
                    ),
                }
            ),
        }
    )
end