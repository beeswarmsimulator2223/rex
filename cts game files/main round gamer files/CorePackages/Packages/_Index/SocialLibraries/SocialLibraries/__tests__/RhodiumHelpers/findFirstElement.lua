-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.__tests__.RhodiumHelpers.findFirstElement
-- Decompile time: 0.53 ms

local Packages = script:FindFirstAncestor("Packages")
local Element = (require(Packages.Dev.Rhodium)).Element
local findFirstInstance = require(script.Parent.findFirstInstance)

return function(a1, a2) -- Line: 12; upvalues: findFirstInstance (val), Element (val)
    local v1 = findFirstInstance(a1, a2)

    if v1 then
        return Element.new("game." .. v1:GetFullName())
    end

    return nil
end