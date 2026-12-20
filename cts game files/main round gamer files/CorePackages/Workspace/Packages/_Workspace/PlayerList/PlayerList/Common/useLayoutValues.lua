-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Common.useLayoutValues
-- Decompile time: 4.30 ms

local Parent = script.Parent.Parent.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local Foundation = require(Parent.Foundation)
local useScaledValue = Foundation.Hooks.useScaledValue
local useTokens = Foundation.Hooks.useTokens
local LayoutValuesContext = require(script.Parent.LayoutValuesContext)

return function()
    -- Line: 16
    -- upvalues: React (val), LayoutValuesContext (val), useTokens (val), useScaledValue (val), Cryo (val)
    local v1 = React.useContext(LayoutValuesContext)
    local v2 = useTokens()
    local v3 = useScaledValue(v1.PlayerDropDownSizeX * 10) / 10
    local v4 = useScaledValue((v1.EntryBaseSizeX or 150) * 10) / 10
    local v5 = useScaledValue(v1.PlayerDropDownSizeXMobile * 10) / 10
    local v6 = useScaledValue(v1.PlayerNameSizeXMobile * 10) / 10
    local v7 = useScaledValue(500)
    local v8 = useScaledValue(600)
    local Size_100 = v2.Size.Size_100

    return Cryo.Dictionary.join(
        v1,
        {
            PlayerListSizeMin = v7,
            PlayerListSizeMax = v8,
            ContainerPadding = Size_100,
            ContainerPosition = UDim2.new(1, -Size_100, 0, Size_100),
            ExtraContainerPadding = v2.Size.Size_400,
            PlayerDropDownSizeX = v3,
            PlayerDropDownOffset = v2.Size.Size_100,
            EntryBaseSizeX = if not v1.EntryBaseSizeX then nil else v4,
            EntrySizeIncreasePerStat = v2.Size.Size_300,
            PlayerEntrySizeY = v2.Size.Size_1000,
            TeamEntrySizeY = v2.Size.Size_600,
            TeamNameTextSize = v2.FontSize.FontSize_300,
            StatEntrySizeX = v2.Size.Size_1600,
            TitleBarTextSize = v2.FontSize.FontSize_250,
            TitleBarSizeY = v2.Size.Size_500,
            PlayerIconSize = UDim2.new(0, v2.Size.Size_400, 0, v2.Size.Size_400),
            InitalPlayerEntryPadding = v2.Size.Size_300,
            PlayerEntryPadding = v2.Size.Size_300,
            PlayerEntryNamePadding = v2.Size.Size_100,
            StatTextPadding = v2.Size.Size_100,
            PlayerNameSize = UDim2.new(1, -v2.Size.Size_900, 1, 0),
            PlayerNameTextSize = v2.FontSize.FontSize_300,
            StatTextSize = v2.FontSize.FontSize_300,
            ScrollBarOffset = v2.Size.Size_100,
            ScrollBarSize = v2.Size.Size_200,
            PlayerDropDownSizeXMobile = v5,
            ScrollBarSizeMobile = v2.Size.Size_50,
            PlayerNameSizeXMobile = v6,
            PlayerIconSizeMobile = UDim2.fromOffset(v2.Size.Size_500, v2.Size.Size_500),
            PlayerNameTextSizeMobile = v2.FontSize.FontSize_350,
            StatTextSizeMobile = v2.FontSize.FontSize_350,
            PlayerNamePaddingXMobile = v2.Size.Size_350,
            TeamEntryTextPadding = v2.Size.Size_400,
            TeamEntryTextPaddingMobile = v2.Size.Size_350,
            PlayerIconBackgroundSize = UDim2.new(0, 66, 0, 66),
            DropDownButtonSizeY = v2.Size.Size_1400,
            DropDownButtonTextSize = v2.FontSize.FontSize_400,
            DropDownPadding = v2.Size.Size_250,
            DropDownRightOptionSize = v2.Size.Size_1400,
            DropDownIconSize = v2.Size.Size_900,
            DropDownHeaderSizeY = v2.Size.Size_2000,
            DropDownHeaderBackgroundSize = v2.Size.Size_1800,
            DropDownHeaderDisplayNameTextSize = v2.FontSize.FontSize_400,
            DropDownHeaderPlayerNameTextSize = v2.FontSize.FontSize_300,
            DropDownScreenSidePadding = Size_100,
            PlayerScrollListSizeTwoTabsOnLegacy = UDim2.new(1, 0, 1, -v2.Size.Size_1100),
        }
    )
end