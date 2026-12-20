-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.InfoTable
-- Decompile time: 10.33 ms

local Parent = script:FindFirstAncestor("AppBlox").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useBreakpoint = require(Parent.Foundation).Hooks.useBreakpoint
local useResponsive = require(Parent.Foundation).Hooks.useResponsive
local ResponsiveProvider = require(Parent.Foundation).ResponsiveProvider
local Cryo = require(Parent.Cryo)
local SharedFlags = require(Parent.SharedFlags)
local u37 = game:DefineFastFlag("LuaAppInfoTableResponsiveProviderOverride", false)
local FFlagInfoTableStableItemKeys = SharedFlags.FFlagInfoTableStableItemKeys
local Breakpoint = Foundation.Enums.Breakpoint

local function buildColumnMajorChildren(a1, a2, a3)
    -- Line: 26
    -- upvalues: React (val), Foundation (val), FFlagInfoTableStableItemKeys (val)
    -- types: a1: table, a2: number, a3: number
    local v1, v2, v3
    local v4 = #a1
    local v5 = math.ceil(v4 / a2)
    local v6 = {}
    local v7 = 0
    local v8, v9, v10 = a2, a1, a3

    for i = 1, v5 do
        for j = 1, v8 do
            v7 = v7 + 1
            v1 = (j - 1) * v5 + i
            v2 = if not (v1 <= v4) then
                React.createElement(
                    Foundation.View,
                    {tag = "size-full-0 auto-y", BackgroundTransparency = 1}
                )
            else
                v9[v1]
            v3 = if not FFlagInfoTableStableItemKeys then
                ("Cell_%*"):format(v7)
            else
                if not (v1 <= v4) then ("Placeholder_%*"):format(v7) else ("Cell_%*"):format(v1)
            v6[v3] = (React.createElement(
                Foundation.Grid.Cell,
                {tag = "size-full-0 auto-y", size = v10, LayoutOrder = v7},
                v2
            ))
        end
    end

    return v6
end

return React.memo(function(a1)
    -- Line: 77
    -- upvalues: u37 (val), React (val), buildColumnMajorChildren (val), Foundation (val), u37 (val)
    -- upvalues: useResponsive (val), Cryo (val), Breakpoint (val), useBreakpoint (val), ResponsiveProvider (val)
    -- types: a1: table
    local u100, v1, v2, v3
    local numColumns = if not a1.numColumns then
        1
    else
        if not (0 < a1.numColumns) then 1 else a1.numColumns
    local v4 = nil
    local u17 = nil
    local v5 = nil
    local v6 = nil

    if u37 then
        v2, v3 = React.useState(false)
        v4 = v2
        u17 = v3
        v2, v3 = React.useState(nil)
        v5 = v2
        v6 = v3
    end

    v2 = {}
    v3 = 12 / numColumns

    if not u37 then
        if not (numColumns > 1) then
            for i, j in a1.items do
                v1 = ("Cell_%*"):format(i)
                v2[v1] = (React.createElement(
                    Foundation.Grid.Cell,
                    {tag = "size-full-0 auto-y", size = v3, LayoutOrder = i},
                    j
                ))
            end
        else
            v2 = buildColumnMajorChildren(a1.items, numColumns, v3)
        end
    elseif v4 then
        if not (numColumns > 1) then
            for k, n in a1.items do
                v1 = ("Cell_%*"):format(k)
                v2[v1] = (React.createElement(
                    Foundation.Grid.Cell,
                    {tag = "size-full-0 auto-y", size = v3, LayoutOrder = k},
                    n
                ))
            end
        else
            v2 = buildColumnMajorChildren(a1.items, numColumns, v3)
        end
    end

    local v7 = nil

    if u37 then
        local v8 = useResponsive()
        v7 = Cryo.Dictionary.join(
            v8.config,
            {
                grid = Cryo.Dictionary.join(
                    v8.config.grid,
                    {
                        margins = {
                            [Breakpoint.XSmall] = 0,
                            [Breakpoint.Small] = 0,
                            [Breakpoint.Medium] = 0,
                            [Breakpoint.Large] = 0,
                            [Breakpoint.XLarge] = 0,
                            [Breakpoint.XXLarge] = 0,
                        },
                    }
                ),
            }
        )
    end

    if not u37 then
        if u37 then
            return (React.createElement(
                ResponsiveProvider,
                {config = v7},
                (React.createElement(
                    Foundation.Grid.Root,
                    {
                        tag = a1.gridTag,
                        LayoutOrder = a1.LayoutOrder,
                        testId = a1.testId,
                    },
                    v2
                ))
            ))
        end

        return (React.createElement(
            Foundation.Grid.Root,
            {tag = a1.gridTag, LayoutOrder = a1.LayoutOrder, testId = a1.testId},
            v2
        ))
    end

    _, u100 = useBreakpoint(v5)
    local useEffect = React.useEffect
    v1 = {u100.X}

    useEffect(
        function() -- Line: 122; upvalues: u100 (val), u17 (ref)
            if 0 < u100.X then
                task.defer(function() -- Line: 124; upvalues: u17 (upval)
                    u17(true)
                end)
            end
        end,
        v1
    )

    return (React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = a1.LayoutOrder,
            ref = v6,
        },
        {
            ContentFrame = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    LayoutOrder = a1.LayoutOrder,
                },
                {
                    Grid = React.createElement(
                        ResponsiveProvider,
                        {config = v7},
                        React.createElement(
                            Foundation.Grid.Root,
                            {tag = a1.gridTag, testId = a1.testId},
                            v2
                        )
                    ),
                }
            ),
        }
    ))
end)