-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Components.AlertViewBuilder.AlertViewBuilder
-- Decompile time: 10.21 ms

local SocialLibraries = script:FindFirstAncestor("SocialLibraries")
local dependencies = require(SocialLibraries.dependencies)
local Roact = dependencies.Roact
local Cryo = dependencies.Cryo
local UIBlox = dependencies.UIBlox
local getTextBoundsAsync = dependencies.Foundation.Utility.getTextBoundsAsync
local Components = SocialLibraries.Components
local AlertViewLabel = require(Components.AlertView.AlertViewLabel)
local AlertViewTextbox = require(Components.AlertView.AlertViewTextbox)
local AlertViewSoakArea = require(Components.AlertView.AlertViewSoakArea)
local FitFrameVertical = require(script.Parent.Parent.FitFrameVertical)
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local v1 = Roact.Component:extend("AlertViewBuilder")
v1.defaultProps = {
    bodyText = "",
    displayTextbox = false,
    title = "",
    childComponentWidth = 220,
    soakAreaTransparency = 0.5,
    buttons = {},
    textboxes = {},
    onActivated = function() -- Line: 94
    end,
    onModalClose = function() -- Line: 95
    end,
    onModalStayOpen = function() -- Line: 96
    end,
    onModalOpen = function() -- Line: 97
    end,
    screenSize = Vector2.new(0, 0),
    soakAreaColor3 = Color3.fromRGB(255, 0, 255),
}

function v1.init(a1) -- Line: 109; upvalues: Roact (val), getTextBoundsAsync (val)
    local v1 = 0
    a1.refs = {}

    for k, v in pairs(a1.props.textboxes) do
        a1.refs[k] = (Roact.createRef())
        v1 = v1 + 1
    end

    a1.state = {numTextboxes = v1}
    a1.isMounted = false
    a1.textMeasurements = {}

    function a1.flushTextMeasurements() -- Line: 123; upvalues: a1 (val), getTextBoundsAsync (upval)
        local v1 = nil
        local v2 = nil

        for i, j in a1.textMeasurements, v1, v2 do
            if a1.props.textboxes[i] then
                for k, n in j do
                    if n.height == nil and not n.inFlight then
                        n.inFlight = true
                        task.spawn(function()
                            -- Line: 136
                            -- upvalues: getTextBoundsAsync (upval), n (val), a1 (upval), i (val), k (val)
                            local v1 = getTextBoundsAsync(n.text, n.font, n.fontSize, n.width)
                            n.inFlight = false
                            local v2 = a1.textMeasurements[i]

                            if v1 and a1.isMounted and v2 and v2[k] == n then
                                n.height = v1.Y
                                a1:setState(function(a1) -- Line: 148; types: a1: table
                                    return {
                                        textMeasurementVersion = (a1.textMeasurementVersion or 0) + 1,
                                    }
                                end)
                            end
                        end)
                    end
                end
            else
                a1.textMeasurements[i] = nil
            end
        end
    end

    function a1.scheduleTextMeasurementFlush() -- Line: 159; upvalues: a1 (val)
        if a1.textMeasurementFlushScheduled then
            return
        end

        a1.textMeasurementFlushScheduled = true
        task.defer(function() -- Line: 165; upvalues: a1 (upval)
            a1.textMeasurementFlushScheduled = false

            if a1.isMounted then
                a1.flushTextMeasurements()
            end
        end)
    end

    function a1.calcTextboxTextHeight(a1_2, a2, a3, a4)
        -- Line: 173
        -- upvalues: a1 (val)
        -- types: a1_2: table, a2: string?, a3: string, a4: string
        local v1

        if a2 and a2 ~= "" then
            v1 = a1_2.Font.Body.RelativeSize * a1_2.Font.BaseSize
            local Font = a1_2.Font.Body.Font
            local childComponentWidth = a1.props.childComponentWidth
            local v2 = a1.textMeasurements[a3]

            if not v2 then
                a1.textMeasurements[a3] = {}
            end

            local v3 = v2[a4]

            if v3
                and v3.text == a2
                and v3.font == Font
                and v3.fontSize == v1
                and v3.width == childComponentWidth then
                if v3.height ~= nil then
                    return v3.height
                end

                return v1
            end

            v2[a4] = {
                inFlight = false,
                text = a2,
                font = Font,
                fontSize = v1,
                width = childComponentWidth,
            }
            a1.scheduleTextMeasurementFlush()

            return v1
        end

        v1 = a1.textMeasurements[a3]

        if v1 then
            v1[a4] = nil
        end

        return 0
    end
end

function v1.didMount(a1) -- Line: 219
    a1.isMounted = true
    a1.flushTextMeasurements()

    if type(a1.props.onModalOpen) == "function" then
        a1.props.onModalOpen()
    end
end

function v1.didUpdate(a1) -- Line: 228
    a1.flushTextMeasurements()
end

function v1.willUnmount(a1) -- Line: 232
    a1.isMounted = false
end

function v1:reset() -- Line: 236
    for k, v in pairs(self.refs) do
        if v.current then
            v.current.Text = ""
        end
    end
end

