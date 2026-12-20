-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.HelpPage.HelpPage.Components.Gamepad.GamepadHelpPage
-- Decompile time: 24.85 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local UserInputService = game:GetService("UserInputService")
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Display = require(Parent.Display)

require(Parent_2.Configs.ConfigTypes)
require(Parent_2.Components.Common.ActionText)

local GamepadList = require(Parent_2.Components.Gamepad.GamepadList)
local DiagramLayoutView = require(Parent_2.Components.Common.DiagramLayoutView)
local Constants = require(Parent_2.Constants)
local useKeybinds = require(Parent_2.Hooks.useKeybinds)
local SignalsReact = require(Parent.SignalsReact)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local useDeviceOrientation = RobloxAppHooks.useDeviceOrientation
local DeviceOrientationMode = RobloxAppEnums.DeviceOrientationMode
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local FFlagHelpPageCCL = require(Parent_2.Flags.FFlagHelpPageCCL)

local function getGamepadInput(a1, a2, a3)
    -- Line: 41
    -- upvalues: FFlagHelpPageCCL (val), Constants (val)
    -- types: a1: table, a2: boolean
    local gamepadInput = a1.gamepadInput

    if gamepadInput == nil then
        return nil
    end

    local spatialGamepadInput = if not FFlagHelpPageCCL then
        gamepadInput.input
    else
        if not a2 then
            gamepadInput.input
        else
            if gamepadInput.spatialGamepadInput == nil then
                gamepadInput.input
            else
                gamepadInput.spatialGamepadInput

    if spatialGamepadInput == nil then
        if a2 then
            return gamepadInput.spatialGamepadInput
        end

        if Constants.HELP_PAGE.GAMEPAD_PLAYSTATION_PLATFORMS[a3] then
            return gamepadInput.playstationInput
        end

        spatialGamepadInput = gamepadInput.xboxInput
    end

    return spatialGamepadInput
end

local function getAbilitySlot(a1) -- Line: 69; types: a1: string
    return (tonumber((string.match(a1, "^AbilityAction(%d+)$"))))
end

local function getResolvedControls(a1, a2, a3)
    -- Line: 73
    -- upvalues: FFlagHelpPageCCL (val), Constants (val)
    -- types: a1: table, a2: boolean
    local v1
    local u3 = {}
    local v2 = {}

    local function addControl(a1)
        -- Line: 81
        -- upvalues: a2 (val), a3 (val), FFlagHelpPageCCL (upval), Constants (upval), u3 (val)
        local v1, v2, v3, v4
        local v5 = a2
        local gamepadInput = a1.gamepadInput

        if gamepadInput ~= nil then
            local spatialGamepadInput = if not FFlagHelpPageCCL then
                gamepadInput.input
            else
                if not v5 then
                    gamepadInput.input
                else
                    if gamepadInput.spatialGamepadInput == nil then
                        gamepadInput.input
                    else
                        gamepadInput.spatialGamepadInput

            if spatialGamepadInput == nil then
                spatialGamepadInput = if not v5 then
                    if not Constants.HELP_PAGE.GAMEPAD_PLAYSTATION_PLATFORMS[a3] then
                        gamepadInput.xboxInput
                    else
                        gamepadInput.playstationInput
                else
                    gamepadInput.spatialGamepadInput
            end

            v1 = spatialGamepadInput
        else
            v1 = nil
        end

        if v1 == nil then
            return
        end

        for i, v in ipairs(v1) do
            if not a2 or Constants.HELP_PAGE.GAMEPAD_ICON_MAP_SPATIAL[v] ~= nil then
                v2 = {v}
                v3 = tostring(v)
                v4 = u3[v3]

                if v4 ~= nil then
                    table.insert(
                        v4.actionLabels,
                        {label = a1.label, disabled = a1.disabled}
                    )
                else
                    u3[v3] = {
                        label = a1.label,
                        gamepadInput = {input = v2},
                        actionLabels = {{label = a1.label, disabled = a1.disabled}},
                    }
                end
            end
        end
    end

    for i, j in a1 do
        v1 = tonumber((string.match(i, "^AbilityAction(%d+)$")))

        if v1 ~= nil then
            v2[v1] = j
        else
            addControl(j)
        end
    end

    local v3 = {}

    for k in v2 do
        table.insert(v3, k)
    end

    table.sort(v3)

    for i2, v in ipairs(v3) do
        addControl(v2[v])
    end

    return u3
end

