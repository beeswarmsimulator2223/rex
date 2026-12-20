-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.AssetsCarousel.AssetsCarousel
-- Decompile time: 22.63 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local Enums = require(ProfilePlatform.Common.Enums)
local CollectionCarousel = require(Parent.CollectionViews).CollectionCarousel
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useScreenSize = require(Parent.RobloxAppHooks).useScreenSize
local useScreenSize_2 = require(Parent.CoreScriptsRoactCommon).useScreenSize
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local useProfileFormFactor = require(ProfilePlatform.Hooks.useProfileFormFactor)
local useDynamicSizeMargin = require(ProfilePlatform.Hooks.useDynamicSizeMargin)
local FormFactor = require(Parent.FormFactor).Enums.FormFactor
local Responsive = require(Parent.Responsive)
local useBreakpointX = Responsive.useBreakpointX
local useIsSpatial = require(Parent.Responsive).useIsSpatial
local usePreferredInput = Responsive.usePreferredInput
local Foundation = require(Parent.Foundation)
local AssetTile = require(script.Parent.AssetTile)
local MarketplaceAssetTile = require(script.Parent.MarketplaceAssetTile)

require(ProfilePlatform.Common.AssetInfo)

local TextKeys = require(ProfilePlatform.Common.TextKeys)
local FFlagProfilePlatformEnableInventory = require(Parent.SharedFlags).FFlagProfilePlatformEnableInventory
local FFlagProfilePlatformEnableVR = require(ProfilePlatform.Flags.FFlagProfilePlatformEnableVR)
local FFlagProfilePlatformDisableCurrentlyWearingOnConsole = require(ProfilePlatform.Flags.FFlagProfilePlatformDisableCurrentlyWearingOnConsole)
local FFlagAddIEMProfilePage = require(Parent.SharedFlags).FFlagAddIEMProfilePage
local FFlagProfilePlatformFixResaleLimitedPrice = require(ProfilePlatform.Flags.FFlagProfilePlatformFixResaleLimitedPrice)
local FFlagAXEnableProfileTab = require(Parent.SharedFlags).FFlagAXEnableProfileTab
local FFlagSplitPaneProfileMaxWidth = require(Parent.SharedFlags).FFlagSplitPaneProfileMaxWidth
local u116 = game:DefineFastFlag("SeeMoreCurrentlyWearingCompact", false)
local u122 = game:DefineFastFlag("SeeMoreCurrentlyWearingWide", false)
local useTokens = Foundation.Hooks.useTokens
local u125 = 2

