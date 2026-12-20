-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.ColorPicker.ColorInputs
-- Decompile time: 14.68 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Dash = require(Parent.Dash)
local React = require(Parent.React)

require(Foundation.Components.Types)

local Dropdown = require(Foundation.Components.Dropdown)
local NumberInput = require(Foundation.Components.NumberInput)
local TextInput = require(Foundation.Components.TextInput)
local View = require(Foundation.Components.View)
local ColorInputMode = require(Foundation.Enums.ColorInputMode)
local InputSize = require(Foundation.Enums.InputSize)
local NumberInputControlsVariant = require(Foundation.Enums.NumberInputControlsVariant)
local colorInputUtils = require(Foundation.Components.ColorPicker.colorInputUtils)
local colorUtils = require(Foundation.Components.ColorPicker.colorUtils)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)

require(Foundation.Providers.Style.Tokens)

local useTokens = require(Foundation.Providers.Style.useTokens)

local function createNumberInputElement(a1, a2, a3) -- Line: 38; upvalues: React (val), NumberInput (val), Dash (val)
    local v1 = a1.value:getValue()

    if v1 == nil then
        return React.createElement(
            NumberInput,
            Dash.join(
                {
                    value = -1,
                    onChanged = function(a1_2) -- Line: 51; upvalues: a1 (val); types: a1_2: number
                        if a1_2 ~= -1 then
                            a1.handler(a1_2, a1.component)
                        end
                    end,
                    controlsVariant = a2,
                    minimum = a1.minimum or 0,
                    maximum = a1.maximum or 255,
                    step = a1.step or 1,
                    precision = a1.precision or 0,
                    formatAsString = function(a1) -- Line: 61; types: a1: number
                        return ""
                    end,
                },
                a3
            )
        )
    end

    return React.createElement(
        NumberInput,
        Dash.join(
            {
                value = v1,
                onChanged = function(a1_2) -- Line: 72; upvalues: a1 (val); types: a1_2: number
                    a1.handler(a1_2, a1.component)
                end,
                controlsVariant = a2,
                minimum = a1.minimum or 0,
                maximum = a1.maximum or 255,
                step = a1.step or 1,
                precision = a1.precision or 0,
            },
            a3
        )
    )
end

local function renderInput(a1, a2, a3, a4, a5)
    -- Line: 84
    -- upvalues: InputSize (val), ColorInputMode (val), React (val), View (val), TextInput (val)
    -- upvalues: createNumberInputElement (val), NumberInputControlsVariant (val)
    -- types: a3: number, a4: string, a5: string?
    local v1 = if a4 ~= a2.key:lower() then ("-%*"):format((a2.key:lower())) else ""
    local v2 = {
        label = "",
        size = InputSize.XSmall,
        width = UDim.new(1, 0),
        LayoutOrder = a3,
        testId = ("%*-%*%*"):format(a5, a4, v1),
    }

    if a2.key == ColorInputMode.Hex then
        return React.createElement(
            View,
            {tag = "grow-1 size-0-full", LayoutOrder = a3},
            {
                Input = React.createElement(
                    TextInput,
                    {
                        label = "",
                        text = a2.value:getValue(),
                        onChanged = function(a1) -- Line: 109; upvalues: a2 (val); types: a1: string
                            a2.handler(a1, a2.component)
                        end,
                        placeholder = a2.placeholder or "#000000",
                        size = InputSize.XSmall,
                        width = UDim.new(1, 0),
                        testId = ("%*-%*"):format(a5, a4),
                    }
                ),
            }
        )
    end

    return React.createElement(
        View,
        {tag = "grow-1 size-0-full", LayoutOrder = a3},
        {Input = createNumberInputElement(a2, NumberInputControlsVariant.None, v2)}
    )
end

local u74 = {}
u74.alpha = React.createBinding(1)

