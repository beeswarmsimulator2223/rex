-- Script path: game:GetService("CoreGui").RobloxGui.Modules.SelfieView.Components.Window
-- Decompile time: 27.02 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local Packages = CorePackages.Packages
local useLocalization = require(CorePackages.Workspace.Packages.Localization).Hooks.useLocalization
local React = require(Packages.React)
local RoactUtils = require(CorePackages.Workspace.Packages.RoactUtils)
local useAppPolicy = require(CorePackages.Workspace.Packages.UniversalAppPolicy).useAppPolicy
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local LuauPolyfill = require(Packages.LuauPolyfill)
local setTimeout = LuauPolyfill.setTimeout
local clearTimeout = LuauPolyfill.clearTimeout

require(script.Parent.Parent.Parent.Chrome.ChromeShared.Service.WindowSizeSignal)

local useWindowSizeIsLarge = require(script.Parent.Parent.Parent.Chrome.ChromeShared.Hooks.useWindowSizeIsLarge)
local UIBlox = require(Packages.UIBlox)
local Interactable = UIBlox.Core.Control.Interactable
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local useStyle = UIBlox.Core.Style.useStyle
local withTooltip = UIBlox.App.Dialog.TooltipV2.withTooltip
local TooltipOrientation = UIBlox.App.Dialog.Enum.TooltipOrientation
local ControlState = UIBlox.Core.Control.Enum.ControlState
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local CameraStatusIcon = require(script.Parent.CameraStatusIcon)
local CameraStatusDot = require(script.Parent.CameraStatusDot)
local SizingUtils = require(script.Parent.Parent.Utils.SizingUtils)
local FaceChatUtils = require(script.Parent.Parent.Utils.FaceChatUtils)
local ModelUtils = require(script.Parent.Parent.Utils.ModelUtils)
local useCameraOn = require(script.Parent.Parent.Hooks.useCameraOn)
local useLocalPlayer = require(script.Parent.Parent.Hooks.useLocalPlayer)
local useTrackerMessage = require(script.Parent.Parent.Hooks.useTrackerMessage)
local useTooltipDismissal = require(script.Parent.Parent.Hooks.useTooltipDismissal)
local useScreenSize = require(CoreGui.RobloxGui.Modules.Common.Hooks.useScreenSize)
local Constants = require(script.Parent.Parent.Parent.Chrome.ChromeShared.Unibar.Constants)
local Chrome = script.Parent.Parent.Parent.Chrome
local Service = if not require(CorePackages.Workspace.Packages.Chrome).Enabled() then
    nil
else
    require(Chrome.Service)
local UnibarStyle = require(CorePackages.Workspace.Packages.Chrome).UnibarStyle
local FFlagTokenizeUnibarConstantsWithStyleProvider = (require(Chrome.ChromeShared.Flags)).FFlagTokenizeUnibarConstantsWithStyleProvider
local FFlagAlignSideSheetWindowCloseRight = require(CorePackages.Workspace.Packages.SharedFlags).FFlagAlignSideSheetWindowCloseRight
local getWindowCloseButtonLayout = require(script.Parent.Parent.getWindowCloseButtonLayout)
local FFlagTopBarSignalizeScreenSize = require(CorePackages.Workspace.Packages.CoreGuiCommon).Flags.FFlagTopBarSignalizeScreenSize
local u224 = game:DefineFastFlag("ReactDevtoolsFixTopbar", true)
local u232 = (require(RobloxGui.Modules.SelfView.Analytics)).new()
local u234 = Images["icons/actions/previewShrink"]
local u235 = Images["icons/actions/previewExpand"]
local FaceClone = require(script.Parent.FaceClone)

