-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.PropBuilder.getPropBuilder
-- Decompile time: 40.40 ms

local v1
local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local buildDefaultProp = require(SduiCoreSystem.ClientBinding.PropBuilder.buildDefaultProp)
local buildStringProp = require(SduiCoreSystem.ClientBinding.PropBuilder.buildStringProp)
local buildTableProp = require(SduiCoreSystem.ClientBinding.PropBuilder.buildTableProp)
local buildRepeatedProp = require(SduiCoreSystem.ClientBinding.PropBuilder.buildRepeatedProp)
local buildContainerProp = require(SduiCoreSystem.ClientBinding.PropBuilder.buildContainerProp)
local buildNestedComponentProp = require(SduiCoreSystem.ClientBinding.PropBuilder.buildNestedComponentProp)
local buildLazyNestedComponentProp = require(SduiCoreSystem.ClientBinding.PropBuilder.buildLazyNestedComponentProp)
local buildLazyNestedComponentListProp = require(SduiCoreSystem.ClientBinding.PropBuilder.buildLazyNestedComponentListProp)
local buildNestedComponentListProp = require(SduiCoreSystem.ClientBinding.PropBuilder.buildNestedComponentListProp)
local buildActionProp = require(SduiCoreSystem.ClientBinding.PropBuilder.buildActionProp)
local SduiParsers = require(SduiCoreSystem.SduiParsers)

require(SduiCoreSystem.ClientBinding.SduiClientBindingTypes)

local SduiClientBindingParsers = require(SduiCoreSystem.ClientBinding.PropBuilder.SduiClientBindingParsers)
local ProtoVariableMapper = require(SduiCoreSystem.ClientBinding.ProtoVariableMapper)
local FFlagSduiMarketplaceCatalogCategorySupport = require(Parent.SharedFlags).FFlagSduiMarketplaceCatalogCategorySupport
local FFlagSduiMarketplaceCatalogSortSupport = require(Parent.SharedFlags).FFlagSduiMarketplaceCatalogSortSupport
local FFlagSduiCatalogItemCard = require(Parent.SharedFlags).FFlagSduiCatalogItemCard
local FFlagSduiSheetComponent = (require(Parent.SharedFlags)).FFlagSduiSheetComponent
local FFlagSduiTabs = require(Parent.SharedFlags).FFlagSduiTabs
local FFlagSduiSystemBannerComponent = require(Parent.SharedFlags).FFlagSduiSystemBannerComponent
local FFlagLuaAppSduiHomePageSupport = require(Parent.SharedFlags).FFlagLuaAppSduiHomePageSupport
local FFlagSduiExperimentalComponent = require(Parent.SharedFlags).FFlagSduiExperimentalComponent
local FFlagSduiListComponents = require(Parent.SharedFlags).FFlagSduiListComponents

local function applyParser(a1, a2) -- Line: 63; types: a2: function
    return function(a1_2, a2_2, a3, a4, a5, a6) -- Line: 67; upvalues: a1 (val), a2 (val)
        local v1, v2 = a1(a1_2, a2_2, a3, a4, a5, a6, a2)
        return v1, v2
    end
end

local function createEngineEnumProtoBuilder(a1, a2)
    -- Line: 88
    -- upvalues: buildDefaultProp (val), SduiParsers (val), ProtoVariableMapper (val)
    -- types: a1: userdata, a2: string
    local u2 = buildDefaultProp

    local function u3(a1_2)
        -- Line: 89
        -- upvalues: SduiParsers (upval), a1 (val), ProtoVariableMapper (upval), a2 (val)
        return ProtoVariableMapper.mapProtoEngineEnumToLua(a1_2, a2, (SduiParsers.getEngineEnumParser(a1)))
    end

    return function(a1, a2, a3, a4, a5, a6) -- Line: 67; upvalues: u2 (val), u3 (val)
        local v1, v2 = u2(a1, a2, a3, a4, a5, a6, u3)
        return v1, v2
    end
