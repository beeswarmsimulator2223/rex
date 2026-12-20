-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon.Components.SearchRow.useSearchFieldViewModel
-- Decompile time: 68.42 ms

local UserInputService = game:GetService("UserInputService")
local SocialCommon = script:FindFirstAncestor("SocialCommon")
local Parent = SocialCommon.Parent
local React = require(Parent.React)

require(Parent.Foundation)

local isTenFootInterface = require(Parent.AppCommonLib).isTenFootInterface
local FFlagAppChatSearchFieldReleaseFocusOnConsoleKeyboard = require(SocialCommon.Flags.FFlagAppChatSearchFieldReleaseFocusOnConsoleKeyboard)
local InputHandlers = require(Parent.InputHandlers)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local FocusNavigationEventNameEnum = (require(Parent.FocusNavigationUtils)).FocusNavigationEventNameEnum

require(script.Parent.SearchFieldView)

return function(a1)
    -- Line: 35
    -- upvalues: React (val), InputHandlers (val), ReactFocusNavigation (val), FocusNavigationEventNameEnum (val)
    -- upvalues: UserInputService (val), FFlagAppChatSearchFieldReleaseFocusOnConsoleKeyboard (val)
    -- upvalues: isTenFootInterface (val)
    -- types: a1: table
    local u4 = React.useRef(nil)
    local onExit = a1.onExit
    local onChanged = a1.onChanged
    local u10 = React.useRef(Enum.KeyCode.None)
    local u14 = React.useRef(false)
    local v1 = React.useCallback(
        function(a1) -- Line: 48; upvalues: u10 (val), u14 (val); types: a1: userdata?
            u10.current = if not a1 then Enum.KeyCode.None else a1.KeyCode
            u14.current = false
        end,
        {}
    )
    local v2 = React.useCallback(
        InputHandlers.onRelease(function(a1) -- Line: 60; upvalues: u10 (val), onExit (val)
            local current = u10.current
            local v1 = false

            if current ~= Enum.KeyCode.None then
                v1 = false

                if a1.eventData ~= nil then
                    v1 = a1.eventData.KeyCode == current
                end
            end

            if not v1 and onExit == nil then
                return
            end

            a1:cancel()

            if v1 then
                u10.current = Enum.KeyCode.None
                return
            end

            onExit()
        end),
        {onExit or false}
    )
    local u32 = React.useRef(nil)
    local v3 = ReactFocusNavigation.useEventHandler(FocusNavigationEventNameEnum.NavigateBack, v2, nil, u32)
    local u45 = React.useCallback(
        function() -- Line: 100; upvalues: UserInputService (upval), u32 (val)
            local FocusedTextBox = UserInputService:GetFocusedTextBox()
            local current = u32.current

            if FocusedTextBox and current and not FocusedTextBox:IsDescendantOf(current) then
                FocusedTextBox:ReleaseFocus()
                return true
            end

            return false
        end,
        {}
    )
    local v4 = {u45}

    React.useEffect(
        function() -- Line: 111; upvalues: UserInputService (upval), u32 (val), u45 (val), u4 (val)
            local u5 = UserInputService.InputBegan:Connect(function(a1)
                -- Line: 112
                -- upvalues: u32 (upval), UserInputService (upval), u45 (upval), u4 (upval)
                -- types: a1: userdata
                local current = u32.current
                local FocusedTextBox = UserInputService:GetFocusedTextBox()
                local v1 = true

                if a1.UserInputType ~= Enum.UserInputType.MouseButton1 then
                    v1 = a1.UserInputType == Enum.UserInputType.Touch
                end

                if v1 and current and FocusedTextBox and not FocusedTextBox:IsDescendantOf(current) then
                    local v2 = current:FindFirstAncestorWhichIsA("BasePlayerGui")

                    if not v2 then
                        return
                    end

                    for i, j in v2:GetGuiObjectsAtPosition(a1.Position.X, a1.Position.Y) do
                        if j.Active then
                            if j:IsDescendantOf(current) and u45() and u4.current then
                                u4.current.focus()
                            end

                            return
                        end
                    end
                end
            end)
            return function() -- Line: 134; upvalues: u5 (val)
                u5:Disconnect()
            end
        end,
        v4
    )

    local u54 = ReactFocusNavigation.useFocusGuiObject()
    local u59 = React.useContext(ReactFocusNavigation.FocusNavigationContext)
    local v5 = {u54, u59}
    local u66 = React.useCallback(
        function() -- Line: 149; upvalues: u32 (val), u59 (val), u54 (val)
            if u32.current and u59 and u59.focusedGuiObject:getValue() ~= nil then
                u54(u32.current)
            end
        end,
        v5
    )
    local v6 = {onChanged, u66}
    local v7 = React.useCallback(
        function(a1)
            -- Line: 170
            -- upvalues: u66 (val), FFlagAppChatSearchFieldReleaseFocusOnConsoleKeyboard (upval)
            -- upvalues: isTenFootInterface (upval), u14 (val), u4 (val), onChanged (val)
            -- types: a1: string
            if a1 == "" then
                u66()

                if not FFlagAppChatSearchFieldReleaseFocusOnConsoleKeyboard or not isTenFootInterface() then
                    u14.current = true

                    if u4.current then
                        u4.current.focus()
                    end
                end
            end

            onChanged(a1)
        end,
        v6
    )
    local onFocusGained = a1.onFocusGained
    local v8 = {onFocusGained}
    v6 = React.useCallback(
        function() -- Line: 188; upvalues: u14 (val), onFocusGained (val)
            if u14.current then
                u14.current = false
                return
            end

            if onFocusGained then
                onFocusGained()
            end
        end,
        v8
    )

    if FFlagAppChatSearchFieldReleaseFocusOnConsoleKeyboard and isTenFootInterface() then
        React.useEffect(
            function() -- Line: 201; upvalues: u32 (val)
                local current = u32.current

                if current == nil then
                    return
                end

                local TextBox = current:FindFirstChildWhichIsA("TextBox", true)

                if TextBox == nil then
                    return
                end

                local u11 = TextBox.ReturnPressedFromOnScreenKeyboard:Connect(function()
                    -- Line: 212
                    -- upvalues: TextBox (val)
                    TextBox:ReleaseFocus()
                end)

                return function() -- Line: 215; upvalues: u11 (val)
                    u11:Disconnect()
                end
            end,
            {}
        )
    end

    local u91 = a1.shouldAutoFocus or false
    local v9 = {u91, u66, u45}

    React.useEffect(
        function() -- Line: 222; upvalues: u91 (val), u66 (val), u45 (val), u4 (val)
            if u91 then
                u66()
                u45()

                if u4.current then
                    u4.current.focus()
                end
            end
        end,
        v9
    )

    return {
        text = a1.text,
        placeholder = a1.placeholder,
        onChanged = v7,
        onFocusGained = if not onFocusGained then nil else v6,
        onFocusLost = v1,
        inputRef = u4,
        containerRef = v3,
        testId = a1.testId,
        LayoutOrder = a1.LayoutOrder,
    }
end