-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.FoundationFork.TextArea.useComposerFocusLock
-- Decompile time: 1.61 ms

local Parent = (game:GetService("CorePackages")).Packages._Index.Foundation.Foundation.Parent
local React = require(Parent.React)

return function(a1, a2) -- Line: 16; upvalues: React (val); types: a1: boolean, a2: table
    local v1 = {a1}
    React.useEffect(
        function() -- Line: 17; upvalues: a2 (val), a1 (val)
            local current

            for i, j in a2 do
                current = j.current

                if current ~= nil then
                    if not a1 then
                        current.TextEditable = true
                        current.Active = true
                    else
                        current.TextEditable = false
                        current.Active = false

                        current:ReleaseFocus()
                    end
                end
            end
        end,
        v1
    )
end