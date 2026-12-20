-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.CatalogOffersBanner.CatalogOffersBannerOfferModals
-- Decompile time: 10.28 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local AvatarExperienceCommon = require(Parent.AvatarExperienceCommon)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useLocalization = require(Parent.Localization).Hooks.useLocalization

require(AvatarExperienceCatalog.Api.GetMarketplaceOffersBanner.MarketplaceOffersBannerTypes)

local getFoundationIconName = require(script.Parent.getFoundationIconName)
local AXPartialPageModal = AvatarExperienceCommon.Components.AXPartialPageModal
local useTokens = Foundation.Hooks.useTokens
local IconName = Foundation.Enums.IconName
local IconVariant = Foundation.Enums.IconVariant
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local FFlagAXPartialPageModalBackgroundShim = (require(Parent.AvatarExperienceFlags)).FFlagAXPartialPageModalBackgroundShim
local u57 = UDim2.new(0.5, -82, 0.5, 12)
local u63 = UDim2.new(0.5, 92, 0.5, -19)

local function selectScreenSize(a1) -- Line: 50
    return a1.ScreenSize
end

local function getTermsScrollHeight(a1) -- Line: 54; types: a1: userdata
    local v1
    return (math.clamp(math.floor(a1.Y * (if not (a1.X < 540) then 0.5 else 0.35)), 180, if not v1 then 230 else 280))
end

local function RichTextBlock(a1) -- Line: 68; upvalues: React (val), Foundation (val); types: a1: table
    return React.createElement(
        Foundation.Text,
        {
            RichText = true,
            tag = a1.tag,
            Text = a1.segment,
            LayoutOrder = a1.layoutOrder,
        }
    )
end