end

local u110 = {
    StringProp = buildStringProp,
    BoolProp = buildDefaultProp,
    FloatProp = buildDefaultProp,
    DoubleProp = buildDefaultProp,
    Int32Prop = buildDefaultProp,
    Int64Prop = buildDefaultProp,
}
local parseStruct = SduiClientBindingParsers.parseStruct

function u110.StructProp(a1, a2, a3, a4, a5, a6) -- Line: 67; upvalues: buildDefaultProp (val), parseStruct (val)
    local v1, v2 = buildDefaultProp(a1, a2, a3, a4, a5, a6, parseStruct)
    return v1, v2
end

local parseImageStringProp_ = SduiParsers.parseImageStringProp_

function u110.ImageStringProp(a1, a2, a3, a4, a5, a6)
    -- Line: 67
    -- upvalues: buildStringProp (val), parseImageStringProp_ (val)
    local v1, v2 = buildStringProp(a1, a2, a3, a4, a5, a6, parseImageStringProp_)
    return v1, v2
end

local parseImageSetOrImageProp_ = SduiParsers.parseImageSetOrImageProp_

function u110.ImageSetProp(a1, a2, a3, a4, a5, a6)
    -- Line: 67
    -- upvalues: buildStringProp (val), parseImageSetOrImageProp_ (val)
    local v1, v2 = buildStringProp(a1, a2, a3, a4, a5, a6, parseImageSetOrImageProp_)
    return v1, v2
end

local parseColorPropLegacy = SduiClientBindingParsers.parseColorPropLegacy

function u110.ColorProp(a1, a2, a3, a4, a5, a6)
    -- Line: 67
    -- upvalues: buildDefaultProp (val), parseColorPropLegacy (val)
    local v1, v2 = buildDefaultProp(a1, a2, a3, a4, a5, a6, parseColorPropLegacy)
    return v1, v2
end

local parseColor3 = SduiClientBindingParsers.parseColor3

function u110.Color3Prop(a1, a2, a3, a4, a5, a6) -- Line: 67; upvalues: buildDefaultProp (val), parseColor3 (val)
    local v1, v2 = buildDefaultProp(a1, a2, a3, a4, a5, a6, parseColor3)
    return v1, v2
end

u110.TypographyProp = buildDefaultProp
u110.TypographyFontProp = buildDefaultProp
local parseUDim = SduiClientBindingParsers.parseUDim

function u110.UDimProp(a1, a2, a3, a4, a5, a6) -- Line: 67; upvalues: buildDefaultProp (val), parseUDim (val)
    local v1, v2 = buildDefaultProp(a1, a2, a3, a4, a5, a6, parseUDim)
    return v1, v2
end

local parseUDim2 = SduiClientBindingParsers.parseUDim2

function u110.UDim2Prop(a1, a2, a3, a4, a5, a6) -- Line: 67; upvalues: buildDefaultProp (val), parseUDim2 (val)
    local v1, v2 = buildDefaultProp(a1, a2, a3, a4, a5, a6, parseUDim2)
    return v1, v2
end

local parseVector2Prop_ = SduiParsers.parseVector2Prop_

function u110.Vector2Prop(a1, a2, a3, a4, a5, a6)
    -- Line: 67
    -- upvalues: buildDefaultProp (val), parseVector2Prop_ (val)
    local v1, v2 = buildDefaultProp(a1, a2, a3, a4, a5, a6, parseVector2Prop_)
    return v1, v2
end

u110.NestedComponentProp = buildNestedComponentProp
u110.LazyNestedComponentProp = buildLazyNestedComponentProp
u110.NestedComponentListProp = buildNestedComponentListProp
u110.LazyNestedComponentListProp = buildLazyNestedComponentListProp
local parseStringArray = SduiClientBindingParsers.parseStringArray

