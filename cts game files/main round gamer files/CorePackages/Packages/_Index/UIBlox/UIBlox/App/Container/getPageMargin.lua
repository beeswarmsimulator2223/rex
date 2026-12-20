-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Container.getPageMargin
-- Decompile time: 0.51 ms

local Parent_3 = script.Parent.Parent.Parent.Parent
local t = require(Parent_3.t)

return function(a1) -- Line: 8; upvalues: t (val)
    assert((t.number(a1)))

    if a1 < 360 then
        return 12
    end

    if a1 < 600 then
        return 24
    end

    return 48
end