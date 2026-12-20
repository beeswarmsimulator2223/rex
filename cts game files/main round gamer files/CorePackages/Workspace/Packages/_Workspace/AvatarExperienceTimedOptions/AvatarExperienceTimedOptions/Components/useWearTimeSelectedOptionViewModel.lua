-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceTimedOptions.AvatarExperienceTimedOptions.Components.useWearTimeSelectedOptionViewModel
-- Decompile time: 11.14 ms

local LocalizationService = game:GetService("LocalizationService")
local Parent = script:FindFirstAncestor("AvatarExperienceTimedOptions").Parent
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Localization_2 = require(Parent.Localization)
local Localization = require(Parent.RobloxAppLocales).Localization
local useLocalization = Localization_2.Hooks.useLocalization
local useTokens = Foundation.Hooks.useTokens

require(Parent.AvatarExperienceCommon)

local FFlagAXDurablesForMIS = AvatarExperienceFlags.FFlagAXDurablesForMIS

local function getPermanentPrice(a1) -- Line: 52
    for i, j in a1 do
        if j.days == 0 then
            return j.price
        end
    end

    return 0
end

return function(a1)
    -- Line: 62
    -- upvalues: useTokens (val), React (val), Localization (val), LocalizationService (val)
    -- upvalues: FFlagAXDurablesForMIS (val), useLocalization (val)
    -- types: a1: table
    local infinite, infinite_2, price, useCallback, useMemo_2, v1, v2, v3
    local v4 = useTokens()
    local v5 = React.useMemo(
        function() -- Line: 65; upvalues: Localization (upval), LocalizationService (upval)
            return Localization.new(LocalizationService.RobloxLocaleId)
        end,
        {}
    )
    local u11, u12 = React.useState(nil)
    local useEffect = React.useEffect
    local v6 = {
        a1.options,
        if not FFlagAXDurablesForMIS then nil else a1.selectedTimedOptionIndexInReducer,
    }

    useEffect(
        function() -- Line: 72; upvalues: FFlagAXDurablesForMIS (upval), a1 (val), u12 (val)
            if FFlagAXDurablesForMIS and a1.selectedTimedOptionIndexInReducer ~= nil then
                u12(a1.selectedTimedOptionIndexInReducer)
                return
            end

            for i, j in a1.options do
                if j.selected then
                    u12(i)
                    return
                end
            end
        end,
        v6
    )

    local v7 = if not u11 then nil else a1.options[u11]
    local days = if not v7 then 0 else v7.days
    v6 = useLocalization({
        infinite = "Feature.Durables.ItemDetails.WearTimeOptions.Button.Infinite",
        xDay = {"Feature.Durables.BottomBar.RentalDuration", num = days},
        xDays = {"Feature.Durables.BottomBar.RentalDurationPlural", num = days},
        xDayList = {"Feature.Durables.ItemDetails.WearTimeOptions.Button.XDay", num = days},
        xDaysList = {"Feature.Durables.ItemDetails.WearTimeOptions.Button.XDays", num = days},
    })
    local v8, u51 = React.useState(false)
    local v9 = React.useRef(nil)

    if not v7 then
        v1 = nil

        for i, j in a1.options, v1 do
            if j.days == 0 then
                price = j.price

                if days == 0 then
                    infinite = v6.infinite
                    infinite_2 = v6.infinite
                elseif days ~= 1 then
                    infinite = v6.xDays
                    infinite_2 = v6.xDaysList
                else
                    infinite = v6.xDay
                    infinite_2 = v6.xDayList
                end

                useCallback = React.useCallback
                v2 = {a1.onOptionActivated}
                v1 = useCallback(
                    function(a1_2) -- Line: 113; upvalues: u12 (val), a1 (val), u51 (val); types: a1_2: number
                        u12(a1_2)

                        if a1.onOptionActivated then
                            a1.onOptionActivated(a1_2)
                        end

                        u51(false)
                    end,
                    v2
                )
                useMemo_2 = React.useMemo
                v3 = {a1.options, u11}

                return {
                    tokens = v4,
                    localization = v5,
                    selectedIndex = u11,
                    setSelectedIndex = u12,
                    selectedOption = v7,
                    days = days,
                    localizedText = v6,
                    isOpen = v8,
                    setIsOpen = u51,
                    anchorRef = v9,
                    price = price,
                    subLabelText = infinite,
                    listLabelText = infinite_2,
                    handleOptionActivated = v1,
                    updatedOptions = useMemo_2(
                        function() -- Line: 121; upvalues: a1 (val), u11 (val)
                            local v1
                            local v2 = {}
                            local v3 = nil
                            local v4 = nil

                            for i, j in a1.options, v3, v4 do
                                v1 = {
                                    days = j.days,
                                    price = j.price,
                                    selected = i == u11,
                                    discountInformation = j.discountInformation,
                                }
                                v2[i] = v1
                            end

                            return v2
                        end,
                        v3
                    ),
                    disableOptionSelection = a1.disableOptionSelection,
                }
            end
        end

        price = 0
    else
        price = v7.price
    end

    if days == 0 then
        infinite = v6.infinite
        infinite_2 = v6.infinite
    elseif days ~= 1 then
        infinite = v6.xDays
        infinite_2 = v6.xDaysList
    else
        infinite = v6.xDay
        infinite_2 = v6.xDayList
    end

    useCallback = React.useCallback
    v2 = {a1.onOptionActivated}
    v1 = useCallback(
        function(a1_2) -- Line: 113; upvalues: u12 (val), a1 (val), u51 (val); types: a1_2: number
            u12(a1_2)

            if a1.onOptionActivated then
                a1.onOptionActivated(a1_2)
            end

            u51(false)
        end,
        v2
    )
    useMemo_2 = React.useMemo
    v3 = {a1.options, u11}

    return {
        tokens = v4,
        localization = v5,
        selectedIndex = u11,
        setSelectedIndex = u12,
        selectedOption = v7,
        days = days,
        localizedText = v6,
        isOpen = v8,
        setIsOpen = u51,
        anchorRef = v9,
        price = price,
        subLabelText = infinite,
        listLabelText = infinite_2,
        handleOptionActivated = v1,
        updatedOptions = useMemo_2(
            function() -- Line: 121; upvalues: a1 (val), u11 (val)
                local v1
                local v2 = {}
                local v3 = nil
                local v4 = nil

                for i, j in a1.options, v3, v4 do
                    v1 = {
                        days = j.days,
                        price = j.price,
                        selected = i == u11,
                        discountInformation = j.discountInformation,
                    }
                    v2[i] = v1
                end

                return v2
            end,
            v3
        ),
        disableOptionSelection = a1.disableOptionSelection,
    }
end