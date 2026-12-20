-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Common.ReasonDropdown
-- Decompile time: 3.04 ms

local Parent = script:FindFirstAncestor("GenericAbuseReporting").Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local useLocalization = (require(Parent.Localization)).Hooks.useLocalization
local DropdownMenu = UIBlox.App.Menu.DropdownMenu

return function(a1)
    -- Line: 30
    -- upvalues: React (val), Cryo (val), useLocalization (val), DropdownMenu (val)
    -- types: a1: table
    local useMemo = React.useMemo
    local v1 = {a1.options}
    local v2 = useMemo(
        function() -- Line: 31; upvalues: Cryo (upval), a1 (val)
            return Cryo.Dictionary.union(
                Cryo.Dictionary.map(
                    a1.options,
                    function(a1) -- Line: 32
                        return a1.localizationKey, a1.value
                    end
                ),
                {ChooseOne = "Feature.ReportAbuse.Label.ChooseOne"}
            )
        end,
        v1
    )
    local useMemo_2 = React.useMemo
    local v3 = {a1.options}
    local v4 = useMemo_2(
        function() -- Line: 41; upvalues: Cryo (upval), a1 (val)
            return (Cryo.Dictionary.map(
                a1.options,
                function(a1) -- Line: 42
                    return a1.descriptionLocalizationKey, a1.value
                end
            ))
        end,
        v3
    )
    local u15 = useLocalization(v2)
    local u18 = useLocalization(v4)

    return React.createElement(
        DropdownMenu,
        {
            showDropShadow = true,
            dropdownMenuListPositionFixed = true,
            placeholder = u15.ChooseOne,
            onChange = React.useCallback(
                function(a1_2) -- Line: 60; upvalues: a1 (val), u18 (val)
                    a1.setDropdownError(false)
                    a1.onSelectedAbuseType(a1_2)

                    if a1.setDescription then
                        a1.setDescription(u18[a1_2] or "")
                    end
                end,
                {a1.setDropdownError, a1.onSelectedAbuseType}
            ),
            screenSize = a1.screenSize,
            height = UDim.new(0, a1.menuItemHeight),
            fixedListHeight = math.min(a1.menuItemHeight * #a1.options, a1.maxHeight),
            errorState = a1.isDropdownError,
            cellDatas = React.useMemo(
                function() -- Line: 51; upvalues: Cryo (upval), a1 (val), u15 (val)
                    return Cryo.List.map(
                        a1.options,
                        function(a1) -- Line: 52; upvalues: u15 (upval)
                            return {text = u15[a1.value] or "", key = a1.value}
                        end
                    )
                end,
                {a1.options, u15}
            ),
            defaultKey = a1.reportCategoryDefaultKey,
            isDisabled = a1.isDisabled,
        }
    )
end