return function(a1)
    -- Line: 74
    -- upvalues: FFlagAXEnableProfileTab (val), Enums (val), useProfileFormFactor (val), FFlagAddIEMProfilePage (val)
    -- upvalues: useProfileWrapperContext (val), useTokens (val), FFlagProfilePlatformEnableVR (val), useIsSpatial (val)
    -- upvalues: FFlagProfilePlatformDisableCurrentlyWearingOnConsole (val), usePreferredInput (val), Responsive (val)
    -- upvalues: useScreenSize (val), useScreenSize_2 (val), useDynamicSizeMargin (val), React (val)
    -- upvalues: FFlagProfilePlatformEnableInventory (val), useLocalization (val), TextKeys (val), u116 (val)
    -- upvalues: u122 (val), useSelector (val), FormFactor (val), u125 (ref), useBreakpointX (val)
    -- upvalues: MarketplaceAssetTile (val), AssetTile (val), FFlagProfilePlatformFixResaleLimitedPrice (val)
    -- upvalues: FFlagSplitPaneProfileMaxWidth (val), CollectionCarousel (val)
    -- types: a1: table
    local u48, v1
    local u7 = FFlagAXEnableProfileTab

    if u7 then
        u7 = a1.tileVariant == Enums.ProfileTabVariants.MeTab
    end

    local v2 = if not FFlagAXEnableProfileTab then
        nil
    else
        useProfileFormFactor().formFactor == Enums.ProfileFormFactor.Wide
    local source = if not FFlagAddIEMProfilePage then
        nil
    else
        useProfileWrapperContext().sourceInfo.source
    local v3 = useTokens()
    local v4 = if not FFlagProfilePlatformEnableVR then nil else useIsSpatial()
    local v5 = if not FFlagProfilePlatformDisableCurrentlyWearingOnConsole then
        false
    else
        usePreferredInput() == Responsive.Input.Directional

    if not FFlagProfilePlatformEnableVR then
        u48 = FFlagProfilePlatformDisableCurrentlyWearingOnConsole and v5
    else
        u48 = v4

        if not u48 then
            u48 = FFlagProfilePlatformDisableCurrentlyWearingOnConsole and v5
        end
    end

    local v6 = useScreenSize()
    local v7 = if not FFlagAddIEMProfilePage then nil else useScreenSize_2()

    if FFlagAddIEMProfilePage and source == Enums.Sources.InExperienceProfile then
        v6 = v7
    end

    local v8, v9 = useDynamicSizeMargin()
    local v10, u75 = React.useState(0)
    local title = if not FFlagProfilePlatformEnableInventory then
        useLocalization({currentlyWearing = TextKeys.CurrentlyWearing})
    else
        a1.title

    if u116 or u122 then
        v1 = useSelector(function(a1) -- Line: 103; upvalues: FormFactor (upval)
            return a1.FormFactor == FormFactor.WIDE
        end)

        if not u122 then
            if u116 and not v1 then
                u125 = 3
            end
        elseif v1 then
            u125 = 4
        elseif u116 and not v1 then
            u125 = 3
        end
    end

    v1 = if not FFlagAddIEMProfilePage then nil else useBreakpointX()

    if FFlagAddIEMProfilePage and source == Enums.Sources.InExperienceProfile then
        u125 = if v1 ~= Responsive.Keys.XSmall then
            if v1 ~= Responsive.Keys.Small then 5 else 3
        else
            2
    end

    local v11 = u125

    if FFlagAXEnableProfileTab and u7 and v2 then
        v11 = 5
    end

    local useCallback = React.useCallback
    local v12 = {a1.openItemDetails, u48, if not FFlagAXEnableProfileTab then nil else u7}
    local v13 = useCallback(
        function(a1_2, a2, a3)
            -- Line: 135
            -- upvalues: React (upval), u7 (val), MarketplaceAssetTile (upval), AssetTile (upval)
            -- upvalues: FFlagProfilePlatformFixResaleLimitedPrice (upval), u48 (val), a1 (val)
            local createElement = React.createElement
            local v1 = {}
            local v2 = ("%*"):format(a1_2.name)
            local createElement_2 = React.createElement
            local v3 = {
                name = a1_2.name,
                price = a1_2.price,
                isOffSale = if not a1_2.isOffSale then nil else true,
                lowestResalePrice = if not FFlagProfilePlatformFixResaleLimitedPrice then nil else a1_2.lowestResalePrice,
                assetId = a1_2.id,
                itemType = a1_2.itemType,
                onActivated = function() -- Line: 155; upvalues: u48 (upval), a1 (upval), a1_2 (val), a2 (val)
                    if u48 then
                        return
                    end

                    a1.openItemDetails(a1_2.id, a1_2.itemType, nil, nil, a2)
                end,
            }
            v1[v2] = (createElement_2(if not u7 then AssetTile else MarketplaceAssetTile, v3))

            return (createElement(
                "Frame",
                {BackgroundTransparency = 1, Size = a3, LayoutOrder = a2},
                v1
            )), "CW_Tile"
        end,
        v12
    )
    local v14 = React.useCallback(
        function(a1)
            -- Line: 170
            -- upvalues: u75 (val), FFlagAddIEMProfilePage (upval), source (val), Enums (upval)
            -- types: a1: number
            u75(a1)

            local v1 = a1 + 42

            return v1
                + (if not FFlagAddIEMProfilePage then
                    0
                else
                    if source ~= Enums.Sources.InExperienceProfile then 0 else 16)
        end,
        {}
    )
    v12 = v11 < #a1.assets
    local createElement = React.createElement
    local v15 = {}
    local new = UDim2.new
    local v16 = 1
    local v17 = 0
    v15.Size = new(v16, 0, v17, v10 + 42 + (if not FFlagAddIEMProfilePage then 0 else if source ~= Enums.Sources.InExperienceProfile then 0 else 16) + (if not v12 then 60 + v6.Y * 0.01 else 0))
    v15.AutomaticSize = Enum.AutomaticSize.Y
    v15.BackgroundTransparency = 1
    v15.LayoutOrder = a1.layoutOrder
    v15[React.Change.AbsoluteSize] = v9
    local v18 = {}

    if not FFlagSplitPaneProfileMaxWidth then
        v16 = nil
    else
        local createElement_2 = React.createElement
        v17 = {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Position = UDim2.fromOffset(0, 0),
        }
        local v19 = {
            MaxWidthConstraint = React.createElement(
                "UISizeConstraint",
                {MaxSize = Vector2.new(850, (1 / 0))}
            ),
        }
        local createElement_4 = React.createElement
        local v20 = {fractionalItemAmount = 0.8, LayoutOrder = a1.layoutOrder}
        local title_2 = if not FFlagProfilePlatformEnableInventory then
            title.currentlyWearing
        else
            a1.title
        v20.title = title_2
        v20.items = a1.assets
        v20.renderItem = v13
        v20.getItemHeight = v14
        v20.numColumns = if not FFlagAXEnableProfileTab then u125 else v11
        v20.columnGap = if not FFlagAXEnableProfileTab then
            v3.Gap.Medium
        else
            if not u7 then v3.Gap.Medium else if not v2 then v3.Gap.Medium else 12
        v20.sideMargin = v8
        v20.onActivateHeader = a1.onActivateHeader
        v19.CollectionCarousel = createElement_4(CollectionCarousel, v20)
        v16 = createElement_2("Frame", v17, v19)
    end

    v18.ConstrainedCarousel = v16

    if FFlagSplitPaneProfileMaxWidth then
        v16 = nil
    else
        local createElement_5 = React.createElement
        v17 = {fractionalItemAmount = 0.8, LayoutOrder = a1.layoutOrder}
        local title_3 = if not FFlagProfilePlatformEnableInventory then
            title.currentlyWearing
        else
            a1.title
        v17.title = title_3
        v17.items = a1.assets
        v17.renderItem = v13
        v17.getItemHeight = v14
        v17.numColumns = if not FFlagAXEnableProfileTab then u125 else v11
        v17.columnGap = if not FFlagAXEnableProfileTab then
            v3.Gap.Medium
        else
            if not u7 then v3.Gap.Medium else if not v2 then v3.Gap.Medium else 12
        v17.sideMargin = v8
        v17.onActivateHeader = a1.onActivateHeader
        v16 = createElement_5(CollectionCarousel, v17)
    end

    v18.CollectionCarousel = v16

    return createElement("Frame", v15, v18)
end