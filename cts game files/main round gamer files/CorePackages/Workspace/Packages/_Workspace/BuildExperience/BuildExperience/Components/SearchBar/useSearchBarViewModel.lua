-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.SearchBar.useSearchBarViewModel
-- Decompile time: 3.52 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
require(Parent.Foundation)

local React = require(Parent.React)
require(script.Parent.SearchBarView)

return function(a1) -- Line: 24; upvalues: React (val); types: a1: table
    local clear = a1.clear
    local onDismiss = a1.onDismiss
    local setQuery = a1.setQuery
    local onFocusGained = a1.onFocusGained
    local onFocusLost = a1.onFocusLost
    local shouldFocus = a1.shouldFocus
    local u10 = React.useRef(nil)
    local u14 = React.useRef(false)
    local v1 = {shouldFocus}

    React.useEffect(
        function() -- Line: 37; upvalues: shouldFocus (val), u10 (val)
            if shouldFocus and u10.current then
                u10.current.focus()
            end
        end,
        v1
    )

    v1 = {onFocusGained}
    local v2 = React.useCallback(
        function() -- Line: 43; upvalues: u14 (val), onFocusGained (val)
            u14.current = true

            if onFocusGained then
                onFocusGained()
            end
        end,
        v1
    )
    local v3 = {onFocusLost}
    local v4 = React.useCallback(
        function(a1) -- Line: 50; upvalues: u14 (val), onFocusLost (val); types: a1: userdata?
            u14.current = false

            if onFocusLost then
                onFocusLost(a1)
            end
        end,
        v3
    )
    local v5 = {clear, onDismiss, setQuery}

    return {
        LayoutOrder = a1.LayoutOrder,
        onChanged = React.useCallback(
            function(a1)
                -- Line: 57
                -- upvalues: clear (val), u14 (val), onDismiss (val), setQuery (val)
                -- types: a1: string
                if a1 ~= "" then
                    setQuery(a1)
                    return
                end

                clear()

                if not u14.current and onDismiss then
                    onDismiss()
                end
            end,
            v5
        ),
        onFocusGained = v2,
        onFocusLost = v4,
        placeholder = a1.placeholder,
        query = a1.query,
        textInputRef = u10,
    }
end