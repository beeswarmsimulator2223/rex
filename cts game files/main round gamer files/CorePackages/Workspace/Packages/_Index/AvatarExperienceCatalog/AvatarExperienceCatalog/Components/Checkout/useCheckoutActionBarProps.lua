-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.Checkout.useCheckoutActionBarProps
-- Decompile time: 5.13 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local React = require(Parent.React)
local tutils = require(Parent.tutils)
local useNavigation = require(Parent.Navigation).useNavigation
local useMultiItemShoppingFtux = require(AvatarExperienceCatalog.Hooks.useMultiItemShoppingFtux)

require(AvatarExperienceCatalog.Components.Checkout.CheckoutActionBar)

local AvatarExperienceNavigation = require(Parent.AvatarExperienceNavigation)
local useAvatarRoute = AvatarExperienceNavigation.AvatarRoute.Hooks.useAvatarRoute
local ClearTryOns = require(Parent.AvatarExperienceRodux).Actions.ClearTryOns
local AvatarScreen = AvatarExperienceNavigation.Enums.AvatarScreen
local u43 = game:DefineFastInt("AXCheckoutButtonTooltipFtuxDelay", 500)
local u49 = game:DefineFastInt("AXCheckoutButtonTooltipExpireTime", 5000)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local FFlagStackedBottomNavMarketplaceCTA = (require(Parent.SharedFlags)).FFlagStackedBottomNavMarketplaceCTA

local function selectTryOnItems(a1) -- Line: 30
    return a1.AvatarExperience.AvatarScene.OutfitTryOn.TryOnItems
end

return function(a1, a2)
    -- Line: 34
    -- upvalues: useNavigation (val), useDispatch (val), useMultiItemShoppingFtux (val), useAvatarRoute (val)
    -- upvalues: React (val), useSelector (val), selectTryOnItems (val), tutils (val), AvatarScreen (val)
    -- upvalues: ClearTryOns (val), u43 (val), u49 (val), FFlagStackedBottomNavMarketplaceCTA (val)
    -- types: a1: table
    local u3 = useNavigation()
    local u5 = useDispatch()
    local u7 = useMultiItemShoppingFtux()
    local u9 = useAvatarRoute()
    local opaque = u9

    if opaque then
        opaque = u9.opaque

        if opaque then
            opaque = u9.opaque.name
        end
    end

    local routeName = u3.state.routeName
    local v1, u21 = React.useState(false)
    local u25 = React.useRef(nil)
    local v2 = tutils.fieldCount((useSelector(selectTryOnItems, tutils.deepEqual)))
    local useCallback = React.useCallback
    local v3 = {a1.onClearButtonActivated, u3, u7, u5}
    local v4 = useCallback(
        function()
            -- Line: 51
            -- upvalues: a1 (val), u7 (val), u3 (val), AvatarScreen (upval), u5 (val), ClearTryOns (upval)
            if a1.onClearButtonActivated then
                a1.onClearButtonActivated()
            end

            if u7.shouldShowClearAllItemsPrompt() then
                u3.navigate(
                    AvatarScreen.ClearAllItemsOnAvatarPrompt,
                    {
                        onConfirm = function(a1) -- Line: 58; upvalues: u5 (upval), ClearTryOns (upval), u7 (upval)
                            u5(ClearTryOns())

                            if a1 then
                                u7.hideClearAllItemsPrompt()
                            end
                        end,
                    }
                )
                return
            end

            u5(ClearTryOns())
        end,
        v3
    )
    local useCallback_2 = React.useCallback
    local v5 = {a1.onCheckoutButtonActivated, u21, u3, u7}
    local v6 = useCallback_2(
        function() -- Line: 72; upvalues: u3 (val), a1 (val), u7 (val), u25 (val), u21 (val)
            u3.navigate("Checkout")

            if a1.onCheckoutButtonActivated then
                a1.onCheckoutButtonActivated()
            end

            u7.setSeenTooltipOnCheckoutButton()

            if u25.current then
                task.cancel(u25.current)
            end

            u21(false)
        end,
        v5
    )
    v3 = React.useCallback(
        function() -- Line: 88; upvalues: u7 (val), u25 (val), u21 (val)
            u7.setSeenTooltipOnCheckoutButton()

            if u25.current then
                task.cancel(u25.current)
            end

            u21(false)
        end,
        {}
    )
    local v7 = {u7}
    local u66 = React.useCallback(
        function() -- Line: 97; upvalues: u43 (upval), u21 (val), u49 (upval), u7 (val)
            return task.delay(
                u43 / 1000,
                function() -- Line: 98; upvalues: u21 (upval), u49 (upval), u7 (upval)
                    u21(true)

                    task.delay(
                        u49 / 1000,
                        function() -- Line: 101; upvalues: u7 (upval), u21 (upval)
                            u7.setSeenTooltipOnCheckoutButton()
                            u21(false)
                        end
                    )
                end
            )
        end,
        v7
    )
    local v8 = {u7, opaque, routeName, u9}

    React.useEffect(
        function()
            -- Line: 109
            -- upvalues: u7 (val), u9 (val), opaque (val), AvatarScreen (upval), routeName (val), u25 (val), u66 (val)
            if u7.shouldShowTooltipOnCheckoutButton() and u9.isVisible then
                if opaque == AvatarScreen.Catalog then
                    if routeName == opaque then
                        u25.current = u66()
                    end
                elseif opaque == AvatarScreen.CatalogSearch and routeName == opaque then
                    u25.current = u66()
                end
            end
        end,
        v8
    )

    local useEffect_2 = React.useEffect
    v8 = {a1.Visible, u21, u9, routeName, opaque}

    useEffect_2(
        function() -- Line: 130; upvalues: a1 (val), routeName (val), opaque (val), u9 (val), u21 (val)
            if not a1.Visible or routeName ~= opaque or not u9.isVisible then
                u21(false)
            end
        end,
        v8
    )

    return {
        onCheckoutButtonActivated = v6,
        onClearButtonActivated = v4,
        itemCount = v2,
        ref = a2,
        Visible = a1.Visible,
        showCheckoutButtonTooltip = v1,
        onTooltipButtonActivated = v3,
        onAbsoluteSizeChanged = a1.onAbsoluteSizeChanged,
        footerVisibilityBinding = if not FFlagStackedBottomNavMarketplaceCTA then nil else a1.footerVisibilityBinding,
    }
end