-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.Checkout.useCheckoutRowItemCardViewModel
-- Decompile time: 4.65 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)

require(AvatarExperienceCatalog.Stores.createAXShoppingCartStore)

local useTimedOptionsFtux = require(AvatarExperienceCatalog.Hooks.useTimedOptionsFtux)
local FFlagAXMISWithBlackbird = SharedFlags.FFlagAXMISWithBlackbird
local FFlagAXDurables2Option = (require(Parent.AvatarExperienceFlags)).FFlagAXDurables2Option
local u30 = game:DefineFastInt("2OptionOfferPillTooltipTimeout", 5)

return function(a1)
    -- Line: 19
    -- upvalues: React (val), FFlagAXMISWithBlackbird (val), FFlagAXDurables2Option (val), useTimedOptionsFtux (val)
    -- upvalues: u30 (val)
    local v1, u5 = React.useState(function() -- Line: 20; upvalues: a1 (val)
        if a1.timedOptions then
            for i, j in a1.timedOptions do
                if j.selected then
                    return j.price
                end
            end
        end

        return nil
    end)
    local useEffect = React.useEffect
    local v2 = {
        a1.selectedTimedOptionIndexInReducer,
        if not FFlagAXMISWithBlackbird then nil else a1.timedOptions,
    }

    useEffect(
        function() -- Line: 32; upvalues: a1 (val), u5 (val), FFlagAXMISWithBlackbird (upval)
            if a1.selectedTimedOptionIndexInReducer ~= nil then
                local timedOptions = a1.timedOptions
                    and a1.timedOptions[a1.selectedTimedOptionIndexInReducer]

                if not timedOptions then
                    return
                end

                u5(timedOptions.price)

                return
            end

            if FFlagAXMISWithBlackbird and a1.timedOptions then
                for i, j in a1.timedOptions do
                    if j.selected then
                        u5(j.price)
                        return
                    end
                end
            end
        end,
        v2
    )

    local u31 = nil

    if FFlagAXDurables2Option then
        local u24 = useTimedOptionsFtux()
        local v3, v4 = React.useState(u24.shouldShow2OptionOfferPillTooltip())
        u31 = v3
        local u32 = v4
        local v5 = {u31, u32, u24}

        React.useEffect(
            function() -- Line: 60; upvalues: u31 (ref), u30 (upval), u32 (ref), u24 (val)
                local u5 = if not u31 then
                    nil
                else
                    task.delay(
                        u30,
                        function() -- Line: 62; upvalues: u32 (upval), u24 (upval)
                            u32(false)
                            u24.hide2OptionOfferPillTooltip()
                        end
                    )
                return function() -- Line: 68; upvalues: u5 (val)
                    if u5 then
                        task.cancel(u5)
                    end
                end
            end,
            v5
        )
    end

    return {
        selectedTimedOptionPrice = v1,
        setSelectedTimedOptionPrice = u5,
        showOfferPillTooltip = if not FFlagAXDurables2Option then nil else u31,
    }
end