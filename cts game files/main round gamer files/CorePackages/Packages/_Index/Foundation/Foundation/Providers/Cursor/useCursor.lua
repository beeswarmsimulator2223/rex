-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.Cursor.useCursor
-- Decompile time: 2.41 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Dash = require(Parent.Dash)
local React = require(Parent.React)
local ColorNamespace = require(Foundation.Enums.ColorNamespace)
local CursorContext = require(script.Parent.CursorContext)
local KeyUtilities = require(script.Parent.KeyUtilities)
local PresentationContext = require(Foundation.Providers.Style.PresentationContext)

require(Foundation.Components.Types)

local useTokens = require(Foundation.Providers.Style.useTokens)
local usePresentationContext = PresentationContext.usePresentationContext

return function(a1)
    -- Line: 17
    -- upvalues: useTokens (val), usePresentationContext (val), ColorNamespace (val), React (val), CursorContext (val)
    -- upvalues: KeyUtilities (val), Dash (val)
    local u2 = useTokens()
    local v1 = usePresentationContext()
    local colorNamespace = if not v1.colorNamespace then
        ColorNamespace.Color
    else
        v1.colorNamespace
    local v2 = React.useContext(CursorContext)
    local refCache = v2.refCache
    local setMountedCursors = v2.setMountedCursors
    local v3 = {a1, u2, colorNamespace}
    local u25 = React.useMemo(
        function() -- Line: 28; upvalues: a1 (val), KeyUtilities (upval), u2 (val), colorNamespace (val)
            if typeof(a1) == "table" then
                return KeyUtilities.encodeKey(u2, a1.radius, a1.offset, a1.borderWidth, colorNamespace)
            end

            if a1 == nil then
                return KeyUtilities.encodeKey(u2, nil, nil, nil, colorNamespace)
            end

            return KeyUtilities.encodeCursorTypeKey(a1, colorNamespace)
        end,
        v3
    )
    local v4 = {u25}

    React.useEffect(
        function() -- Line: 44; upvalues: setMountedCursors (val), u25 (val), Dash (upval)
            setMountedCursors(function(a1) -- Line: 45; upvalues: u25 (upval), Dash (upval)
                if a1[u25] == nil then
                    return Dash.join(
                        a1,
                        {[u25] = true}
                    )
                end

                return a1
            end)
        end,
        v4
    )

    return refCache[u25]
end