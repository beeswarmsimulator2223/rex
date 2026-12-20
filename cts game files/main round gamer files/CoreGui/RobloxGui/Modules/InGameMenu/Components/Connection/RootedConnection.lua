-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.Connection.RootedConnection
-- Decompile time: 1.95 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local t = InGameMenuDependencies.t
local v1 = Roact.PureComponent:extend("RootedConnection")
v1.validateProps = t.strictInterface({render = t.callback})

function v1.init(a1) -- Line: 17; upvalues: Roact (val)
    a1.state = {isRooted = false}
    a1.rootRef = Roact.createRef()

    function a1.onAncestryChanged(a1_2) -- Line: 24; upvalues: a1 (val)
        if a1_2:IsDescendantOf(game) then
            a1:setState({isRooted = true})
        end
    end
end

function v1.render(a1) -- Line: 33; upvalues: Roact (val)
    local createFragment = Roact.createFragment
    local v1 = {Content = a1.props.render(a1.state.isRooted)}
    local createElement = Roact.createElement
    local v2 = {}
    v2[Roact.Event.AncestryChanged] = a1.onAncestryChanged
    v2[Roact.Ref] = a1.rootRef
    v1.Folder = createElement("Folder", v2)

    return createFragment(v1)
end

function v1.didMount(a1) -- Line: 43
    if (a1.rootRef:getValue()):IsDescendantOf(game) then
        a1:setState({isRooted = true})
    end
end

return v1