-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox
-- Decompile time: 37.54 ms

local Parent = script.Parent
local IconWithTooltip = require(script.IconWithTooltip)
local InfoPeekView = require(script.InfoPeekView)
local CheckboxFeedbackFormModal = require(script.CheckboxFeedbackFormModal)
local CloseOnlyInteractiveAlert = require(script.CloseOnlyInteractiveAlert)
local ConfirmationDialog = require(script.ConfirmationDialog)
local FullscreenFrame = require(script.FullscreenFrame)
local FullscreenPageWithSafeArea = require(script.FullscreenPageWithSafeArea)
local ImagePile = require(script.ImagePile)
local InfoCarousel = require(script.InfoCarousel)
local InfoCarouselCell = require(script.InfoCarouselCell)
local InsetBackground = require(script.InsetBackground)
local Banner = require(script.Banner)
local BannerBadge = require(script.Banner.BannerBadge)
local ScrollingAppCarousel = require(script.ScrollingAppCarousel.ScrollingAppCarousel)
local InfoTable = require(script.InfoTable)
local InfoTableCell = require(script.InfoTableCell)
local ExpandableText = require(script.ExpandableText)
local AnimateScrollViewToSelectionHelper = require(script.AnimateScrollViewToSelectionHelper)
local Composer = require(script.Composer)
local SharedFlags = require(Parent.SharedFlags)
local FFlagUseAnimateScrollViewToSelectionHelper = SharedFlags.FFlagUseAnimateScrollViewToSelectionHelper
local FFlagLuaAppTextFeedbackFormModal = SharedFlags.FFlagLuaAppTextFeedbackFormModal

require(script.MediaGallery.MediaGalleryTypes)

return {
    CloseOnlyInteractiveAlert = CloseOnlyInteractiveAlert,
    Composer = Composer,
    ConfirmationDialog = ConfirmationDialog,
    LoadingBar = require(script.LoadingBar),
    InlinePrompt = require(script.InlinePrompt),
    FullscreenFrame = FullscreenFrame,
    FullscreenPageWithSafeArea = FullscreenPageWithSafeArea,
    IconWithTooltip = IconWithTooltip,
    ImagePile = ImagePile,
    InfoPeekView = InfoPeekView,
    InfoCarousel = InfoCarousel,
    InfoCarouselCell = InfoCarouselCell,
    InsetBackground = InsetBackground,
    Banner = Banner,
    BannerBadge = BannerBadge,
    AnimateScrollViewToSelectionHelper = if not FFlagUseAnimateScrollViewToSelectionHelper then nil else AnimateScrollViewToSelectionHelper,
    ContentPosition = require(script.DetailsPage.ContentPosition),
    DetailsPageLayout = require(script.DetailsPageLayout),
    DetailsPageSelector = require(script.DetailsPage.DetailsPageSelector),
    DetailsPageTemplate = require(script.DetailsPage.DetailsPageTemplate),
    InfoTable = InfoTable,
    InfoTableCell = InfoTableCell,
    ScrollingAppCarousel = ScrollingAppCarousel,
    CrossFadeAnimatedView = require(script.MediaGallery.CrossFadeAnimatedView),
    MediaGalleryCarousel = require(script.MediaGallery.MediaGalleryCarousel),
    MediaGalleryExpandableView = require(script.MediaGallery.MediaGalleryExpandableView),
    MediaGalleryFullScreen = require(script.MediaGallery.MediaGalleryFullScreen),
    MediaGalleryPreview = require(script.MediaGallery.MediaGalleryPreview),
    calcMediaGallerySizesFromWidth = require(script.MediaGallery.calcMediaGallerySizesFromWidth),
    useAnimateScrollViewToSelection = require(script.useAnimateScrollViewToSelection),
    ExpandableText = ExpandableText,
    CheckboxFeedbackFormModal = CheckboxFeedbackFormModal,
    TextFeedbackFormModal = if not FFlagLuaAppTextFeedbackFormModal then nil else require(script.TextFeedbackFormModal),
    ProvideFeedbackToast = require(script.ProvideFeedbackToast),
    SnackbarWrapper = require(script.SnackbarWrapper),
    EmptyTile = require(script.EmptyTile),
    useCloseWithBackButton = require(script.DetailsPage.Hooks.useCloseWithBackButton),
    OverflowMenu = require(script.OverflowMenu.OverflowMenu),
    getOverflowMenuSignalStore = require(script.OverflowMenu.getOverflowMenuSignalStore),
    useOverflowMenuOpen = require(script.OverflowMenu.useOverflowMenuOpen),
    ["jest.config"] = script["jest.config"],
}