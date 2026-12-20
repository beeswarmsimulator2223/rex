-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Generic.ProductDetails
-- Decompile time: 5.00 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local formatNumber = require(Parent.Utility.formatNumber)
local logger = require(Parent.Utility.logger)
local React = require(Parent_2.React)
local UIBlox = require(Parent_2.UIBlox)
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Foundation = require(Parent_2.Foundation)
local useTokens = Foundation.Hooks.useTokens
local Text = Foundation.Text
local View = Foundation.View
local VirtualItemBadgeType = require(Parent.Enums.VirtualItemBadgeType)
local ModelViewport = require(Parent.Generic.ModelViewport)
local YellowBadge = require(Parent.Generic.YellowBadge)
local FFlagLuaAppAddTestIdsForArrow = require(Parent_2.SharedFlags).FFlagLuaAppAddTestIdsForArrow
local getTestId = require(Parent_2.RoactUtils).getTestId
local LocalizationService = game:GetService("LocalizationService")
local useLocalization = require(Parent_2.Localization).Hooks.useLocalization
local default = require(Parent_2.LoggingProtocol).default
local VirtualItemBadgeShownCounter = (require(Parent.Generic.Events.VirtualItemBadgeCounter)).VirtualItemBadgeShownCounter
local u71 = Images["icons/status/imageunavailable"]

local function withMaxLength(a1) -- Line: 44; types: a1: string
    if #a1 > 50 then
        return (a1:sub(1, 50)) .. "..."
    end

    return a1
end

return function(a1)
    -- Line: 60
    -- upvalues: useLocalization (val), useTokens (val), React (val), ModelViewport (val), ImageSetLabel (val)
    -- upvalues: getTestId (val), u71 (val), VirtualItemBadgeType (val), YellowBadge (val), logger (val), default (val)
    -- upvalues: VirtualItemBadgeShownCounter (val), View (val), Text (val), FFlagLuaAppAddTestIdsForArrow (val)
    -- upvalues: formatNumber (val), LocalizationService (val)
    -- types: a1: table
    local v1
    local v2 = useLocalization({Popular = "IAPExperience.RobuxUpsell.Text.PopularItem"})
    local v3 = useTokens()
    local u8 = if not a1.isPortrait then 80 else 128
    local u12, u13 = React.useState(0)

    local function updateComponentWidth(a1)
        -- Line: 69
        -- upvalues: u8 (val), u12 (val), u13 (val)
        -- types: a1: userdata
        if not a1 then
            return
        end

        local v1 = a1.AbsoluteSize.X - u8 - 6

        if v1 ~= u12 then
            u13(v1)
        end
    end

    if a1.model == nil then
        local createElement_2 = React.createElement
        local v4 = {
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 5, 0, 5),
            Size = UDim2.new(0, u8, 0, u8),
            ScaleType = Enum.ScaleType.Stretch,
        }
        v4[React.Tag] = (getTestId("iap-product-details-icon"))
        v4.Image = if not a1.itemIcon then u71 else a1.itemIcon
        v4.ImageColor3 = if not a1.itemIcon then
            v3.Color.Content.Default.Color3
        else
            nil
        v4.ImageTransparency = if not a1.itemIcon then
            v3.Color.Content.Default.Transparency
        else
            nil
        v1 = createElement_2(ImageSetLabel, v4)
    else
        v1 = React.createElement(
            ModelViewport,
            {
                model = a1.model,
                Position = UDim2.fromOffset(5, 5),
                Size = UDim2.fromOffset(u8, u8),
            }
        )
    end

    local u105 = if not a1.badgeType or a1.badgeType ~= VirtualItemBadgeType.Popular then
        nil
    else
        React.createElement(
            YellowBadge,
            {LayoutOrder = 2, Icon = "icons/menu/fire_fill", Text = v2.Popular}
        )
    React.useEffect(
        function()
            -- Line: 106
            -- upvalues: u105 (val), logger (upval), a1 (val), default (upval), VirtualItemBadgeShownCounter (upval)
            if not u105 then
                return
            end

            logger.debug({message = "Virtual Item Badge Shown", badgeType = a1.badgeType})

            default:logRobloxTelemetryCounter(
                VirtualItemBadgeShownCounter,
                1,
                {badgeType = a1.badgeType}
            )
        end,
        {}
    )

    local createElement_4 = React.createElement
    local v5 = {
        tag = "auto-y row gap-small align-y-center align-x-left",
        LayoutOrder = a1.layoutOrder,
        Size = UDim2.new(1, 0, 0, 0),
    }
    local v6 = {ItemIcon = v1}
    local createElement_5 = React.createElement
    local v7 = {
        LayoutOrder = 2,
        tag = "col auto-y gap-small",
        onAbsoluteSizeChanged = updateComponentWidth,
        Size = UDim2.new(1, 0, 0, 0),
    }
    local v8 = {}
    local createElement_6 = React.createElement
    local v9 = {
        LayoutOrder = 1,
        tag = "auto-y text-align-x-left text-wrap text-title-medium content-emphasis",
        Size = UDim2.new(0, u12, 0, 0),
    }
    local itemName = a1.itemName
    v9.Text = if not (#itemName > 50) then itemName else (itemName:sub(1, 50)) .. "..."
    v9.testId = if not FFlagLuaAppAddTestIdsForArrow then nil else "--iap-product-details-name"
    v8.ItemName = createElement_6(Text, v9)
    v8.ItemDetails = React.createElement(
        View,
        {
            LayoutOrder = 2,
            tag = if not a1.isPortrait then
                "auto-xy row gap-small align-y-center"
            else
                "auto-xy col gap-small align-y-center",
        },
        {
            ItemCost = if not a1.itemRobuxCost then
                nil
            else
                React.createElement(
                    Text,
                    {
                        LayoutOrder = 1,
                        tag = "auto-xy text-align-x-left text-wrap text-title-medium content-emphasis",
                        Text = (utf8.char(57346))
                            .. " "
                                .. formatNumber(LocalizationService.RobloxLocaleId, a1.itemRobuxCost),
                        testId = if not FFlagLuaAppAddTestIdsForArrow then nil else "--iap-product-details-price",
                    }
                ),
            ItemBadge = u105,
        }
    )
    v6.ItemDetailsFrame = createElement_5(View, v7, v8)

    return createElement_4(View, v5, v6)
end