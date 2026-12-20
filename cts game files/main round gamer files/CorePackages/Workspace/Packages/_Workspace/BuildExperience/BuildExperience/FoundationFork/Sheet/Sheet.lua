-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.FoundationFork.Sheet.Sheet
-- Decompile time: 11.03 ms

local Foundation = game:GetService("CorePackages").Packages._Index.Foundation.Foundation
local Parent = Foundation.Parent
local React = require(Parent.React)
local ReactUtils = require(Parent.ReactUtils)
local BottomSheet = require(script.Parent.BottomSheet)
local CenterSheet = require(script.Parent.CenterSheet)
local SideSheet = require(script.Parent.SideSheet)
local useScreen = require(Foundation.Providers.Overlay.useScreen)
local GuiService = require(Foundation.Utility.Wrappers).Services.GuiService

require(Foundation.Enums.DialogSize)

local withDefaults = require(Foundation.Utility.withDefaults)
require(script.Parent.Types)

local u55 = {testId = "--foundation-sheet"}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 23
        -- upvalues: withDefaults (val), u55 (val), React (val), useScreen (val), GuiService (val), ReactUtils (val)
        -- upvalues: BottomSheet (val), CenterSheet (val), SideSheet (val)
        local u5 = withDefaults(a1, u55)
        local u13, u14 = React.useState(if u5.isOpen ~= nil then u5.isOpen else true)
        local u18 = React.useRef(nil)
        local u20 = useScreen()
        local v1, u35 = React.useState(if not u20 then true else u20.AbsoluteSize.Y < u20.AbsoluteSize.X)
        local v2, u41 = React.useState(GuiService.ViewportDisplaySize)

        React.useImperativeHandle(
            u5.sheetRef,
            function() -- Line: 33; upvalues: u18 (val)
                return u18.current
            end,
            {}
        )

        local useEffect = React.useEffect
        local v3 = {u5.isOpen}

        useEffect(
            function() -- Line: 37; upvalues: u5 (val), u18 (val), u14 (val)
                if u5.isOpen == false and u18.current then
                    u18.current.close()
                    return
                end

                if u5.isOpen then
                    u14(true)
                end
            end,
            v3
        )

        v3 = {u13}
        React.useEffect(
            function() -- Line: 45; upvalues: u13 (val), u5 (val), u14 (val)
                if not u13 and u5.isOpen then
                    u14(true)
                end
            end,
            v3
        )

        ReactUtils.useEventConnection(
            GuiService:GetPropertyChangedSignal("ViewportDisplaySize"),
            function() -- Line: 51; upvalues: u41 (val), GuiService (upval)
                u41(GuiService.ViewportDisplaySize)
            end,
            {}
        )

        v3 = {u20}
        React.useLayoutEffect(
            function() -- Line: 55; upvalues: u20 (val), u35 (val)
                local u23 = nil

                if u20 then
                    local v1 = u35
                    local X = u20.AbsoluteSize.X

                    v1(u20.AbsoluteSize.Y < X)

                    u23 = (u20:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                        -- Line: 59
                        -- upvalues: u35 (upval), u20 (upval)
                        local v1 = u35
                        local X = u20.AbsoluteSize.X

                        v1(u20.AbsoluteSize.Y < X)
                    end)
                end

                return function() -- Line: 64; upvalues: u23 (ref)
                    if u23 then
                        u23:Disconnect()
                    end
                end
            end,
            v3
        )

        if not u13 then
            return nil
        end

        local v4 = table.clone(u5)
        v4.isOpen = nil
        v4.ref = a2
        v4.sheetRef = u18
        v4.displaySize = v2

        function v4.onClose() -- Line: 80; upvalues: u5 (val), u14 (val)
            if u5.onClose then
                u5.onClose()
            end

            u14(false)
        end

        if v2 == Enum.DisplaySize.Small and not v1 then
            return React.createElement(BottomSheet, v4)
        end

        if u5.preferCenterSheet then
            return React.createElement(CenterSheet, v4)
        end

        return React.createElement(SideSheet, v4)
    end)
)