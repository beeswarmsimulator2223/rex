-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.ClientServerButton
-- Decompile time: 2.49 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local Constants = require(script.Parent.Parent.Constants)
local FrameHeight = Constants.UtilityBarFormatting.FrameHeight
local SmallFrameHeight = Constants.UtilityBarFormatting.SmallFrameHeight
local ClientServerButtonWidth = Constants.UtilityBarFormatting.ClientServerButtonWidth
local ClientServerDropDownWidth = Constants.UtilityBarFormatting.ClientServerDropDownWidth
local UtilBar = Constants.Font.UtilBar
local UtilBar_2 = Constants.DefaultFontSize.UtilBar
local Text = Constants.Color.Text
local FullScreenDropDownButton = require(script.Parent.FullScreenDropDownButton)
local DropDown = require(script.Parent.DropDown)
local u44 = UDim2.new(0, ClientServerButtonWidth, 0, FrameHeight)
local u45 = {"Client", "Server"}
local v1 = Roact.Component:extend("ClientServerButton")

function v1.init(a1) -- Line: 21
    function a1.dropDownCallback(a1_2) -- Line: 22; upvalues: a1 (val)
        if a1_2 == 1 then
            a1.props.onClientButton()
            return
        end

        if a1_2 == 2 then
            a1.props.onServerButton()
        end
    end
end

function v1.render(a1)
    -- Line: 31
    -- upvalues: Constants (val), Roact (val), FullScreenDropDownButton (val), ClientServerDropDownWidth (val)
    -- upvalues: SmallFrameHeight (val), u45 (val), DropDown (val), ClientServerButtonWidth (val), FrameHeight (val)
    -- upvalues: UtilBar_2 (val), Text (val), UtilBar (val), u44 (val)
    local formFactor = a1.props.formFactor
    local useDropDown = a1.props.useDropDown
    local isClientView = a1.props.isClientView
    local layoutOrder = a1.props.layoutOrder
    local onServerButton = a1.props.onServerButton
    local onClientButton = a1.props.onClientButton
    local SelectedBlue = Constants.Color.SelectedBlue
    local UnselectedGray = Constants.Color.UnselectedGray

    if isClientView then
        UnselectedGray = Constants.Color.SelectedBlue
        SelectedBlue = Constants.Color.UnselectedGray
    end

    if formFactor == Constants.FormFactor.Small then
        return Roact.createElement(
            FullScreenDropDownButton,
            {
                buttonSize = UDim2.new(0, ClientServerDropDownWidth, 0, SmallFrameHeight),
                dropDownList = u45,
                selectedIndex = if not isClientView then 2 else 1,
                onSelection = a1.dropDownCallback,
                layoutOrder = layoutOrder,
            }
        )
    end

    if useDropDown then
        return Roact.createElement(
            DropDown,
            {
                buttonSize = UDim2.new(0, ClientServerDropDownWidth, 0, SmallFrameHeight),
                dropDownList = u45,
                selectedIndex = if not isClientView then 2 else 1,
                onSelection = a1.dropDownCallback,
                layoutOrder = layoutOrder,
            }
        )
    end

    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(0, 2 * ClientServerButtonWidth, 0, FrameHeight),
            LayoutOrder = layoutOrder,
        },
        {
            ClientButton = Roact.createElement(
                "TextButton",
                {
                    Text = u45[1],
                    TextSize = UtilBar_2,
                    TextColor3 = Text,
                    Font = UtilBar,
                    Size = u44,
                    AutoButtonColor = false,
                    BackgroundColor3 = UnselectedGray,
                    BackgroundTransparency = 0,
                    LayoutOrder = 1,
                    [Roact.Event.Activated] = onClientButton,
                }
            ),
            ServerButton = Roact.createElement(
                "TextButton",
                {
                    Text = u45[2],
                    TextSize = UtilBar_2,
                    TextColor3 = Text,
                    Font = UtilBar,
                    Size = u44,
                    AutoButtonColor = false,
                    Position = UDim2.new(0, ClientServerButtonWidth, 0, 0),
                    BackgroundColor3 = SelectedBlue,
                    BackgroundTransparency = 0,
                    LayoutOrder = 2,
                    [Roact.Event.Activated] = onServerButton,
                }
            ),
        }
    )
end

return v1