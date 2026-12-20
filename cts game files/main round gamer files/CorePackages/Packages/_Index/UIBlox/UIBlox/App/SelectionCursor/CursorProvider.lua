-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.SelectionCursor.CursorProvider
-- Decompile time: 9.89 ms

local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")
local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Cryo = require(Parent_2.Cryo)
local React = require(Parent_2.React)
local RoactGamepad = require(Parent_2.RoactGamepad)
local useStyle = require(Parent.Core.Style.useStyle)
local CursorContext = require(script.Parent.CursorContext)
local CursorComponent = require(script.Parent.CursorComponent)
local CursorType = require(script.Parent.CursorType)

local function v1(a1, a2, a3) -- Line: 20; types: a1: userdata, a2: number, a3: number
    return string.format("%f %f %f %f", a1.Scale, a1.Offset, a2, a3)
end

local function u45(a1) -- Line: 24; types: a1: string
    local v1
    local v2 = (1 / 0)
    local v3 = (1 / 0)
    local v4 = (1 / 0)
    local v5 = (1 / 0)

    for i, j in string.split(a1, " ") do
        v1 = tonumber(j)

        if v1 ~= nil then
            if i == 1 then
                v2 = v1
            elseif i == 2 then
                v3 = v1
            elseif i == 3 then
                v4 = v1
            elseif i == 4 then
                v5 = v1
            end
        end
    end

    local v6 = false

    if v2 ~= (1 / 0) then
        v6 = false

        if v3 ~= (1 / 0) then
            v6 = false

            if v4 ~= (1 / 0) then
                v6 = v5 ~= (1 / 0)
            end
        end
    end

    assert(v6, "Error! Not all parameters are decoded.")

    return UDim.new(v2, (math.max(0, v3 + v4))), v4, v5
end

return function(a1)
    -- Line: 53
    -- upvalues: React (val), RoactGamepad (val), useStyle (val), Cryo (val), CursorType (val), u45 (val)
    -- upvalues: CursorComponent (val), CoreGui (val), GuiService (val), CursorContext (val)
    -- types: a1: table
    local u4, u5 = React.useState({})
    local u9, u10 = React.useState({})
    local u13 = React.createRef()
    local u17, u18 = React.useState(nil)
    local u21 = RoactGamepad.useRefCache()
    local Tokens = useStyle().Tokens

    local function v1()
        -- Line: 112
        -- upvalues: u4 (val), u21 (val), u17 (val), u45 (upval), React (upval), CursorComponent (upval), u9 (val)
        local createElement, createElement_2, v1, v2, v3, v4, v5, v6, v7
        local v8 = {}

        for k, v in pairs(u4) do
            v4 = false

            if u21[k] ~= nil then
                v4 = false

                if u17 ~= nil then
                    v4 = u21[k].current == u17
                end
            end

            v5, v6, v7 = u45(k)
            createElement_2 = React.createElement
            v2 = CursorComponent
            v3 = {
                ref = u21[k],
                isVisible = v4,
                cornerRadius = v5,
                offset = v6,
                borderWidth = v7,
            }
            v8[k] = (createElement_2(v2, v3))
        end

        for k2, i in pairs(u9) do
            v4 = k2.rawValue()
            v5 = false

            if u21[k2] ~= nil then
                v5 = false

                if u17 ~= nil then
                    v5 = u21[k2].current == u17
                end
            end

            createElement = React.createElement
            v1 = {ref = u21[k2], isVisible = v5}
            v8[k2] = (createElement(v4, v1))
        end

        return v8
    end

    React.useEffect(
        function() -- Line: 145; upvalues: u13 (val), CoreGui (upval), GuiService (upval), u18 (val)
            if u13.current ~= nil and u13.current:IsDescendantOf(game) then
                local u13_2 = u13.current:IsDescendantOf(CoreGui)

                local function setUpSelectionImageObjectConnection()
                    -- Line: 152
                    -- upvalues: u13_2 (val), GuiService (upval), u18 (upval)
                    if u13_2 then
                        return (GuiService:GetPropertyChangedSignal("SelectedCoreObject")):Connect(function()
                            -- Line: 157
                            -- upvalues: GuiService (upval), u18 (upval)
                            if GuiService.SelectedCoreObject == nil then
                                u18(nil)
                                return
                            end

                            u18(GuiService.SelectedCoreObject.SelectionImageObject)
                        end)
                    end

                    return (GuiService:GetPropertyChangedSignal("SelectedObject")):Connect(function()
                        -- Line: 165
                        -- upvalues: GuiService (upval), u18 (upval)
                        if GuiService.SelectedObject == nil then
                            u18(nil)
                            return
                        end

                        u18(GuiService.SelectedObject.SelectionImageObject)
                    end)
                end

                local u16 = setUpSelectionImageObjectConnection()
                local u23 = u13.current.AncestryChanged:Connect(function()
                    -- Line: 176
                    -- upvalues: u16 (ref), setUpSelectionImageObjectConnection (val)
                    u16:Disconnect()

                    u16 = setUpSelectionImageObjectConnection()
                end)

                return function() -- Line: 186; upvalues: u16 (ref), u23 (val)
                    u16:Disconnect()
                    u23:Disconnect()
                end
            end
        end,
        {}
    )

    return React.createElement(
        CursorContext.Provider,
        {
            value = {
                getCursor = function(a1, a2, a3)
                    -- Line: 61
                    -- upvalues: Tokens (val), u4 (val), u5 (val), Cryo (upval), u21 (val)
                    -- types: a1: userdata?, a2: number?, a3: number?
                    local Thick
                    warn("UIBlox's SelectionCursor is deprecated and should not be used anymore.")

                    local v1 = UDim.new(0, 0)

                    if a1 ~= nil then
                        v1 = a1
                    end

                    if a3 == nil then
                        Thick = Tokens.Stroke.Thick
                    else
                        assert(a3 > 0, "Error! borderWidth should be larger than 0.")

                        Thick = a3
                    end

                    local v2 = string.format("%f %f %f %f", v1.Scale, v1.Offset, if a2 == nil then Tokens.Size.Size_150 - Thick else a2 - Thick, Thick)

                    if u4[v2] == nil then
                        u5(
                            Cryo.Dictionary.join(
                                u4,
                                {[v2] = true}
                            )
                        )
                    end

                    return u21[v2]
                end,
                getCursorByType = function(a1) -- Line: 96; upvalues: CursorType (upval), u9 (val), u10 (val), Cryo (upval), u21 (val)
                    assert(CursorType.isEnumValue(a1), (("Error! expected a CursorType enum, got %s"):format((tostring(a1)))))
                    warn("UIBlox's SelectionCursor is deprecated and should not be used anymore.")

                    if u9[a1] == nil then
                        u10(
                            Cryo.Dictionary.join(
                                u9,
                                {[a1] = true}
                            )
                        )
                    end

                    return u21[a1]
                end,
            },
        },
        Cryo.Dictionary.join(
            {
                InvisibleContainer = React.createElement(
                    "Frame",
                    {Visible = false, Size = UDim2.new(0, 0, 0, 0), ref = u13},
                    (v1())
                ),
            },
            a1.children
        )
    )
end