return React.memo(function(a1)
    -- Line: 141
    -- upvalues: UserInputService (val), useDeviceOrientation (val), useKeybinds (val), useTokens (val), React (val)
    -- upvalues: SignalsReact (val), Display (val), Constants (val), DeviceOrientationMode (val), FFlagHelpPageCCL (val)
    -- upvalues: getResolvedControls (val), DiagramLayoutView (val), GamepadList (val), View (val)
    -- types: a1: table
    local v1, v2, v3, v4, v5, v6
    local Platform = if not a1.getPlatform then
        UserInputService:GetPlatform()
    else
        a1.getPlatform()
    local v7 = useDeviceOrientation()
    local controls = useKeybinds().controls
    local u14 = useTokens()
    local u18, u19 = React.useState((1 / 0))
    local u23, u24 = React.useState(nil)
    local u28, u29 = React.useState(nil)
    local u38 = SignalsReact.useSignalState((SignalsReact.useSignalState(Display.GetDisplayStore)).getViewportSize)
    local u57 = not a1.isSpatial

    if u57 then
        if u38.X < Constants.HELP_PAGE.TOUCH_OFFSETS.SMALL_SCREEN_CUTOFF_X then
            u57 = v7 == DeviceOrientationMode.Portrait
        else
            u57 = false

            if u38.Y < Constants.HELP_PAGE.TOUCH_OFFSETS.SMALL_SCREEN_CUTOFF_Y then
                u57 = v7 == DeviceOrientationMode.Portrait
            end
        end
    end

    local useMemo = React.useMemo
    local v8 = if not FFlagHelpPageCCL then {controls} else {controls, Platform, a1.isSpatial}
    v1, v2, v8 = useMemo(
        function()
            -- Line: 156
            -- upvalues: FFlagHelpPageCCL (upval), getResolvedControls (upval), controls (val), a1 (val), Platform (val)
            -- upvalues: Constants (upval)
            local gamepadInput, input_2, v1
            local v2 = {}
            local v3 = {}
            local v4 = {}

            if FFlagHelpPageCCL then
                local input

                for k, v in pairs((getResolvedControls(controls, a1.isSpatial, Platform))) do
                    input = v.gamepadInput.input

                    if input ~= nil and #input > 0 then
                        if not (Constants.HELP_PAGE.GAMEPAD_LAYOUT_ORDER[input[1]]
                            <= Constants.HELP_PAGE.GAMEPAD_CUTOFFS.LEFT_COL) then
                            v4[k] = v
                        else
                            v2[k] = v
                        end
                    end
                end

                return v2, v3, v4
            end

            local v5 = nil
            local v6 = nil

            for i, j in controls, v5, v6 do
                if j.gamepadInput ~= nil then
                    gamepadInput = j.gamepadInput
                    input_2 = gamepadInput.input

                    if input_2 == nil then
                        input_2 = if not a1.isSpatial then
                            if not Constants.HELP_PAGE.GAMEPAD_PLAYSTATION_PLATFORMS[Platform] then
                                gamepadInput.xboxInput
                            else
                                gamepadInput.playstationInput
                        else
                            gamepadInput.spatialGamepadInput
                    end

                    if input_2 ~= nil and #input_2 > 0 then
                        v1 = Constants.HELP_PAGE.GAMEPAD_LAYOUT_ORDER[input_2[1]]

                        if v1 <= Constants.HELP_PAGE.GAMEPAD_CUTOFFS.LEFT_COL then
                            v2[i] = j
                        elseif not (v1 <= Constants.HELP_PAGE.GAMEPAD_CUTOFFS.BOTTOM_RIGHT_COL)
                            or not Constants.HELP_PAGE.GAMEPAD_PLAYSTATION_PLATFORMS[Platform] then
                            v4[i] = j
                        else
                            v3[i] = j
                        end
                    end
                end
            end

            return v2, v3, v4
        end,
        v8
    )
    local v9 = React.createElement(
        "ImageLabel",
        {
            Name = "GamepadImage",
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            ScaleType = Enum.ScaleType.Fit,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Image = if not a1.isSpatial then
                "rbxasset://textures/ui/Gamepad/Controller@3x.png"
            else
                "rbxasset://textures/ui/Gamepad/VRController.png",
        }
    )
    local useMemo_2 = React.useMemo
    local v10 = if not FFlagHelpPageCCL then
        {u38}
    else
        {u38, a1.isSpatial, u14.Size.Size_2400}
    local v11 = useMemo_2(
        function() -- Line: 233; upvalues: a1 (val), u38 (val), Constants (upval), u14 (val)
            if a1.isSpatial then
                return UDim.new(0, u14.Size.Size_2400)
            end

            if not (u38.X < Constants.HELP_PAGE.TOUCH_OFFSETS.SMALL_SCREEN_CUTOFF_X)
                and not (u38.Y < Constants.HELP_PAGE.GAMEPAD_SIZES.NO_PADDING_CUTOFF_Y) then
                return UDim.new(0, u14.Size.Size_2400)
            end

            return UDim.new(0, 0)
        end,
        v10
    )
    local useMemo_3 = React.useMemo
    local v12 = if not FFlagHelpPageCCL then
        {u38, u18, a1.isSpatial}
    else
        {u18, a1.isSpatial, u57, u23, u28}
    v3, v10, v12, v4, v5, v6 = useMemo_3(
        function()
            -- Line: 254
            -- upvalues: a1 (val), FFlagHelpPageCCL (upval), Constants (upval), u18 (val), u57 (val), u23 (val)
            -- upvalues: u28 (val)
            if a1.isSpatial and not FFlagHelpPageCCL then
                return (Vector2.new(1, 0.5)),
                    (UDim2.new(Constants.HELP_PAGE.GAMEPAD_SIZES.LEFT_COL_SCALE, 0, 0, u18 * Constants.HELP_PAGE.GAMEPAD_SIZES.IMAGE_MULTIPLIER_VR * 0.5 / Constants.HELP_PAGE.GAMEPAD_SIZES.IMAGE_ASPECT_RATIO)),
                    (Vector2.new(0, 0.5)),
                    (UDim2.new(Constants.HELP_PAGE.GAMEPAD_SIZES.RIGHT_COL_SCALE_VR, 0, 0, u18 * Constants.HELP_PAGE.GAMEPAD_SIZES.IMAGE_MULTIPLIER_VR * 0.5 / Constants.HELP_PAGE.GAMEPAD_SIZES.IMAGE_ASPECT_RATIO)),
                    Constants.HELP_PAGE.GAMEPAD_SIZES.COL_SCALE_VR,
                    Constants.HELP_PAGE.GAMEPAD_SIZES.IMAGE_MULTIPLIER_VR
            end

            if u57 then
                return (Vector2.new(0, 0)),
                    (UDim2.fromOffset(0, u18 * Constants.HELP_PAGE.GAMEPAD_SIZES.IMAGE_MULTIPLIER_PORTRAIT / Constants.HELP_PAGE.GAMEPAD_SIZES.IMAGE_ASPECT_RATIO)),
                    (Vector2.new(1, 0)),
                    (UDim2.new(1, 0, 0, u18 * Constants.HELP_PAGE.GAMEPAD_SIZES.IMAGE_MULTIPLIER_PORTRAIT / Constants.HELP_PAGE.GAMEPAD_SIZES.IMAGE_ASPECT_RATIO)),
                    Constants.HELP_PAGE.GAMEPAD_SIZES.COL_SCALE_PORTRAIT,
                    Constants.HELP_PAGE.GAMEPAD_SIZES.IMAGE_MULTIPLIER_PORTRAIT
            end

            local v1 = u18 * Constants.HELP_PAGE.GAMEPAD_SIZES.LEFT_COL_SCALE
            local v2 = u18 * (1 - Constants.HELP_PAGE.GAMEPAD_SIZES.RIGHT_COL_SCALE)
            local v3 = 1

            if u23 ~= nil and u28 ~= nil and 0 < u23.X and 0 < u28.X then
                if v1 < u23.X or v2 < u28.X then
                    v3 = math.min(v1 / u23.X, v2 / u28.X)
                end
            end

            return (Vector2.new(1, 0)),
                (UDim2.fromScale(Constants.HELP_PAGE.GAMEPAD_SIZES.LEFT_COL_SCALE, 0)), (Vector2.new(0, 0)),
                (UDim2.fromScale(Constants.HELP_PAGE.GAMEPAD_SIZES.RIGHT_COL_SCALE, 0)), v3,
                Constants.HELP_PAGE.GAMEPAD_SIZES.IMAGE_MULTIPLIER_DEFAULT
        end,
        v12
    )
    local COL_SIZE_PORTRAIT = if not FFlagHelpPageCCL then
        if not FFlagHelpPageCCL then nil else Constants.HELP_PAGE.GAMEPAD_SIZES.COL_SIZE
    else
        if not u57 then
            if not FFlagHelpPageCCL then nil else Constants.HELP_PAGE.GAMEPAD_SIZES.COL_SIZE
        else
            Constants.HELP_PAGE.GAMEPAD_SIZES.COL_SIZE_PORTRAIT

    if FFlagHelpPageCCL then
        return React.createElement(
            DiagramLayoutView,
            {
                testId = "Gamepad",
                diagramTestId = "VRGamepadInstructions",
                layout = {
                    leftAnchor = v3,
                    leftPosition = v10,
                    rightAnchor = v12,
                    rightPosition = v4,
                    columnWidth = COL_SIZE_PORTRAIT,
                    columnTopPadding = UDim.new(0, u14.Padding.Large),
                    columnScale = v5,
                    diagramSize = Vector2.new(u18 * v6, u18 * v6 / Constants.HELP_PAGE.GAMEPAD_SIZES.IMAGE_ASPECT_RATIO),
                    topPadding = v11,
                },
                left = React.createElement(
                    GamepadList,
                    {
                        layoutOrderReversed = false,
                        addBlankIcon = false,
                        controls = v1,
                        isSpatial = a1.isSpatial,
                        platform = Platform,
                    }
                ),
                right = React.createElement(
                    GamepadList,
                    {
                        layoutOrderReversed = true,
                        addBlankIcon = false,
                        controls = v8,
                        isSpatial = a1.isSpatial,
                        platform = Platform,
                    }
                ),
                diagram = v9,
                onSizeChanged = function(a1) -- Line: 370; upvalues: u19 (val); types: a1: userdata
                    u19(a1.AbsoluteSize.X)
                end,
                onLeftSizeChanged = function(a1) -- Line: 373; upvalues: u23 (val), u24 (val); types: a1: userdata
                    if u23 == nil then
                        u24(a1.AbsoluteSize)
                    end
                end,
                onRightSizeChanged = function(a1) -- Line: 378; upvalues: u28 (val), u29 (val); types: a1: userdata
                    if u28 == nil then
                        u29(a1.AbsoluteSize)
                    end
                end,
            }
        )
    end

    return React.createElement(
        View,
        {
            tag = "size-full-0 auto-y",
            padding = {top = v11},
            onAbsoluteSizeChanged = function(a1) -- Line: 391; upvalues: u19 (val); types: a1: userdata
                u19(a1.AbsoluteSize.X)
            end,
        },
        {
            LeftColContainer = React.createElement(
                View,
                {
                    tag = "auto-xy padding-top-large",
                    AnchorPoint = v3,
                    Position = v10,
                    scale = v5,
                    onAbsoluteSizeChanged = function(a1) -- Line: 400; upvalues: u23 (val), u24 (val); types: a1: userdata
                        if u23 == nil then
                            u24(a1.AbsoluteSize)
                        end
                    end,
                },
                {
                    LeftCol = React.createElement(
                        GamepadList,
                        {
                            layoutOrderReversed = false,
                            addBlankIcon = false,
                            controls = v1,
                            isSpatial = a1.isSpatial,
                            platform = Platform,
                        }
                    ),
                }
            ),
            ImageComponentContainer = React.createElement(
                View,
                {
                    testId = "VRGamepadInstructions",
                    Position = UDim2.fromScale(0.5, 0),
                    AnchorPoint = Vector2.new(0.5, 0),
                    Size = UDim2.fromOffset(u18 * v6, u18 * v6 / Constants.HELP_PAGE.GAMEPAD_SIZES.IMAGE_ASPECT_RATIO),
                },
                {ImageComponent = v9}
            ),
            RightColContainer = React.createElement(
                View,
                {
                    tag = "auto-xy padding-top-large",
                    AnchorPoint = v12,
                    Position = v4,
                    scale = v5,
                    onAbsoluteSizeChanged = function(a1) -- Line: 431; upvalues: u28 (val), u29 (val); types: a1: userdata
                        if u28 == nil then
                            u29(a1.AbsoluteSize)
                        end
                    end,
                },
                {
                    RightCol = React.createElement(
                        View,
                        {tag = "col auto-xy"},
                        {
                            TopRightColContainer = React.createElement(
                                View,
                                {tag = "auto-xy", LayoutOrder = 1},
                                {
                                    TopRightCol = React.createElement(
                                        GamepadList,
                                        {
                                            layoutOrderReversed = true,
                                            addBlankIcon = false,
                                            controls = v8,
                                            isSpatial = a1.isSpatial,
                                            platform = Platform,
                                        }
                                    ),
                                }
                            ),
                            BottomRightColContainer = React.createElement(
                                View,
                                {tag = "auto-xy", LayoutOrder = 2},
                                {
                                    BottomRightCol = React.createElement(
                                        GamepadList,
                                        {
                                            layoutOrderReversed = true,
                                            addBlankIcon = true,
                                            controls = v2,
                                            isSpatial = a1.isSpatial,
                                            platform = Platform,
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end)