-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.Checkout.CheckoutPageBody
-- Decompile time: 6.39 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local tutils = require(Parent.tutils)
local Cryo = require(Parent.Cryo)
local SharedFlags = require(Parent.SharedFlags)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useTokens = Foundation.Hooks.useTokens
local AvatarExperienceCommon = require(Parent.AvatarExperienceCommon)
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local getTryOnItemReducerKey = AvatarExperienceCommon.Utils.getTryOnItemReducerKey
local Constants = AvatarExperienceCommon.Constants
local CheckoutRowItemCard = require(AvatarExperienceCatalog.Components.Checkout.CheckoutRowItemCard)
local CheckoutErrorBanner = require(AvatarExperienceCatalog.Components.Checkout.CheckoutErrorBanner)
local useTimedOptionsFtux = require(AvatarExperienceCatalog.Hooks.useTimedOptionsFtux)
local FFlagAXMISWithBlackbird = SharedFlags.FFlagAXMISWithBlackbird
local FFlagAXDurables2Option = AvatarExperienceFlags.FFlagAXDurables2Option

local function filterCartItems(a1, a2)
    -- Line: 30
    -- upvalues: getTryOnItemReducerKey (val), React (val), CheckoutRowItemCard (val), Cryo (val)
    -- types: a1: table, a2: function
    local v1
    local v2 = {}
    local v3 = 0

    for i, j in a1 do
        if a2(j) then
            v3 = v3 + 1
            v1 = ("%*"):format((getTryOnItemReducerKey(j.itemId, j.itemType)))
            v2[v1] = (React.createElement(
                CheckoutRowItemCard,
                Cryo.Dictionary.join(
                    j,
                    {LayoutOrder = v3}
                )
            ))
        end
    end

    return v2
end

