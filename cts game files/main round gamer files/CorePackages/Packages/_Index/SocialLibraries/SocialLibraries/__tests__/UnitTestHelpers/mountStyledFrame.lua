-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.__tests__.UnitTestHelpers.mountStyledFrame
-- Decompile time: 0.71 ms

local Roact = (require(script.Parent.Parent.Parent.dependencies)).Roact
local mockProviders = require(script.Parent.mockProviders)

return function(a1, a2) -- Line: 7; upvalues: mockProviders (val), Roact (val)
    if a2 == nil then
        a2 = Instance.new("Frame")
    end

    local v1 = mockProviders(a1)
    local u15 = Roact.mount(v1, a2)
    local v2 = a2

    return v2,
        function() -- Line: 14; upvalues: Roact (upval), u15 (val), a2 (ref)
            Roact.unmount(u15)
            a2:Destroy()
        end
end