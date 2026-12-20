-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.System.SduiComponentDefinitions
-- Decompile time: 53.30 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local t = require(Parent.t)
local CollectionItemSize = require(Parent.CollectionViews).CollectionViewTypes.CollectionItemSize
local ItemHeightMode = require(ServerDrivenUi.Content.Collections.ItemHeightMode)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiComponentType = SduiCoreSystem.SduiComponentType
local SduiParsers = SduiCoreSystem.SduiParsers
local getSduiComponentRegistry = SduiCoreSystem.getSduiComponentRegistry
local FFlagLuaAppRespectClipAncestorImpressions = require(Parent.SharedFlags).FFlagLuaAppRespectClipAncestorImpressions
local parseCallbackProp_ = SduiParsers.parseCallbackProp_
local parseUiComponentProp_ = SduiParsers.parseUiComponentProp_
local parseLazyUiComponentProp_ = SduiParsers.parseLazyUiComponentProp_
local parseIntegerProp_ = SduiParsers.parseIntegerProp_
local parseNumberProp_ = SduiParsers.parseNumberProp_
local parseUDim2Prop_ = SduiParsers.parseUDim2Prop_
local parseUDimProp_ = SduiParsers.parseUDimProp_
local parseImageStringProp_ = SduiParsers.parseImageStringProp_
local parseVector2Prop_ = SduiParsers.parseVector2Prop_
local parseColor3Prop_ = SduiParsers.parseColor3Prop_
local parseBooleanProp_ = SduiParsers.parseBooleanProp_
local parseGradientProp_ = SduiParsers.parseGradientProp_
local parseIconProp_ = SduiParsers.parseIconProp_
local parseTypographyTokenProp_ = SduiParsers.parseTypographyTokenProp_
local parseColorTokenProp_ = SduiParsers.parseColorTokenProp_
local parseImageSetOrImageProp_ = SduiParsers.parseImageSetOrImageProp_
local parseStringProp_ = SduiParsers.parseStringProp_
local parseFocusNavActionsProp_ = SduiParsers.parseFocusNavActionsProp_
local getArrayMetatableParser = SduiParsers.getArrayMetatableParser
local getEngineEnumParser = SduiParsers.getEngineEnumParser
local getLuaTableEnumParser = SduiParsers.getLuaTableEnumParser
local FFlagSduiTileDisableLegacyHover = require(ServerDrivenUi.Flags).FFlagSduiTileDisableLegacyHover
local FFlagSduiEnableHeroUnitBottomRow = require(ServerDrivenUi.Flags).FFlagSduiEnableHeroUnitBottomRow
local FFlagSduiExperienceDetailsSocialProof = require(Parent.SharedFlags).FFlagSduiExperienceDetailsSocialProof
local FFlagSduiChipAccessoryProps = require(Parent.SharedFlags).FFlagSduiChipAccessoryProps
local FFlagLuaAppDismissUnlockUpsell = require(Parent.SharedFlags).FFlagLuaAppDismissUnlockUpsell
local FFlagLuaAppSduiGameTileFeedback = require(Parent.SharedFlags).FFlagLuaAppSduiGameTileFeedback
local FFlagMigrateSduiButton = require(Parent.SharedFlags).FFlagMigrateSduiButton
local FFlagMigrateSduiChip = require(Parent.SharedFlags).FFlagMigrateSduiChip
local FFlagSduiGameTileDirectAction = require(Parent.SharedFlags).FFlagSduiGameTileDirectAction
local FFlagSduiOptionSelectorFeed = require(Parent.SharedFlags).FFlagSduiOptionSelectorFeed
local FFlagSduiOptionSelectorCollection = require(Parent.SharedFlags).FFlagSduiOptionSelectorCollection
local FFlagSduiCollectionGridPlaceholder = require(Parent.SharedFlags).FFlagSduiCollectionGridPlaceholder
local FFlagSduiCollectionCarouselPlaceholderItem = require(Parent.SharedFlags).FFlagSduiCollectionCarouselPlaceholderItem
local FFlagSduiCollectionGridRevealRows = require(Parent.SharedFlags).FFlagSduiCollectionGridRevealRows
local FFlagSduiIndividualFeedItemSpacing = require(Parent.SharedFlags).FFlagSduiIndividualFeedItemSpacing
local FFlagLuaAppSduiSearchAutocompleteSuggestionComponent = require(Parent.SharedFlags).FFlagLuaAppSduiSearchAutocompleteSuggestionComponent
local FFlagLuaAppHeroUnitSecondaryLabelText = require(ServerDrivenUi.FFlagLuaAppHeroUnitSecondaryLabelText)
local FFlagLuaAppSduiFullBleedHero = require(Parent.SharedFlags).FFlagLuaAppSduiFullBleedHero
local FFlagLuaAppSduiPersonalizedRecommendationsEntryPoint = require(Parent.SharedFlags).FFlagLuaAppSduiPersonalizedRecommendationsEntryPoint
local u134 = {}
local u136 = if not FFlagLuaAppSduiPersonalizedRecommendationsEntryPoint then
    nil
else
    {onActivated = parseCallbackProp_}
local u137 = {}
u137.__index = u137

