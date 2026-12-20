-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.Cursor.CursorProvider
-- Decompile time: 8.17 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local CoreGui = require(Foundation.Utility.Wrappers).Services.CoreGui
local GuiService = require(Foundation.Utility.Wrappers).Services.GuiService
local Dash = require(Parent.Dash)
local React = require(Parent.React)
local useRefCache = (require(Parent.ReactUtils)).useRefCache
local isPluginSecurity = require(Foundation.Utility.isPluginSecurity)
local Cursor = require(script.Parent.Cursors.Cursor)
local CursorComponent = require(script.Parent.CursorComponent)
local CursorContext = require(script.Parent.CursorContext)

require(Foundation.Enums.CursorType)

local KeyUtilities = require(script.Parent.KeyUtilities)
require(Foundation.Enums.ColorNamespace)
require(Foundation.Components.Types)

local useTokens = require(Foundation.Providers.Style.useTokens)

return function(a1)
    -- Line: 28
    -- upvalues: React (val), useRefCache (val), useTokens (val), KeyUtilities (val), Dash (val), Cursor (val)
    -- upvalues: CursorComponent (val), isPluginSecurity (val), CoreGui (val), GuiService (val), CursorContext (val)
    -- types: a1: table
    local u4, u5 = React.useState({})
    local u9 = React.useRef(nil)
    local u13, u14 = React.useState(nil)
    local u16 = useRefCache()
    local u18 = useTokens()
    local v1 = {u16, u5, u18}
    local v2 = React.useMemo(
        function() -- Line: 35; upvalues: u16 (val), u5 (val), KeyUtilities (upval), u18 (val), Dash (upval)
            return {
                refCache = u16,
                setMountedCursors = u5,
                getCursor = function(a1)
                    -- Line: 39
                    -- upvalues: KeyUtilities (upval), u18 (upval), u5 (upval), Dash (upval), u16 (upval)
                    local u5_2 = KeyUtilities.mapCursorToKey(a1, u18)
                    u5(function(a1) -- Line: 42; upvalues: u5_2 (val), Dash (upval)
                        if a1[u5_2] == nil then
                            return Dash.union(
                                a1,
                                {[u5_2] = true}
                            )
                        end

                        return a1
                    end)

                    return u16[u5_2]
                end,
            }
        end,
        v1
    )

    local function v3()
        -- Line: 57
        -- upvalues: u4 (val), u16 (val), u13 (val), KeyUtilities (upval), React (upval), Cursor (upval)
        -- upvalues: CursorComponent (upval)
        local createElement, createElement_2, v1, v2, v3, v4, v5, v6, v7, v8, v9
        local v10 = {}
        local v11 = nil
        local v12 = nil

        for i, j in u4, v11, v12 do
            v7 = false

            if u16[i] ~= nil then
                v7 = false

                if u13 ~= nil then
                    v7 = u16[i].current == u13
                end
            end

            v8 = string.split(i, " ")

            if not (#v8 == 2) then
                v9, v1, v2, v3 = KeyUtilities.decodeKey(v8)
                createElement_2 = React.createElement
                v5 = CursorComponent
                v6 = {
                    ref = u16[i],
                    isVisible = v7,
                    cornerRadius = v9,
                    offset = v1,
                    borderWidth = v2,
                    colorNamespace = v3,
                }
                v10[i] = (createElement_2(v5, v6))
            else
                v9, v1 = KeyUtilities.decodeCursorTypeKey(v8)
                createElement = React.createElement
                v3 = Cursor
                v4 = {ref = u16[i], isVisible = v7, cursorType = v9, colorNamespace = v1}
                v10[i] = (createElement(v3, v4))
            end
        end

        return v10
    end

    React.useEffect(
        function()
            -- Line: 94
            -- upvalues: u9 (val), isPluginSecurity (upval), CoreGui (upval), GuiService (upval), u14 (val)
            if u9.current ~= nil and game:IsAncestorOf(u9.current) then
                local u15 = isPluginSecurity()

                if u15 then
                    u15 = u9.current:IsDescendantOf(CoreGui)
                end

                local function setUpSelectionImageObjectConnection()
                    -- Line: 101
                    -- upvalues: u15 (val), GuiService (upval), u14 (upval)
                    if u15 then
                        return (GuiService:GetPropertyChangedSignal("SelectedCoreObject")):Connect(function()
                            -- Line: 106
                            -- upvalues: GuiService (upval), u14 (upval)
                            if GuiService.SelectedCoreObject == nil then
                                u14(nil)
                                return
                            end

                            u14(GuiService.SelectedCoreObject.SelectionImageObject)
                        end)
                    end

                    return (GuiService:GetPropertyChangedSignal("SelectedObject")):Connect(function()
                        -- Line: 114
                        -- upvalues: GuiService (upval), u14 (upval)
                        if GuiService.SelectedObject == nil then
                            u14(nil)
                            return
                        end

                        u14(GuiService.SelectedObject.SelectionImageObject)
                    end)
                end

                local u19 = setUpSelectionImageObjectConnection()
                local u26 = u9.current.AncestryChanged:Connect(function()
                    -- Line: 125
                    -- upvalues: u19 (ref), setUpSelectionImageObjectConnection (val)
                    u19:Disconnect()

                    u19 = setUpSelectionImageObjectConnection()
                end)

                return function() -- Line: 135; upvalues: u19 (ref), u26 (val)
                    u19:Disconnect()
                    u26:Disconnect()
                end
            end
        end,
        {}
    )

    return React.createElement(
        CursorContext.Provider,
        {value = v2},
        {
            Children = React.createElement(
                React.Fragment,
                {},
                a1.children
            ),
            FoundationCursorContainer = React.createElement(
                "Frame",
                {Visible = false, Size = UDim2.new(0, 0, 0, 0), ref = u9},
                (v3())
            ),
        }
    )
end