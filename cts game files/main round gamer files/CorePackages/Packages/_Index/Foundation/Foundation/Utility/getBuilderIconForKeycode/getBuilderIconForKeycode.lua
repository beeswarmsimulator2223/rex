-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.getBuilderIconForKeycode.getBuilderIconForKeycode
-- Decompile time: 0.80 ms

local Parent = (script:FindFirstAncestor("Foundation")).Parent
local getBuilderIconForKeycode = require(Parent.BuilderIcons).getBuilderIconForKeycode

return function(a1) -- Line: 8; upvalues: getBuilderIconForKeycode (val)
    local success, err = pcall(function() -- Line: 9; upvalues: getBuilderIconForKeycode (upval), a1 (val)
        return getBuilderIconForKeycode(a1)
    end)

    if success then
        return err
    end

    return nil
end