return function(a1)
    -- Line: 81
    -- upvalues: useStyle (val), FFlagAlignSideSheetWindowCloseRight (val), getWindowCloseButtonLayout (val)
    -- upvalues: FFlagTokenizeUnibarConstantsWithStyleProvider (val), UnibarStyle (val), Constants (val)
    -- upvalues: useAppPolicy (val), useLocalization (val), useCameraOn (val), useTrackerMessage (val)
    -- upvalues: useWindowSizeIsLarge (val), useScreenSize (val), FFlagTopBarSignalizeScreenSize (val)
    -- upvalues: SizingUtils (val), useSelector (val), React (val), useLocalPlayer (val), FaceChatUtils (val)
    -- upvalues: useTooltipDismissal (val), clearTimeout (val), setTimeout (val), ModelUtils (val), u232 (val)
    -- upvalues: FaceClone (val), ControlState (val), Interactable (val), CameraStatusIcon (val), Service (val)
    -- upvalues: ImageSetLabel (val), u234 (val), u235 (val), StyledTextLabel (val), u224 (val), withTooltip (val)
    -- upvalues: CoreGui (val), TooltipOrientation (val), CameraStatusDot (val)
    -- types: a1: table
    local u71, v1, v2, v3, v4, v5, v6
    local id = a1.id
    local u3 = useStyle()
    local Theme = u3.Theme
    local Font = u3.Font
    local v7 = if not FFlagAlignSideSheetWindowCloseRight then nil else getWindowCloseButtonLayout()
    local CLOSE_BUTTON_FRAME = if not FFlagTokenizeUnibarConstantsWithStyleProvider then
        Constants.CLOSE_BUTTON_FRAME
    else
        UnibarStyle.use().CLOSE_BUTTON_FRAME
    local u30 = useLocalization({
        robloxPermissionErrorHeader = "CoreScripts.TopBar.RobloxPermissionErrorHeader",
        dynamicAvatarMissingErrorHeader = "CoreScripts.TopBar.DynamicAvatarMissingErrorHeader",
        dynamicAvatarMissingErrorBody = "CoreScripts.TopBar.DynamicAvatarMissingErrorBody",
        robloxPermissionErrorBody = if not (useAppPolicy(function(a1) -- Line: 97
            return a1.getShowUpdatedCameraPath()
        end)) then
            "CoreScripts.TopBar.RobloxPermissionErrorBody"
        else
            "CoreScripts.TopBar.RobloxPermissionErrorBodyTwo",
    })
    local v8 = useCameraOn()
    local v9 = useTrackerMessage()
    local u40 = useWindowSizeIsLarge(a1.windowSize)
    local v10 = useScreenSize()
    local u51 = if not FFlagTopBarSignalizeScreenSize then
        useSelector(function(a1) -- Line: 118; upvalues: SizingUtils (upval), u40 (val)
            return SizingUtils.getSize(a1.displayOptions.screenSize, u40)
        end)
    else
        SizingUtils.getSize(v10, u40)
    local v11 = {u51}

    React.useEffect(
        function() -- Line: 121; upvalues: a1 (val), u51 (val)
            a1.windowSize:requestSize(u51.X, u51.Y)
        end,
        v11
    )

    local u61 = useLocalPlayer()
    local v12 = React.useMemo(function() -- Line: 127; upvalues: FaceChatUtils (upval)
        return FaceChatUtils.getPermissions().userCamEligible
            and FaceChatUtils.getPermissions().placeCamEnabled
    end)
    v11, v1, v2, u71 = useTooltipDismissal(2000)
    local v13, u76 = React.useState(true)
    local v14, u81 = React.useState(false)
    local u85, u86 = React.useState(false)
    local v15, u91 = React.useState(false)
    local u95 = React.useRef(nil)

    local function v16() -- Line: 140; upvalues: u95 (val), clearTimeout (upval), u76 (val), setTimeout (upval)
        if u95.current then
            clearTimeout(u95.current)
        end

        u76(true)

        u95.current = setTimeout(
            function() -- Line: 145; upvalues: u76 (upval)
                u76(false)
            end,
            2000
        )
    end

    local v17 = {u95}

    React.useEffect(
        function() -- Line: 149; upvalues: u95 (val), clearTimeout (upval), u76 (val), setTimeout (upval)
            if u95.current then
                clearTimeout(u95.current)
            end

            u76(true)

            u95.current = setTimeout(
                function() -- Line: 145; upvalues: u76 (upval)
                    u76(false)
                end,
                2000
            )

            return function() -- Line: 152; upvalues: u95 (upval), clearTimeout (upval)
                if u95.current then
                    clearTimeout(u95.current)
                end
            end
        end,
        v17
    )

    local function u103(a1)
        -- Line: 159
        -- upvalues: u95 (val), clearTimeout (upval), u76 (val), setTimeout (upval), FaceChatUtils (upval), u71 (val)
        -- upvalues: u30 (val), u61 (val), ModelUtils (upval), u232 (upval)
        if u95.current then
            clearTimeout(u95.current)
        end

        u76(true)

        u95.current = setTimeout(
            function() -- Line: 145; upvalues: u76 (upval)
                u76(false)
            end,
            2000
        )

        if not FaceChatUtils.getPermissions().userCamEnabled and not a1 then
            u71(u30.robloxPermissionErrorHeader, u30.robloxPermissionErrorBody)
            return
        end

        if u61.Character
            and not ModelUtils.hasDynamicHead(u61.Character)
            and not FaceChatUtils.isCameraOn()
            and not a1 then
            u71(u30.dynamicAvatarMissingErrorHeader, u30.dynamicAvatarMissingErrorBody)
        end

        u232:setLastCtx("SelfView")
        FaceChatUtils.toggleVideoAnimation()
    end

    local v18 = {FaceChatUtils, ModelUtils, u30, u61}
    local u113 = React.useCallback(
        function() -- Line: 177; upvalues: u103 (val)
            u103(false)
        end,
        v18
    )
    local useCallback_2 = React.useCallback
    local v19 = {v16, v13, a1.windowSize}
    v17 = useCallback_2(
        function() -- Line: 181; upvalues: u95 (val), clearTimeout (upval), u76 (val), setTimeout (upval)
            if u95.current then
                clearTimeout(u95.current)
            end

            u76(true)

            u95.current = setTimeout(
                function() -- Line: 145; upvalues: u76 (upval)
                    u76(false)
                end,
                2000
            )
        end,
        v19
    )
    local u125 = React.useRef(nil)
    local v20 = {u61, u125}

    React.useEffect(
        function() -- Line: 186; upvalues: FaceClone (upval), u61 (val), u125 (val)
            if _G.__TESTEZ_RUNNING_TEST__ then
                return
            end

            local u6 = FaceClone(u61, u125.current)

            return function() -- Line: 197; upvalues: u6 (val)
                if u6 then
                    u6()
                end
            end
        end,
        v20
    )

    v20 = {u86}
    local u138 = React.useCallback(
        function(a1, a2) -- Line: 204; upvalues: u86 (val), ControlState (upval)
            u86(a2 == ControlState.Hover)
        end,
        v20
    )
    local v21 = {u81}
    local v22 = React.useCallback(
        function(a1, a2) -- Line: 208; upvalues: u81 (val), ControlState (upval)
            u81(a2 == ControlState.Hover)
        end,
        v21
    )
    local v23 = {u91}
    v20 = React.useCallback(
        function(a1, a2) -- Line: 212; upvalues: u91 (val), ControlState (upval)
            u91(a2 == ControlState.Hover)
        end,
        v23
    )
    local v24 = {u138, u113}
    v21 = React.useCallback(
        function(a1)
            -- Line: 216
            -- upvalues: React (upval), Interactable (upval), u85 (val), FaceChatUtils (upval), u3 (val), u138 (val)
            -- upvalues: u113 (val), CameraStatusIcon (upval)
            local createElement = React.createElement
            local v1 = Interactable
            local v2 = {Size = UDim2.fromOffset(36, 36)}
            local Color = if not u85 then
                u3.Theme.BackgroundUIContrast.Color
            else
                if not FaceChatUtils.getPermissions().userCamEnabled then
                    u3.Theme.BackgroundUIContrast.Color
                else
                    u3.Theme.BackgroundOnHover.Color
            v2.BackgroundColor3 = Color
            v2.BackgroundTransparency = u3.Theme.Overlay.Transparency
            v2.onStateChanged = u138
            v2.Position = UDim2.fromScale(0.5, 0.5)
            v2.AnchorPoint = Vector2.new(0.5, 0.5)
            v2[React.Change.AbsoluteSize] = a1
            v2[React.Change.AbsolutePosition] = a1
            v2[React.Event.Activated] = u113
            local v3 = {
                Corner = React.createElement(
                    "UICorner",
                    {CornerRadius = UDim.new(1, 0)}
                ),
            }
            local createElement_3 = React.createElement
            local v4 = {
                iconSize = UDim2.fromOffset(28, 28),
                transparency = if FaceChatUtils.getPermissions().userCamEnabled then 0 else 0.5,
            }
            v3.CameraStatusIcon = createElement_3(CameraStatusIcon, v4)

            return createElement(v1, v2, v3)
        end,
        v24
    )
    local createElement = React.createElement
    local v25 = {
        Name = "SelfieViewFrame",
        Active = true,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = u3.Theme.BackgroundUIDefault.Color,
        BackgroundTransparency = 0,
        [React.Event.MouseEnter] = v16,
        [React.Event.MouseMoved] = v16,
        ["ref"] = u125,
    }
    local v26 = {}
    local v27 = v13

    if v27 then
        local createElement_2 = React.createElement
        v3 = {
            ZIndex = 2,
            BackgroundTransparency = 1,
            Size = CLOSE_BUTTON_FRAME,
            AnchorPoint = if not v7 then nil else v7.close.anchorPoint,
            Position = if not v7 then nil else v7.close.position,
        }
        v4 = {
            CloseButtonLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                }
            ),
        }
        local createElement_4 = React.createElement
        v5 = {Size = UDim2.fromOffset(36, 36)}
        local Color = if not v14 then
            u3.Theme.BackgroundUIContrast.Color
        else
            u3.Theme.BackgroundOnHover.Color
        v5.BackgroundColor3 = Color
        v5.BackgroundTransparency = 0.8
        v5.onStateChanged = v22
        local Activated = React.Event.Activated
        v5[Activated] = if not Service then
            nil
        else
            function() -- Line: 273; upvalues: Service (upval), id (val)
                Service:toggleWindow(id)
            end
        v6 = {
            Corner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(1, 0)}
            ),
            Fragment = React.createElement(
                React.Fragment,
                nil,
                {
                    React.createElement(
                        "Frame",
                        {
                            Name = "X1",
                            BorderSizePixel = 0,
                            BackgroundTransparency = 0,
                            Rotation = 45,
                            Position = UDim2.new(0.5, 0, 0.5, 0),
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Size = UDim2.new(0, 16, 0, 2),
                            BackgroundColor3 = u3.Theme.IconEmphasis.Color,
                        },
                        {
                            Corner = React.createElement(
                                "UICorner",
                                {CornerRadius = UDim.new(1, 0)}
                            ),
                        }
                    ),
                    (React.createElement(
                        "Frame",
                        {
                            Name = "X2",
                            BorderSizePixel = 0,
                            BackgroundTransparency = 0,
                            Rotation = -45,
                            Position = UDim2.new(0.5, 0, 0.5, 0),
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Size = UDim2.new(0, 16, 0, 2),
                            BackgroundColor3 = u3.Theme.IconEmphasis.Color,
                        },
                        {
                            Corner = React.createElement(
                                "UICorner",
                                {CornerRadius = UDim.new(1, 0)}
                            ),
                        }
                    )),
                }
            ),
        }
        v4.CloseButtonInteractable = createElement_4(Interactable, v5, v6)
        v27 = createElement_2("Frame", v3, v4)
    end

    v26.CloseButtonWrapper = v27

    if not v13 then
        v27 = nil
    else
        local createElement_11 = React.createElement
        v3 = {ZIndex = 2, BackgroundTransparency = 1, Size = CLOSE_BUTTON_FRAME}
        local anchorPoint_2 = if not v7 then Vector2.new(1, 0) else v7.expand.anchorPoint
        v3.AnchorPoint = anchorPoint_2
        local position_2 = if not v7 then UDim2.new(1, 0, 0, 0) else v7.expand.position
        v3.Position = position_2
        v4 = {
            ExpandButtonLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                }
            ),
            ExpandButtonPadding = React.createElement(
                "UIPadding",
                {
                    PaddingTop = UDim.new(0, 4),
                    PaddingLeft = UDim.new(0, 4),
                    PaddingRight = UDim.new(0, 4),
                    PaddingBottom = UDim.new(0, 4),
                }
            ),
        }
        local createElement_14 = React.createElement
        v5 = {Size = UDim2.fromOffset(36, 36)}
        local Color_2 = if not v15 then
            u3.Theme.BackgroundUIContrast.Color
        else
            u3.Theme.BackgroundOnHover.Color
        v5.BackgroundColor3 = Color_2
        v5.BackgroundTransparency = 0.8
        v5.onStateChanged = v20
        local Activated_2 = React.Event.Activated
        v5[Activated_2] = if not Service then
            nil
        else
            function() -- Line: 343; upvalues: a1 (val)
                a1.windowSize:toggleIsLarge()
            end
        v6 = {
            Corner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(1, 0)}
            ),
            ExpandImage = React.createElement(
                ImageSetLabel,
                {
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Size = UDim2.fromOffset(28, 28),
                    Position = UDim2.new(0.5, 0, 0.5, 0),
                    Image = if not u40 then u235 else u234,
                    ImageColor3 = Theme.TextEmphasis.Color,
                    ImageTransparency = Theme.TextEmphasis.Transparency,
                }
            ),
        }
        v4.ExpandButtonInteractable = createElement_14(Interactable, v5, v6)
        v27 = createElement_11("Frame", v3, v4)
    end

    v26.ExpandButtonWrapper = v27
    v26.Corners = React.createElement(
        "UICorner",
        {CornerRadius = UDim.new(0, 8)}
    )
    v26.ControlMessage = React.createElement(
        "Frame",
        {
            ZIndex = 2,
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 1),
            Position = UDim2.new(0.5, 0, 1, -44),
            BackgroundColor3 = Theme.BackgroundUIDefault.Color,
            AutomaticSize = Enum.AutomaticSize.XY,
            Visible = v9.visible,
        },
        {
            Corners = React.createElement(
                "UICorner",
                {}
            ),
            UIPadding = React.createElement(
                "UIPadding",
                {
                    PaddingTop = UDim.new(0, 4),
                    PaddingRight = UDim.new(0, 8),
                    PaddingBottom = UDim.new(0, 4),
                    PaddingLeft = UDim.new(0, 8),
                }
            ),
            UIListLayout = React.createElement(
                "UIListLayout",
                {FillDirection = Enum.FillDirection.Vertical}
            ),
            Line1 = React.createElement(
                StyledTextLabel,
                {
                    layoutOrder = 1,
                    text = v9.text,
                    fontStyle = Font.Footer,
                    colorStyle = Theme.TextDefault,
                    textXAlignment = Enum.TextXAlignment.Center,
                    size = UDim2.fromOffset(46, 36),
                    TextWrapped = if not u224 then true else nil,
                    textWrapped = if not u224 then nil else true,
                }
            ),
            Line2 = React.createElement(
                StyledTextLabel,
                {
                    layoutOrder = 2,
                    text = v9.status,
                    fontStyle = Font.Footer,
                    colorStyle = Theme.ContextualPrimaryContent,
                    textXAlignment = Enum.TextXAlignment.Center,
                    size = UDim2.fromOffset(46, 12),
                    automaticSize = Enum.AutomaticSize.Y,
                }
            ),
        }
    )
    v27 = v13
        and v12
            and React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    ZIndex = 2,
                    Size = CLOSE_BUTTON_FRAME,
                    Position = UDim2.fromScale(0.5, 1),
                    AnchorPoint = Vector2.new(0.5, 1),
                },
                {
                    Tooltip = withTooltip(
                        {
                            headerText = v11,
                            bodyText = v1,
                            textXAlignment = Enum.TextXAlignment.Left,
                        },
                        {
                            DisplayOrder = 101,
                            guiTarget = CoreGui,
                            active = v2,
                            preferredOrientation = TooltipOrientation.Bottom,
                        },
                        v21
                    ),
                    Hover = React.createElement(
                        "Frame",
                        {
                            Size = UDim2.fromOffset(32, 32),
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Position = UDim2.fromScale(0.5, 0.5),
                            BackgroundTransparency = u3.Theme.BackgroundOnHover.Transparency,
                            BackgroundColor3 = u3.Theme.BackgroundOnHover.Color,
                        },
                        {
                            Corner = React.createElement(
                                "UICorner",
                                {CornerRadius = UDim.new(0, 8)}
                            ),
                        }
                    ),
                }
            )
        or nil
    v26.IconFrame = v27
    v26.CameraStatusDot = if not v8 then
        nil
    else
        React.createElement(
            CameraStatusDot,
            {
                ZIndex = 2,
                Position = UDim2.new(1, -12, 1, -12),
                Size = UDim2.fromOffset(8, 8),
            }
        )
    v26.Interactable = React.createElement(
        Interactable,
        {
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            [React.Event.Activated] = v17,
        }
    )

    return createElement(
        "Frame",
        v25,
        {},
        v26
    )
end