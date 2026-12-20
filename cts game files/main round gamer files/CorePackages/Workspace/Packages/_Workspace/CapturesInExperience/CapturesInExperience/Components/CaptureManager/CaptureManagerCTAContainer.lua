-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Components.CaptureManager.CaptureManagerCTAContainer
-- Decompile time: 26.80 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local SocialStopwatch = require(Parent.SocialStopwatch)
local UIBlox = require(Parent.UIBlox)
local normalizeFontFace = require(Parent.Foundation).Utility.normalizeFontFace
local IconButton = UIBlox.App.Button.IconButton
local IconSize = UIBlox.App.Constant.IconSize
local Images = UIBlox.App.ImageSet.Images
local useStyle = UIBlox.Core.Style.useStyle
local useAnalytics = require(Parent_2.Analytics.useAnalytics)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useLocalization = Localization.Hooks.useLocalization
local useRef = React.useRef
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local CapturesPolicy = require(Parent_2.App.CapturesPolicy)
local CaptureType = require(Parent_2.Enums.CaptureType)
local Constants = require(Parent_2.Constants)
local DeleteWarningModalOpened = require(Parent_2.Actions.DeleteWarningModalOpened)
local EventNames = require(Parent_2.Analytics.EventNames)
local ExternalShareSourceType = require(Parent_2.Enums.ExternalShareSourceType)
local getIsDeleteWarningModalOptedOut = require(Parent_2.Utils.getIsDeleteWarningModalOptedOut)
local getSaveToStoragePermission = require(Parent_2.Utils.getSaveToStoragePermission)
local ShareCapture = require(Parent_2.Thunks.ShareCapture)

require(Parent_2.Types)

local u93 = game:DefineFastInt("CapturesSaveToExternalStorageLimit", 10)
local FFlagEnableCapturesGalleryRetrievalCoreScript = require(Parent_2.Flags.FFlagEnableCapturesGalleryRetrievalCoreScript)
local u103 = UDim2.new(0.33, 0, 0, 36)

