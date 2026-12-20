-- Script path: game:GetService("CorePackages").Packages._Index.BuilderIcons.BuilderIcons.builderIconPlatformUtils.getBuilderIconForKeycode
-- Decompile time: 1.02 ms

local KeycodeMappings = require(script.Parent.KeycodeMappings)
local Platform = require(script.Parent.Platform)
local getInputPlatform = require(script.Parent.getInputPlatform)

return function(a1) -- Line: 5; upvalues: getInputPlatform (val), KeycodeMappings (val), Platform (val)
    local v1 = getInputPlatform()
    local Name = a1.Name
    local v2 = KeycodeMappings[v1][Name]

    if v2 then
        return v2
    end

    assert(KeycodeMappings[Platform.Default][Name], (("%* has no associated BuilderIcon"):format(Name)))

    return KeycodeMappings[Platform.Default][Name]
end