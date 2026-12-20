-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.MenuConfigs.getMenuItemsFromConfigs
-- Decompile time: 7.68 ms

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local CorePackages = game:GetService("CorePackages")
local Foundation = require(CorePackages.Packages.Foundation)
local React = require(CorePackages.Packages.React)
local useLocalization = require(CorePackages.Workspace.Packages.Localization).Hooks.useLocalization
local DropdownReportMenuItem = require(AbuseReportMenu.Components.MenuItems.DropdownReportMenuItem)
local ButtonReportMenuItem = require(AbuseReportMenu.Components.MenuItems.ButtonReportMenuItem)
local FreeCommentsMenuItem = require(AbuseReportMenu.Components.MenuItems.FreeCommentsMenuItem)
local ModalBasedSelectorMenuItem = require(AbuseReportMenu.Components.MenuItems.ModalBasedSelectorMenuItem)

require(AbuseReportMenu.Components.Types)

local Constants = require(AbuseReportMenu.Components.Constants)
local ButtonVariant = Foundation.Enums.ButtonVariant
local FFlagHideShortcutsOnReportDropdown = require(AbuseReportMenu.Flags.FFlagHideShortcutsOnReportDropdown)
local FFlagReportFocusNavIEMButtons = require(AbuseReportMenu.Flags.FFlagReportFocusNavIEMButtons)