function u110.StringArrayProp(a1, a2, a3, a4, a5, a6)
    -- Line: 67
    -- upvalues: buildDefaultProp (val), parseStringArray (val)
    local v1, v2 = buildDefaultProp(a1, a2, a3, a4, a5, a6, parseStringArray)
    return v1, v2
end

local parseIconProp_ = SduiParsers.parseIconProp_

function u110.IconProp(a1, a2, a3, a4, a5, a6) -- Line: 67; upvalues: buildDefaultProp (val), parseIconProp_ (val)
    local v1, v2 = buildDefaultProp(a1, a2, a3, a4, a5, a6, parseIconProp_)
    return v1, v2
end

local parseGradient = SduiClientBindingParsers.parseGradient

function u110.GradientProp(a1, a2, a3, a4, a5, a6) -- Line: 67; upvalues: buildDefaultProp (val), parseGradient (val)
    local v1, v2 = buildDefaultProp(a1, a2, a3, a4, a5, a6, parseGradient)
    return v1, v2
end

local parseArrayOfStruct = SduiClientBindingParsers.parseArrayOfStruct

function u110.ArrayOfStructProp(a1, a2, a3, a4, a5, a6)
    -- Line: 67
    -- upvalues: buildDefaultProp (val), parseArrayOfStruct (val)
    local v1, v2 = buildDefaultProp(a1, a2, a3, a4, a5, a6, parseArrayOfStruct)
    return v1, v2
end

u110.ArrayOfFloatProp = if not FFlagSduiSheetComponent then nil else buildRepeatedProp

if not FFlagLuaAppSduiHomePageSupport then
    v1 = nil
else
    local parsePymkItems = SduiClientBindingParsers.parsePymkItems

    function v1(a1, a2, a3, a4, a5, a6) -- Line: 67; upvalues: buildDefaultProp (val), parsePymkItems (val)
        local v1, v2 = buildDefaultProp(a1, a2, a3, a4, a5, a6, parsePymkItems)
        return v1, v2
    end
end

u110.ArrayOfPymkItemDataProp = v1
u110.ActionProp = buildActionProp
u110.TableProp = buildTableProp
u110.ContainerProp = buildContainerProp
u110.ArrayOfMenuItemProp = buildRepeatedProp
u110.ArrayOfTabItemDataProp = if not FFlagSduiTabs then nil else buildRepeatedProp
u110.TabItemData = if not FFlagSduiTabs then nil else buildTableProp
u110.MenuItemProp = buildTableProp
u110.MenuItem = buildTableProp
u110.GenericShareLinkData = buildTableProp
u110.ShareLinkFetchData = buildTableProp
u110.ExperienceShareLinkPayload = buildTableProp
u110.EventShareLinkPayload = buildTableProp
u110.LandingPageShareLinkPayload = buildTableProp
u110.MediaGallerySchema_MediaItemArrayProp = buildRepeatedProp
u110.ArrayOfSystemBannerActionsProp = if not FFlagSduiSystemBannerComponent then nil else buildRepeatedProp
u110.SystemBannerActionProp = if not FFlagSduiSystemBannerComponent then nil else buildTableProp
u110.FoundationInternalNoticeLinkProp = buildTableProp
u110.FoundationInternalNoticeLink = buildTableProp
u110.FoundationIconConfigProp = buildTableProp
u110.HoldActionConfigProp = buildTableProp
u110.HoldActionConfig = buildTableProp
u110.OpenPurchasePromptAction_ProductPayload = buildTableProp
u110.OpenPurchasePromptAction_DisplayInfo = buildTableProp
u110.OpenPurchasePromptAction_PurchaseOptions = buildTableProp
u110.OpenPurchasePromptAction_PurchaseAnalyticsMetadata = buildTableProp
u110.ArrayOfCatalogCategoryMenuItemProp = if not FFlagSduiMarketplaceCatalogCategorySupport then
    nil
else
    buildRepeatedProp
