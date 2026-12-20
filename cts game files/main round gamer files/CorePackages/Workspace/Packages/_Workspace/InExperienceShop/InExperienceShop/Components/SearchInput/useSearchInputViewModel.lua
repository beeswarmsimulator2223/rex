-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.SearchInput.useSearchInputViewModel
-- Decompile time: 6.31 ms

local Parent = (script:FindFirstAncestor("InExperienceShop")).Parent
local React = require(Parent.React)

require(script.Parent.SearchInputView)

return function(a1) -- Line: 17; upvalues: React (val); types: a1: table
    local u4 = React.useRef(nil)
    local u8 = React.useRef(false)

    React.useEffect(
        function() -- Line: 21; upvalues: u4 (val)
            if u4.current then
                u4.current:CaptureFocus()
            end
        end,
        {}
    )

    local u17 = React.useRef(a1.onTextChanged)
    u17.current = a1.onTextChanged
    local v1 = React.useCallback(
        function(a1) -- Line: 33; upvalues: u8 (val), u17 (val); types: a1: userdata
            if not u8.current then
                u17.current(a1.Text)
            end
        end,
        {}
    )
    local useCallback_2 = React.useCallback
    local v2 = {a1.onSearchSubmit}
    local v3 = useCallback_2(
        function(a1_2, a2) -- Line: 39; upvalues: a1 (val); types: a1_2: userdata, a2: boolean
            if a2 then
                a1.onSearchSubmit(a1_2.Text or "")
            end
        end,
        v2
    )
    local useCallback_3 = React.useCallback
    local v4 = {a1.onBack}
    local v5 = useCallback_3(
        function() -- Line: 45; upvalues: u8 (val), u4 (val), a1 (val)
            u8.current = true

            if u4.current then
                u4.current:ReleaseFocus()
            end

            task.defer(a1.onBack)
        end,
        v4
    )
    local useCallback_4 = React.useCallback
    local v6 = {a1.onTextChanged}

    return {
        onBack = v5,
        onClear = useCallback_4(
            function() -- Line: 55; upvalues: a1 (val), u4 (val)
                a1.onTextChanged("")

                if u4.current then
                    u4.current:CaptureFocus()
                end
            end,
            v6
        ),
        onTextChanged = v1,
        onFocusLost = v3,
        text = a1.text,
        textBoxRef = u4,
    }
end