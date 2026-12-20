-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon.Components.DropdownMenu.DropdownMenu
-- Decompile time: 8.23 ms

local Parent = script:FindFirstAncestor("SocialCommon").Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local InputHandlers = require(Parent.InputHandlers)

require(Parent.ReactFocusNavigation)

local Foundation = require(Parent.Foundation)
local Menu = Foundation.Menu
local InputSize = Foundation.Enums.InputSize
local PopoverSide = Foundation.Enums.PopoverSide
local PopoverAlign = Foundation.Enums.PopoverAlign
local u37 = UDim.new(0, 300)
local u38 = {}
u38[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u38[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack

return function(a1)
    -- Line: 44
    -- upvalues: React (val), FocusNavigationEventNameEnum (val), InputHandlers (val), useFocusRoot (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), u38 (val), Cryo (val), Menu (val), u37 (val)
    -- upvalues: InputSize (val), PopoverSide (val), PopoverAlign (val)
    -- types: a1: table
    local isOpen = a1.isOpen
    local onClose = a1.onClose
    local v1 = {onClose}
    local v2 = useFocusRoot({
        isAutoFocusRoot = true,
        surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
        isFocusable = isOpen,
        eventMap = u38,
        eventHandlers = React.useMemo(
            function()
                -- Line: 48
                -- upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), onClose (val)
                local v1 = {}
                v1[FocusNavigationEventNameEnum.NavigateBack] = {
                    handler = InputHandlers.onRelease(function(a1) -- Line: 51; upvalues: onClose (upval)
                        onClose()
                        a1:cancel()
                    end),
                }

                return v1
            end,
            v1
        ),
    })
    local useMemo_2 = React.useMemo
    local v3 = {a1.items, onClose}
    v1 = useMemo_2(
        function() -- Line: 68; upvalues: Cryo (upval), a1 (val), onClose (val)
            return Cryo.List.map(
                a1.items,
                function(a1) -- Line: 69; upvalues: Cryo (upval), onClose (upval)
                    local onActivated = a1.onActivated

                    if not onActivated then
                        return a1
                    end

                    return Cryo.Dictionary.join(
                        a1,
                        {
                            onActivated = function(a1) -- Line: 75; upvalues: onClose (upval), onActivated (val)
                                onClose()
                                onActivated(a1)
                            end,
                        }
                    )
                end
            )
        end,
        v3
    )

    if not isOpen then
        return nil
    end

    local createElement = React.createElement
    local v4 = {isOpen = a1.isOpen, anchorRef = a1.anchorRef}
    local width = a1.width or u37
    v4.width = width
    local size = a1.size or InputSize.Medium
    v4.size = size
    local side = a1.side or PopoverSide.Bottom
    v4.side = side
    local align = a1.align or PopoverAlign.End
    v4.align = align
    v4.onPressedOutside = onClose
    v4.onActivated = onClose
    v4.ref = v2
    v4.items = v1

    return createElement(Menu, v4)
end