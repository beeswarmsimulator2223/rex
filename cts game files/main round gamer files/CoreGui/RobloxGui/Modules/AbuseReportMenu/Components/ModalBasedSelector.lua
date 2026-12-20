-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.Components.ModalBasedSelector
-- Decompile time: 3.20 ms

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local CorePackages = game:GetService("CorePackages")
local Foundation = require(CorePackages.Packages.Foundation)
local React = require(CorePackages.Packages.React)
local Icon = Foundation.Icon
local Text = Foundation.Text
local View = Foundation.View
local ModalBasedSelectorDialogController = require(AbuseReportMenu.Components.ModalBasedSelectorDialogController)
local FFlagHideShortcutsOnReportDropdown = require(AbuseReportMenu.Flags.FFlagHideShortcutsOnReportDropdown)

return function(a1)
    -- Line: 23
    -- upvalues: FFlagHideShortcutsOnReportDropdown (val), React (val), ModalBasedSelectorDialogController (val)
    -- upvalues: View (val), Text (val), Icon (val)
    local v1
    local u9 = nil

    if FFlagHideShortcutsOnReportDropdown then
        local useCallback = React.useCallback
        v1 = {a1.onMenuOpenChange}
        u9 = useCallback(
            function() -- Line: 26; upvalues: a1 (val)
                a1.onMenuOpenChange(true)
            end,
            v1
        )
    end

    local useCallback_2 = React.useCallback
    v1 = {a1.onMenuOpenChange}
    local u16 = useCallback_2(
        function()
            -- Line: 31
            -- upvalues: ModalBasedSelectorDialogController (upval), FFlagHideShortcutsOnReportDropdown (upval)
            -- upvalues: a1 (val)
            ModalBasedSelectorDialogController.unmountModalSelector()

            if FFlagHideShortcutsOnReportDropdown then
                a1.onMenuOpenChange(false)
            end
        end,
        v1
    )
    local createElement = React.createElement
    local v2 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, a1.selectorHeight)}
    local v3 = {}
    local createElement_2 = React.createElement
    local v4 = {
        tag = "size-full stroke-thicker stroke-emphasis radius-medium",
        onActivated = function() -- Line: 44; upvalues: ModalBasedSelectorDialogController (upval), a1 (val), u16 (val), u9 (ref)
            ModalBasedSelectorDialogController.mountModalSelector(a1.viewportHeight, a1.viewportWidth, a1.selections, a1.onSelect, u16, u9)
        end,
    }
    local v5 = {}
    local createElement_3 = React.createElement
    local v6 = {tag = "size-full anchor-center-center position-center-center"}
    local selectedValue = a1.selectedValue or a1.placeholderText
    v6.Text = selectedValue
    v6.TextTruncate = Enum.TextTruncate.AtEnd
    v5.Text = createElement_3(Text, v6)
    v5.Icon = React.createElement(
        Icon,
        {
            name = "icons/actions/truncationExpand",
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, 0, 0, 0),
        }
    )
    v3.ControlButton = createElement_2(View, v4, v5)

    return (createElement("Frame", v2, v3))
end