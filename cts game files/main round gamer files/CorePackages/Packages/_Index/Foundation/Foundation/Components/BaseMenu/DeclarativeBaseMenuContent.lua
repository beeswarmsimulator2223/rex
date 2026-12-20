-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.BaseMenu.DeclarativeBaseMenuContent
-- Decompile time: 4.69 ms

local DeclarativeBaseMenuContent
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Dash = require(Parent.Dash)
local React = require(Parent.React)

require(Foundation.Components.Types)

local BaseMenuGroup = require(script.Parent.BaseMenuGroup)
local BaseMenuItem = require(script.Parent.BaseMenuItem)

function DeclarativeBaseMenuContent(a1)
    -- Line: 54
    -- upvalues: React (val), Dash (val), BaseMenuGroup (val), BaseMenuItem (val), DeclarativeBaseMenuContent (val)
    -- types: a1: table
    local v1, v2, v3
    local useMemo = React.useMemo
    local v4 = {a1.items}
    local v5 = useMemo(
        function() -- Line: 55; upvalues: Dash (upval), a1 (val)
            local v1 = Dash.get(
                a1.items,
                {1, "items"}
            )
            local v2 = Dash.get(
                a1.items,
                {1, "id"}
            )

            if v1 and not v2 then
                return a1.items
            end

            return {{items = a1.items}}
        end,
        v4
    )
    local u64 = {}
    local u56 = false
    local v6 = nil
    local v7 = nil

    for i, j in v5, v6, v7 do
        v3 = false
        v1 = nil
        v2 = nil

        for k, n in j.items, v1, v2 do
            if not v3 then
                if n.leading ~= nil or n.icon ~= nil then
                    v3 = true
                end
            end

            if not u56 and n.isChecked == true then
                u56 = true
            end
        end

        u64[i] = v3
    end

    return (React.createElement(
        React.Fragment,
        nil,
        (Dash.map(
            v5,
            function(a1, a2)
                -- Line: 85
                -- upvalues: u64 (val), React (upval), BaseMenuGroup (upval), u56 (ref), Dash (upval)
                -- upvalues: BaseMenuItem (upval), DeclarativeBaseMenuContent (upval)
                -- types: a2: number
                local u3 = u64[a2]
                return React.createElement(
                    BaseMenuGroup,
                    {
                        key = a2,
                        LayoutOrder = a2,
                        title = a1.title,
                        menuHasLeading = u3,
                        menuHasCheck = u56,
                    },
                    Dash.map(
                        a1.items,
                        function(a1, a2)
                            -- Line: 96
                            -- upvalues: React (upval), BaseMenuItem (upval), u3 (val), u56 (upval)
                            -- upvalues: DeclarativeBaseMenuContent (upval)
                            return React.createElement(
                                BaseMenuItem,
                                {
                                    LayoutOrder = a2,
                                    key = a1.id,
                                    icon = a1.icon,
                                    leading = a1.leading,
                                    trailing = a1.trailing,
                                    isChecked = a1.isChecked,
                                    isDisabled = a1.isDisabled,
                                    text = a1.text,
                                    onActivated = a1.onActivated,
                                    id = a1.id,
                                    testId = if not a1.items then
                                        "--foundation-menu-item"
                                    else
                                        "--foundation-menu-submenu-item",
                                    ref = a1.ref,
                                    menuHasLeading = u3,
                                    menuHasCheck = u56,
                                },
                                if not a1.items then
                                    nil
                                else
                                    React.createElement(
                                        DeclarativeBaseMenuContent,
                                        {items = a1.items}
                                    )
                            )
                        end
                    )
                )
            end
        ))
    ))
end

return React.memo(DeclarativeBaseMenuContent)