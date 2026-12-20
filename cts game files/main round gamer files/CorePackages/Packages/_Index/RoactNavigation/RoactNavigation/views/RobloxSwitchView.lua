-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.views.RobloxSwitchView
-- Decompile time: 4.45 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent.Parent
local Object = (require(Parent.LuauPolyfill)).Object
local React = require(Parent.React)
local SceneView = require(Parent_2.SceneView)
local u14 = {keepVisitedScreensMounted = false}
local v1 = React.Component:extend("RobloxSwitchView")

function v1.getDerivedStateFromProps(a1, a2) -- Line: 16; upvalues: Object (val), u14 (val)
    local state = a1.navigation.state
    local key = state.routes[state.index].key
    local descriptors = a1.descriptors
    local assign = Object.assign
    local keepVisitedScreensMounted = (assign(
        table.clone(u14),
        a1.navigationConfig or {}
    )).keepVisitedScreensMounted
    local v1 = {[key] = true}

    if keepVisitedScreensMounted and a2.visitedScreenKeys then
        for i in a2.visitedScreenKeys do
            if descriptors[i] ~= nil then
                v1[i] = true
            end
        end
    end

    return {visitedScreenKeys = v1}
end

function v1.init(a1) -- Line: 44
    a1.state = {}
end

function v1.render(a1) -- Line: 48; upvalues: React (val), SceneView (val)
    local v1, v2
    local state = a1.props.navigation.state
    local screenProps = a1.props.screenProps
    local descriptors = a1.props.descriptors
    local visitedScreenKeys = a1.state.visitedScreenKeys
    local key = state.routes[state.index].key
    local v3 = {}
    local v4 = nil
    local v5 = nil

    for i, j in descriptors, v4, v5 do
        v1 = i == key

        if visitedScreenKeys[i] == true then
            v2 = "card_" .. i
            v3[v2] = (React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    ClipsDescendants = false,
                    BorderSizePixel = 0,
                    Size = UDim2.new(1, 0, 1, 0),
                    Visible = v1,
                },
                {
                    Content = React.createElement(
                        SceneView,
                        {
                            component = j.getComponent(),
                            navigation = j.navigation,
                            screenProps = screenProps,
                        }
                    ),
                }
            ))
        end
    end

    return React.createElement("Folder", nil, v3)
end

return v1