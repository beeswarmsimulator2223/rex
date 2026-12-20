-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleReactView.PeopleReactView.Hooks.useCardLayoutValues
-- Decompile time: 2.22 ms

local PeopleReactView = script:FindFirstAncestor("PeopleReactView")
local Parent = PeopleReactView.Parent
local React = require(Parent.React)
local useTokens = require(Parent.Foundation).Hooks.useTokens
local calculateCardLayout = require(PeopleReactView.Utils.calculateCardLayout)
local getPersonCardHeight = require(PeopleReactView.Utils.getPersonCardHeight)
local FFlagDeferPeoplePageContentsBesideSideSheet = (require(Parent.SharedFlags)).FFlagDeferPeoplePageContentsBesideSideSheet

return function()
    -- Line: 15
    -- upvalues: useTokens (val), React (val), calculateCardLayout (val)
    -- upvalues: FFlagDeferPeoplePageContentsBesideSideSheet (val), getPersonCardHeight (val)
    local u1 = useTokens()
    local v1, u6 = React.useBinding(0)
    local v2, u11 = React.useBinding(0)
    local v3, u16 = React.useBinding(0)
    local useCallback = React.useCallback
    local v4 = if not FFlagDeferPeoplePageContentsBesideSideSheet then {u1.Size.Size_1400} else {u1}

    return v1, v2, v3,
        (useCallback(
            function(a1, a2, a3)
                -- Line: 24
                -- upvalues: calculateCardLayout (upval), u16 (val), u6 (val), u11 (val)
                -- upvalues: FFlagDeferPeoplePageContentsBesideSideSheet (upval), getPersonCardHeight (upval), u1 (val)
                -- types: a1: number, a2: number, a3: number
                local v1, v2 = calculateCardLayout(a1, a2, a3)
                u16(v2)
                u6(v1)
                u11(if not FFlagDeferPeoplePageContentsBesideSideSheet then v1 + u1.Size.Size_1400 else getPersonCardHeight(v1, u1))

                return v1
            end,
            v4
        ))
end