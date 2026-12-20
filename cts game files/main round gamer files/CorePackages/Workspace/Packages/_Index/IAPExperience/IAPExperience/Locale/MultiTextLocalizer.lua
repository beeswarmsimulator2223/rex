-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Locale.MultiTextLocalizer
-- Decompile time: 1.77 ms

local Parent = script.Parent.Parent.Parent
local Roact = require(Parent.Roact)
local t = require(Parent.t)
local LocaleRoactContext = require(script.Parent.LocaleRoactContext)
local u19 = t.strictInterface({keys = t.table, render = t.callback})
local u26 = t.strictInterface({key = t.string, params = t.optional(t.table)})

return function(a1) -- Line: 19; upvalues: u19 (val), u26 (val), Roact (val), LocaleRoactContext (val)
    assert((u19(a1)))

    for k, v in pairs(a1.keys) do
        assert((u26(v)))
    end

    local render = a1.render

    return Roact.createElement(
        LocaleRoactContext.Consumer,
        {
            render = function(a1_2) -- Line: 28; upvalues: a1 (val), render (val)
                local v1 = {}

                for k, v in pairs(a1.keys) do
                    v1[k] = (a1_2:Format(v.key, v.params))
                end

                return render(v1)
            end,
        }
    )
end