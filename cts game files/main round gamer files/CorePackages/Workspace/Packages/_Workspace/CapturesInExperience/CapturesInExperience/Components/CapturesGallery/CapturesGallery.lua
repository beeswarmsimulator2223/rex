-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Components.CapturesGallery.CapturesGallery
-- Decompile time: 7.20 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local CapturesCommon = require(Parent.CapturesCommon)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local UIBlox = require(Parent.UIBlox)
local normalizeFontFace = require(Parent.Foundation).Utility.normalizeFontFace
local useAnalytics = require(Parent_2.Analytics.useAnalytics)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useLocalization = Localization.Hooks.useLocalization
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useStyle = UIBlox.Core.Style.useStyle
local useSystemMenuDetection = require(Parent_2.Hooks.useSystemMenuDetection)
local CaptureGridView = CapturesCommon.Components.CaptureGridView
local CaptureItem = CapturesCommon.Components.CaptureItem
local CarouselOpened = require(Parent_2.Actions.CarouselOpened)
local Constants = require(Parent_2.Constants)
local EventNames = require(Parent_2.Analytics.EventNames)
local GalleryActionContainer = require(Parent_2.Components.CapturesGallery.GalleryActionContainer)
local GalleryGridView = require(Parent_2.Components.CapturesGallery.GalleryGridView)
local FFlagUseCaptureCommonComponents = require(Parent_2.Flags.FFlagUseCaptureCommonComponents)
local FFlagCapturesGalleryDespawnOnMenuClose = require(Parent_2.Flags.FFlagCapturesGalleryDespawnOnMenuClose)

return function(a1)
    -- Line: 40
    -- upvalues: useAnalytics (val), useDispatch (val), useStyle (val), useSystemMenuDetection (val), useSelector (val)
    -- upvalues: Constants (val), useLocalization (val), React (val), EventNames (val), CarouselOpened (val)
    -- upvalues: FFlagCapturesGalleryDespawnOnMenuClose (val), normalizeFontFace (val)
    -- upvalues: FFlagUseCaptureCommonComponents (val), CaptureGridView (val), GalleryActionContainer (val)
    -- upvalues: CaptureItem (val), GalleryGridView (val)
    -- types: a1: table
    local u2 = useAnalytics()
    local u4 = useDispatch()
    local v1 = useStyle()
    local v2 = useSystemMenuDetection()
    local v3 = useSelector(function(a1) -- Line: 46; upvalues: Constants (upval)
        return a1[Constants.RoduxKey].Captures
    end)
    local v4 = next(v3) == nil
    local v5 = useLocalization({nothingHereYet = "Feature.Captures.Label.NothingHereYet", title = "Feature.Captures.Title.Gallery"})
    local u26 = React.useCallback(
        function(a1) -- Line: 57; upvalues: u2 (val), EventNames (upval), u4 (val), CarouselOpened (upval)
            return function()
                -- Line: 58
                -- upvalues: u2 (upval), EventNames (upval), u4 (upval), CarouselOpened (upval), a1 (val)
                u2.fireEvent(EventNames.CapturesCarouselOpened)
                u4(CarouselOpened(a1))
            end
        end,
        {}
    )

    return React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            BackgroundColor3 = v1.Theme.BackgroundDefault.Color,
            BackgroundTransparency = v1.Theme.BackgroundDefault.Transparency,
            LayoutOrder = a1.LayoutOrder,
            Size = a1.Size or UDim2.fromScale(1, 1),
        },
        {
            UICorner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, 8)}
            ),
            Layout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    Padding = UDim.new(0, 12),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Top,
                }
            ),
            NothingHereYet = v4
                and React.createElement(
                    "TextLabel",
                    {
                        BackgroundTransparency = 1,
                        TextWrapped = true,
                        FontFace = normalizeFontFace(v1.Tokens.Typography.BodySmall.Font),
                        Size = UDim2.new(1, -12, 1, 12),
                        Text = v5.nothingHereYet,
                        TextColor3 = v1.Theme.TextMuted.Color,
                        TextSize = v1.Font.BaseSize * v1.Font.CaptionBody.RelativeSize,
                        TextTransparency = v1.Theme.TextMuted.Transparency,
                        TextXAlignment = Enum.TextXAlignment.Center,
                    },
                    {
                        MaxSize = React.createElement(
                            "UISizeConstraint",
                            {MaxSize = Vector2.new(312, (1 / 0))}
                        ),
                    }
                ),
            GalleryGridView = if not (if not FFlagCapturesGalleryDespawnOnMenuClose then not v4 else v2 and not v4) then
                nil
            else
                if not FFlagUseCaptureCommonComponents then
                    React.createElement(
                        GalleryGridView,
                        {captures = v3, Size = UDim2.new(1, -12, 1, -12)}
                    )
                else
                    React.createElement(
                        CaptureGridView,
                        {
                            shouldShowShowMoreButton = true,
                            captures = v3,
                            header = React.createElement(
                                GalleryActionContainer,
                                {isDisabled = false, LayoutOrder = 1, itemCount = #v3}
                            ),
                            renderItem = function(a1, a2) -- Line: 120; upvalues: React (upval), CaptureItem (upval), u26 (val)
                                return React.createElement(
                                    CaptureItem,
                                    {capture = a1, onActivated = u26(a2)}
                                )
                            end,
                        }
                    ),
        }
    )
end