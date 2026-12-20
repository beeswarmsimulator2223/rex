-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserSearch.UserSearch.Components.UserSearchHeaderBar.UserSearchHeaderInput
-- Decompile time: 4.09 ms

local Parent = script:FindFirstAncestor("UserSearch").Parent
local React = require(Parent.React)
local UserSearchBar = (require(Parent.SocialCommon)).Components.UserSearchBar.UserSearchBar

return function(a1) -- Line: 18; upvalues: React (val), UserSearchBar (val); types: a1: table
    local initialInputText = a1.initialInputText
    local searchPlaceholderText = a1.searchPlaceholderText
    local cancelText = a1.cancelText
    local onCancel = a1.onCancel
    local onSubmit = a1.onSubmit
    local captureFocusOnMount = a1.captureFocusOnMount
    local u10 = React.useRef("")
    local u14 = React.useRef("")
    local v1 = React.useCallback(
        function(a1) -- Line: 30; upvalues: u14 (val), u10 (val); types: a1: string
            u14.current = u10.current
            u10.current = a1
        end,
        {}
    )
    local v2 = {onSubmit}
    local u25 = React.useCallback(
        function() -- Line: 35; upvalues: u10 (val), u14 (val), onSubmit (val)
            if u10.current ~= u14.current then
                u14.current = u10.current
                onSubmit(u10.current)
            end
        end,
        v2
    )

    return React.createElement(
        "Frame",
        {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
        {
            maxSize = React.createElement(
                "UISizeConstraint",
                {MaxSize = Vector2.new(400, (1 / 0))}
            ),
            userSearchBar = React.createElement(
                UserSearchBar,
                {
                    initialInputText = initialInputText,
                    cancelText = cancelText,
                    searchPlaceholderText = searchPlaceholderText,
                    captureFocusOnMount = captureFocusOnMount,
                    cancelCallback = onCancel,
                    textChangedCallback = v1,
                    focusChangedCallback = React.useCallback(
                        function(a1, a2) -- Line: 42; upvalues: u25 (val)
                            if a1 == false and a2 then
                                u25()
                            end
                        end,
                        {u25}
                    ),
                    returnPressedFromOnScreenKeyboardCallback = React.useCallback(
                        function() -- Line: 48; upvalues: u25 (val)
                            u25()
                        end,
                        {u25}
                    ),
                }
            ),
        }
    )
end