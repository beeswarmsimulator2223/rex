-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.registerSharedUiComponents
-- Decompile time: 23.29 ms

local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local Parent = SduiSharedContent.Parent
local Foundation = require(Parent.Foundation)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiComponentType = SduiCoreSystem.SduiComponentType
local SduiParsers = SduiCoreSystem.SduiParsers
local getSduiComponentRegistry = SduiCoreSystem.getSduiComponentRegistry
local parseBooleanProp_ = SduiParsers.parseBooleanProp_
local parseCallbackProp_ = SduiParsers.parseCallbackProp_
local parseColorTokenProp_ = SduiParsers.parseColorTokenProp_
local parseIntegerProp_ = SduiParsers.parseIntegerProp_
local parseNumberProp_ = SduiParsers.parseNumberProp_
local parseStringProp_ = SduiParsers.parseStringProp_
local parseUDim2Prop_ = SduiParsers.parseUDim2Prop_
local parseUiComponentProp_ = SduiParsers.parseUiComponentProp_
local parseVector2Prop_ = SduiParsers.parseVector2Prop_
local getLuaTableEnumParser = SduiParsers.getLuaTableEnumParser
local FFlagSduiCardComponent = require(Parent.SharedFlags).FFlagSduiCardComponent
local FFlagSduiCollectionSlotsLayout = require(SduiSharedContent.Flags.FFlagSduiCollectionSlotsLayout)
local FFlagSduiDropdownChip = require(SduiSharedContent.Flags.FFlagSduiDropdownChip)
local FFlagSDUIContentRowSelectable = require(SduiSharedContent.Flags.FFlagSDUIContentRowSelectable)
local FFlagSduiSnappingFeed = require(SduiSharedContent.Flags.FFlagSduiSnappingFeed)
local FFlagSduiListComponents = require(Parent.SharedFlags).FFlagSduiListComponents
local FFlagSduiAccordionComponent = require(Parent.SharedFlags).FFlagSduiAccordionComponent
local FFlagSduiBannerComponent = require(Parent.SharedFlags).FFlagSduiBannerComponent
local FFlagSduiSheetComponent = require(Parent.SharedFlags).FFlagSduiSheetComponent
local FFlagSduiSystemBannerComponent = require(Parent.SharedFlags).FFlagSduiSystemBannerComponent
local FFlagSduiInteractableTileWrapper = require(Parent.SharedFlags).FFlagSduiInteractableTileWrapper
local FFlagSduiPlayWithReward = require(Parent.SharedFlags).FFlagSduiPlayWithReward
local FFlagSduiPlayWithRewardRefactor = require(Parent.SharedFlags).FFlagSduiPlayWithRewardRefactor
local FFlagSduiShimmerTextComponentEnabled = require(Parent.SharedFlags).FFlagSduiShimmerTextComponentEnabled
local FFlagSduiTooltipComponentEnabled = require(Parent.SharedFlags).FFlagSduiTooltipComponentEnabled
local FFlagSduiRevealTextComponentEnabled = require(Parent.SharedFlags).FFlagSduiRevealTextComponentEnabled
local FFlagSduiAiOverviewEnabled = require(Parent.SharedFlags).FFlagSduiAiOverviewEnabled
local FFlagSduiPreferredTextSizeLineBudgets = require(Parent.SharedFlags).FFlagSduiPreferredTextSizeLineBudgets
local FFlagSduiVerticalListWithImpressionsEnabled = require(Parent.SharedFlags).FFlagSduiVerticalListWithImpressionsEnabled
local FFlagSduiCollectionCarouselPlaceholderItem = require(Parent.SharedFlags).FFlagSduiCollectionCarouselPlaceholderItem
local FFlagEnableGameJoinEarlyAccess = require(Parent.SharedFlags).FFlagEnableGameJoinEarlyAccess
local FFlagSduiReactionsComponent = require(Parent.SharedFlags).FFlagSduiReactionsComponent
local FFlagSduiMuralSection = require(Parent.SharedFlags).FFlagSduiMuralSection
local FFlagMigrateSduiIcon = require(Parent.SharedFlags).FFlagMigrateSduiIcon
local FFlagMigrateSduiSkeleton = (require(Parent.SharedFlags)).FFlagMigrateSduiSkeleton

