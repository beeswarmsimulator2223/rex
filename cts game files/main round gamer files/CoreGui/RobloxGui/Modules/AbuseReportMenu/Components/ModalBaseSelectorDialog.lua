-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.Components.ModalBaseSelectorDialog
-- Decompile time: 12.28 ms

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local CorePackages = game:GetService("CorePackages")
local useTokens = require(CorePackages.Packages.Foundation).Hooks.useTokens
local UIBlox = require(CorePackages.Packages.UIBlox)
local React = require(CorePackages.Packages.React)
local ScrollingListTable = UIBlox.App.Table.ScrollingListTable
local CellHeadDetail = UIBlox.App.Table.CellHeadDetail
local Cell = UIBlox.App.Table.Cell
local CellTailDescription = UIBlox.App.Table.CellTailDescription
local ModalWindow = UIBlox.App.Dialog.Modal.ModalWindow
local Dash = require(CorePackages.Packages.Dash)
local Cryo = require(CorePackages.Packages.Cryo)
local useStyle = UIBlox.Core.Style.useStyle
local IconButton = UIBlox.App.Button.IconButton
local IconSize = UIBlox.App.ImageSet.Enum.IconSize
local OpenTypeSupport = UIBlox.Utility.OpenTypeSupport
local Images = UIBlox.App.ImageSet.Images
local CoreScriptsRootProvider = require(CorePackages.Workspace.Packages.CoreScriptsRoactCommon).CoreScriptsRootProvider
local FocusNavigationUtils = require(CorePackages.Workspace.Packages.FocusNavigationUtils)
local FocusRoot = FocusNavigationUtils.FocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local GetFFlagModalSelectorCloseButton = require(AbuseReportMenu.Flags.GetFFlagModalSelectorCloseButton)
local GetFFlagLuaAppEnableOpenTypeSupport = SharedFlags.GetFFlagLuaAppEnableOpenTypeSupport
local isInExperienceUIVREnabled = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).isInExperienceUIVREnabled
local u100 = nil
local UIManager = nil
local PanelType = nil

if isInExperienceUIVREnabled then
    u100 = require(CorePackages.Workspace.Packages.Responsive)
    local VrSpatialUi = require(CorePackages.Workspace.Packages.VrSpatialUi)
    UIManager = VrSpatialUi.UIManager
    PanelType = VrSpatialUi.Constants.PanelType
end