function u137.new()
    -- Line: 94
    -- upvalues: parseVector2Prop_ (val), getEngineEnumParser (val), parseColor3Prop_ (val), parseNumberProp_ (val)
    -- upvalues: parseIntegerProp_ (val), parseUDim2Prop_ (val), Cryo (val), parseBooleanProp_ (val)
    -- upvalues: parseStringProp_ (val), SduiComponentType (val), Parent (val), parseCallbackProp_ (val)
    -- upvalues: parseUiComponentProp_ (val), parseTypographyTokenProp_ (val), parseColorTokenProp_ (val)
    -- upvalues: getLuaTableEnumParser (val), Foundation (val), parseImageStringProp_ (val), t (val)
    -- upvalues: FFlagMigrateSduiButton (val), parseIconProp_ (val), parseUDimProp_ (val), ServerDrivenUi (val)
    -- upvalues: CollectionItemSize (val), ItemHeightMode (val), FFlagLuaAppRespectClipAncestorImpressions (val)
    -- upvalues: getArrayMetatableParser (val), parseLazyUiComponentProp_ (val)
    -- upvalues: FFlagSduiCollectionGridPlaceholder (val), FFlagSduiCollectionCarouselPlaceholderItem (val)
    -- upvalues: FFlagSduiOptionSelectorCollection (val), FFlagSduiOptionSelectorFeed (val)
    -- upvalues: FFlagSduiCollectionGridRevealRows (val), parseFocusNavActionsProp_ (val), React (val)
    -- upvalues: FFlagLuaAppSduiFullBleedHero (val), parseGradientProp_ (val)
    -- upvalues: FFlagLuaAppSduiPersonalizedRecommendationsEntryPoint (val)
    -- upvalues: FFlagLuaAppSduiSearchAutocompleteSuggestionComponent (val), parseImageSetOrImageProp_ (val)
    -- upvalues: FFlagSduiTileDisableLegacyHover (val), FFlagLuaAppSduiGameTileFeedback (val)
    -- upvalues: FFlagSduiGameTileDirectAction (val), FFlagSduiEnableHeroUnitBottomRow (val)
    -- upvalues: FFlagLuaAppHeroUnitSecondaryLabelText (val), FFlagMigrateSduiChip (val)
    -- upvalues: FFlagSduiChipAccessoryProps (val), FFlagSduiExperienceDetailsSocialProof (val)
    -- upvalues: FFlagSduiIndividualFeedItemSpacing (val), u136 (val), FFlagLuaAppDismissUnlockUpsell (val), u137 (val)
    local v1 = {
        anchorPoint = parseVector2Prop_,
        automaticSize = getEngineEnumParser(Enum.AutomaticSize),
        backgroundColor3 = parseColor3Prop_,
        backgroundTransparency = parseNumberProp_,
        layoutOrder = parseIntegerProp_,
        position = parseUDim2Prop_,
        size = parseUDim2Prop_,
        zIndex = parseNumberProp_,
    }
    local v2 = Cryo.Dictionary.union(
        {
            richText = parseBooleanProp_,
            text = parseStringProp_,
            textTruncate = getEngineEnumParser(Enum.TextTruncate),
            textWrapped = parseBooleanProp_,
            textXAlignment = getEngineEnumParser(Enum.TextXAlignment),
            textYAlignment = getEngineEnumParser(Enum.TextYAlignment),
        },
        v1
    )
    local v3 = {
        columnGap = parseNumberProp_,
        sideMargin = parseNumberProp_,
        numColumns = parseNumberProp_,
        fractionalItemAmount = parseNumberProp_,
        loadMoreThreshold = parseNumberProp_,
        verticalGap = parseNumberProp_,
    }
    local v4 = {}
    local v5 = {}
    local AttributionRow = SduiComponentType.AttributionRow
    local v6 = {
        component = require(Parent.SduiSharedContent).SduiAttributionRow,
        propParsers = {
            layoutOrder = parseIntegerProp_,
            position = parseUDim2Prop_,
            size = parseUDim2Prop_,
            onActivated = parseCallbackProp_,
            rightButtonContent = parseUiComponentProp_,
            title = parseStringProp_,
            titleFontStyle = parseTypographyTokenProp_,
            titleTextColor = parseColorTokenProp_,
            subtitle = parseStringProp_,
            subtitleFontStyle = parseTypographyTokenProp_,
            subtitleTextColor = parseColor3Prop_,
            subtitleIconName = getLuaTableEnumParser(Foundation.Enums.IconName, "string"),
            subtitleIconSize = getLuaTableEnumParser(Foundation.Enums.IconSize, "string"),
            subtitleIconStyle = parseColorTokenProp_,
            subtitleIconVariant = getLuaTableEnumParser(Foundation.Enums.IconVariant, "string"),
            subtitleBackgroundIconName = getLuaTableEnumParser(Foundation.Enums.IconName, "string"),
            subtitleBackgroundIconStyle = parseColorTokenProp_,
            subtitleOnActivated = parseCallbackProp_,
            caption = parseStringProp_,
            captionTextColor = parseColorTokenProp_,
            captionFontStyle = parseTypographyTokenProp_,
            textContainerSize = parseUDim2Prop_,
            image = parseImageStringProp_,
            imageSize = parseUDim2Prop_,
        },
        propInterface = {title = t.string, subtitle = t.string},
    }
    v5[AttributionRow] = v6
    local Button = SduiComponentType.Button

    if not FFlagMigrateSduiButton then
        v6 = {component = require(Parent.SduiFoundation).SduiButton}
        v6.propParsers = {
            anchorPoint = parseVector2Prop_,
            cursorType = getLuaTableEnumParser(Foundation.Enums.CursorType, "string"),
            fillBehavior = getLuaTableEnumParser(Foundation.Enums.FillBehavior, "string"),
            icon = parseIconProp_,
            inputDelay = parseNumberProp_,
            isDisabled = parseBooleanProp_,
            isLoading = parseBooleanProp_,
            layoutOrder = parseIntegerProp_,
            onActivated = parseCallbackProp_,
            position = parseUDim2Prop_,
            selectable = parseBooleanProp_,
            size = getLuaTableEnumParser(Foundation.Enums.InputSize, "string"),
            tag = parseStringProp_,
            testId = parseStringProp_,
            text = parseStringProp_,
            variant = getLuaTableEnumParser(Foundation.Enums.ButtonVariant, "string"),
            visible = parseBooleanProp_,
            width = parseUDimProp_,
            zIndex = parseNumberProp_,
        }
    else
        v6 = nil
    end

    v5[Button] = v6
    local CollectionCarousel = SduiComponentType.CollectionCarousel
    v5[CollectionCarousel] = {
        component = require(ServerDrivenUi.Content.Collections.SduiCollectionCarousel),
        propParsers = {
            anchorPoint = parseVector2Prop_,
            position = parseUDim2Prop_,
            size = parseUDim2Prop_,
            collectionItemSize = getLuaTableEnumParser(CollectionItemSize, "string"),
            itemHeightFromWidth = parseUDimProp_,
            headerComponent = parseUiComponentProp_,
            itemHeightMode = getLuaTableEnumParser(ItemHeightMode, "string"),
            layoutOverrides = v3,
            numColumnsOverride = parseNumberProp_,
            scrollingEnabledOverride = parseBooleanProp_,
            maxItemsToShow = parseNumberProp_,
            shouldUseFrameBoundsForImpressions = parseBooleanProp_,
            respectClipAncestors = if not FFlagLuaAppRespectClipAncestorImpressions then nil else parseBooleanProp_,
            backgroundMuralUrl = parseImageStringProp_,
            onScrollToEnd = parseCallbackProp_,
            scrollThresholdFromEnd = parseNumberProp_,
            itemTemplateKey = parseStringProp_,
            focusNavActionsComponent = parseUiComponentProp_,
            disableSelectionOrder = parseBooleanProp_,
            numItemsToRenderOffScreen = parseNumberProp_,
            items = getArrayMetatableParser(parseLazyUiComponentProp_),
            impressionEventName = parseStringProp_,
            skipItemImpressionsLog = parseBooleanProp_,
            enableHoverOverflow = parseBooleanProp_,
        },
    }
    v5[SduiComponentType.VariableItemWidthCarousel] = {
        component = require(ServerDrivenUi.Content.Collections.SduiVariableItemWidthCarousel),
    }
    local CollectionGridPlaceholder = SduiComponentType.CollectionGridPlaceholder
    v5[CollectionGridPlaceholder] = if not FFlagSduiCollectionGridPlaceholder then
        nil
    else
        {
            component = require(ServerDrivenUi.Content.Collections.SduiCollectionGridPlaceholder),
        }
    v5[SduiComponentType.CollectionCarouselPlaceholder] = {
        component = require(ServerDrivenUi.Content.Collections.SduiCollectionCarouselPlaceholder),
    }
    local PlaceholderTile = SduiComponentType.PlaceholderTile
    v5[PlaceholderTile] = if not FFlagSduiCollectionCarouselPlaceholderItem then
        nil
    else
        {component = require(Parent.SduiSharedContent).SduiPlaceholderTile}
    local OptionSelectorCollection = SduiComponentType.OptionSelectorCollection
    v5[OptionSelectorCollection] = if not FFlagSduiOptionSelectorCollection then
        nil
    else
        {
            component = require(ServerDrivenUi.Content.Collections.SduiOptionSelectorCollection),
        }
    local OptionSelectorRow = SduiComponentType.OptionSelectorRow
    v5[OptionSelectorRow] = if not FFlagSduiOptionSelectorFeed then
        nil
    else
        {
            component = require(ServerDrivenUi.Content.Collections.SduiOptionSelectorRow),
        }
    local OptionSelectorFeed = SduiComponentType.OptionSelectorFeed
    v5[OptionSelectorFeed] = if not FFlagSduiOptionSelectorFeed then
        nil
    else
        {
            component = require(ServerDrivenUi.Content.Collections.SduiOptionSelectorFeed),
        }
    v5[SduiComponentType.CollectionGrid] = {
        component = require(ServerDrivenUi.Content.Collections.SduiCollectionGrid),
        propParsers = {
            anchorPoint = parseVector2Prop_,
            position = parseUDim2Prop_,
            size = parseUDim2Prop_,
            bufferRowsBelowScreen = parseNumberProp_,
            bufferRowsAboveScreen = parseNumberProp_,
            collectionItemSize = getLuaTableEnumParser(CollectionItemSize, "string"),
            disableRelativeGap = parseBooleanProp_,
            focusNavActionsComponent = parseUiComponentProp_,
            headerComponent = parseUiComponentProp_,
            itemHeightFromWidth = parseUDimProp_,
            itemTemplateKey = parseStringProp_,
            layoutOverrides = v3,
            maxNumRows = parseNumberProp_,
            shouldUseFrameBoundsForImpressions = parseBooleanProp_,
            disableSelectionOrder = parseBooleanProp_,
            items = getArrayMetatableParser(parseLazyUiComponentProp_),
            thresholdRowsFromBottom = parseNumberProp_,
            onReachedThresholdFromEnd = parseCallbackProp_,
            impressionEventName = parseStringProp_,
            skipItemImpressionsLog = parseBooleanProp_,
        },
        propInterface = {itemHeightFromWidth = t.UDim},
    }
    local RevealRowsButtonWithDivider = SduiComponentType.RevealRowsButtonWithDivider
    v5[RevealRowsButtonWithDivider] = if not FFlagSduiCollectionGridRevealRows then
        nil
    else
        {
            component = require(ServerDrivenUi.Content.Collections.SduiRevealRowsButtonWithDivider),
        }
    v5[SduiComponentType.Dialog] = {
        component = require(ServerDrivenUi.Content.SduiDialog),
        propParsers = {
            size = getLuaTableEnumParser(Foundation.Enums.DialogSize, "string"),
            image = parseStringProp_,
            imageAspectRatio = parseNumberProp_,
            titleText = parseStringProp_,
            bodyText = parseStringProp_,
            bodyComponent = parseUiComponentProp_,
            actionsLabel = parseStringProp_,
            actionsOrientation = getLuaTableEnumParser(Foundation.Enums.Orientation, "string"),
            primaryButtonAction = parseCallbackProp_,
            primaryButtonText = parseStringProp_,
            primaryButtonIcon = parseIconProp_,
            primaryButtonInputDelay = parseNumberProp_,
            primaryButtonSideEffectAction = parseCallbackProp_,
            secondaryButtonAction = parseCallbackProp_,
            secondaryButtonText = parseStringProp_,
            secondaryButtonIcon = parseIconProp_,
            secondaryButtonInputDelay = parseNumberProp_,
            secondaryButtonSideEffectAction = parseCallbackProp_,
            onClose = parseCallbackProp_,
            disablePortal = parseBooleanProp_,
            hasBackdrop = parseBooleanProp_,
        },
    }
    v5[SduiComponentType.Divider] = {
        component = require(ServerDrivenUi.Content.SduiDivider),
        propParsers = {
            anchorPoint = parseVector2Prop_,
            backgroundColor3 = parseColor3Prop_,
            position = parseUDim2Prop_,
            size = parseUDim2Prop_,
        },
    }
    v5[SduiComponentType.FocusNavActions] = {
        component = require(ServerDrivenUi.FocusNavigation.SduiFocusNavActions),
        propParsers = {focusNavActions = parseFocusNavActionsProp_},
        propInterface = {focusNavActions = t.table},
    }
    v5[SduiComponentType.Fragment] = {component = React.Fragment}
    local FullBleedHero = SduiComponentType.FullBleedHero
    v5[FullBleedHero] = if not FFlagLuaAppSduiFullBleedHero then
        nil
    else
        {component = require(ServerDrivenUi.Content.SduiFullBleedHero)}
    v5[SduiComponentType.GameTileActiveFriendsFooter] = {
        component = require(ServerDrivenUi.Content.SduiGameTileActiveFriendsFooter),
        propParsers = {
            anchorPoint = parseVector2Prop_,
            automaticSize = getEngineEnumParser(Enum.AutomaticSize),
            backgroundColor3 = parseColor3Prop_,
            layoutOrder = parseIntegerProp_,
            position = parseUDim2Prop_,
            size = parseUDim2Prop_,
            zIndex = parseNumberProp_,
            universeId = parseStringProp_,
            iconWidth = parseNumberProp_,
            maxAvatars = parseNumberProp_,
            onActivated = parseCallbackProp_,
        },
        propInterface = {universeId = t.union(t.string, t.number)},
    }
    v5[SduiComponentType.HeroUnit] = {
        component = require(ServerDrivenUi.Content.SduiHeroUnit),
        propParsers = {
            backgroundComponent = parseUiComponentProp_,
            bottomRowComponent = parseUiComponentProp_,
            ctaButtonComponent = parseUiComponentProp_,
            gradient = parseGradientProp_,
            headerComponent = parseUiComponentProp_,
            onActivated = parseCallbackProp_,
            overlayComponent = parseUiComponentProp_,
            backgroundImage = parseImageStringProp_,
            foregroundImage = parseImageStringProp_,
            titleImage = parseImageStringProp_,
        },
    }
    v5[SduiComponentType.HoldToPlay] = {
        component = require(ServerDrivenUi.FocusNavigation.SduiHoldToPlay),
        propParsers = {universeId = parseStringProp_, placeId = parseStringProp_},
        propInterface = {universeId = t.union(t.string, t.number)},
    }
    v5[SduiComponentType.Image] = {
        component = require(Parent.SduiSharedContent).SduiImage,
        propParsers = {
            anchorPoint = parseVector2Prop_,
            aspectRatio = parseNumberProp_,
            automaticSize = getEngineEnumParser(Enum.AutomaticSize),
            backgroundStyle = parseColorTokenProp_,
            clipsDescendants = parseBooleanProp_,
            cornerRadius = parseUDimProp_,
            cursorType = getLuaTableEnumParser(Foundation.Enums.CursorType, "string"),
            image = parseImageStringProp_,
            imageStyle = parseColorTokenProp_,
            layoutOrder = parseIntegerProp_,
            onActivated = parseCallbackProp_,
            position = parseUDim2Prop_,
            resampleMode = getEngineEnumParser(Enum.ResamplerMode),
            scaleType = getEngineEnumParser(Enum.ScaleType),
            size = parseUDim2Prop_,
            sizeConstraint = getEngineEnumParser(Enum.SizeConstraint),
            tag = parseStringProp_,
            tileSize = parseUDim2Prop_,
            visible = parseBooleanProp_,
            zIndex = parseNumberProp_,
        },
    }
    v5[SduiComponentType.SingleItemCollection] = {
        component = require(ServerDrivenUi.Content.SduiSingleItemCollection),
        propParsers = {
            anchorPoint = parseVector2Prop_,
            automaticSize = getEngineEnumParser(Enum.AutomaticSize),
            position = parseUDim2Prop_,
            size = parseUDim2Prop_,
            item = parseLazyUiComponentProp_,
            impressionEventName = parseStringProp_,
            skipItemImpressionsLog = parseBooleanProp_,
        },
    }
    v5[SduiComponentType.PlayButton] = {
        component = require(Parent.SduiSharedContent).SduiPlayButton,
        propParsers = {
            anchorPoint = parseVector2Prop_,
            layoutOrder = parseIntegerProp_,
            position = parseUDim2Prop_,
            tag = parseStringProp_,
            width = parseUDimProp_,
            onActivatedEffect = parseCallbackProp_,
        },
        propInterface = {universeId = t.union(t.string, t.number)},
    }
    local SectionHeader = SduiComponentType.SectionHeader
    v6 = {
        component = require(ServerDrivenUi.Content.SduiSectionHeader),
        propParsers = {
            anchorPoint = parseVector2Prop_,
            automaticSize = getEngineEnumParser(Enum.AutomaticSize),
            layoutOrder = parseIntegerProp_,
            position = parseUDim2Prop_,
            size = parseUDim2Prop_,
            zIndex = parseNumberProp_,
            iconComponent = parseUiComponentProp_,
            rightComponent = if not FFlagLuaAppSduiPersonalizedRecommendationsEntryPoint then nil else parseUiComponentProp_,
            infoText = parseStringProp_,
            onTitleActivated = parseCallbackProp_,
            onSubtitleActivated = parseCallbackProp_,
            onInfoIconActivated = parseCallbackProp_,
            subtitleColor = parseColor3Prop_,
            subtitleComponent = parseUiComponentProp_,
            subtitleIcon = parseIconProp_,
            subtitleIconWidth = parseNumberProp_,
            subtitleFontStyle = parseTypographyTokenProp_,
            subtitleGap = parseNumberProp_,
            subtitleText = parseStringProp_,
            titleColor = parseColor3Prop_,
            titleComponent = parseUiComponentProp_,
            titleGap = parseNumberProp_,
            titleIcon = parseIconProp_,
            titleIconWidth = parseNumberProp_,
            titleFontStyle = parseTypographyTokenProp_,
            titleText = parseStringProp_,
            verticalGap = parseNumberProp_,
            allowInteractionForDirectionalInput = parseBooleanProp_,
        },
    }
    v5[SectionHeader] = v6
    local SearchAutocompleteSuggestion = SduiComponentType.SearchAutocompleteSuggestion

    if not FFlagLuaAppSduiSearchAutocompleteSuggestionComponent then
        v6 = nil
    else
        v6 = {component = require(ServerDrivenUi.Content.SduiSearchAutocompleteSuggestion)}
        v6.propInterface = {title = t.string, isRich = t.optional(t.boolean)}
    end

    v5[SearchAutocompleteSuggestion] = v6
    v5[SduiComponentType.SeeAllTile] = {
        component = require(Parent.GameCollections).SeeAllTile,
        propParsers = {
            layoutOrder = parseNumberProp_,
            size = parseUDim2Prop_,
            onActivated = parseCallbackProp_,
            icon = parseIconProp_,
            title = parseStringProp_,
        },
    }
    v5[SduiComponentType.SlotOverlay] = {
        component = require(ServerDrivenUi.Content.SduiSlotOverlay),
        propParsers = {
            anchorPoint = parseVector2Prop_,
            automaticSize = getEngineEnumParser(Enum.AutomaticSize),
            layoutOrder = parseIntegerProp_,
            position = parseUDim2Prop_,
            size = parseUDim2Prop_,
            zIndex = parseNumberProp_,
            topLeftSlot = parseUiComponentProp_,
            topMiddleSlot = parseUiComponentProp_,
            topRightSlot = parseUiComponentProp_,
            centerLeftSlot = parseUiComponentProp_,
            centerMiddleSlot = parseUiComponentProp_,
            centerRightSlot = parseUiComponentProp_,
            bottomLeftSlot = parseUiComponentProp_,
            bottomMiddleSlot = parseUiComponentProp_,
            bottomRightSlot = parseUiComponentProp_,
            padding = parseNumberProp_,
        },
    }
    v5[SduiComponentType.Text] = {
        component = require(Parent.SduiSharedContent).SduiText,
        propParsers = {
            anchorPoint = parseVector2Prop_,
            aspectRatio = parseNumberProp_,
            automaticSize = getEngineEnumParser(Enum.AutomaticSize),
            backgroundStyle = parseColorTokenProp_,
            children = parseUiComponentProp_,
            cornerRadius = parseUDimProp_,
            cursorType = getLuaTableEnumParser(Foundation.Enums.CursorType, "string"),
            fontStyle = parseTypographyTokenProp_,
            isDisabled = parseBooleanProp_,
            layoutOrder = parseIntegerProp_,
            onActivated = parseCallbackProp_,
            onSecondaryActivated = parseCallbackProp_,
            padding = parseNumberProp_,
            position = parseUDim2Prop_,
            richText = parseBooleanProp_,
            rotation = parseNumberProp_,
            scale = parseNumberProp_,
            selectable = parseBooleanProp_,
            size = parseUDim2Prop_,
            sizeConstraint = getEngineEnumParser(Enum.SizeConstraint),
            tag = parseStringProp_,
            testId = parseStringProp_,
            text = parseStringProp_,
            textStyle = parseColorTokenProp_,
            textTruncate = getEngineEnumParser(Enum.TextTruncate),
            textWrapped = parseBooleanProp_,
            textXAlignment = getEngineEnumParser(Enum.TextXAlignment),
            textYAlignment = getEngineEnumParser(Enum.TextYAlignment),
            visible = parseBooleanProp_,
            zIndex = parseNumberProp_,
        },
    }
    v5[SduiComponentType.TextIconRow] = {
        component = require(ServerDrivenUi.Content.SduiTextIconRow),
        propParsers = {
            anchorPoint = parseVector2Prop_,
            automaticSize = getEngineEnumParser(Enum.AutomaticSize),
            layoutOrder = parseIntegerProp_,
            position = parseUDim2Prop_,
            selectable = parseBooleanProp_,
            size = parseUDim2Prop_,
            zIndex = parseNumberProp_,
            iconFirst = parseBooleanProp_,
            onActivated = parseCallbackProp_,
            text = parseStringProp_,
            textColor = parseColor3Prop_,
            fontStyle = parseTypographyTokenProp_,
            gap = parseNumberProp_,
            icon = parseIconProp_,
            iconWidth = parseNumberProp_,
            iconColor = parseColor3Prop_,
            textOverrides = v2,
            iconOverrides = v1,
            textFlexMode = getEngineEnumParser(Enum.UIFlexMode),
            backgroundStyle = parseColorTokenProp_,
            cornerRadius = parseUDimProp_,
        },
    }
    v5[SduiComponentType.TextPill] = {
        component = require(ServerDrivenUi.Content.SduiTextPill),
        propParsers = {
            anchorPoint = parseVector2Prop_,
            backgroundColor3 = parseColor3Prop_,
            position = parseUDim2Prop_,
            size = parseUDim2Prop_,
            textColor3 = parseColor3Prop_,
            fontStyle = parseTypographyTokenProp_,
        },
    }
    local Tile = SduiComponentType.Tile
    v5[Tile] = {
        component = require(ServerDrivenUi.Content.SduiTile),
        propParsers = {
            anchorPoint = parseVector2Prop_,
            automaticSize = getEngineEnumParser(Enum.AutomaticSize),
            backgroundColor3 = parseColor3Prop_,
            layoutOrder = parseNumberProp_,
            position = parseUDim2Prop_,
            selectionOrder = parseNumberProp_,
            size = parseUDim2Prop_,
            zIndex = parseNumberProp_,
            backgroundImage = parseImageSetOrImageProp_,
            backgroundImageComponent = parseUiComponentProp_,
            backgroundStyle = parseColorTokenProp_,
            containmentPadding = parseNumberProp_,
            cornerRadius = parseNumberProp_,
            ctaButtonComponent = parseUiComponentProp_,
            footerComponent = parseUiComponentProp_,
            image = parseImageStringProp_,
            imageAspectRatio = parseNumberProp_,
            imageComponent = parseUiComponentProp_,
            isContained = parseBooleanProp_,
            onActivated = parseCallbackProp_,
            thumbnailBackgroundStyle = parseColorTokenProp_,
            thumbnailOverlayComponent = parseUiComponentProp_,
            titleComponent = parseUiComponentProp_,
            titleFont = parseTypographyTokenProp_,
            titleLines = parseIntegerProp_,
            titleText = parseStringProp_,
            enableLegacyHoverState = if not FFlagSduiTileDisableLegacyHover then parseBooleanProp_ else nil,
            focusNavActionsComponent = parseUiComponentProp_,
            bottomButtonComponent = parseUiComponentProp_,
            bottomButtonGap = parseNumberProp_,
            holdActionConfig = {
                onHoldCompleted = parseCallbackProp_,
                focusNavigationEventName = parseStringProp_,
                keyCode = getEngineEnumParser(Enum.KeyCode),
            },
        },
    }
    v5[SduiComponentType.TileFooter] = {
        component = require(ServerDrivenUi.Content.SduiTileFooter),
        propParsers = {
            anchorPoint = parseVector2Prop_,
            automaticSize = getEngineEnumParser(Enum.AutomaticSize),
            layoutOrder = parseIntegerProp_,
            position = parseUDim2Prop_,
            selectable = parseBooleanProp_,
            size = parseUDim2Prop_,
            zIndex = parseNumberProp_,
            sectionGap = parseNumberProp_,
            textIconGap = parseNumberProp_,
            fontStyle = parseTypographyTokenProp_,
            iconColor = parseColor3Prop_,
            iconWidth = parseNumberProp_,
            leftIcon = parseIconProp_,
            leftIconComponent = parseUiComponentProp_,
            leftText = parseStringProp_,
            leftTextFlexMode = getEngineEnumParser(Enum.UIFlexMode),
            onActivated = parseCallbackProp_,
            rightIcon = parseIconProp_,
            rightIconComponent = parseUiComponentProp_,
            rightText = parseStringProp_,
            rightTextFlexMode = getEngineEnumParser(Enum.UIFlexMode),
            textColor = parseColor3Prop_,
        },
    }
    v5[SduiComponentType.View] = {
        component = require(Parent.SduiSharedContent).SduiView,
        propParsers = {
            anchorPoint = parseVector2Prop_,
            aspectRatio = parseNumberProp_,
            automaticSize = getEngineEnumParser(Enum.AutomaticSize),
            backgroundStyle = parseColorTokenProp_,
            children = parseUiComponentProp_,
            clipsDescendants = parseBooleanProp_,
            cornerRadius = parseUDimProp_,
            cursorType = getLuaTableEnumParser(Foundation.Enums.CursorType, "string"),
            groupTransparency = parseNumberProp_,
            isDisabled = parseBooleanProp_,
            layoutOrder = parseIntegerProp_,
            onActivated = parseCallbackProp_,
            onSecondaryActivated = parseCallbackProp_,
            padding = parseNumberProp_,
            position = parseUDim2Prop_,
            rotation = parseNumberProp_,
            scale = parseNumberProp_,
            selectable = parseBooleanProp_,
            selectionGroup = parseBooleanProp_,
            size = parseUDim2Prop_,
            sizeConstraint = getEngineEnumParser(Enum.SizeConstraint),
            tag = parseStringProp_,
            testId = parseStringProp_,
            visible = parseBooleanProp_,
            zIndex = parseNumberProp_,
        },
    }
    v4._registeredComponents = v5
    v4._registeredComponents[SduiComponentType.CountdownTextIconRow] = {
        component = require(ServerDrivenUi.Content.SduiCountdownTextIconRow),
        propParsers = Cryo.Dictionary.join(
            v4._registeredComponents[SduiComponentType.TextIconRow],
            {
                endTimestamp = parseNumberProp_,
                formatStringHoursMinutes = parseStringProp_,
                defaultString = parseStringProp_,
            }
        ),
    }
    local _registeredComponents_2 = v4._registeredComponents
    local GameTile = SduiComponentType.GameTile
    v6 = {
        component = require(ServerDrivenUi.Content.SduiGameTile),
        propParsers = Cryo.Dictionary.join(
            v4._registeredComponents[SduiComponentType.Tile].propParsers,
            {
                universeId = parseStringProp_,
                placeId = parseStringProp_,
                collectionId = if not FFlagLuaAppSduiGameTileFeedback then nil else parseStringProp_,
                hiddenStateComponent = if not FFlagLuaAppSduiGameTileFeedback then nil else parseLazyUiComponentProp_,
                overflowMenuComponent = if not FFlagLuaAppSduiGameTileFeedback then nil else parseLazyUiComponentProp_,
                directActionComponent = if not FFlagSduiGameTileDirectAction then nil else parseLazyUiComponentProp_,
                disableHoldToPlay = parseBooleanProp_,
                ratingText = parseStringProp_,
                playerCount = parseNumberProp_,
            }
        ),
        propInterface = {
            universeId = t.union(t.string, t.number),
            placeId = t.union(t.string, t.number),
        },
    }
    _registeredComponents_2[GameTile] = v6

    if FFlagLuaAppSduiGameTileFeedback then
        v4._registeredComponents[SduiComponentType.GameTileHiddenState] = {component = require(ServerDrivenUi.Content.SduiGameTileHiddenState)}
    end

    if FFlagSduiEnableHeroUnitBottomRow then
        local _registeredComponents_4 = v4._registeredComponents
        local HeroUnitBottomRow = SduiComponentType.HeroUnitBottomRow
        _registeredComponents_4[HeroUnitBottomRow] = {
            component = require(ServerDrivenUi.Content.SduiHeroUnitBottomRow),
            propParsers = {
                layoutOrder = parseIntegerProp_,
                position = parseUDim2Prop_,
                zIndex = parseNumberProp_,
                ctaButton = parseUiComponentProp_,
                labelText = parseStringProp_,
                secondaryLabelText = if not FFlagLuaAppHeroUnitSecondaryLabelText then nil else parseStringProp_,
                rightLabelContent = parseUiComponentProp_,
            },
        }
    end

    local _registeredComponents_5 = v4._registeredComponents
    local Chip = SduiComponentType.Chip

    if not FFlagMigrateSduiChip then
        v6 = {component = require(Parent.SduiFoundation).SduiChip}
        v6.propParsers = {
            anchorPoint = parseVector2Prop_,
            layoutOrder = parseIntegerProp_,
            position = parseUDim2Prop_,
            text = parseStringProp_,
            leadingIconName = parseStringProp_,
            leadingIconVariant = getLuaTableEnumParser(Foundation.Enums.IconVariant, "string"),
            leadingIsCircular = parseBooleanProp_,
            leadingOnActivated = parseCallbackProp_,
            trailingIconName = parseStringProp_,
            trailingIconVariant = getLuaTableEnumParser(Foundation.Enums.IconVariant, "string"),
            trailingIsCircular = parseBooleanProp_,
            trailingOnActivated = parseCallbackProp_,
            onActivated = parseCallbackProp_,
            isChecked = parseBooleanProp_,
            size = getLuaTableEnumParser(Foundation.Enums.ChipSize, "string"),
        }
        v6.propInterface = if not FFlagSduiChipAccessoryProps then
            nil
        else
            {
                leading = t.optional(t.table),
                trailing = t.optional(t.table),
            }
    else
        v6 = nil
    end

    _registeredComponents_5[Chip] = v6
    v4._registeredComponents[SduiComponentType.DualActionChip] = {
        component = require(Parent.SduiSharedContent).SduiDualActionChip,
        propParsers = {
            anchorPoint = parseVector2Prop_,
            layoutOrder = parseIntegerProp_,
            position = parseUDim2Prop_,
            text = parseStringProp_,
            leadingIconName = parseStringProp_,
            leadingIconVariant = getLuaTableEnumParser(Foundation.Enums.IconVariant, "string"),
            leadingOnActivated = parseCallbackProp_,
            trailingIconName = parseStringProp_,
            trailingIconVariant = getLuaTableEnumParser(Foundation.Enums.IconVariant, "string"),
            trailingOnActivated = parseCallbackProp_,
        },
    }
    v4._registeredComponents[SduiComponentType.AssociatedItemsRow] = {
        component = require(ServerDrivenUi.Content.SduiAssociatedItemsRow),
        propParsers = {
            layoutOrder = parseIntegerProp_,
            items = getArrayMetatableParser(parseLazyUiComponentProp_),
            footerComponent = parseUiComponentProp_,
        },
    }
    v4._registeredComponents[SduiComponentType.ExperienceAssociatedItemsRow] = {
        component = require(ServerDrivenUi.Content.ExperienceDetails.ExperienceAssociatedItemsRow),
        propParsers = {
            layoutOrder = parseIntegerProp_,
            items = getArrayMetatableParser(parseLazyUiComponentProp_),
            universeId = parseStringProp_,
        },
        propInterface = {universeId = t.string},
    }
    v4._registeredComponents[SduiComponentType.ExperienceDetailsVoteChip] = {
        component = require(ServerDrivenUi.Content.ExperienceDetails.ExperienceDetailsVoteChip),
        propParsers = {layoutOrder = parseIntegerProp_, universeId = parseStringProp_},
        propInterface = {universeId = t.string},
    }
    v4._registeredComponents[SduiComponentType.ExperienceDetailsFavoriteChip] = {
        component = require(ServerDrivenUi.Content.ExperienceDetails.ExperienceDetailsFavoriteChip),
        propParsers = {layoutOrder = parseIntegerProp_, universeId = parseStringProp_},
        propInterface = {universeId = t.string},
    }
    v4._registeredComponents[SduiComponentType.ExperienceDetailsNotifyChip] = {
        component = require(ServerDrivenUi.Content.ExperienceDetails.ExperienceDetailsNotifyChip),
        propParsers = {layoutOrder = parseIntegerProp_, universeId = parseStringProp_},
        propInterface = {universeId = t.string},
    }
    v4._registeredComponents[SduiComponentType.ExperienceDetailsActiveChip] = {
        component = require(ServerDrivenUi.Content.ExperienceDetails.ExperienceDetailsActiveChip),
        propParsers = {layoutOrder = parseIntegerProp_, universeId = parseStringProp_},
        propInterface = {universeId = t.string},
    }
    v4._registeredComponents[SduiComponentType.ExperienceDetailsShareChip] = {
        component = require(ServerDrivenUi.Content.ExperienceDetails.ExperienceDetailsShareChip),
        propParsers = {layoutOrder = parseIntegerProp_, universeId = parseStringProp_},
        propInterface = {universeId = t.string},
    }
    v4._registeredComponents[SduiComponentType.ExperienceDetailsReportChip] = {
        component = require(ServerDrivenUi.Content.ExperienceDetails.ExperienceDetailsReportChip),
        propParsers = {layoutOrder = parseIntegerProp_, universeId = parseStringProp_},
        propInterface = {universeId = t.string},
    }

    if FFlagSduiExperienceDetailsSocialProof then
        v4._registeredComponents[SduiComponentType.ExperienceDetailsConnectionsPlayedChip] = {
            component = require(ServerDrivenUi.Content.ExperienceDetails.ExperienceDetailsConnectionsPlayedChip),
            propParsers = {layoutOrder = parseIntegerProp_, universeId = parseStringProp_},
            propInterface = {universeId = t.string},
        }
        v4._registeredComponents[SduiComponentType.ExperienceDetailsConnectionsPlayedTextRow] = {
            component = require(ServerDrivenUi.Content.ExperienceDetails.ExperienceDetailsConnectionsPlayedTextRow),
            propParsers = {
                layoutOrder = parseIntegerProp_,
                universeId = parseStringProp_,
                name = parseStringProp_,
            },
            propInterface = {universeId = t.string, name = t.optional(t.string)},
        }
    end

    local _registeredComponents_17 = v4._registeredComponents
    local VerticalFeed = SduiComponentType.VerticalFeed
    _registeredComponents_17[VerticalFeed] = {
        component = require(Parent.SduiSharedContent).SduiVerticalFeed,
        propParsers = {
            layoutOrder = parseIntegerProp_,
            feedItems = getArrayMetatableParser(parseLazyUiComponentProp_),
            gapBetweenFeedItems = parseNumberProp_,
            gapAfterFirstFeedItem = if not FFlagSduiIndividualFeedItemSpacing then nil else parseNumberProp_,
            thresholdFromEnd = parseNumberProp_,
            onScrollToEnd = parseCallbackProp_,
            onRefresh = parseCallbackProp_,
            stickyItems = getArrayMetatableParser(parseUiComponentProp_),
            gapAfterStickyItems = parseIntegerProp_,
            gapBetweenStickyItems = parseIntegerProp_,
            stickyPaddingTop = parseIntegerProp_,
            stickyPaddingBottom = parseIntegerProp_,
            stickyBackgroundStyle = parseColorTokenProp_,
            stickyContentTag = parseStringProp_,
            backgroundStyle = parseColorTokenProp_,
        },
    }
    v4._registeredComponents[SduiComponentType.BadgeTile] = {
        component = require(ServerDrivenUi.Content.SduiBadgeTile),
        propParsers = Cryo.Dictionary.join(
            v4._registeredComponents[SduiComponentType.Tile].propParsers,
            {imageCornerRadius = parseNumberProp_, imagePadding = parseNumberProp_}
        ),
    }
    v4._registeredComponents[SduiComponentType.Badge] = {
        component = require(Parent.SduiSharedContent).SduiBadge,
        propParsers = {
            anchorPoint = parseVector2Prop_,
            layoutOrder = parseIntegerProp_,
            position = parseUDim2Prop_,
            visible = parseBooleanProp_,
            zIndex = parseNumberProp_,
            text = parseStringProp_,
            icon = parseStringProp_,
            variant = getLuaTableEnumParser(Foundation.Enums.BadgeVariant, "string"),
        },
    }
    v4._registeredComponents[SduiComponentType.SongTile] = {component = require(ServerDrivenUi.Content.SduiSongTile)}
    v4._registeredComponents[SduiComponentType.InfoTable] = {
        component = require(Parent.SduiSharedContent).SduiInfoTable,
        propParsers = {
            layoutOrder = parseIntegerProp_,
            gridTag = parseStringProp_,
            items = getArrayMetatableParser(parseLazyUiComponentProp_),
            numColumns = parseIntegerProp_,
            tag = parseStringProp_,
        },
        propInterface = {items = t.array(t.table)},
    }
    v4._registeredComponents[SduiComponentType.InfoTableCell] = {
        component = require(Parent.AppBlox).InfoTableCell,
        propParsers = {
            labelComponent = parseUiComponentProp_,
            isLastInSingleColumn = parseBooleanProp_,
            numColumns = parseIntegerProp_,
            onActivated = parseCallbackProp_,
            valueComponent = parseUiComponentProp_,
        },
        propInterface = {
            labelComponent = t.table,
            valueComponent = t.table,
            isLastInSingleColumn = t.optional(t.boolean),
        },
    }
    v4._registeredComponents[SduiComponentType.ExpandableText] = {
        component = require(Parent.SduiSharedContent).SduiExpandableText,
        propParsers = {
            layoutOrder = parseIntegerProp_,
            text = parseStringProp_,
            compactNumberOfLines = parseIntegerProp_,
            fontStyle = parseTypographyTokenProp_,
            textStyle = parseColorTokenProp_,
            pressedTextStyle = parseColorTokenProp_,
            expandedInitially = parseBooleanProp_,
            avoidBlankLineClip = parseBooleanProp_,
            onExpandChanged = parseCallbackProp_,
            headerComponent = parseUiComponentProp_,
        },
        propInterface = {text = t.string},
    }
    local _registeredComponents_25 = v4._registeredComponents
    local OverflowMenu = SduiComponentType.OverflowMenu
    _registeredComponents_25[OverflowMenu] = {
        component = require(Parent.SduiSharedContent).SduiOverflowMenu,
        propParsers = {
            anchorPoint = parseVector2Prop_,
            layoutOrder = parseIntegerProp_,
            position = parseUDim2Prop_,
            zIndex = parseNumberProp_,
            buttonVariant = getLuaTableEnumParser(Foundation.Enums.ButtonVariant, "string"),
            buttonSize = getLuaTableEnumParser(Foundation.Enums.InputSize, "string"),
            buttonIcon = getLuaTableEnumParser(Foundation.Enums.IconName, "string"),
            buttonIconBackgroundStyle = parseColorTokenProp_,
            menuItemSize = getLuaTableEnumParser(Foundation.Enums.InputSize, "string"),
            popoverAlign = getLuaTableEnumParser(Foundation.Enums.PopoverAlign, "string"),
            popoverSide = getLuaTableEnumParser(Foundation.Enums.PopoverSide, "string"),
            menuWidth = parseUDimProp_,
            items = if not FFlagLuaAppSduiPersonalizedRecommendationsEntryPoint then
                nil
            else
                getArrayMetatableParser(u136),
        },
        propInterface = {items = t.table},
    }

    if FFlagLuaAppDismissUnlockUpsell then
        v4._registeredComponents[SduiComponentType.AgeCheckUpsellRow] = {
            component = require(ServerDrivenUi.Content.SduiAgeCheckUpsellRow),
            propParsers = {
                leading = parseUiComponentProp_,
                content = parseUiComponentProp_,
                trailing = parseUiComponentProp_,
                onActivated = parseCallbackProp_,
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
    end

    setmetatable(v4, u137)

    return v4
end

function u137:getComponentDefinition(a2) -- Line: 1001; upvalues: getSduiComponentRegistry (val)
    return self._registeredComponents[a2]
        or getSduiComponentRegistry().getComponentDefinition(a2)
end

function u137.doesComponentManageChildren(a1, a2) -- Line: 1009
    local v1 = a1:getComponentDefinition(a2)
    return v1 and v1.doesManageChildren or false
end

function u137.getComponent(a1, a2) -- Line: 1017
    local v1 = a1:getComponentDefinition(a2)
    return v1 and v1.component
end

function u137.getPropParsers(a1, a2) -- Line: 1022; upvalues: u134 (val)
    local v1 = a1:getComponentDefinition(a2)
    return v1 and v1.propParsers or u134
end

function u137.getPropInterface(a1, a2) -- Line: 1030
    local v1 = a1:getComponentDefinition(a2)
    return v1 and v1.propInterface or nil
end

local u197 = {
    [parseUiComponentProp_] = true,
    [parseCallbackProp_] = true,
    [parseFocusNavActionsProp_] = true,
}

function u137.doesParserRequireRenderContext(a1, a2) -- Line: 1041; upvalues: u197 (val)
    if a2 and u197[a2] then
        return true
    end

    if typeof(a2) == "table" then
        return true
    end

    return false
end

function u137.registerComponent(a1, a2, a3) -- Line: 1056
    a1._registeredComponents[a2] = a3
end

return u137