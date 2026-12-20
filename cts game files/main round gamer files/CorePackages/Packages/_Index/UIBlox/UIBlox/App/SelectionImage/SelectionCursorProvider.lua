-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.SelectionImage.SelectionCursorProvider
-- Decompile time: 6.16 ms

local Parent = script.Parent.Parent.Parent.Parent
local Roact = require(Parent.Roact)
local RoactGamepad = require(Parent.RoactGamepad)
local Cryo = require(Parent.Cryo)
local CursorKind = require(script.Parent.CursorKind)
local SelectionImageContext = require(script.Parent.SelectionImageContext)
local OnRootedListener = require(script.Parent.OnRootedListener)
local GuiService = game:GetService("GuiService")
local CoreGui = game:GetService("CoreGui")
local v1 = Roact.PureComponent:extend("SelectionCursorProvider")

function v1.init(a1)
    -- Line: 16
    -- upvalues: Roact (val), RoactGamepad (val), CursorKind (val), Cryo (val), CoreGui (val), GuiService (val)
    a1.ref = Roact.createRef()
    a1.refs = RoactGamepad.createRefCache()
    a1.state = {mountedCursors = {}}

    function a1.getSelectionCursor(a1_2) -- Line: 25; upvalues: CursorKind (upval), a1 (val), Cryo (upval)
        assert(CursorKind.isEnumValue(a1_2), (("Invalid arg #1: expected a CursorKind enum variant, got %s"):format((tostring(a1_2)))))
        warn("UIBlox's SelectionCursor is deprecated and should not be used anymore.")

        if a1.state.mountedCursors[a1_2] == nil then
            a1:setState(function(a1) -- Line: 33; upvalues: Cryo (upval), a1_2 (val)
                return {
                    mountedCursors = Cryo.Dictionary.join(
                        a1.mountedCursors,
                        {[a1_2] = true}
                    ),
                }
            end)
        end

        return a1.refs[a1_2]
    end

    function a1.initSelectionChangedListener(a1_2)
        -- Line: 49
        -- upvalues: a1 (val), CoreGui (upval), GuiService (upval)
        if a1_2 == nil then
            return
        end

        if a1.coreSelectionListener ~= nil then
            a1.coreSelectionListener:Disconnect()

            a1.coreSelectionListener = nil
        end

        if a1.selectionListener ~= nil then
            a1.selectionListener:Disconnect()

            a1.selectionListener = nil
        end

        if a1_2:IsDescendantOf(CoreGui) then
            a1.coreSelectionListener = (GuiService:GetPropertyChangedSignal("SelectedCoreObject")):Connect(function()
                -- Line: 66
                -- upvalues: a1 (upval), GuiService (upval)
                if a1.state.currentCoreSelection == nil
                    or GuiService.SelectedCoreObject == nil
                    or a1.state.currentCoreSelection.SelectionImageObject
                        ~= GuiService.SelectedCoreObject.SelectionImageObject then
                    a1:setState({currentCoreSelection = GuiService.SelectedCoreObject})
                end
            end)
            return
        end

        a1.selectionListener = (GuiService:GetPropertyChangedSignal("SelectedObject")):Connect(function()
            -- Line: 79
            -- upvalues: a1 (upval), GuiService (upval)
            if a1.state.currentSelection == nil
                or GuiService.SelectedObject == nil
                or a1.state.currentSelection.SelectionImageObject
                    ~= GuiService.SelectedObject.SelectionImageObject then
                a1:setState({currentSelection = GuiService.SelectedObject})
            end
        end)
    end
end

function v1.didMount(a1) -- Line: 93
    a1.initSelectionChangedListener(a1.ref:getValue())
end

function v1.willUnmount(a1) -- Line: 97
    if a1.coreSelectionListener ~= nil then
        a1.coreSelectionListener:Disconnect()

        a1.coreSelectionListener = nil
    end

    if a1.selectionListener ~= nil then
        a1.selectionListener:Disconnect()

        a1.selectionListener = nil
    end
end

function v1.render(a1) -- Line: 109; upvalues: Roact (val), SelectionImageContext (val), OnRootedListener (val)
    local v1, v2, v3
    local v4 = {}
    local v5 = a1

    for k, v in pairs(a1.state.mountedCursors) do
        v1 = k.rawValue()
        v2 = tostring(v1)
        v3 = false

        if v5.refs[k] ~= nil then
            if v5.state.currentSelection == nil then
                if v5.state.currentCoreSelection ~= nil
                    and v5.refs[k].current
                        == v5.state.currentCoreSelection.SelectionImageObject then
                    v3 = true
                end
            elseif v5.refs[k].current == v5.state.currentSelection.SelectionImageObject
                or v5.state.currentCoreSelection ~= nil
                    and v5.refs[k].current
                        == v5.state.currentCoreSelection.SelectionImageObject then
                v3 = true
            end
        end

        v4[v2] = (Roact.createElement(
            v1,
            {isVisible = v3, cursorRef = v5.refs[k]}
        ))
    end

    return Roact.createElement(
        SelectionImageContext.Provider,
        {value = v5.getSelectionCursor},
        {
            CursorContainer = Roact.createElement(
                "Frame",
                {Visible = false, Size = UDim2.new(0, 0, 0, 0)},
                v4
            ),
            OnRootedListener = Roact.createElement(
                OnRootedListener,
                {onRooted = v5.initSelectionChangedListener}
            ),
            Children = Roact.createFragment(v5.props[Roact.Children]),
        }
    )
end

return v1