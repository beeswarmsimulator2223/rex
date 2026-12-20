-- Script path: game:GetService("CorePackages").Packages._Index.InlineLayout.InlineLayout.Components.InlineLayout
-- Decompile time: 10.15 ms

local Parent = script:FindFirstAncestor("Components").Parent
local Parent_2 = Parent.Parent
local Foundation = require(Parent_2.Foundation)
local React = require(Parent_2.React)
local useCallback = React.useCallback
local useRef = React.useRef
local useState = React.useState
local useEffect = React.useEffect
local map = (require(Parent_2.Dash)).map

require(Parent.Components.InlineLayout.InlineLayoutElements.RenderableInlineElement)

local HardBreakElement = require(Parent.Components.InlineLayout.InlineLayoutElements.HardBreakElement)
local HoverContext = require(Parent.Components.InlineLayout.InlineLayoutElements.HoverContext)
local renderInMeasuredFrame = require(Parent.Utils.renderInMeasuredFrame)
local MarkdownCore = require(Parent_2.MarkdownCore)
local View = Foundation.View
local Flags = MarkdownCore.Flags
local u53 = game:DefineFastFlag("FFlagDebugInlineLayout", false)

local function layoutElements(a1, a2)
    -- Line: 39
    -- upvalues: Flags (val), HardBreakElement (val), renderInMeasuredFrame (val), u53 (val), map (val), React (val)
    -- upvalues: View (val)
    -- types: a1: table, a2: number
    local v1, v2, v3, v4, v5, v6, v7, v8

    if #a1 == 0 then
        return {}
    end

    local v9 = if not Flags.FFlagMarkdownAssistantParity then 100 else #a1 * 4 + 100
    local u193 = {}
    local u161 = {}
    local u166 = a2
    local v10 = nil
    local v11 = 1
    local v12 = 0
    local v13 = false

    local function flushRow() -- Line: 58; upvalues: u193 (val), u161 (ref), u166 (ref), a2 (val)
        table.insert(u193, u161)

        u161 = {}
        u166 = a2
    end

    local v14 = a1

    while true do
        if v11 <= #v14 then
            if not (v12 < v9) then
                break
            end
        elseif not v10 or not (v12 < v9) then
            break
        end

        v1 = v10 or v14[v11]

        if v1 == HardBreakElement then
            v11 = v11 + 1
            table.insert(u193, u161)

            u161 = {}
            u166 = a2
            v13 = false
        else
            if #u161 ~= 0 or not v13 or not v1.trimStart then
                v2 = v1:getWidth()
                v8 = #u161

                if not (v2 <= u166) then
                    v3, v4 = v1:split(u166)

                    if v3:getWidth() <= u166 then
                        v7 = renderInMeasuredFrame(v3:render(v11, v8), v3:getWidth(), v8)
                        table.insert(u161, v7)

                        v10 = v4
                    elseif #u161 ~= 0 then
                        v10 = v1
                    else
                        if v1.canForceSplit then
                            v5, v6 = v1:split(u166, true)
                            v3 = v5
                            v4 = v6
                        end

                        v7 = renderInMeasuredFrame(v3:render(v11, v8), v3:getWidth(), v8)
                        table.insert(u161, v7)

                        v10 = v4
                    end

                    if Flags.FFlagMarkdownAssistantParity and v10 == nil then
                        v11 = v11 + 1
                    end

                    table.insert(u193, u161)

                    u161 = {}
                    u166 = a2
                    v13 = true
                else
                    v5 = renderInMeasuredFrame(v1:render(v11, v8), v2, v8)
                    table.insert(u161, v5)

                    u166 = u166 - v2
                    v10 = nil
                    v11 = v11 + 1
                end
            else
                v2 = v1:trimStart()

                if v2 ~= nil then
                    v2 = v2:getWidth()
                    v8 = #u161

                    if not (v2 <= u166) then
                        v3, v4 = v1:split(u166)

                        if v3:getWidth() <= u166 then
                            v7 = renderInMeasuredFrame(v3:render(v11, v8), v3:getWidth(), v8)
                            table.insert(u161, v7)

                            v10 = v4
                        elseif #u161 ~= 0 then
                            v10 = v1
                        else
                            if v1.canForceSplit then
                                v5, v6 = v1:split(u166, true)
                                v3 = v5
                                v4 = v6
                            end

                            v7 = renderInMeasuredFrame(v3:render(v11, v8), v3:getWidth(), v8)
                            table.insert(u161, v7)

                            v10 = v4
                        end

                        if Flags.FFlagMarkdownAssistantParity and v10 == nil then
                            v11 = v11 + 1
                        end

                        table.insert(u193, u161)

                        u161 = {}
                        u166 = a2
                        v13 = true
                    else
                        v5 = renderInMeasuredFrame(v1:render(v11, v8), v2, v8)
                        table.insert(u161, v5)

                        u166 = u166 - v2
                        v10 = nil
                        v11 = v11 + 1
                    end
                else
                    v10 = nil
                    v11 = v11 + 1
                end
            end

            v12 = v12 + 1
        end
    end

    if v12 == v9 and u53 then
        warn("InlineLayout: trying to wrap text across multiple lines and iterations cap is reached. Layout may be imperfect", ("Desired width: %*, elements: %*"):format(a2, #v14), debug.traceback())
    end

    if #u161 > 0 then
        table.insert(u193, u161)
    end

    return (map(
        u193,
        function(a1, a2) -- Line: 157; upvalues: React (upval), View (upval)
            return React.createElement(
                View,
                {tag = "auto-xy row align-x-left", key = tostring(a2), LayoutOrder = a2},
                a1
            )
        end
    ))
end

return function(a1)
    -- Line: 166
    -- upvalues: useRef (val), Foundation (val), useState (val), useCallback (val), layoutElements (val)
    -- upvalues: useEffect (val), React (val), HoverContext (val), View (val)
    -- types: a1: table
    local u3 = useRef(nil)
    local v1 = Foundation.Hooks.useTokens()
    local v2, u11 = useState({})
    local v3 = {a1.Elements}
    local v4 = useCallback(
        function() -- Line: 171; upvalues: u3 (val), u11 (val), layoutElements (upval), a1 (val)
            if u3.current == nil or u3.current.AbsoluteSize.X == 0 then
                return
            end

            u11(layoutElements(a1.Elements, u3.current.AbsoluteSize.X))
        end,
        v3
    )

    useEffect(
        v4,
        {v4}
    )

    local createElement = React.createElement
    local Provider = HoverContext.Provider
    local createElement_2 = React.createElement
    local v5 = {tag = "size-full-0 auto-y", onAbsoluteSizeChanged = v4, ref = u3}
    local v6 = {FillDirection = Enum.FillDirection.Vertical}
    local HorizontalAlignment = a1.HorizontalAlignment or Enum.HorizontalAlignment.Left
    v6.HorizontalAlignment = HorizontalAlignment
    local VerticalPadding = a1.VerticalPadding or UDim.new(0, v1.Gap.Small)
    v6.Padding = VerticalPadding
    v5.layout = v6

    return createElement(Provider, nil, createElement_2(View, v5, v2))
end