return React.memo(
    function(a1)
        -- Line: 50
        -- upvalues: FFlagAXDurables2Option (val), useTokens (val), useLocalization (val), useTimedOptionsFtux (val)
        -- upvalues: React (val), filterCartItems (val), Constants (val), tutils (val), Foundation (val)
        -- upvalues: FFlagAXMISWithBlackbird (val), CheckoutErrorBanner (val)
        -- types: a1: table
        local v1, v2, v3
        local v4 = if not FFlagAXDurables2Option then nil else useTokens()
        local v5 = useLocalization({
            makeupTitle = "Feature.Catalog.Label.Makeup",
            makeupCartDescriptionText = "Feature.Catalog.Label.MakeupCartDescriptionText",
            rentalFtuxText = if not FFlagAXDurables2Option then nil else "Feature.Catalog.Title.RentalFtuxText",
        })
        local v6 = nil
        local v7 = nil

        if FFlagAXDurables2Option then
            local u19 = useTimedOptionsFtux()
            v1, v2 = React.useState(u19.shouldShow2OptionToolTipInCheckoutPage())
            v6 = v1
            local u27 = v2
            v3 = {u19}
            v7 = React.useCallback(
                function() -- Line: 64; upvalues: u19 (val), u27 (ref)
                    u19.hide2OptionToolTipInCheckoutPage()
                    u27(false)
                end,
                v3
            )
        end

        local useMemo = React.useMemo
        v2 = {a1.cartItems}
        local v8 = useMemo(
            function() -- Line: 72; upvalues: filterCartItems (upval), a1 (val), Constants (upval)
                return (filterCartItems(
                    a1.cartItems,
                    function(a1) -- Line: 73; upvalues: Constants (upval)
                        return Constants.MAKEUP_LOOK_ASSET_TYPES[a1.itemSubType] ~= nil
                    end
                ))
            end,
            v2
        )
        local useMemo_2 = React.useMemo
        v3 = {a1.cartItems}
        v1 = useMemo_2(
            function() -- Line: 78; upvalues: filterCartItems (upval), a1 (val), Constants (upval)
                return (filterCartItems(
                    a1.cartItems,
                    function(a1) -- Line: 79; upvalues: Constants (upval)
                        return not Constants.MAKEUP_LOOK_ASSET_TYPES[a1.itemSubType]
                    end
                ))
            end,
            v3
        )
        v2 = 0 < (tutils.fieldCount(v8))
        v3 = 0 < (tutils.fieldCount(v1))
        local useMemo_3 = React.useMemo
        local v9 = {a1.cartItems}
        local v10 = useMemo_3(
            function() -- Line: 86; upvalues: a1 (val)
                for i, j in a1.cartItems do
                    if j.timedOptions then
                        if j.isOwned and j.expirationTime == nil then
                            continue
                        end

                        return true
                    end
                end

                return false
            end,
            v9
        )
        local createElement = React.createElement
        local View = Foundation.View
        local v11 = {tag = if not FFlagAXMISWithBlackbird then "col" else "col auto-y"}
        local v12 = if not FFlagAXMISWithBlackbird then
            UDim2.fromScale(1, 1)
        else
            UDim2.fromScale(1, 0)
        v11.Size = v12
        v12 = {
            CheckoutErrorBannerView = if not a1.erroredItemCount or not (0 < a1.erroredItemCount) then
                nil
            else
                React.createElement(
                    Foundation.View,
                    {
                        tag = "auto-xy padding-x-xxlarge padding-y-medium",
                        LayoutOrder = 1,
                        Size = UDim2.fromScale(1, 0),
                    },
                    {
                        CheckoutErrorBanner = React.createElement(
                            CheckoutErrorBanner,
                            {erroredItemCount = a1.erroredItemCount}
                        ),
                    }
                ),
        }
        v12.Tooltip2OptionBanner = if not FFlagAXDurables2Option or not v6 or not v10 then
            nil
        else
            React.createElement(
                Foundation.View,
                {
                    tag = "size-full-0 auto-y padding-x-xxlarge",
                    AnchorPoint = Vector2.new(0, 1),
                    Position = UDim2.new(0, 0, 1, -v4.Size.Size_1800),
                },
                {
                    Banner = React.createElement(
                        Foundation.View,
                        {
                            tag = "row align-y-center gap-medium size-full-0 auto-y padding-left-xlarge padding-right-xsmall padding-y-xsmall radius-medium bg-surface-300",
                        },
                        {
                            Description = React.createElement(
                                Foundation.Text,
                                {
                                    tag = "fill auto-y text-caption-large text-align-x-left text-truncate-end content-emphasis",
                                    LayoutOrder = 1,
                                    Text = v5.rentalFtuxText,
                                }
                            ),
                            DismissIcon = React.createElement(
                                Foundation.IconButton,
                                {
                                    icon = "icons/navigation/close",
                                    LayoutOrder = 2,
                                    testId = "Checkout2OptionFtuxDismiss",
                                    size = Foundation.Enums.IconSize.Small,
                                    onActivated = v7,
                                }
                            ),
                        }
                    ),
                }
            )
        v12.AllItemsView = if not v3 then
            nil
        else
            React.createElement(
                Foundation.View,
                {
                    tag = "col auto-y gap-medium padding-x-xxlarge padding-y-medium",
                    LayoutOrder = 2,
                    Size = UDim2.fromScale(1, 0),
                },
                v1
            )
        v12.MakeupText = if not v2 then
            nil
        else
            React.createElement(
                Foundation.Text,
                {
                    tag = "auto-xy padding-x-xxlarge padding-top-medium text-title-medium content-emphasis",
                    LayoutOrder = 3,
                    Text = v5.makeupTitle .. " (" .. (tutils.fieldCount(v8)) .. "/8)",
                }
            )
        v12.MakeupDescriptionText = if not v2 then
            nil
        else
            React.createElement(
                Foundation.Text,
                {
                    tag = "auto-xy padding-x-xxlarge padding-top-xxsmall padding-bottom-medium text-body-small",
                    LayoutOrder = 4,
                    Text = v5.makeupCartDescriptionText,
                }
            )
        v12.MakeupItemsView = if not v2 then
            nil
        else
            React.createElement(
                Foundation.View,
                {
                    tag = "col auto-y gap-medium padding-x-xxlarge padding-y-medium",
                    LayoutOrder = 5,
                    Size = UDim2.fromScale(1, 0),
                },
                v8
            )

        return (createElement(View, v11, v12))
    end,
    tutils.deepEqual
)