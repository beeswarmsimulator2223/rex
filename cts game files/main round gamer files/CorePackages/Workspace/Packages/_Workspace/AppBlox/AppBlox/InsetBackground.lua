-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.InsetBackground
-- Decompile time: 7.19 ms

local Parent = script:FindFirstAncestor("AppBlox").Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local Display = require(Parent.Display)
local useSignalState = require(Parent.SignalsReact).useSignalState
local useTokens = (require(Parent.Foundation)).Hooks.useTokens

return function(a1)
    -- Line: 30
    -- upvalues: useSignalState (val), Display (val), useTokens (val), Cryo (val), React (val)
    -- types: a1: table
    local v1 = useSignalState(Display.GetDisplayStore().getGuiInset)
    local v2 = if not a1.excludeGlobalGuiInset then v1 else {left = 0, top = 0, right = 0, bottom = 0}
    local v3 = useSignalState(Display.GetDisplayStore().getDeviceSafePadding)
    local v4 = useTokens()
    local v5 = Cryo.Dictionary.join(
        {
            BorderSizePixel = 0,
            BackgroundTransparency = v4.Color.Surface.Surface_0.Transparency,
            BackgroundColor3 = v4.Color.Surface.Surface_0.Color3,
        },
        a1.frameProps or {}
    )
    local v6 = v2.left + v3.left
    local v7 = v2.right + v3.right
    local v8 = v2.top + v3.top
    local v9 = v2.bottom + v3.bottom
    local v10 = Cryo.Dictionary.join(
        {
            Position = UDim2.new(0, if not a1.directions.left then 0 else -v6, 0, -v8),
            Size = UDim2.new(1, (if not a1.directions.left then 0 else v6) + (if not a1.directions.right then 0 else v7), 0, v8),
        },
        Cryo.Dictionary.join(
            v5,
            a1.topFrameProps or {}
        )
    )
    local v11 = Cryo.Dictionary.join(
        {
            Position = UDim2.new(0, if not a1.directions.left then 0 else -v6, 1, 0),
            Size = UDim2.new(1, (if not a1.directions.left then 0 else v6) + (if not a1.directions.right then 0 else v7), 0, v9),
        },
        Cryo.Dictionary.join(
            v5,
            a1.bottomFrameProps or {}
        )
    )
    local join_6 = Cryo.Dictionary.join
    local v12 = {}
    local new_5 = UDim2.new
    local v13 = if not a1.directions.top then 0 else -v8
    v12.Position = new_5(0, -v6, 0, v13)
    v12.Size = UDim2.new(0, v6, 1, (if not a1.directions.top then 0 else v8) + (if not a1.directions.bottom then 0 else v9))
    local v14 = join_6(
        v12,
        Cryo.Dictionary.join(
            v5,
            a1.leftFrameProps or {}
        )
    )
    v12 = Cryo.Dictionary.join(
        {
            Position = UDim2.new(1, 0, 0, if not a1.directions.top then 0 else -v8),
            Size = UDim2.new(0, v7, 1, (if not a1.directions.top then 0 else v8) + (if not a1.directions.bottom then 0 else v9)),
        },
        Cryo.Dictionary.join(
            v5,
            a1.rightFrameProps or {}
        )
    )
    local createElement = React.createElement
    local Fragment = React.Fragment
    local v15 = {
        InsetBackgroundTop = if not a1.directions.top then
            nil
        else
            if not (v8 > 0) then nil else React.createElement("Frame", v10),
    }
    v15.InsetBackgroundBottom = if not a1.directions.bottom then
        nil
    else
        if not (v9 > 0) then nil else React.createElement("Frame", v11)
    v15.InsetBackgroundLeft = if not a1.directions.left then
        nil
    else
        if not (v6 > 0) then nil else React.createElement("Frame", v14)
    v15.InsetBackgroundRight = if not a1.directions.right then
        nil
    else
        if not (v7 > 0) then nil else React.createElement("Frame", v12)

    return createElement(Fragment, nil, v15)
end