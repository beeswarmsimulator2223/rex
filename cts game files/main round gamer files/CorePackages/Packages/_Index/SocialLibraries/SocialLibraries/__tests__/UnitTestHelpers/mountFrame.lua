-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.__tests__.UnitTestHelpers.mountFrame
-- Decompile time: 0.91 ms

local HttpService = game:GetService("HttpService")
local Roact = (require(script.Parent.Parent.Parent.dependencies)).Roact
local mockProviders = require(script.Parent.mockProviders)

return function(a1, a2) -- Line: 17; upvalues: HttpService (val), mockProviders (val), Roact (val)
    local v1 = a2 or {}
    local parent = v1.parent

    if parent == nil then
        parent = Instance.new("Frame")
        parent.Name = HttpService:GenerateGUID(false)
    end

    local v2 = mockProviders(a1, v1)
    local u28 = Roact.mount(v2, parent)
    local v3 = parent

    return v3,
        function() -- Line: 28; upvalues: Roact (upval), u28 (val), parent (ref)
            Roact.unmount(u28)
            parent:Destroy()
        end
end