-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.views.NavigationEvents
-- Decompile time: 2.83 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local withNavigation = require(script.Parent.withNavigation)
local Events = require(Parent_2.Events)
local u15 = {
    [Events.WillFocus] = "onWillFocus",
    [Events.DidFocus] = "onDidFocus",
    [Events.WillBlur] = "onWillBlur",
    [Events.DidBlur] = "onDidBlur",
}
local v1 = React.Component:extend("NavigationEvents")

function v1.didMount(a1) -- Line: 51
    a1:subscribeAll()
end

function v1.didUpdate(a1, a2) -- Line: 58
    if a1.props.navigation ~= a2.navigation then
        a1:removeAll()
        a1:subscribeAll()
    end
end

function v1.willUnmount(a1) -- Line: 66
    a1:removeAll()
end

function v1:getPropListener(a2) -- Line: 70; upvalues: u15 (val)
    return self.props[u15[a2]]
end

function v1:subscribeAll() -- Line: 74; upvalues: u15 (val)
    local navigation = self.props.navigation
    self.subscriptions = {}

    for i in u15 do
        self.subscriptions[i] = (navigation.addListener(
            i,
            function(...) -- Line: 80; upvalues: self (val), i (val)
                local v1 = self:getPropListener(i)

                if v1 then
                    v1(...)
                end
            end
        ))
    end
end

function v1:removeAll() -- Line: 90; upvalues: u15 (val)
    local v1

    for i in u15 do
        v1 = self.subscriptions[i]

        if v1 then
            v1.remove()

            self.subscriptions[i] = nil
        end
    end
end

function v1.render(a1) -- Line: 100
    return nil
end

return withNavigation(v1)