return function(a1)
    -- Line: 143
    -- upvalues: ColorInputMode (val), withDefaults (val), u74 (val), useTokens (val), React (val), colorUtils (val)
    -- upvalues: View (val), TextInput (val), InputSize (val), colorInputUtils (val), renderInput (val)
    -- upvalues: withCommonProps (val), Dash (val), Dropdown (val)
    local availableModes = a1.availableModes

    if not availableModes then
        availableModes = {}
        availableModes[1] = ColorInputMode.RGB
        availableModes[2] = ColorInputMode.HSV
        availableModes[3] = ColorInputMode.Hex
        availableModes[4] = ColorInputMode.Brick
    end

    local u15 = withDefaults(a1, u74)
    local u17 = useTokens()
    local mode = u15.mode

    if not mode then
        mode = ColorInputMode.RGB
    end

    local color = u15.color
    local alpha = u15.alpha
    local useCallback = React.useCallback
    local v1 = {u15.onColorChanged}
    local u29 = useCallback(
        function(a1) -- Line: 153; upvalues: u15 (val)
            if u15.onColorChanged then
                u15.onColorChanged(a1)
            end
        end,
        v1
    )
    local onAlphaChanged = u15.onAlphaChanged
    local u33 = u15.onAlphaChanged ~= nil
    local u38 = color:map(function(a1) -- Line: 163; upvalues: colorUtils (upval)
        if colorUtils.isPartialHSV(a1) then
            return {}
        end

        local v1 = colorUtils.toColor3(a1)

        return {
            r = math.round(v1.R * 255),
            g = math.round(v1.G * 255),
            b = math.round(v1.B * 255),
        }
    end)
    local u42 = color:map(function(a1) -- Line: 176
        if type(a1) == "table" then
            return {h = a1.H, s = a1.S, v = a1.V}
        end

        local v1, v2, v3 = a1:ToHSV()

        return {
            h = math.round(v1 * 360),
            s = math.round(v2 * 100),
            v = math.round(v3 * 100),
        }
    end)
    local u46 = u38:map(function(a1) -- Line: 189; types: a1: table
        if a1.r ~= nil and a1.g ~= nil and a1.b ~= nil then
            return string.format("#%02X%02X%02X", a1.r, a1.g, a1.b)
        end

        return ""
    end)
    local v2 = {u38, u29}
    local u54 = React.useCallback(
        function(a1, a2) -- Line: 197; upvalues: u38 (val), u29 (val); types: a1: number, a2: string?
            local v1 = math.clamp(a1, 0, 255)
            local v2 = table.clone(u38:getValue())
            v2[a2] = v1

            if v2.r ~= nil and v2.g ~= nil and v2.b ~= nil then
                u29((Color3.fromRGB(v2.r, v2.g, v2.b)))
            end
        end,
        v2
    )
    local v3 = {onAlphaChanged}
    local u61 = React.useCallback(
        function(a1) -- Line: 213; upvalues: onAlphaChanged (val); types: a1: number
            if onAlphaChanged then
                onAlphaChanged(a1)
            end
        end,
        v3
    )
    local v4 = {u42, u29}
    local u68 = React.useCallback(
        function(a1, a2) -- Line: 219; upvalues: u42 (val), u29 (val); types: a1: number, a2: string?
            local v1 = table.clone(u42:getValue())

            if v1[a2] == nil and a1 == 0 then
                return
            end

            v1[a2] = (math.clamp(a1, 0, if a2 ~= "h" then 100 else 360))
            u29((Color3.fromHSV(v1.h / 360, (v1.s or 100) / 100, (v1.v or 100) / 100)))
        end,
        v4
    )
    local v5 = {u29}
    local u74_2 = React.useCallback(
        function(a1) -- Line: 233; upvalues: u29 (val); types: a1: string
            local v1 = a1:gsub("#", ""):upper()

            if v1:match("^%x%x%x%x%x%x$") then
                local v2 = tonumber(v1:sub(1, 2), 16)
                local v3 = tonumber(v1:sub(3, 4), 16)
                local v4 = tonumber(v1:sub(5, 6), 16)

                if v2 and v3 and v4 then
                    u29((Color3.fromRGB(v2, v3, v4)))
                end
            end
        end,
        v5
    )
    local v6 = {u33}
    v4 = React.useMemo(
        function() -- Line: 250; upvalues: ColorInputMode (upval), u33 (val), availableModes (val)
            local id, v1, v2, v3
            local v4 = {
                {id = ColorInputMode.RGB, text = ColorInputMode.RGB},
                {id = ColorInputMode.HSV, text = ColorInputMode.HSV},
                {id = ColorInputMode.Hex, text = ColorInputMode.Hex},
                {id = ColorInputMode.Brick, text = ColorInputMode.Brick},
            }

            if u33 then
                table.insert(
                    v4,
                    2,
                    {id = ColorInputMode.RGBA, text = ColorInputMode.RGBA}
                )
            end

            local v5 = availableModes

            if not v5 then
                return v4
            end

            local v6 = {}
            local v7 = nil
            local v8 = nil

            for i, j in v4, v7, v8 do
                id = j.id
                v1 = nil
                v2 = nil

                for k, n in v5, v1, v2 do
                    v3 = true

                    if id ~= n then
                        v3 = false

                        if id == ColorInputMode.RGBA then
                            v3 = false

                            if n == ColorInputMode.RGB then
                                v3 = u33
                            end
                        end
                    end

                    if v3 then
                        table.insert(v6, j)
                        break
                    end
                end
            end

            return v6
        end,
        v6
    )
    local v7 = {mode, u33}

    React.useEffect(
        function() -- Line: 286; upvalues: mode (val), ColorInputMode (upval), u33 (val), u15 (val)
            if mode == ColorInputMode.RGBA and not u33 and u15.onModeChanged then
                u15.onModeChanged(ColorInputMode.RGB)
            end
        end,
        v7
    )

    return React.createElement(
        View,
        withCommonProps(
            u15,
            {tag = "row gap-xsmall size-full-600"}
        ),
        Dash.join(
            {
                ModeDropdown = if not (#v4 > 1) then
                    nil
                else
                    React.createElement(
                        Dropdown.Root,
                        {
                            label = "",
                            items = v4,
                            value = mode,
                            onItemChanged = function(a1) -- Line: 347; upvalues: u15 (val)
                                if u15.onModeChanged then
                                    u15.onModeChanged(a1)
                                end
                            end,
                            size = InputSize.XSmall,
                            width = UDim.new(0, u17.Size.Size_1600),
                            testId = ("%*--mode-dropdown"):format(u15.testId),
                        }
                    ),
            },
            ((function()
                -- Line: 295
                -- upvalues: mode (val), ColorInputMode (upval), React (upval), View (upval), TextInput (upval)
                -- upvalues: color (val), InputSize (upval), u15 (val), colorInputUtils (upval), u38 (val), u42 (val)
                -- upvalues: u46 (val), alpha (val), u54 (val), u68 (val), u74_2 (val), u61 (val), u17 (val)
                -- upvalues: renderInput (upval)
                local v1, v2, v3

                if mode == ColorInputMode.Brick then
                    return {
                        BrickColorName = React.createElement(
                            View,
                            {tag = "grow-1 size-0-full", LayoutOrder = 1},
                            {
                                Input = React.createElement(
                                    TextInput,
                                    {
                                        isDisabled = true,
                                        label = "",
                                        text = BrickColor.new(color:getValue()).Name,
                                        onChanged = function() -- Line: 304
                                        end,
                                        size = InputSize.XSmall,
                                        width = UDim.new(1, 0),
                                        testId = ("%*-brick-name"):format(u15.testId),
                                    }
                                ),
                            }
                        ),
                    }
                end

                local v4 = (colorInputUtils.createInputConfigs(u38, u42, u46, alpha, u54, u68, u74_2, u61, u17))[mode]

                if not v4 then
                    return nil
                end

                local v5 = {}

                for i, v in ipairs(v4) do
                    v2 = v.key .. "Input"
                    v3 = renderInput
                    v1 = mode:lower()
                    v5[v2] = (v3(u17, v, i, v1, u15.testId))
                end

                return v5
            end)())
        )
    )
end