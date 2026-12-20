-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FloatingWindow.FloatingWindow.Window
-- Decompile time: 3.21 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)

require(Parent_2.Types)

local useWindowController = require(Parent_2.Hooks.useWindowController)
local u16 = {bottom = 0, left = 0, right = 0, top = 0}

return function(a1) -- Line: 14; upvalues: u16 (val), useWindowController (val), React (val), ReactRoblox (val)
    local v1
    local boundsInsets = a1.boundsInsets or u16
    local v2 = useWindowController(a1)
    local v3 = React.useRef(nil)

    if a1.draggable == false then
        v1 = nil
    else
        local createElement = React.createElement
        local v4 = {}
        local Tag = React.Tag
        v4[Tag] = if a1.testId == nil then nil else ("data-testid=%*-drag-detector"):format(a1.testId)
        v4.BoundingUI = v3
        v4.DragStyle = Enum.UIDragDetectorDragStyle.Scriptable
        v4.ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset
        v4[React.Event.DragContinue] = v2.onDragContinue
        v4[React.Event.DragEnd] = v2.onDragEnd
        v4[React.Event.DragStart] = v2.onDragStart
        v1 = createElement("UIDragDetector", v4)
    end

    local v5 = if v1 == nil or a1.dragInputTarget == nil then
        v1
    else
        ReactRoblox.createPortal(
            {DragDetector = v1},
            a1.dragInputTarget
        )
    local createElement_2 = React.createElement
    local v6 = {}
    local Tag_2 = React.Tag
    v6[Tag_2] = if a1.testId == nil then nil else ("data-testid=%*-screen"):format(a1.testId)
    v6.DisplayOrder = a1.displayOrder or 0
    v6.Name = "FloatingWindow"
    v6.ref = v3
    v6.ResetOnSpawn = false
    local screenInsets = a1.screenInsets or Enum.ScreenInsets.CoreUISafeInsets
    v6.ScreenInsets = screenInsets
    v6.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    local v7 = {}
    local createElement_3 = React.createElement
    local v8 = {}
    v8[React.Change.AbsoluteSize] = v2.refit
    local Tag_3 = React.Tag
    v8[Tag_3] = if a1.testId == nil then nil else ("data-testid=%*-bounds"):format(a1.testId)
    v8.BackgroundTransparency = 1
    v8.BorderSizePixel = 0
    v8.Position = UDim2.fromOffset(boundsInsets.left, boundsInsets.top)
    v8.ref = v2.boundsRef
    v8.Size = UDim2.new(1, -(boundsInsets.left + boundsInsets.right), 1, -(boundsInsets.top + boundsInsets.bottom))
    local v9 = {}
    local createElement_4 = React.createElement
    local v10 = {}
    v10[React.Change.AbsoluteSize] = v2.refit
    local Tag_4 = React.Tag
    v10[Tag_4] = if a1.testId == nil then nil else ("data-testid=%*"):format(a1.testId)
    v10.Active = true
    v10.AnchorPoint = Vector2.new(0.5, 0.5)
    v10.BackgroundTransparency = 1
    v10.BorderSizePixel = 0
    v10.Position = v2.position
    v10.ref = v2.windowRef
    v10.Size = a1.size
    v10.Visible = v2.initialized
    v9.Window = createElement_4(
        "Frame",
        v10,
        {DragDetector = v5, Content = a1.children}
    )
    v7.Bounds = createElement_3("Frame", v8, v9)

    return createElement_2("ScreenGui", v6, v7)
end