return function(a1, a2, a3, a4, a5)
    -- Line: 19
    -- upvalues: useLocalization (val), Constants (val), FFlagHideShortcutsOnReportDropdown (val), React (val)
    -- upvalues: FFlagReportFocusNavIEMButtons (val), FreeCommentsMenuItem (val), ButtonReportMenuItem (val)
    -- upvalues: Foundation (val), ButtonVariant (val), DropdownReportMenuItem (val), ModalBasedSelectorMenuItem (val)
    -- types: a4: table, a5: boolean
    local Button, SubEmphasis, componentName, componentType, createElement, createElement_2, createElement_3,
        createElement_4, createElement_5, fieldLabel, v1, v2, v3, v4, v5, v6
    local v7 = {}
    local v8 = useLocalization(Constants.localizationKeys)
    local v9 = nil

    if FFlagHideShortcutsOnReportDropdown then
        local useCallback = React.useCallback
        local v10 = {a3.onDropdownMenuOpenChange}
        v9 = useCallback(
            function(a1) -- Line: 31; upvalues: a3 (val)
                if a3.onDropdownMenuOpenChange then
                    a3.onDropdownMenuOpenChange(a1)
                end
            end,
            v10
        )
    end

    local u460 = if not FFlagReportFocusNavIEMButtons then nil else React.useRef(nil)

    if FFlagReportFocusNavIEMButtons then
        local useEffect = React.useEffect
        v1 = {u460, a3.setLastSelectableObjects}

        useEffect(
            function() -- Line: 42; upvalues: a3 (val), u460 (val)
                if a3.setLastSelectableObjects and u460.current then
                    a3.setLastSelectableObjects({u460.current})
                end
            end,
            v1
        )
    end

    if FFlagReportFocusNavIEMButtons then
        for i, j in a4 do
            if j.getIsVisible(a1) then
                table.insert(
                    {},
                    j
                )
            end
        end
    end

    v1 = nil
    local v11 = nil
    local v12 = a5

    for k, n in a4, v1, v11 do
        if FFlagReportFocusNavIEMButtons or n.getIsVisible(a1) then
            componentType = n.componentType
            componentName = n.componentName

            if componentType ~= "generic" then
                if componentType == "freeComments" then
                    createElement = React.createElement
                    v3 = {
                        layoutOrder = k,
                        comment = a1.comment,
                        placeholderText = v8.ReportCommentPlaceholder,
                        menuContainerWidth = a3.menuWidth,
                        isSmallPortraitViewport = v12,
                        onUpdate = function(a1_2) -- Line: 72; upvalues: n (val), a1 (val), a2 (val), a3 (val)
                            n.onUpdate(a1_2, a1, a2, a3)
                        end,
                    }
                    v3.ref = if not FFlagReportFocusNavIEMButtons then
                        nil
                    else
                        if k ~= #v6 then nil else u460
                    v7[componentName] = (createElement(FreeCommentsMenuItem, v3))
                elseif componentType == "button" then
                    v2 = n.getIconSrc(a3)
                    createElement_2 = React.createElement
                    v4 = {}
                    fieldLabel = if n.fieldLabel ~= "" then
                        v8[n.fieldLabel]
                    else
                        n.fieldLabel
                    v4.label = fieldLabel
                    createElement_3 = React.createElement
                    Button = Foundation.Button
                    v5 = {}
                    SubEmphasis = if n.variant ~= "primary" then
                        ButtonVariant.Subtle
                    else
                        ButtonVariant.SubEmphasis
                    v5.variant = SubEmphasis
                    v5.text = v8[n.getButtonLabel(a3)]
                    v5.icon = if v2 == "" then nil else v2
                    v5.width = UDim.new(1, 0)
                    v5.isDisabled = if n.getIsDisabled == nil then
                        false
                    else
                        n.getIsDisabled(a1, a3)

                    function v5.onActivated() -- Line: 93; upvalues: n (val), a1 (val), a2 (val), a3 (val)
                        n.onClick(a1, a2, a3)
                    end

                    v5.ref = if not FFlagReportFocusNavIEMButtons then
                        nil
                    else
                        if k ~= #v6 then nil else u460
                    v4.button = createElement_3(Button, v5)
                    v4.menuContainerWidth = a3.menuWidth
                    v4.layoutOrder = k
                    v4.isSmallPortraitViewport = v12
                    v7[componentName] = (createElement_2(ButtonReportMenuItem, v4))
                elseif componentType == "dropdown" then
                    createElement_4 = React.createElement
                    v3 = {
                        label = v8[n.fieldLabel],
                        placeholderText = v8.ChooseOne,
                        layoutOrder = k,
                        onSelect = function(a1_2) -- Line: 109; upvalues: n (val), a1 (val), a2 (val), a3 (val)
                            n.onUpdateSelectedOption(a1_2, a1, a2, a3)
                        end,
                        onMenuOpenChange = v9,
                        menuContainerWidth = a3.menuWidth,
                        readonlyValue = v8[n.readonlyValue],
                        selections = n.getMenuItems(a1),
                        isSmallPortraitViewport = v12,
                    }
                    v3.minHeight = if not v12 then Constants.MenuItemHeight else 0
                    v3.ref = if not FFlagReportFocusNavIEMButtons then
                        nil
                    else
                        if k ~= #v6 then nil else u460
                    v7[componentName] = (createElement_4(DropdownReportMenuItem, v3))
                elseif componentType == "modalSelector" then
                    createElement_5 = React.createElement
                    v3 = {
                        label = v8[n.fieldLabel],
                        layoutOrder = k,
                        onSelect = function(a1_2, a2_2, a3_2) -- Line: 126; upvalues: n (val), a1 (val), a2 (val), a3 (val)
                            n.onUpdateSelectedOption(
                                {label = a1_2, subLabel = a2_2, identifier = a3_2},
                                a1,
                                a2,
                                a3
                            )
                        end,
                        onMenuOpenChange = v9,
                        menuContainerWidth = a3.menuWidth,
                        selectorHeight = Constants.MenuItemHeight,
                    }
                    v3.selectedValue = if not n.getSelectedValue then
                        nil
                    else
                        v8[n.getSelectedValue(a1)] or n.getSelectedValue(a1) or nil
                    v3.selections = n.getMenuItems(a1, v8)
                    v3.viewportHeight = a3.viewportDimension.height
                    v3.viewportWidth = a3.viewportDimension.width
                    v3.isSmallPortraitViewport = v12
                    v3.placeholderText = v8.ChooseOne
                    v3.ref = if not FFlagReportFocusNavIEMButtons then
                        nil
                    else
                        if k ~= #v6 then nil else u460
                    v7[componentName] = (createElement_5(ModalBasedSelectorMenuItem, v3))
                end
            end
        end
    end

    return v7
end