-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.Overlay.useKeyboardAwareSize
-- Decompile time: 2.88 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Wrappers = require(Foundation.Utility.Wrappers)
local GuiService = Wrappers.Services.GuiService
local UserInputService = Wrappers.Services.UserInputService
local React = require(Parent.React)

return function(a1)
    -- Line: 11
    -- upvalues: React (val), UserInputService (val), GuiService (val)
    -- types: a1: userdata?
    local u7, u8 = React.useBinding(UDim2.fromScale(1, 1))
    local v1 = {a1}

    React.useLayoutEffect(
        function() -- Line: 14; upvalues: a1 (val), UserInputService (upval), u8 (val), GuiService (upval), u7 (val)
            if not a1 then
                return
            end

            local function updateSafeAreaSize()
                -- Line: 19
                -- upvalues: UserInputService (upval), u8 (upval), GuiService (upval), a1 (upval), u7 (upval)
                if not UserInputService.OnScreenKeyboardVisible then
                    u8(UDim2.fromScale(1, 1))
                    return
                end

                local GuiInset = GuiService:GetGuiInset()
                local v1 = UserInputService.OnScreenKeyboardPosition.Y - GuiInset.Y
                local AbsoluteSize = a1.AbsoluteSize
                local v2 = UDim2.new(1, 0, 1, -(a1.AbsolutePosition.Y + AbsoluteSize.Y - v1))

                if u7:getValue() ~= v2 then
                    u8(v2)
                end
            end

            updateSafeAreaSize()

            local u12 = (UserInputService:GetPropertyChangedSignal("OnScreenKeyboardVisible")):Connect(updateSafeAreaSize)
            local u21 = (UserInputService:GetPropertyChangedSignal("OnScreenKeyboardPosition")):Connect(updateSafeAreaSize)
            local u30 = (a1:GetPropertyChangedSignal("AbsoluteSize")):Connect(updateSafeAreaSize)

            return function() -- Line: 48; upvalues: u12 (val), u21 (val), u30 (val)
                u12:Disconnect()
                u21:Disconnect()
                u30:Disconnect()
            end
        end,
        v1
    )

    return u7
end