return function()
    -- Line: 50
    -- upvalues: SduiComponentType (val), SduiSharedContent (val), FFlagSduiCardComponent (val)
    -- upvalues: FFlagSduiBannerComponent (val), FFlagSduiSheetComponent (val), FFlagSduiSystemBannerComponent (val)
    -- upvalues: FFlagSduiInteractableTileWrapper (val), FFlagSduiDropdownChip (val), FFlagMigrateSduiIcon (val)
    -- upvalues: Parent (val), getLuaTableEnumParser (val), Foundation (val), parseColorTokenProp_ (val)
    -- upvalues: parseVector2Prop_ (val), parseIntegerProp_ (val), parseUDim2Prop_ (val), parseBooleanProp_ (val)
    -- upvalues: parseNumberProp_ (val), parseStringProp_ (val), FFlagSduiShimmerTextComponentEnabled (val)
    -- upvalues: FFlagSduiRevealTextComponentEnabled (val), FFlagSduiPreferredTextSizeLineBudgets (val)
    -- upvalues: FFlagSduiCollectionSlotsLayout (val), FFlagEnableGameJoinEarlyAccess (val)
    -- upvalues: FFlagSduiPlayWithRewardRefactor (val), FFlagSduiPlayWithReward (val), parseUiComponentProp_ (val)
    -- upvalues: parseCallbackProp_ (val), FFlagSDUIContentRowSelectable (val), FFlagSduiListComponents (val)
    -- upvalues: FFlagSduiAccordionComponent (val), FFlagSduiTooltipComponentEnabled (val)
    -- upvalues: FFlagSduiCollectionCarouselPlaceholderItem (val), FFlagMigrateSduiSkeleton (val)
    -- upvalues: FFlagSduiAiOverviewEnabled (val), FFlagSduiVerticalListWithImpressionsEnabled (val)
    -- upvalues: FFlagSduiReactionsComponent (val), FFlagSduiMuralSection (val), FFlagSduiSnappingFeed (val)
    -- upvalues: getSduiComponentRegistry (val)
    local v1 = {}
    v1[SduiComponentType.DetailsPageImageHeader] = {
        getLazyComponent = function() -- Line: 55; upvalues: SduiSharedContent (upval)
            return require(SduiSharedContent.Components.SduiDetailsPageImageHeader)
        end,
    }
    v1[SduiComponentType.AvatarGroup] = {
        getLazyComponent = function() -- Line: 60; upvalues: SduiSharedContent (upval)
            return require(SduiSharedContent.Components.SduiAvatarGroup)
        end,
    }
    local Card = SduiComponentType.Card
    v1[Card] = if not FFlagSduiCardComponent then
        nil
    else
        {
            getLazyComponent = function() -- Line: 66; upvalues: SduiSharedContent (upval)
                return require(SduiSharedContent.Components.SduiCard)
            end,
        }
    v1[SduiComponentType.Coachmark] = {
        getLazyComponent = function() -- Line: 72; upvalues: SduiSharedContent (upval)
            return require(SduiSharedContent.Components.SduiCoachmark)
        end,
    }
    local Banner = SduiComponentType.Banner
    v1[Banner] = if not FFlagSduiBannerComponent then
        nil
    else
        {
            getLazyComponent = function() -- Line: 78; upvalues: SduiSharedContent (upval)
                return require(SduiSharedContent.Components.SduiBanner)
            end,
        }
    local Sheet = SduiComponentType.Sheet
    v1[Sheet] = if not FFlagSduiSheetComponent then
        nil
    else
        {
            getLazyComponent = function() -- Line: 85; upvalues: SduiSharedContent (upval)
                return require(SduiSharedContent.Components.SduiSheet)
            end,
        }
    local SystemBanner = SduiComponentType.SystemBanner
    v1[SystemBanner] = if not FFlagSduiSystemBannerComponent then
        nil
    else
        {
            getLazyComponent = function() -- Line: 92; upvalues: SduiSharedContent (upval)
                return require(SduiSharedContent.Components.SduiSystemBanner)
            end,
        }
    v1[SduiComponentType.BannerContext] = {
        getLazyComponent = function() -- Line: 98; upvalues: SduiSharedContent (upval)
            return require(SduiSharedContent.Components.SduiBannerContext)
        end,
    }
    v1[SduiComponentType.ViewportVisibility] = {
        getLazyComponent = function() -- Line: 103; upvalues: SduiSharedContent (upval)
            return require(SduiSharedContent.Components.SduiViewportVisibility)
        end,
    }
    local InteractableTileWrapper = SduiComponentType.InteractableTileWrapper
    v1[InteractableTileWrapper] = if not FFlagSduiInteractableTileWrapper then
        nil
    else
        {
            getLazyComponent = function() -- Line: 109; upvalues: SduiSharedContent (upval)
                return require(SduiSharedContent.Components.SduiInteractableTileWrapper)
            end,
        }
    local DropdownChip = SduiComponentType.DropdownChip
    v1[DropdownChip] = if not FFlagSduiDropdownChip then
        nil
    else
        {
            getLazyComponent = function() -- Line: 116; upvalues: SduiSharedContent (upval)
                return require(SduiSharedContent.Components.SduiDropdownChip)
            end,
        }
    local CircleIcon = SduiComponentType.CircleIcon
    local v2 = {
        getLazyComponent = function() -- Line: 122; upvalues: SduiSharedContent (upval)
            return require(SduiSharedContent.Components.SduiCircleIcon)
        end,
    }
    v1[CircleIcon] = v2
    local Icon = SduiComponentType.Icon

    if not FFlagMigrateSduiIcon then
        v2 = {
            getLazyComponent = function() -- Line: 129; upvalues: Parent (upval)
                return require(Parent.SduiFoundation).SduiIcon
            end,
        }
        v2.propParsers = {
            name = getLuaTableEnumParser(Foundation.Enums.IconName, "string"),
            style = parseColorTokenProp_,
            size = getLuaTableEnumParser(Foundation.Enums.IconSize, "string"),
            variant = getLuaTableEnumParser(Foundation.Enums.IconVariant, "string"),
            anchorPoint = parseVector2Prop_,
            layoutOrder = parseIntegerProp_,
            position = parseUDim2Prop_,
            visible = parseBooleanProp_,
            zIndex = parseNumberProp_,
            testId = parseStringProp_,
        }
    else
        v2 = nil
    end

    v1[Icon] = v2
    v1[SduiComponentType.IconButton] = {
        getLazyComponent = function() -- Line: 147; upvalues: SduiSharedContent (upval)
            return require(SduiSharedContent.Components.SduiIconButton)
        end,
    }
    v1[SduiComponentType.LinkText] = {
        getLazyComponent = function() -- Line: 153; upvalues: SduiSharedContent (upval)
            return require(SduiSharedContent.Components.SduiLinkText)
        end,
    }
    local ShimmerText = SduiComponentType.ShimmerText
    v1[ShimmerText] = if not FFlagSduiShimmerTextComponentEnabled then
        nil
    else
        {
            getLazyComponent = function() -- Line: 159; upvalues: SduiSharedContent (upval)
                return require(SduiSharedContent.Components.SduiShimmerText)
            end,
        }
    local RevealText = SduiComponentType.RevealText
    v1[RevealText] = if not FFlagSduiRevealTextComponentEnabled then
        nil
    else
        {
            getLazyComponent = function() -- Line: 166; upvalues: SduiSharedContent (upval)
                return require(SduiSharedContent.Components.SduiRevealText)
            end,
        }
    local LineLimitedText = SduiComponentType.LineLimitedText
    v1[LineLimitedText] = if not FFlagSduiPreferredTextSizeLineBudgets then
        nil
    else
        {
            getLazyComponent = function() -- Line: 173; upvalues: SduiSharedContent (upval)
                return require(SduiSharedContent.Components.SduiLineLimitedText)
            end,
        }
    local CollectionSlotsLayout = SduiComponentType.CollectionSlotsLayout
    v1[CollectionSlotsLayout] = if not FFlagSduiCollectionSlotsLayout then
        nil
    else
        {
            getLazyComponent = function() -- Line: 180; upvalues: SduiSharedContent (upval)
                return require(SduiSharedContent.Components.SduiCollectionSlotsLayout)
            end,
        }
    v1[SduiComponentType.ContentRatingLabel] = {
        getLazyComponent = function() -- Line: 186; upvalues: SduiSharedContent (upval)
            return require(SduiSharedContent.Components.SduiContentRatingLabel)
        end,
    }
    v1[SduiComponentType.MediaGallery] = {
        getLazyComponent = function() -- Line: 191; upvalues: SduiSharedContent (upval)
            return require(SduiSharedContent.Components.SduiMediaGallery)
        end,
    }
    v1[SduiComponentType.VideoPlayer] = {
        getLazyComponent = function() -- Line: 196; upvalues: SduiSharedContent (upval)
            return require(SduiSharedContent.Components.SduiVideoPlayer)
        end,
    }
    v1[SduiComponentType.ActionBar] = {
        getLazyComponent = function() -- Line: 201; upvalues: SduiSharedContent (upval)
            return require(SduiSharedContent.Components.SduiActionBar)
        end,
    }
    v1[SduiComponentType.PlayButtonContextualMessage] = {
        getLazyComponent = function() -- Line: 206; upvalues: SduiSharedContent (upval)
            return require(SduiSharedContent.Components.SduiPlayButtonContextualMessage)
        end,
    }
    local PlusEarlyAccessUpsell = SduiComponentType.PlusEarlyAccessUpsell
    v1[PlusEarlyAccessUpsell] = if not FFlagEnableGameJoinEarlyAccess then
        nil
    else
        {
            getLazyComponent = function() -- Line: 212; upvalues: SduiSharedContent (upval)
                return require(SduiSharedContent.Components.SduiPlusEarlyAccessUpsell)
            end,
        }
    local PlayWithReward = SduiComponentType.PlayWithReward
    v1[PlayWithReward] = if FFlagSduiPlayWithRewardRefactor or not FFlagSduiPlayWithReward then
        nil
    else
        {
            getLazyComponent = function() -- Line: 221; upvalues: SduiSharedContent (upval)
                return require(SduiSharedContent.Components.SduiPlayWithReward)
            end,
        }
    local ContentRow = SduiComponentType.ContentRow
    v1[ContentRow] = {
        getLazyComponent = function() -- Line: 227; upvalues: SduiSharedContent (upval)
            return require(SduiSharedContent.Components.SduiContentRow)
        end,
        propParsers = {
            leading = parseUiComponentProp_,
            content = parseUiComponentProp_,
            trailing = parseUiComponentProp_,
            onActivated = parseCallbackProp_,
            stateLayerAffordance = getLuaTableEnumParser(Foundation.Enums.StateLayerAffordance, "string"),
            selectable = if not FFlagSDUIContentRowSelectable then nil else parseBooleanProp_,
            tag = parseStringProp_,
            leadingTag = parseStringProp_,
            contentTag = parseStringProp_,
            trailingTag = parseStringProp_,
            layoutOrder = parseIntegerProp_,
            position = parseUDim2Prop_,
            zIndex = parseNumberProp_,
            testId = parseStringProp_,
        },
    }
    local ListRoot = SduiComponentType.ListRoot
    v1[ListRoot] = if not FFlagSduiListComponents then
        nil
    else
        {
            getLazyComponent = function() -- Line: 249; upvalues: SduiSharedContent (upval)
                return require(SduiSharedContent.Components.SduiListRoot)
            end,
        }
    local ListItem = SduiComponentType.ListItem
    v1[ListItem] = if not FFlagSduiListComponents then
        nil
    else
        {
            getLazyComponent = function() -- Line: 256; upvalues: SduiSharedContent (upval)
                return require(SduiSharedContent.Components.SduiListItem)
            end,
        }
    local Accordion = SduiComponentType.Accordion
    v1[Accordion] = if not FFlagSduiAccordionComponent then
        nil
    else
        {
            getLazyComponent = function() -- Line: 263; upvalues: SduiSharedContent (upval)
                return require(SduiSharedContent.Components.SduiAccordion)
            end,
        }
    local AccordionItem = SduiComponentType.AccordionItem
    v1[AccordionItem] = if not FFlagSduiAccordionComponent then
        nil
    else
        {
            getLazyComponent = function() -- Line: 270; upvalues: SduiSharedContent (upval)
                return require(SduiSharedContent.Components.SduiAccordionItem)
            end,
        }
    v1[SduiComponentType.SubscriptionCell] = {
        getLazyComponent = function() -- Line: 276; upvalues: SduiSharedContent (upval)
            return require(SduiSharedContent.Components.SduiSubscriptionCell)
        end,
    }
    local Tooltip = SduiComponentType.Tooltip
    v1[Tooltip] = if not FFlagSduiTooltipComponentEnabled then
        nil
    else
        {
            getLazyComponent = function() -- Line: 282; upvalues: SduiSharedContent (upval)
                return require(SduiSharedContent.Components.SduiTooltip)
            end,
        }
    v1[SduiComponentType.FilterPillsCarousel] = {
        getLazyComponent = function() -- Line: 288; upvalues: SduiSharedContent (upval)
            return require(SduiSharedContent.Components.SduiFilterPillsCarousel)
        end,
    }
    v1[SduiComponentType.Placeholder] = {
        getLazyComponent = function() -- Line: 293; upvalues: SduiSharedContent (upval)
            return require(SduiSharedContent.Components.SduiPlaceholder)
        end,
    }
    local PlaceholderTile = SduiComponentType.PlaceholderTile
    v1[PlaceholderTile] = if not FFlagSduiCollectionCarouselPlaceholderItem then
        nil
    else
        {
            getLazyComponent = function() -- Line: 299; upvalues: SduiSharedContent (upval)
                return require(SduiSharedContent.Components.SduiPlaceholderTile)
            end,
        }
    v1[SduiComponentType.PlaceholderWrapper] = {
        getLazyComponent = function() -- Line: 305; upvalues: SduiSharedContent (upval)
            return require(SduiSharedContent.Components.SduiPlaceholderWrapper)
        end,
    }
    local Skeleton = SduiComponentType.Skeleton
    v1[Skeleton] = if not FFlagMigrateSduiSkeleton then
        {
            getLazyComponent = function() -- Line: 312; upvalues: Parent (upval)
                return require(Parent.SduiFoundation).SduiSkeleton
            end,
        }
    else
        nil
    local AiOverview = SduiComponentType.AiOverview
    v1[AiOverview] = if not FFlagSduiAiOverviewEnabled then
        nil
    else
        {
            getLazyComponent = function() -- Line: 318; upvalues: SduiSharedContent (upval)
                return require(SduiSharedContent.Components.SduiAiOverview)
            end,
        }
    local VerticalListWithImpressions = SduiComponentType.VerticalListWithImpressions
    v1[VerticalListWithImpressions] = if not FFlagSduiVerticalListWithImpressionsEnabled then
        nil
    else
        {
            getLazyComponent = function() -- Line: 325; upvalues: SduiSharedContent (upval)
                return require(SduiSharedContent.Components.SduiVerticalListWithImpressions)
            end,
        }
    local Reactions = SduiComponentType.Reactions
    v1[Reactions] = if not FFlagSduiReactionsComponent then
        nil
    else
        {
            getLazyComponent = function() -- Line: 332; upvalues: SduiSharedContent (upval)
                return require(SduiSharedContent.Components.SduiReactions)
            end,
        }
    local MuralSection = SduiComponentType.MuralSection
    v1[MuralSection] = if not FFlagSduiMuralSection then
        nil
    else
        {
            getLazyComponent = function() -- Line: 339; upvalues: SduiSharedContent (upval)
                return require(SduiSharedContent.Components.SduiMuralSection)
            end,
        }
    local SnappingFeed = SduiComponentType.SnappingFeed
    v1[SnappingFeed] = if not FFlagSduiSnappingFeed then
        nil
    else
        {
            getLazyComponent = function() -- Line: 346; upvalues: SduiSharedContent (upval)
                return require(SduiSharedContent.Components.SduiSnappingFeed)
            end,
        }

    getSduiComponentRegistry().registerComponentDefinitions(v1)
end