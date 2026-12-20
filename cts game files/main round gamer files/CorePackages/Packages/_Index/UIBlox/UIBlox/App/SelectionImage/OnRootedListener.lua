-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.SelectionImage.OnRootedListener
-- Decompile time: 1.08 ms

local Parent = script.Parent.Parent.Parent.Parent
local t = require(Parent.t)
local Roact = require(Parent.Roact)
local v1 = Roact.Component:extend("OnRootedListener")
v1.validateProps = t.strictInterface({onRooted = t.callback})

function v1.init(a1) -- Line: 16
    function a1.onAncestryChanged(a1_2) -- Line: 17; upvalues: a1 (val)
        if a1_2:IsDescendantOf(game) then
            a1.props.onRooted(a1_2)
        end
    end
end

function v1.render(a1) -- Line: 24; upvalues: Roact (val)
    local createElement = Roact.createElement
    local v1 = {}
    v1[Roact.Event.AncestryChanged] = a1.onAncestryChanged

    return createElement("Folder", v1)
end

return v1