u110.CatalogCategoryMenuItem = if not FFlagSduiMarketplaceCatalogCategorySupport then nil else buildTableProp
u110.ArrayOfCategoryMenuButtonProp = if not FFlagSduiMarketplaceCatalogCategorySupport then
    nil
else
    buildRepeatedProp
u110.CategoryMenuButtonProp = if not FFlagSduiMarketplaceCatalogCategorySupport then nil else buildTableProp
u110.CategoryMenuButton = if not FFlagSduiMarketplaceCatalogCategorySupport then nil else buildTableProp
u110.ArrayOfCatalogCategoryMenuTooltipInfoProp = if not FFlagSduiMarketplaceCatalogCategorySupport then
    nil
else
    buildRepeatedProp
u110.CatalogCategoryMenuTooltipInfoProp = if not FFlagSduiMarketplaceCatalogCategorySupport then
    nil
else
    buildTableProp
u110.CatalogCategoryMenuTooltipInfo = if not FFlagSduiMarketplaceCatalogCategorySupport then
    nil
else
    buildTableProp
u110.ArrayOfTooltipInfoActionsProp = if not FFlagSduiMarketplaceCatalogCategorySupport then
    nil
else
    buildRepeatedProp
u110.TooltipInfoActionPropsProp = if not FFlagSduiMarketplaceCatalogCategorySupport then nil else buildTableProp
u110.TooltipInfoActionProps = if not FFlagSduiMarketplaceCatalogCategorySupport then nil else buildTableProp
u110.ArrayOfCatalogSortContentProp = if not FFlagSduiMarketplaceCatalogSortSupport then
    nil
else
    buildRepeatedProp
u110.ArrayOfItemFooterProp = if not FFlagSduiMarketplaceCatalogSortSupport then nil else buildRepeatedProp
u110.CardStyleProp = if FFlagSduiMarketplaceCatalogSortSupport then
    buildTableProp
else
    if not FFlagSduiCatalogItemCard then nil else buildTableProp
u110.AnalyticsDataField = buildDefaultProp
local AutomaticSize = Enum.AutomaticSize
local u345 = "AUTOMATIC_SIZE_"

local function u346(a1)
    -- Line: 89
    -- upvalues: SduiParsers (val), AutomaticSize (val), ProtoVariableMapper (val), u345 (val)
    return ProtoVariableMapper.mapProtoEngineEnumToLua(a1, u345, (SduiParsers.getEngineEnumParser(AutomaticSize)))
end

function u110.AutomaticSizeProp(a1, a2, a3, a4, a5, a6) -- Line: 67; upvalues: buildDefaultProp (val), u346 (val)
    local v1, v2 = buildDefaultProp(a1, a2, a3, a4, a5, a6, u346)
    return v1, v2
end

local TextTruncate = Enum.TextTruncate
local u391 = "TEXT_TRUNCATE_"

local function u392(a1)
    -- Line: 89
    -- upvalues: SduiParsers (val), TextTruncate (val), ProtoVariableMapper (val), u391 (val)
    return ProtoVariableMapper.mapProtoEngineEnumToLua(a1, u391, (SduiParsers.getEngineEnumParser(TextTruncate)))
end

function u110.TextTruncateProp(a1, a2, a3, a4, a5, a6) -- Line: 67; upvalues: buildDefaultProp (val), u392 (val)
    local v1, v2 = buildDefaultProp(a1, a2, a3, a4, a5, a6, u392)
    return v1, v2
end

local TextXAlignment = Enum.TextXAlignment
local u395 = "TEXT_X_ALIGNMENT_"

local function u396(a1)
    -- Line: 89
    -- upvalues: SduiParsers (val), TextXAlignment (val), ProtoVariableMapper (val), u395 (val)
    return ProtoVariableMapper.mapProtoEngineEnumToLua(a1, u395, (SduiParsers.getEngineEnumParser(TextXAlignment)))
end

function u110.TextXAlignmentProp(a1, a2, a3, a4, a5, a6) -- Line: 67; upvalues: buildDefaultProp (val), u396 (val)
    local v1, v2 = buildDefaultProp(a1, a2, a3, a4, a5, a6, u396)
    return v1, v2