function v1:makeButtonTable() -- Line: 244; upvalues: Cryo (val)
    local join, v1, v2
    local v3 = {buttons = {}}

    for i, v in ipairs(self.props.buttons) do
        table.insert(
            v3.buttons,
            {}
        )

        join = Cryo.Dictionary.join
        v2 = {
            props = Cryo.Dictionary.join(
                v.props,
                {
                    layoutOrder = i,
                    onActivated = function() -- Line: 253; upvalues: self (val), v (val)
                        self.props.onActivated()

                        local v1 = {}

                        for k, i in pairs(self.refs) do
                            v1[k] = i.current and i.current.Text or ""
                        end

                        if v.props.onActivated(v1) then
                            self.props.onModalStayOpen()
                            return
                        end

                        self:reset()
                        self:setState({displayingModal = false})
                        self.props.onModalClose()
                    end,
                }
            ),
        }
        v1 = join(v, v2)
        v3.buttons[i] = v1
    end

    return v3
end

function v1:makeTextboxList(a2)
    -- Line: 278
    -- upvalues: Roact (val), FitFrameVertical (val), AlertViewTextbox (val), AlertViewLabel (val)
    local belowTextAlignment, createElement, createElement_2, createElement_3, v1, v2, v3, v4, v5, v6, v7, v8
    local v9 = {}
    local Color = a2.Theme.TextDefault.Color

    if self.props.inputLengthExceeded then
        Color = a2.Theme.Alert.Color
    end

    local v10, v11 = self, a2

    for k, v in pairs(self.props.textboxes) do
        v8 = v10.calcTextboxTextHeight(v11, v.belowText, k, "belowText")
        v1 = v10.calcTextboxTextHeight(v11, v.warningText, k, "warningText")
        createElement = Roact.createElement
        v2 = {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            width = UDim.new(1, 0),
            LayoutOrder = v.LayoutOrder,
        }
        v3 = {}
        createElement_2 = Roact.createElement
        v6 = {
            onTextChanged = v.onTextChanged,
            PlaceholderText = v.PlaceholderText,
            Text = v.Text,
            LayoutOrder = 1,
        }
        v6[Roact.Ref] = v10.refs[k]
        v3[k] = (createElement_2(AlertViewTextbox, v6))
        v4 = k .. " Below Text"

        if not v.belowText or v.belowText == "" then
            v5 = nil
        else
            createElement_3 = Roact.createElement
            v7 = {BackgroundTransparency = 1, LayoutOrder = 2, Text = v.belowText}
            belowTextAlignment = v.belowTextAlignment or Enum.TextXAlignment.Left
            v7.TextXAlignment = belowTextAlignment
            v7.Size = UDim2.new(1, 0, 0, v8)
            v7.TextColor3 = Color
            v5 = createElement_3(AlertViewLabel, v7) or nil
        end

        v3[v4] = v5
        v4 = k .. " Warning Text"
        v5 = v.warningText
            and v.warningText ~= ""
                and Roact.createElement(
                    AlertViewLabel,
                    {
                        BackgroundTransparency = 1,
                        LayoutOrder = 3,
                        Text = v.warningText,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        Size = UDim2.new(1, 0, 0, v1),
                        TextColor3 = v11.Theme.Alert.Color,
                    }
                )
            or nil
        v3[v4] = v5
        v9[k] = (createElement(FitFrameVertical, v2, v3))
    end

    return v9
end

function v1:makeMiddleContent(a2) -- Line: 331; upvalues: Roact (val), FitFrameVertical (val)
    local u5 = self:makeTextboxList(a2)

    if self.state.numTextboxes == 0 then
        return nil
    end

    return function() -- Line: 340; upvalues: Roact (upval), FitFrameVertical (upval), u5 (val)
        return Roact.createElement(
            FitFrameVertical,
            {BorderSizePixel = 0, BackgroundTransparency = 1, width = UDim.new(1, 0)},
            {
                Textboxes = Roact.createElement(
                    FitFrameVertical,
                    {
                        BorderSizePixel = 0,
                        BackgroundTransparency = 1,
                        LayoutOrder = 1,
                        width = UDim.new(1, 0),
                    },
                    u5
                ),
            }
        )
    end
end

function v1.render(a1)
    -- Line: 356
    -- upvalues: UIBlox (val), Roact (val), AlertViewSoakArea (val), InteractiveAlert (val)
    assert(a1.props.displayTextbox or not a1.props.mandatoryInput)
    return UIBlox.Style.withStyle(function(a1_2)
        -- Line: 359
        -- upvalues: a1 (val), Roact (upval), AlertViewSoakArea (upval), InteractiveAlert (upval)
        return Roact.createElement(
            AlertViewSoakArea,
            {
                BackgroundColor3 = a1.props.soakAreaColor3,
                BackgroundTransparency = a1.props.soakAreaTransparency,
                Visible = a1.state.displayingModal,
            },
            {
                alertView = Roact.createElement(
                    InteractiveAlert,
                    {
                        title = a1.props.title,
                        bodyText = not (a1.props.bodyText == "") and a1.props.bodyText or nil,
                        middleContent = a1:makeMiddleContent(a1_2),
                        buttonStackInfo = a1:makeButtonTable(),
                        screenSize = a1.props.screenSize,
                    }
                ),
            }
        )
    end)
end

return v1