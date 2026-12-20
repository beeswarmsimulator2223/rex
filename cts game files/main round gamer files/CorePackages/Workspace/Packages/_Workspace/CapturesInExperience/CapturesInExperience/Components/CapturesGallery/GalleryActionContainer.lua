-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Components.CapturesGallery.GalleryActionContainer
-- Decompile time: 11.58 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local CoreGui = game:GetService("CoreGui")
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local UIBlox = require(Parent.UIBlox)
local normalizeFontFace = require(Parent.Foundation).Utility.normalizeFontFace
local useAnalytics = require(Parent_2.Analytics.useAnalytics)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useLocalization = Localization.Hooks.useLocalization
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local IconButton = UIBlox.App.Button.IconButton
local IconSize = UIBlox.App.ImageSet.Enum.IconSize
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Interactable = UIBlox.Core.Control.Interactable
local TooltipOrientation = UIBlox.App.Dialog.Enum.TooltipOrientation
local useStyle = UIBlox.Core.Style.useStyle
local withTooltip = UIBlox.App.Dialog.TooltipV2.withTooltip
local CaptureManagerOpened = require(Parent_2.Actions.CaptureManagerOpened)
local CapturesPolicy = require(Parent_2.App.CapturesPolicy)
local Constants = require(Parent_2.Constants)
local EventNames = require(Parent_2.Analytics.EventNames)
local getCaptureStorageUsage = require(Parent_2.Utils.getCaptureStorageUsage)
local usePingLazyRenderResizing = require(Parent_2.Hooks.usePingLazyRenderResizing)