end

local TextYAlignment = Enum.TextYAlignment
local u399 = "TEXT_Y_ALIGNMENT_"

local function u400(a1)
    -- Line: 89
    -- upvalues: SduiParsers (val), TextYAlignment (val), ProtoVariableMapper (val), u399 (val)
    return ProtoVariableMapper.mapProtoEngineEnumToLua(a1, u399, (SduiParsers.getEngineEnumParser(TextYAlignment)))
end

function u110.TextYAlignmentProp(a1, a2, a3, a4, a5, a6) -- Line: 67; upvalues: buildDefaultProp (val), u400 (val)
    local v1, v2 = buildDefaultProp(a1, a2, a3, a4, a5, a6, u400)
    return v1, v2
end

local UIFlexMode = Enum.UIFlexMode
local u403 = "UI_FLEX_MODE_"

local function u404(a1)
    -- Line: 89
    -- upvalues: SduiParsers (val), UIFlexMode (val), ProtoVariableMapper (val), u403 (val)
    return ProtoVariableMapper.mapProtoEngineEnumToLua(a1, u403, (SduiParsers.getEngineEnumParser(UIFlexMode)))
end

function u110.UIFlexModeProp(a1, a2, a3, a4, a5, a6) -- Line: 67; upvalues: buildDefaultProp (val), u404 (val)
    local v1, v2 = buildDefaultProp(a1, a2, a3, a4, a5, a6, u404)
    return v1, v2
end

local ScaleType = Enum.ScaleType
local u407 = "SCALE_TYPE_"

local function u408(a1)
    -- Line: 89
    -- upvalues: SduiParsers (val), ScaleType (val), ProtoVariableMapper (val), u407 (val)
    return ProtoVariableMapper.mapProtoEngineEnumToLua(a1, u407, (SduiParsers.getEngineEnumParser(ScaleType)))
end

function u110.ScaleTypeProp(a1, a2, a3, a4, a5, a6) -- Line: 67; upvalues: buildDefaultProp (val), u408 (val)
    local v1, v2 = buildDefaultProp(a1, a2, a3, a4, a5, a6, u408)
    return v1, v2
end

local ResamplerMode = Enum.ResamplerMode
local u411 = "RESAMPLER_MODE_"

local function u412(a1)
    -- Line: 89
    -- upvalues: SduiParsers (val), ResamplerMode (val), ProtoVariableMapper (val), u411 (val)
    return ProtoVariableMapper.mapProtoEngineEnumToLua(a1, u411, (SduiParsers.getEngineEnumParser(ResamplerMode)))
end

function u110.ResamplerModeProp(a1, a2, a3, a4, a5, a6) -- Line: 67; upvalues: buildDefaultProp (val), u412 (val)
    local v1, v2 = buildDefaultProp(a1, a2, a3, a4, a5, a6, u412)
    return v1, v2
end

local SizeConstraint = Enum.SizeConstraint
local u415 = "SIZE_CONSTRAINT_"

local function u416(a1)
    -- Line: 89
    -- upvalues: SduiParsers (val), SizeConstraint (val), ProtoVariableMapper (val), u415 (val)
    return ProtoVariableMapper.mapProtoEngineEnumToLua(a1, u415, (SduiParsers.getEngineEnumParser(SizeConstraint)))
end

function u110.SizeConstraintProp(a1, a2, a3, a4, a5, a6) -- Line: 67; upvalues: buildDefaultProp (val), u416 (val)
    local v1, v2 = buildDefaultProp(a1, a2, a3, a4, a5, a6, u416)
    return v1, v2
end

local SelectionBehavior = Enum.SelectionBehavior
local u419 = "SELECTION_BEHAVIOR_"

