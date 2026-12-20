-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Components.CaptureManager.CaptureManagerScreen
-- Decompile time: 18.83 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Dash = require(Parent.Dash)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local UIBlox = require(Parent.UIBlox)
local Images = UIBlox.App.ImageSet.Images
local ImageSetButton = UIBlox.Core.ImageSet.ImageSetButton
local GridView = UIBlox.App.Grid.GridView
local useStyle = UIBlox.Core.Style.useStyle
local ScrollBarVisibility = Foundation.Enums.ScrollBarVisibility
local ScrollView = Foundation.ScrollView
local Text = Foundation.Text
local View = Foundation.View
local useAnalytics = require(Parent_2.Analytics.useAnalytics)
local useCallback = React.useCallback
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useLocalization = Localization.Hooks.useLocalization
local useScreenSize = RobloxAppHooks.useScreenSize
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useState = React.useState
local useTopbarInsetHeight = require(Parent_2.Hooks.useTopbarInsetHeight)
local CaptureManagerClosed = require(Parent_2.Actions.CaptureManagerClosed)
local CaptureManagerItem = require(Parent_2.Components.CaptureManager.CaptureManagerItem)
local CaptureManagerCTAContainer = require(Parent_2.Components.CaptureManager.CaptureManagerCTAContainer)
local Constants = require(Parent_2.Constants)
local DeleteCaptures = require(Parent_2.Thunks.DeleteCaptures)
local DeleteWarningModal = require(Parent_2.Components.Common.DeleteWarningModal)
local EventNames = require(Parent_2.Analytics.EventNames)
local PermissionModal = require(Parent_2.Components.Common.PermissionModal)
local ShowMoreButton = require(Parent_2.Components.Common.ShowMoreButton)
local ToastContainer = require(Parent_2.Components.Common.ToastContainer)

require(Parent_2.Types)

local UpdateSelectedCaptures = require(Parent_2.Actions.UpdateSelectedCaptures)
local u117 = UDim2.fromOffset(32, 32)

local function getItemsPerRow(a1) -- Line: 66; types: a1: number
    return (math.clamp(math.floor(a1 / 90), 1, 3))
end

local function getGalleryItemSize(a1, a2) -- Line: 70; types: a1: number, a2: number
    local v1 = math.clamp(math.floor(a2 / 90), 1, 3)
    local v2 = (a2 - (v1 - 1) * 4) / v1

    return Vector2.new(math.floor(v2), (math.floor(v2 * a1)))
end

local function renderItem(a1, a2) -- Line: 80; upvalues: React (val), CaptureManagerItem (val); types: a2: number
    return React.createElement(
        CaptureManagerItem,
        {capture = a1, captureIndex = a2}
    )
end

