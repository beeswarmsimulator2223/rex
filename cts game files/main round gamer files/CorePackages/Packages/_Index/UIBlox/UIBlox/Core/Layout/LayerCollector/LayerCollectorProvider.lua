-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Layout.LayerCollector.LayerCollectorProvider
-- Decompile time: 3.92 ms

local Parent = script.Parent.Parent.Parent.Parent.Parent
local Roact = require(Parent.Roact)
local LayerCollectorContext = require(script.Parent.LayerCollectorContext)
local GuiService = game:GetService("GuiService")
local v1 = Roact.PureComponent:extend("LayerCollectorProvider")

function v1.init(a1) -- Line: 11; upvalues: Roact (val)
    a1.rootRef = Roact.createRef()
    a1.state = {absoluteSize = Vector2.new(0, 0), insets = {top = 0, left = 0, bottom = 0, right = 0}}
end

function v1:watchLayerCollector(a2) -- Line: 24; upvalues: GuiService (val); types: self: table, a2: userdata
    local AbsoluteSize = a2.AbsoluteSize
    local u24 = Vector2.new(0, 0)
    local u25 = Vector2.new(0, 0)

    if a2:IsA("ScreenGui") then
        local success, err = pcall(function() -- Line: 30; upvalues: a2 (val)
            return a2.IgnoreGuiInset
        end)

        if success and err then
            local GuiInset, GuiInset_2 = GuiService:GetGuiInset()
            u24 = GuiInset
            u25 = GuiInset_2
        end
    end

    self:setState({
        absoluteSize = AbsoluteSize,
        insets = {top = u24.Y, left = u24.X, bottom = u25.Y, right = u25.X},
    })

    self.absoluteSizeConnection = (a2:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
        -- Line: 48
        -- upvalues: AbsoluteSize (ref), a2 (val), self (val), u24 (ref), u25 (ref)
        self:setState({
            absoluteSize = a2.AbsoluteSize,
            insets = {top = u24.Y, left = u24.X, bottom = u25.Y, right = u25.X},
        })
    end)
end

function v1.didMount(a1) -- Line: 64
    local current = a1.rootRef.current
    local u6 = current:FindFirstAncestorWhichIsA("LayerCollector")

    if u6 ~= nil then
        a1:watchLayerCollector(u6)
    else
        a1.ancestryConnection = current.AncestryChanged:Connect(function()
            -- Line: 69
            -- upvalues: u6 (ref), current (val), a1 (val)
            u6 = current:FindFirstAncestorWhichIsA("LayerCollector")

            if u6 ~= nil then
                a1.ancestryConnection:Disconnect()

                a1.ancestryConnection = nil
                a1:watchLayerCollector(u6)
            end
        end)
    end
end

function v1.willUnmount(a1) -- Line: 82
    if a1.ancestryConnection then
        a1.ancestryConnection:Disconnect()

        a1.ancestryConnection = nil
    end

    if a1.absoluteSizeConnection then
        a1.absoluteSizeConnection:Disconnect()

        a1.absoluteSizeConnection = nil
    end
end

function v1.render(a1) -- Line: 95; upvalues: Roact (val), LayerCollectorContext (val)
    local createElement = Roact.createElement
    local Provider = LayerCollectorContext.Provider
    local v1 = {value = {absoluteSize = a1.state.absoluteSize, insets = a1.state.insets}}
    local v2 = {}
    local createElement_2 = Roact.createElement
    local v3 = {Visible = false}
    v3[Roact.Ref] = a1.rootRef
    v2.LayerCollectorChildRef = createElement_2("Frame", v3)
    v2.Children = Roact.createFragment(a1.props[Roact.Children])

    return createElement(Provider, v1, v2)
end

return v1