local function HeroFrame(a1)
    -- Line: 87
    -- upvalues: useTokens (val), React (val), Foundation (val), IconVariant (val)
    -- types: a1: table
    local v1 = useTokens()
    return React.createElement(
        Foundation.View,
        {
            tag = "bg-surface-100 stroke-standard stroke-emphasis",
            testId = a1.testId,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = a1.position,
            Size = UDim2.fromOffset(a1.framePx, a1.framePx),
            Rotation = a1.rotation,
            ZIndex = a1.zIndex,
            cornerRadius = UDim.new(0, v1.Radius.Small),
        },
        {
            IconCenter = React.createElement(
                Foundation.View,
                {tag = "size-full col align-x-center align-y-center"},
                {
                    Glyph = React.createElement(
                        Foundation.Icon,
                        {
                            testId = ("%*Icon"):format(a1.testId),
                            name = a1.iconName,
                            variant = IconVariant.Regular,
                            size = a1.iconSize,
                            style = v1.Color.Content.Emphasis,
                        }
                    ),
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 124
    -- upvalues: useTokens (val), useLocalization (val), useSelector (val), selectScreenSize (val), React (val)
    -- upvalues: Foundation (val), RichTextBlock (val), AXPartialPageModal (val)
    -- upvalues: FFlagAXPartialPageModalBackgroundShim (val), ButtonVariant (val), InputSize (val), HeroFrame (val)
    -- upvalues: u57 (val), IconName (val), u63 (val), getFoundationIconName (val)
    -- types: a1: table
    local v1, v2
    local v3 = useTokens()
    local v4 = useLocalization({viewTermsButtonText = "Feature.Catalog.Action.ViewTerms"})
    local modal = a1.modal
    local onOpenTermsModal = a1.onOpenTermsModal
    local termsBody = modal.termsBody
    local v5 = false

    if termsBody ~= nil then
        v5 = termsBody ~= ""
    end

    local offerBodyLinkText = if not v5 then
        modal.offerBodyLinkText
    else
        modal.offerBodyLinkText .. " "
    local v6 = useSelector(selectScreenSize)
    local v7 = math.clamp(math.floor(v6.Y * (if not (v6.X < 540) then 0.5 else 0.35)), 180, if not v1 then 230 else 280)
    v1 = React.createElement(
        Foundation.View,
        {tag = "row wrap align-x-left align-y-top gap-xsmall size-full-0 auto-y"},
        {
            Body = if offerBodyLinkText == "" then
                nil
            else
                React.createElement(
                    RichTextBlock,
                    {
                        tag = "auto-xy text-body-medium text-wrap text-align-x-left",
                        layoutOrder = 1,
                        segment = offerBodyLinkText,
                    }
                ),
            TermsLink = if not v5 then
                nil
            else
                React.createElement(
                    Foundation.Text,
                    {
                        tag = "auto-xy text-body-medium text-wrap text-align-x-left content-muted",
                        RichText = true,
                        LayoutOrder = 2,
                        Text = ("<u>%*</u>"):format(v4.viewTermsButtonText),
                        onActivated = onOpenTermsModal,
                    }
                ),
        }
    )
    local v8 = if not a1.offersModalOpen then
        nil
    else
        React.createElement(
            AXPartialPageModal,
            {
                visible = true,
                onBackgroundPress = a1.onCloseOffersModal,
                hasBackgroundShim = if not FFlagAXPartialPageModalBackgroundShim then nil else true,
                buttonStackProps = {
                    rowLayout = false,
                    buttons = {
                        {
                            props = {
                                text = a1.okButtonText,
                                variant = ButtonVariant.Emphasis,
                                size = InputSize.Medium,
                                onActivated = a1.onCloseOffersModal,
                            },
                        },
                    },
                },
            },
            {
                ViewFrame = React.createElement(
                    Foundation.View,
                    {tag = "col align-x-left align-y-top size-full-0 auto-y padding-bottom-xxlarge"},
                    {
                        Contents = React.createElement(
                            Foundation.View,
                            {tag = "col align-x-left gap-medium size-full-0 auto-y"},
                            {
                                HeroIcon = React.createElement(
                                    Foundation.View,
                                    {
                                        tag = "row align-x-center align-y-center auto-y padding-bottom-xxlarge",
                                        LayoutOrder = 0,
                                        Size = UDim2.new(1, 0, 0, 136),
                                    },
                                    {
                                        HeroIconSlot = React.createElement(
                                            Foundation.View,
                                            {
                                                BackgroundTransparency = 1,
                                                Size = UDim2.fromOffset(136, 136),
                                            },
                                            {
                                                HeroFrameLeft = React.createElement(
                                                    HeroFrame,
                                                    {
                                                        framePx = 74,
                                                        rotation = 15,
                                                        zIndex = 1,
                                                        testId = "CatalogOffersModalHeroFrameLeft",
                                                        position = u57,
                                                        iconName = IconName.Shirt,
                                                        iconSize = v3.Size.Size_1200,
                                                    }
                                                ),
                                                HeroFrameRight = React.createElement(
                                                    HeroFrame,
                                                    {
                                                        framePx = 84,
                                                        rotation = 15,
                                                        zIndex = 1,
                                                        testId = "CatalogOffersModalHeroFrameRight",
                                                        position = u63,
                                                        iconName = IconName.Shoe,
                                                        iconSize = v3.Size.Size_1200,
                                                    }
                                                ),
                                                HeroFrame = React.createElement(
                                                    HeroFrame,
                                                    {
                                                        rotation = -15,
                                                        zIndex = 2,
                                                        testId = "CatalogOffersModalHeroFrame",
                                                        framePx = v3.Size.Size_2600,
                                                        position = UDim2.fromScale(0.5, 0.5),
                                                        iconName = getFoundationIconName(modal.modalHeroIcon),
                                                        iconSize = v3.Size.Size_1600,
                                                    }
                                                ),
                                            }
                                        ),
                                    }
                                ),
                                ModalTitle = React.createElement(
                                    Foundation.Text,
                                    {
                                        tag = "size-full-0 auto-xy padding-bottom-small text-heading-small text-wrap text-align-x-left",
                                        LayoutOrder = 1,
                                        Text = modal.modalTitle,
                                    }
                                ),
                                ModalBody = React.createElement(
                                    Foundation.View,
                                    {tag = "size-full-0 auto-y", LayoutOrder = 2},
                                    {Body = v1}
                                ),
                            }
                        ),
                    }
                ),
            }
        )

    if not a1.termsModalOpen or not v5 then
        v2 = nil
    else
        v2 = React.createElement(
            AXPartialPageModal,
            {
                visible = true,
                onBackgroundPress = a1.onCloseTermsModal,
                hasBackgroundShim = if not FFlagAXPartialPageModalBackgroundShim then nil else true,
                buttonStackProps = {
                    rowLayout = false,
                    buttons = {
                        {
                            props = {
                                text = a1.okButtonText,
                                variant = ButtonVariant.Standard,
                                size = InputSize.Medium,
                                onActivated = a1.onCloseTermsModal,
                            },
                        },
                    },
                },
            },
            {
                ViewFrame = React.createElement(
                    Foundation.View,
                    {tag = "col align-x-left gap-medium size-full-0 auto-y padding-bottom-large"},
                    {
                        TermsTitle = if not modal.termsModalTitle then
                            nil
                        else
                            React.createElement(
                                Foundation.Text,
                                {
                                    tag = "size-full-0 auto-xy text-heading-small text-wrap text-align-x-left",
                                    LayoutOrder = 1,
                                    Text = modal.termsModalTitle,
                                }
                            ),
                        TermsScroll = React.createElement(
                            Foundation.ScrollView,
                            {
                                LayoutOrder = 2,
                                Size = UDim2.new(1, 0, 0, v7),
                                scroll = {
                                    scrollBarVisibility = Foundation.Enums.Visibility.None,
                                    ScrollingDirection = Enum.ScrollingDirection.Y,
                                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                                    CanvasSize = UDim2.fromScale(0, 1),
                                },
                                selection = {Selectable = false},
                            },
                            {
                                TermsBody = React.createElement(
                                    Foundation.Text,
                                    {
                                        tag = "size-full-0 auto-xy padding-bottom-large text-body-medium text-wrap text-align-x-left",
                                        RichText = true,
                                        Text = termsBody or "",
                                        selection = {Selectable = false},
                                    }
                                ),
                            }
                        ),
                    }
                ),
            }
        )
    end

    return React.createElement(
        React.Fragment,
        nil,
        {OffersModal = v8, TermsModal = v2}
    )
end