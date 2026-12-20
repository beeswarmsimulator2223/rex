-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.ModalBottomSheet.ModalBottomSheet
-- Decompile time: 5.56 ms

local Parent = script.Parent.Parent.Parent
local Otter = require(Parent.Otter)
local Roact = require(Parent.Roact)
local Cryo = require(Parent.Cryo)
local t = require(Parent.t)
local withStyle = require(Parent.UIBlox.Core.Style.withStyle)
local ModalBottomSheetButton = require(script.Parent.ModalBottomSheetButton)
local v1 = Roact.PureComponent:extend("ModalBottomSheet")
local u32 = {frequency = 4, dampingRatio = 1}
v1.validateProps = t.strictInterface({
    buttonModels = t.array(t.table),
    screenWidth = t.number,
    onDismiss = t.callback,
    showImages = t.optional(t.boolean),
    bottomGap = t.optional(t.number),
    sheetContentXSize = t.optional(t.UDim),
    sheetContentXPosition = t.optional(t.UDim),
})
v1.defaultProps = {
    bottomGap = 0,
    showImages = true,
    sheetContentXSize = UDim.new(1, 0),
    sheetContentXPosition = UDim.new(0, 0),
}

function v1.init(a1) -- Line: 49; upvalues: Otter (val), Roact (val)
    a1.motor = Otter.createSingleMotor(0)
    a1.ref = Roact.createRef()
    a1.active = true
end

function v1.render(a1)
    -- Line: 55
    -- upvalues: Cryo (val), Roact (val), ModalBottomSheetButton (val), withStyle (val), Otter (val), u32 (val)
    local join, v1, v2, v3
    local sheetContentXPosition = a1.props.sheetContentXPosition
    local sheetContentXSize = a1.props.sheetContentXSize
    a1.sheetHeight = #a1.props.buttonModels * 56

    if #a1.props.buttonModels >= 7 then
        a1.sheetHeight = 420
    end

    local u96 = {}

    for i, v in ipairs(a1.props.buttonModels) do
        join = Cryo.Dictionary.join
        v2 = {
            elementHeight = 56,
            hasRoundTop = i == 1,
            hasRoundBottom = i == #a1.props.buttonModels,
            isFixed = 600 < a1.props.screenWidth,
            showImage = a1.props.showImages,
            LayoutOrder = i,
            onActivatedAndDismissed = function(a1_2) -- Line: 72; upvalues: v (val), a1 (val)
                if v.onActivated then
                    v.onActivated(a1_2)
                end

                if not v.stayOnActivated then
                    a1.props.onDismiss()
                end
            end,
        }
        v3 = join(v, v2)
        v1 = "button " .. i
        u96[v1] = (Roact.createElement(ModalBottomSheetButton, v3))
    end

    u96.layout = Roact.createElement(
        "UIListLayout",
        {
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            FillDirection = Enum.FillDirection.Vertical,
            SortOrder = Enum.SortOrder.LayoutOrder,
        }
    )

    return withStyle(function(a1_2)
        -- Line: 91
        -- upvalues: Roact (upval), a1 (val), Otter (upval), u32 (upval), sheetContentXSize (val)
        -- upvalues: sheetContentXPosition (val), u96 (val)
        local createElement = Roact.createElement
        local v1 = {BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.new(1, 0, 1, 0)}
        local v2 = {}
        local createElement_2 = Roact.createElement
        local v3 = {
            ZIndex = 0,
            AutoButtonColor = false,
            BackgroundColor3 = a1_2.Theme.Overlay.Color,
            BackgroundTransparency = a1_2.Theme.Overlay.Transparency,
            BorderSizePixel = 0,
            Selectable = false,
            Size = UDim2.new(1, 0, 1, 0),
            Text = "",
        }

        v3[Roact.Event.Activated] = function() -- Line: 106; upvalues: a1 (upval), Otter (upval), u32 (upval)
            a1.active = false
            local v1 = u32

            a1.motor:setGoal((Otter.spring(0, v1)))
        end

        v2.Background = createElement_2("TextButton", v3)
        local createElement_3 = Roact.createElement
        v3 = {
            BackgroundTransparency = 1,
            Size = UDim2.new(sheetContentXSize.Scale, sheetContentXSize.Offset, 0, a1.sheetHeight),
            Position = UDim2.new(sheetContentXPosition.Scale, sheetContentXPosition.Offset, 1, 0),
            Selectable = false,
            ScrollBarThickness = 0,
            CanvasSize = UDim2.new(sheetContentXSize.Scale, sheetContentXSize.Offset, 0, #a1.props.buttonModels * 56),
            ClipsDescendants = true,
        }
        v3[Roact.Ref] = a1.ref
        v2.SheetContent = createElement_3("ScrollingFrame", v3, u96)

        return createElement("Frame", v1, v2)
    end)
end

function v1.didMount(a1) -- Line: 130; upvalues: Otter (val), u32 (val)
    local sheetContentXPosition = a1.props.sheetContentXPosition
    a1.motor:onStep(function(a1_2) -- Line: 132; upvalues: a1 (val), sheetContentXPosition (val)
        if a1.ref.current then
            a1.ref.current.Position = UDim2.new(sheetContentXPosition.Scale, sheetContentXPosition.Offset, 1, -(a1.sheetHeight + a1.props.bottomGap) * a1_2)
        end
    end)

    a1.motor:setGoal((Otter.spring(1, u32)))

    a1.motor:onComplete(function() -- Line: 143; upvalues: a1 (val)
        if not a1.active then
            a1.props.onDismiss()
        end
    end)

    a1.motor:start()
end

function v1.willUnmount(a1) -- Line: 151
    a1.motor:destroy()
end

return v1