local function ModalBaseSelectorDialog(a1)
    -- Line: 63
    -- upvalues: useTokens (val), useStyle (val), isInExperienceUIVREnabled (val), u100 (ref), UIManager (ref)
    -- upvalues: PanelType (ref), React (val), GetFFlagModalSelectorCloseButton (val), Cryo (val), IconButton (val)
    -- upvalues: IconSize (val), Images (val), ScrollingListTable (val), Dash (val), Cell (val), CellHeadDetail (val)
    -- upvalues: GetFFlagLuaAppEnableOpenTypeSupport (val), OpenTypeSupport (val), CellTailDescription (val)
    -- upvalues: ModalWindow (val)
    -- types: a1: table
    local v1, v2, v3
    local u2 = useTokens()
    local v4 = useStyle()
    local Theme = v4.Theme
    local Size_1000 = v4.Tokens.Size.Size_1000

    if not isInExperienceUIVREnabled then
        v2 = math.min(#a1.cellData * u2.Size.Size_1000, a1.viewportHeight - 80 - 24)
    else
        v3 = u100.useIsSpatial()
        local viewportHeight = a1.viewportHeight

        if v3 then
            viewportHeight = (UIManager.getInstance()):getPanelObject(PanelType.MoreMenu).AbsoluteSize.Y
        end

        v2 = math.min(#a1.cellData * u2.Size.Size_1000, viewportHeight - 80 - 24)
    end

    v3 = v2 + 24
    local v5 = 0
    local v6 = 0
    local v7 = {
        Paddings = React.createElement(
            "UIPadding",
            {
                PaddingTop = UDim.new(0, 12),
                PaddingBottom = UDim.new(0, 12),
                PaddingLeft = UDim.new(0, 12),
                PaddingRight = UDim.new(0, 12),
            }
        ),
    }

    if GetFFlagModalSelectorCloseButton() then
        v3 = v2 + 48 + Size_1000
        v5 = 12
        v6 = -36
        v7 = Cryo.Dictionary.join(
            v7,
            {
                Layout = React.createElement(
                    "UIListLayout",
                    {
                        HorizontalAlignment = 0,
                        FillDirection = Enum.FillDirection.Vertical,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                    }
                ),
                Header = React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        LayoutOrder = 1,
                        Size = UDim2.new(1, 0, 0, Size_1000),
                    },
                    {
                        Layout = React.createElement(
                            "UIListLayout",
                            {
                                FillDirection = Enum.FillDirection.Horizontal,
                                HorizontalAlignment = Enum.HorizontalAlignment.Right,
                            }
                        ),
                        CloseButton = React.createElement(
                            IconButton,
                            {
                                size = UDim2.fromOffset(0, 0),
                                iconSize = IconSize.Medium,
                                icon = Images["icons/navigation/close"],
                                onActivated = function() -- Line: 120; upvalues: a1 (val)
                                    a1.onClose()
                                end,
                            }
                        ),
                    }
                ),
                Divider = React.createElement(
                    "Frame",
                    {
                        BorderSizePixel = 0,
                        LayoutOrder = 2,
                        Size = UDim2.new(1, 0, 0, 1),
                        Position = UDim2.new(0, 0, 1, 0),
                        AnchorPoint = Vector2.new(0, 1),
                        BackgroundTransparency = v4.Theme.Divider.Transparency,
                        BackgroundColor3 = v4.Theme.Divider.Color,
                    }
                ),
            }
        )
    end

    local join_2 = Cryo.Dictionary.join
    local v8 = {}
    local createElement_7 = React.createElement
    local v9 = {BackgroundTransparency = 1, LayoutOrder = 3, Size = UDim2.new(1, 0, 1, v6)}
    local v10 = {
        Paddings = React.createElement(
            "UIPadding",
            {PaddingTop = UDim.new(0, v5)}
        ),
        ModalSelector = React.createElement(
            ScrollingListTable,
            {
                selectable = false,
                size = UDim2.new(1, 0, 1, 0),
                cells = Dash.map(
                    a1.cellData,
                    function(a1_2)
                        -- Line: 149
                        -- upvalues: React (upval), Cell (upval), CellHeadDetail (upval)
                        -- upvalues: GetFFlagLuaAppEnableOpenTypeSupport (upval), OpenTypeSupport (upval)
                        -- upvalues: CellTailDescription (upval), u2 (val), a1 (val)
                        local createElement = React.createElement
                        local v1 = Cell
                        local v2 = {userInteractionEnabled = true}
                        local createElement_2 = React.createElement
                        local v3 = {
                            labelText = a1_2.label,
                            subLabelText = a1_2.subLabel,
                            openTypeFeatures = if not GetFFlagLuaAppEnableOpenTypeSupport() then
                                nil
                            else
                                OpenTypeSupport:getUserNameStylisticAlternative(),
                        }
                        v2.head = createElement_2(CellHeadDetail, v3)
                        v2.tail = React.createElement(
                            CellTailDescription,
                            {text = "", showArrow = false}
                        )
                        v2.background = React.createElement(
                            "Frame",
                            {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)}
                        )
                        v2.size = UDim2.new(1, 0, 0, u2.Size.Size_1000)

                        function v2.onActivated() -- Line: 168; upvalues: a1 (upval), a1_2 (val)
                            a1.onSelect(a1_2.label, a1_2.subLabel, a1_2.identifier)
                            a1.onClose()
                        end

                        return createElement(v1, v2)
                    end
                ),
            }
        ),
    }
    v8.SelectorFrame = createElement_7("Frame", v9, v10)
    v7 = join_2(v7, v8)
    local createElement_10 = React.createElement
    v8 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
        Position = UDim2.new(0, 0, 0, 0),
    }
    local v11 = {}

    if not a1.isShown then
        v1 = nil
    else
        local createElement_11 = React.createElement
        v10 = {
            Selectable = false,
            AutoButtonColor = false,
            BorderSizePixel = 0,
            BackgroundColor3 = Theme.Overlay.Color,
            BackgroundTransparency = Theme.Overlay.Transparency,
            Size = UDim2.new(1, 0, 1, 0),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            ZIndex = 10,
            Text = "",
        }

        v10[React.Event.Activated] = function() -- Line: 195; upvalues: a1 (val)
            a1.onClose()
        end

        v1 = createElement_11(
            "TextButton",
            v10,
            {
                Modal = React.createElement(
                    ModalWindow,
                    {
                        isFullHeight = false,
                        screenSize = Vector2.new(a1.viewportWidth, a1.viewportHeight),
                    },
                    {
                        ModalContent = React.createElement(
                            "Frame",
                            {
                                BackgroundTransparency = 0,
                                Size = UDim2.new(1, 0, 0, v3),
                                BackgroundColor3 = Theme.BackgroundDefault.Color,
                                AnchorPoint = Vector2.new(0.5, 0.5),
                                Position = UDim2.new(0.5, 0, 0.5, 20),
                            },
                            v7
                        ),
                    }
                ),
            }
        )
    end

    v11.Overlay = v1

    return createElement_10("Frame", v8, v11)
end

function DialogWrapper(a1)
    -- Line: 216
    -- upvalues: React (val), CoreScriptsRootProvider (val), FocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val)
    -- upvalues: ModalBaseSelectorDialog (val)
    return React.createElement(
        CoreScriptsRootProvider,
        {},
        {
            FocusNavigationCoreScriptsWrapper = React.createElement(
                FocusRoot,
                {
                    isIsolated = true,
                    isAutoFocusRoot = true,
                    surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
                },
                {DialogContainer = React.createElement(ModalBaseSelectorDialog, a1)}
            ),
        }
    )
end

return DialogWrapper