-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components._CheckboxDropdown
-- Decompile time: 1.75 ms

local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui").RobloxGui
local Roact = require(CorePackages.Packages.Roact)
local Constants = require(script.Parent.Parent.Constants)
local v1 = Roact.Component:extend("CheckboxDropdown")

function v1.render(a1) -- Line: 10; upvalues: Roact (val), Constants (val)
    local v1 = a1.props[Roact.Children] or {}
    local absolutePosition = a1.props.absolutePosition
    local frameWidth = a1.props.frameWidth
    local elementHeight = a1.props.elementHeight
    local numElements = a1.props.numElements
    local dropdownTargetGui = a1.props.dropdownTargetGui
    local onCloseCheckbox = a1.props.onCloseCheckbox
    local v2 = elementHeight * numElements

    return Roact.createElement(
        Roact.Portal,
        {
            target = not (dropdownTargetGui == nil) and dropdownTargetGui
                or game:GetService("CoreGui").DevConsoleMaster,
        },
        {
            InputCatcher = Roact.createElement(
                "Frame",
                {
                    Size = UDim2.new(1, 0, 1, 0),
                    Position = UDim2.new(0, 0, 0, 0),
                    BackgroundTransparency = 1,
                    [Roact.Event.InputEnded] = onCloseCheckbox,
                },
                {
                    OuterFrame = Roact.createElement(
                        "ImageButton",
                        {
                            AutoButtonColor = false,
                            BackgroundTransparency = 0,
                            Size = UDim2.new(0, frameWidth, 0, 24 + v2),
                            Position = absolutePosition,
                            BackgroundColor3 = Constants.Color.TextBoxGray,
                        },
                        {
                            innerFrame = Roact.createElement(
                                "Frame",
                                {
                                    BackgroundTransparency = 1,
                                    Position = UDim2.new(0, 12, 0, 12),
                                    Size = UDim2.new(0, frameWidth, 0, v2),
                                },
                                v1
                            ),
                        }
                    ),
                }
            ),
        }
    )
end

return v1