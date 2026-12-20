-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppPageShell.AppPageShell.PageListItemView
-- Decompile time: 4.62 ms

local AppPageShell = script:FindFirstAncestor("AppPageShell")
local Parent = AppPageShell.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)

require(AppPageShell.PageTypes)

local View = Foundation.View

local function useHostZIndex(a1, a2) -- Line: 20; upvalues: React (val); types: a1: table, a2: number?
    local v1 = {a1, a2}
    React.useLayoutEffect(
        function() -- Line: 21; upvalues: a1 (val), a2 (val)
            local current = a1.current

            if a2 ~= nil and current ~= nil then
                local u3 = nil
                local u4 = nil

                local function follow() -- Line: 28; upvalues: current (val), u3 (ref), u4 (ref), a2 (upval)
                    local Parent = current.Parent

                    if Parent == u3 then
                        return
                    end

                    if u4 then
                        u4:Disconnect()

                        u4 = nil
                    end

                    u3 = if Parent == nil then
                        nil
                    else
                        if not Parent:IsA("GuiObject") then nil else Parent
                    local u17 = u3

                    if u17 == nil then
                        return
                    end

                    u17.ZIndex = a2
                    u4 = (u17:GetPropertyChangedSignal("ZIndex")):Connect(function()
                        -- Line: 43
                        -- upvalues: u17 (val), a2 (upval)
                        if u17.ZIndex == 1 then
                            u17.ZIndex = a2
                        end
                    end)
                end

                follow()

                local u12 = current.AncestryChanged:Connect(follow)

                return function() -- Line: 51; upvalues: u12 (val), u4 (ref)
                    u12:Disconnect()

                    if u4 then
                        u4:Disconnect()
                    end
                end
            end

            return nil
        end,
        v1
    )
end

return React.memo(function(a1) -- Line: 90; upvalues: React (val), View (val); types: a1: table
    local u4 = React.useRef(nil)
    local zIndex = a1.zIndex
    local v1 = {u4, zIndex}

    React.useLayoutEffect(
        function() -- Line: 21; upvalues: u4 (val), zIndex (val)
            local current = u4.current

            if zIndex ~= nil and current ~= nil then
                local u3 = nil
                local u4_2 = nil

                local function follow() -- Line: 28; upvalues: current (val), u3 (ref), u4_2 (ref), zIndex (upval)
                    local Parent = current.Parent

                    if Parent == u3 then
                        return
                    end

                    if u4_2 then
                        u4_2:Disconnect()

                        u4_2 = nil
                    end

                    u3 = if Parent == nil then
                        nil
                    else
                        if not Parent:IsA("GuiObject") then nil else Parent
                    local u17 = u3

                    if u17 == nil then
                        return
                    end

                    u17.ZIndex = zIndex
                    u4_2 = (u17:GetPropertyChangedSignal("ZIndex")):Connect(function()
                        -- Line: 43
                        -- upvalues: u17 (val), zIndex (upval)
                        if u17.ZIndex == 1 then
                            u17.ZIndex = zIndex
                        end
                    end)
                end

                follow()

                local u12 = current.AncestryChanged:Connect(follow)

                return function() -- Line: 51; upvalues: u12 (val), u4_2 (ref)
                    u12:Disconnect()

                    if u4_2 then
                        u4_2:Disconnect()
                    end
                end
            end

            return nil
        end,
        v1
    )

    local paddingTop = a1.paddingTop
    v1 = {paddingTop}
    local v2 = React.useMemo(
        function() -- Line: 95; upvalues: paddingTop (val)
            if paddingTop ~= nil and paddingTop > 0 then
                return (table.freeze({top = UDim.new(0, paddingTop)}))
            end

            return nil
        end,
        v1
    )
    local createElement = React.createElement
    local v3 = {}
    local createElement_2 = React.createElement
    local v4 = {tag = ("size-full-0 auto-y %*"):format(a1.tag or "")}
    local v5 = {}
    v5[a1.itemKey] = (a1.render())
    v3.Content = createElement_2(View, v4, v5)

    return createElement(
        View,
        {tag = "size-full-0 auto-y", padding = v2, ref = u4},
        v3
    )
end)