return (CapturesPolicy.connect(function(a1) -- Line: 281
    return {enableShareCaptureCTA = a1.enableShareCaptureCTA()}
end)(function(a1)
    -- Line: 57
    -- upvalues: useAnalytics (val), useDispatch (val), useStyle (val), useRef (val), useSelector (val), Constants (val)
    -- upvalues: React (val), u93 (val), useLocalization (val), FFlagEnableCapturesGalleryRetrievalCoreScript (val)
    -- upvalues: CaptureType (val), getSaveToStoragePermission (val), EventNames (val), SocialStopwatch (val)
    -- upvalues: ShareCapture (val), ExternalShareSourceType (val), getIsDeleteWarningModalOptedOut (val)
    -- upvalues: DeleteWarningModalOpened (val), normalizeFontFace (val), IconButton (val), Images (val), IconSize (val)
    -- upvalues: u103 (val)
    -- types: a1: table
    local u2 = useAnalytics()
    local u4 = useDispatch()
    local v1 = useStyle()
    local u9 = useRef(0)
    local u12 = useSelector(function(a1) -- Line: 64; upvalues: Constants (upval)
        return a1[Constants.RoduxKey].CaptureManager.SelectedCaptures
    end)
    local u16, u17 = React.useState(false)
    local u18 = #u12
    local u24 = true

    if #u12 ~= 0 then
        u24 = #u12 > 1
    end

    local v2 = true

    if #u12 ~= 0 then
        v2 = u93 < #u12
    end

    local u35 = #u12 == 0
    local Horizontal = if not a1.isHorizontal then
        Enum.FillDirection.Vertical
    else
        Enum.FillDirection.Horizontal
    local Left = if not a1.isHorizontal then
        Enum.TextXAlignment.Center
    else
        Enum.TextXAlignment.Left
    local v3 = if not a1.isHorizontal then
        UDim2.new(1, 0, 0, 38)
    else
        UDim2.new(0, a1.width - 279, 0, a1.height)
    local v4 = if not a1.isHorizontal then
        UDim2.new(1, 0, 0, 44)
    else
        UDim2.new(0, 279, 0, a1.height)
    local u86 = useLocalization({
        selectCaptureLabel = "Feature.Captures.Label.SelectCapture",
        oneCaptureSelectedLabel = "Feature.Captures.Label.OneCaptureSelected",
        multipleCapturesSelectedLabel = {"Feature.Captures.Label.MultipleCapturesSelected", numberOfCaptures = u18},
    })
    local v5 = {u12}

    React.useEffect(
        function()
            -- Line: 92
            -- upvalues: FFlagEnableCapturesGalleryRetrievalCoreScript (upval), u12 (val), CaptureType (upval)
            -- upvalues: u17 (val)
            local v1 = false

            if not FFlagEnableCapturesGalleryRetrievalCoreScript then
                for i, j in u12 do
                    if j.type == CaptureType.Video then
                        v1 = true
                        break
                    end
                end
            else
                for k, n in u12 do
                    if n.CaptureType == Enum.CaptureType.Video then
                        u17(true)
                        return
                    end
                end
            end

            u17(v1)
        end,
        v5
    )

    v5 = {u18}
    local v6 = React.useCallback(
        function() -- Line: 112; upvalues: u18 (val), u86 (val)
            if u18 == 0 then
                return u86.selectCaptureLabel
            end

            if u18 == 1 then
                return u86.oneCaptureSelectedLabel
            end

            return u86.multipleCapturesSelectedLabel
        end,
        v5
    )
    local useCallback_2 = React.useCallback
    local v7 = {a1.isDisabled}
    local u124 = useCallback_2(
        function() -- Line: 122; upvalues: a1 (val), u9 (val)
            if a1.isDisabled or DateTime.now().UnixTimestampMillis - u9.current < 500 then
                return true
            end

            return false
        end,
        v7
    )
    local u129 = React.useCallback(
        function() -- Line: 136; upvalues: u9 (val)
            u9.current = DateTime.now().UnixTimestampMillis
        end,
        {}
    )
    local useCallback_4 = React.useCallback
    local v8 = {u12, u124, u129, a1.openPermissionModal}
    v7 = useCallback_4(
        function()
            -- Line: 140
            -- upvalues: u124 (val), u12 (val), getSaveToStoragePermission (upval), a1 (val), u4 (val), u2 (val)
            -- upvalues: EventNames (upval), u129 (val)
            if not u124() and #u12 ~= 0 then
                getSaveToStoragePermission(u12, a1.openPermissionModal, u4)
                u2.fireEvent(EventNames.CapturesManagerBulkSaveToExternalStorageActivated)
                u129()
            end
        end,
        v8
    )
    local useCallback_5 = React.useCallback
    local v9 = {u124, u24, u16, a1.isDisabled, u129, u12}
    local v10 = useCallback_5(
        function()
            -- Line: 151
            -- upvalues: u124 (val), u24 (val), u12 (val), u129 (val), u16 (val), u2 (val), EventNames (upval)
            -- upvalues: SocialStopwatch (upval), u4 (val), ShareCapture (upval), ExternalShareSourceType (upval)
            if not u124() and not u24 then
                local v1 = u12[1]
                u129()

                if u16 then
                    u2.fireEvent(EventNames.CapturesManagerShareVideoActivated)
                end

                u2.fireEvent(EventNames.CapturesManagerShareActivated)

                if not SocialStopwatch.Stopwatch.get(SocialStopwatch.Events.CaptureShared) then
                    SocialStopwatch.Stopwatch.start(SocialStopwatch.Events.CaptureShared)
                end

                u4(ShareCapture(v1, ExternalShareSourceType.CapturesManager))
            end
        end,
        v9
    )
    local useCallback_6 = React.useCallback
    local v11 = {u124, u35, a1.deleteItem, a1.isDisabled, u129}
    v8 = useCallback_6(
        function()
            -- Line: 179
            -- upvalues: u124 (val), u35 (val), u129 (val), u2 (val), EventNames (upval)
            -- upvalues: getIsDeleteWarningModalOptedOut (upval), a1 (val), u4 (val), DeleteWarningModalOpened (upval)
            if not u124() and not u35 then
                u129()
                u2.fireEvent(EventNames.CapturesDeleteActivatedInCaptureManager)

                if not getIsDeleteWarningModalOptedOut() then
                    u4(DeleteWarningModalOpened())
                    return
                end

                assert(a1.deleteItem ~= nil, "props.deleteItem should not be nil")
                a1.deleteItem()
            end
        end,
        v11
    )
    local createElement = React.createElement
    local v12 = {
        BorderSizePixel = 0,
        BackgroundColor3 = v1.Theme.BackgroundContrast.Color,
        BackgroundTransparency = v1.Theme.BackgroundContrast.Transparency,
        LayoutOrder = a1.LayoutOrder,
        Size = UDim2.new(1, 0, 0, a1.height),
        ZIndex = a1.ZIndex,
    }
    local v13 = {
        Layout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                Padding = UDim.new(0, 0),
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Center,
            }
        ),
        Padding = React.createElement(
            "UIPadding",
            {PaddingRight = UDim.new(0, 16)}
        ),
        CapturesLabel = React.createElement(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                ZIndex = 1,
                AnchorPoint = Vector2.new(1, 0.5),
                AutomaticSize = Enum.AutomaticSize.X,
                FontFace = normalizeFontFace(v1.Tokens.Typography.TitleLarge.Font),
                Position = UDim2.new(1, 0, 1, 0),
                Size = v3,
                Text = v6(),
                TextColor3 = v1.Theme.TextEmphasis.Color,
                TextSize = v1.Font.BaseSize * v1.Font.CaptionHeader.RelativeSize,
                TextXAlignment = Left,
                TextYAlignment = Enum.TextYAlignment.Center,
            }
        ),
    }
    local createElement_5 = React.createElement
    local v14 = {
        BorderSizePixel = 0,
        BackgroundColor3 = v1.Theme.BackgroundContrast.Color,
        BackgroundTransparency = v1.Theme.BackgroundContrast.Transparency,
        LayoutOrder = a1.LayoutOrder,
        Size = v4,
        ZIndex = a1.ZIndex,
    }
    local v15 = {
        Layout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Center,
            }
        ),
        BulkSaveButton = React.createElement(
            IconButton,
            {
                layoutOrder = 1,
                backgroundColor = v1.Theme.BackgroundUIContrast,
                icon = Images["icons/actions/download_medium"],
                iconSize = IconSize.Medium,
                isDisabled = v2,
                onActivated = v7,
                size = u103,
            }
        ),
    }
    local enableShareCaptureCTA = a1.enableShareCaptureCTA
        and React.createElement(
            IconButton,
            {
                layoutOrder = 1,
                backgroundColor = v1.Theme.BackgroundUIContrast,
                icon = Images["icons/actions/share"],
                iconSize = IconSize.Medium,
                isDisabled = u24,
                onActivated = v10,
                size = u103,
            }
        )
    v15.BulkShareButton = enableShareCaptureCTA
    v15.BulkDeleteButton = React.createElement(
        IconButton,
        {
            layoutOrder = 2,
            icon = Images["icons/actions/edit/delete"],
            iconSize = IconSize.Medium,
            isDisabled = u35,
            onActivated = v8,
            size = u103,
        }
    )
    v13.CTAContainer = createElement_5("Frame", v14, v15)

    return createElement("Frame", v12, v13)
end))