return function(a1)
    -- Line: 87
    -- upvalues: useAnalytics (val), useDispatch (val), useStyle (val), useTopbarInsetHeight (val), useSelector (val)
    -- upvalues: Constants (val), useLocalization (val), React (val), useState (val), useScreenSize (val)
    -- upvalues: useCallback (val), CaptureManagerClosed (val), DeleteCaptures (val), UpdateSelectedCaptures (val)
    -- upvalues: EventNames (val), Dash (val), View (val), ImageSetButton (val), Images (val), u117 (val), Text (val)
    -- upvalues: ScrollView (val), ScrollBarVisibility (val), GridView (val), renderItem (val), ShowMoreButton (val)
    -- upvalues: CaptureManagerCTAContainer (val), DeleteWarningModal (val), PermissionModal (val), ToastContainer (val)
    -- types: a1: table
    local u2 = useAnalytics()
    local u4 = useDispatch()
    local v1 = useStyle()
    local v2 = useTopbarInsetHeight()
    local u11 = useSelector(function(a1) -- Line: 94; upvalues: Constants (upval)
        return a1[Constants.RoduxKey].Captures
    end)
    local u14 = useSelector(function(a1) -- Line: 98; upvalues: Constants (upval)
        return a1[Constants.RoduxKey].CaptureManager.SelectedCaptures
    end)
    local v3 = useSelector(function(a1) -- Line: 102; upvalues: Constants (upval)
        return a1[Constants.RoduxKey].CaptureManager.IsOpen
    end)
    local v4 = useLocalization({
        cancelSelectAllAction = "Feature.Captures.Action.CancelSelectAllCaptures",
        selectAllAction = "Feature.Captures.Action.SelectAllCaptures",
    })
    local u24 = React.useRef(nil)
    local v5, u31 = useState(Vector2.new(0, 0))
    local v6, u35 = useState(false)
    local v7, u39 = useState(false)
    local u43, u44 = React.useState(24)
    local selectAllAction = if #u14 ~= 0 then v4.cancelSelectAllAction else v4.selectAllAction
    local v8 = useScreenSize()

    React.useEffect(
        function() -- Line: 121; upvalues: u24 (val), u31 (val)
            if u24.current then
                u31(u24.current.AbsoluteSize)
            end
        end,
        {}
    )

    local v9 = useCallback(
        function(a1) -- Line: 127; upvalues: u31 (val); types: a1: userdata
            u31(a1.AbsoluteSize)
        end,
        {}
    )
    local v10 = useCallback(
        function() -- Line: 131; upvalues: u35 (val), u4 (val), CaptureManagerClosed (upval)
            u35(false)
            u4(CaptureManagerClosed())
        end,
        {}
    )
    local v11 = useCallback(
        function() -- Line: 136; upvalues: u39 (val)
            u39(true)
        end,
        {}
    )
    local v12 = useCallback(
        function() -- Line: 140; upvalues: u39 (val)
            u39(false)
        end,
        {}
    )
    local v13 = {u14}
    local v14 = useCallback(
        function() -- Line: 144; upvalues: u4 (val), DeleteCaptures (upval), u14 (val)
            u4(DeleteCaptures(u14))
        end,
        v13
    )
    local v15 = {u14, u11}
    local v16 = useCallback(
        function()
            -- Line: 148
            -- upvalues: u14 (val), u4 (val), UpdateSelectedCaptures (upval), u11 (val), u2 (val), EventNames (upval)
            if #u14 ~= 0 then
                u4(
                    UpdateSelectedCaptures({})
                )
                return
            end

            u4(UpdateSelectedCaptures(u11))
            u2.fireEvent(EventNames.CapturesManagerSelectAllActivated)
        end,
        v15
    )
    local v17 = {u43}
    v13 = React.useCallback(
        function() -- Line: 157; upvalues: u44 (val), u43 (val)
            u44(u43 + 24)
        end,
        v17
    )
    local v18 = {u11, u43}
    v15 = React.useMemo(
        function() -- Line: 161; upvalues: u11 (val), u43 (val), Dash (upval)
            return Dash.slice(u11, 1, (math.min(#u11, u43)))
        end,
        v18
    )

    if not v3 then
        return nil
    end

    v17 = false

    if 0 < v5.X then
        v17 = 0 < v5.Y
    end

    v18 = math.clamp(v8.Y / v8.X, 0.42857142857142855, 1)
    local Y = v5.Y
    local v19 = v5.X - 41
    local v20 = v19
    local v21 = math.clamp(math.floor(v20 / 90), 1, 3)
    local v22 = (v20 - (v21 - 1) * 4) / v21
    local v23 = v22 * v18
    local v24 = Vector2.new(math.floor(v22), (math.floor(v23)))
    v22 = (v24.Y + 4)
        * math.ceil(#u11 / (math.clamp(math.floor(v19 / 90), 1, 3)))
    local createElement = React.createElement
    local v25 = {
        BorderSizePixel = 0,
        tag = "bg-surface-100",
        onAbsoluteSizeChanged = v9,
        Position = UDim2.fromOffset(0, -v2),
        ref = u24,
        Size = UDim2.new(1, 0, 1, v2),
    }
    local v26 = {}
    local createElement_2 = React.createElement
    local v27 = {
        TitleFrame = React.createElement(
            View,
            {
                LayoutOrder = 1,
                tag = "bg-action-subtle",
                ZIndex = 2,
                Size = UDim2.new(1, 0, 0, 32),
            },
            {
                CloseButton = React.createElement(
                    ImageSetButton,
                    {
                        AnchorPoint = Vector2.new(0, 0.5),
                        BackgroundTransparency = 1,
                        Image = Images["icons/navigation/close"],
                        ImageColor3 = v1.Theme.IconEmphasis.Color,
                        ImageTransparency = v1.Theme.IconEmphasis.Transparency,
                        Position = UDim2.new(0, 0, 0.5, 0),
                        Size = u117,
                        [React.Event.Activated] = v10,
                    }
                ),
                SelectOrDeselectAllButton = React.createElement(
                    Text,
                    {
                        LayoutOrder = 1,
                        tag = "auto-x anchor-center-right bg-action-subtle size-0-full text-defaults text-align-x-center text-align-y-center text-title-large",
                        ZIndex = 2,
                        onActivated = v16,
                        Position = UDim2.new(1, -16, 0.5, 2),
                        Text = selectAllAction,
                    }
                ),
            }
        ),
    }
    local createElement_6 = React.createElement
    local v28 = {
        BorderSizePixel = 0,
        LayoutOrder = 2,
        tag = "bg-action-subtle gap-xsmall col align-x-center align-y-top",
        scroll = {
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            CanvasSize = UDim2.fromScale(1, 0),
            ScrollingDirection = Enum.ScrollingDirection.Y,
            scrollBarVisibility = ScrollBarVisibility.None,
        },
        Size = UDim2.new(1, 0, 1, -((if not (Y < v19) then 82 else 44) + 40)),
    }
    local v29 = {
        GridView = v17
            and React.createElement(
                GridView,
                {
                    LayoutOrder = 1,
                    itemPadding = Vector2.new(4, 4),
                    items = v15,
                    itemSize = v24,
                    maxHeight = v22,
                    renderItem = renderItem,
                    Size = UDim2.fromScale(1, 0.9),
                }
            ),
    }
    local v30 = false

    if u43 < #u11 then
        v30 = React.createElement(
            ShowMoreButton,
            {buttonHeight = 40, LayoutOrder = 2, onActivated = v13}
        )
    end

    v29.ShowMoreButton = v30
    v27.ScrollingFrame = createElement_6(ScrollView, v28, v29)
    v27.CTAContainer = React.createElement(
        CaptureManagerCTAContainer,
        {
            LayoutOrder = 3,
            ZIndex = 2,
            deleteItem = v14,
            height = v21,
            isDisabled = v6,
            isHorizontal = v20,
            openPermissionModal = v11,
            width = v19,
        }
    )
    v26.CaptureManagerContainer = createElement_2(
        View,
        {
            tag = "bg-action-subtle size-full padding-bottom-small padding-right-small padding-left-xxlarge padding-top-xxlarge gap-xsmall col align-x-center align-y-top",
        },
        v27
    )
    v26.DeleteWarningModal = React.createElement(
        DeleteWarningModal,
        {zIndex = 3, deleteItem = v14}
    )
    v26.PermissionModal = React.createElement(
        PermissionModal,
        {zIndex = 3, closeModal = v12, visible = v7}
    )
    v26.ToastsFrame = React.createElement(
        View,
        {tag = "bg-action-subtle size-full", ZIndex = Constants.ZIndex.Toasts},
        {ToastContainer = React.createElement(ToastContainer)}
    )

    return createElement(View, v25, v26)
end