return (CapturesPolicy.connect(function(a1) -- Line: 201
    return {enableCapturesBulkManagement = a1.enableCapturesBulkManagement()}
end)(function(a1)
    -- Line: 46
    -- upvalues: useAnalytics (val), useStyle (val), useDispatch (val), React (val), useLocalization (val)
    -- upvalues: useSelector (val), Constants (val), EventNames (val), CaptureManagerOpened (val)
    -- upvalues: getCaptureStorageUsage (val), usePingLazyRenderResizing (val), IconButton (val), Images (val)
    -- upvalues: IconSize (val), normalizeFontFace (val), withTooltip (val), TooltipOrientation (val), CoreGui (val)
    -- upvalues: Interactable (val), ImageSetLabel (val)
    -- types: a1: table
    local u2 = useAnalytics()
    local v1 = useStyle()
    local u6 = useDispatch()
    local Color = v1.Theme.TextDefault.Color
    local v2 = v1.Font.BaseSize * v1.Font.CaptionBody.RelativeSize
    local u19, u20 = React.useState(false)
    local v3 = useLocalization({
        oneCaptureLabel = "Feature.Captures.Label.OneCapture",
        tooltipTitle = "Feature.Captures.Title.CaptureStorageTooltipTitle",
        tooltipBody = "Feature.Captures.Label.CaptureStorageTooltipLabel",
        multipleCapturesLabel = {"Feature.Captures.Label.CaptureCounts", numberOfCaptures = a1.itemCount},
    })
    local u29 = useSelector(function(a1) -- Line: 66; upvalues: Constants (upval)
        return a1[Constants.RoduxKey].Captures
    end)
    local u32 = useSelector(function(a1) -- Line: 70; upvalues: Constants (upval)
        return a1[Constants.RoduxKey].Carousel.IsOpen
    end)
    local v4 = {u32}

    React.useEffect(
        function() -- Line: 74; upvalues: u32 (val), u20 (val)
            if u32 then
                u20(false)
            end
        end,
        v4
    )

    local v5 = React.useCallback(
        function()
            -- Line: 80
            -- upvalues: u20 (val), u2 (val), EventNames (upval), u6 (val), CaptureManagerOpened (upval)
            u20(false)
            u2.fireEvent(EventNames.CapturesManagerOpened)
            u6(CaptureManagerOpened())
        end,
        {}
    )
    local v6 = {u19}
    local u49 = React.useCallback(
        function(a1) -- Line: 86; upvalues: u20 (val), u19 (val)
            u20(not u19)
        end,
        v6
    )
    local v7 = {u29}
    v4 = React.useMemo(
        function() -- Line: 90; upvalues: getCaptureStorageUsage (upval), u29 (val)
            return getCaptureStorageUsage(u29)
        end,
        v7
    )
    local oneCaptureLabel = if a1.itemCount ~= 1 then
        v3.multipleCapturesLabel
    else
        v3.oneCaptureLabel

    if not a1.enableCapturesBulkManagement then
        return nil
    end

    v7 = ("%*%*%*"):format(oneCaptureLabel, if v4 == "" then "" else ", ", v4)
    local v8 = React.useRef(nil)

    usePingLazyRenderResizing(v8, v7)

    return React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            BackgroundColor3 = v1.Theme.BackgroundDefault.Color,
            BackgroundTransparency = v1.Theme.BackgroundDefault.Transparency,
            LayoutOrder = a1.LayoutOrder,
            Size = UDim2.new(1, 0, 0, 36),
        },
        {
            GridLayout = React.createElement(
                "UIGridLayout",
                {
                    FillDirectionMaxCells = 2,
                    CellSize = UDim2.new(0.5, -4, 0, 36),
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Right,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                }
            ),
            IconFrame = React.createElement(
                "Frame",
                {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 0)},
                {
                    ListLayout = React.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Horizontal,
                            HorizontalAlignment = Enum.HorizontalAlignment.Right,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                        }
                    ),
                    SettingIcon = React.createElement(
                        IconButton,
                        {
                            showBackground = false,
                            icon = Images["icons/common/settings"],
                            iconSize = IconSize.Medium,
                            onActivated = v5,
                            size = UDim2.fromOffset(36, 36),
                        }
                    ),
                }
            ),
            TextFrame = React.createElement(
                "Frame",
                {BackgroundTransparency = 1},
                {
                    ListLayout = React.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Horizontal,
                            HorizontalAlignment = Enum.HorizontalAlignment.Left,
                            Padding = UDim.new(0, 4),
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                        }
                    ),
                    ItemCountAndStorageSpaceLabel = React.createElement(
                        "TextLabel",
                        {
                            BackgroundTransparency = 1,
                            LayoutOrder = 1,
                            TextWrapped = false,
                            AutomaticSize = Enum.AutomaticSize.X,
                            FontFace = normalizeFontFace(v1.Tokens.Typography.BodySmall.Font),
                            Size = UDim2.fromOffset(0, 20),
                            Text = v7,
                            TextColor3 = Color,
                            TextSize = v2,
                            TextXAlignment = Enum.TextXAlignment.Left,
                            ref = v8,
                        }
                    ),
                    InfoIconWithTooltip = withTooltip(
                        {headerText = v3.tooltipTitle, bodyText = v3.tooltipBody},
                        {
                            DisplayOrder = 100,
                            preferredOrientation = TooltipOrientation.Bottom,
                            guiTarget = CoreGui,
                            active = u19,
                        },
                        function(a1)
                            -- Line: 175
                            -- upvalues: u20 (val), React (upval), Interactable (upval), u49 (val)
                            -- upvalues: ImageSetLabel (upval), Images (upval)
                            local function v1(a1_2) -- Line: 176; upvalues: u20 (upval), a1 (val)
                                u20(false)
                                a1(a1_2)
                            end

                            return React.createElement(
                                Interactable,
                                {
                                    AnchorPoint = Vector2.new(1, 0.5),
                                    BackgroundTransparency = 1,
                                    LayoutOrder = 2,
                                    Position = UDim2.fromScale(1, 0.5),
                                    Size = UDim2.fromOffset(16, 16),
                                    [React.Change.AbsolutePosition] = v1,
                                    [React.Change.AbsoluteSize] = v1,
                                    [React.Event.Activated] = u49,
                                },
                                {
                                    InfoIcon = React.createElement(
                                        ImageSetLabel,
                                        {
                                            BackgroundTransparency = 1,
                                            Size = UDim2.fromScale(1, 1),
                                            Image = Images["icons/actions/info_small"],
                                        }
                                    ),
                                }
                            )
                        end
                    ),
                }
            ),
        }
    )
end))