local function u420(a1)
    -- Line: 89
    -- upvalues: SduiParsers (val), SelectionBehavior (val), ProtoVariableMapper (val), u419 (val)
    return ProtoVariableMapper.mapProtoEngineEnumToLua(a1, u419, (SduiParsers.getEngineEnumParser(SelectionBehavior)))
end

function u110.SelectionBehaviorProp(a1, a2, a3, a4, a5, a6) -- Line: 67; upvalues: buildDefaultProp (val), u420 (val)
    local v1, v2 = buildDefaultProp(a1, a2, a3, a4, a5, a6, u420)
    return v1, v2
end

local KeyCode = Enum.KeyCode
local u423 = "KEY_CODE_"

local function u424(a1) -- Line: 89; upvalues: SduiParsers (val), KeyCode (val), ProtoVariableMapper (val), u423 (val)
    return ProtoVariableMapper.mapProtoEngineEnumToLua(a1, u423, (SduiParsers.getEngineEnumParser(KeyCode)))
end

function u110.KeyCodeProp(a1, a2, a3, a4, a5, a6) -- Line: 67; upvalues: buildDefaultProp (val), u424 (val)
    local v1, v2 = buildDefaultProp(a1, a2, a3, a4, a5, a6, u424)
    return v1, v2
end

local parseFocusNavActions = SduiClientBindingParsers.parseFocusNavActions

function u110.FocusNavActionsProp(a1, a2, a3, a4, a5, a6)
    -- Line: 67
    -- upvalues: buildTableProp (val), parseFocusNavActions (val)
    local v1, v2 = buildTableProp(a1, a2, a3, a4, a5, a6, parseFocusNavActions)
    return v1, v2
end

u110.ColorStyleProp = buildDefaultProp
local parseUiScaledUDim2 = SduiClientBindingParsers.parseUiScaledUDim2

function u110.UiScaledUDim2Prop(a1, a2, a3, a4, a5, a6)
    -- Line: 67
    -- upvalues: buildDefaultProp (val), parseUiScaledUDim2 (val)
    local v1, v2 = buildDefaultProp(a1, a2, a3, a4, a5, a6, parseUiScaledUDim2)
    return v1, v2
end

local parseUiScaledUDim = SduiClientBindingParsers.parseUiScaledUDim

function u110.UiScaledUDimProp(a1, a2, a3, a4, a5, a6)
    -- Line: 67
    -- upvalues: buildDefaultProp (val), parseUiScaledUDim (val)
    local v1, v2 = buildDefaultProp(a1, a2, a3, a4, a5, a6, parseUiScaledUDim)
    return v1, v2
end

local parseUiScaledNumber = SduiClientBindingParsers.parseUiScaledNumber

function u110.UiScaledFloatProp(a1, a2, a3, a4, a5, a6)
    -- Line: 67
    -- upvalues: buildDefaultProp (val), parseUiScaledNumber (val)
    local v1, v2 = buildDefaultProp(a1, a2, a3, a4, a5, a6, parseUiScaledNumber)
    return v1, v2
end

u110.FillBehaviorProp = buildDefaultProp
u110.InputSizeProp = buildDefaultProp
u110.ListItemInputControlProp = if not FFlagSduiListComponents then nil else buildTableProp
u110.LaunchExperienceAction_ExperienceJoinData = buildTableProp
u110.AvatarConfigProp = buildTableProp
u110.ArrayOfAvatarProp = buildRepeatedProp

return function(a1, a2)
    -- Line: 213
    -- upvalues: u110 (val), FFlagSduiExperimentalComponent (val), buildDefaultProp (val)
    -- types: a1: string, a2: boolean?
    if not a1 then
        error("Failed to find prop builder -- missing propDescriptorName")
    end

    local v1 = u110[a1]

    if not v1 then
        if FFlagSduiExperimentalComponent and a2 then
            error((("No prop builder registered under the name '%*'"):format(a1)))
        end

        warn((("Could not find propBuilder for propDescriptorName %*. Using default."):format(a1)))

        v1 = buildDefaultProp
    end

    return v1
end