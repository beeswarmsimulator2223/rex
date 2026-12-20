-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Utils.makeTextOverlayEditsForEditor
-- Decompile time: 1.18 ms

local Parent = script:FindFirstAncestor("MomentsCreation").Parent
local Dash = require(Parent.Dash)

require(Parent.MomentsTypes)

return function(a1, a2, a3) -- Line: 21; upvalues: Dash (val); types: a1: table?, a3: number
    local u5 = if not (a3 > 0) then 1 else a3

    if a1 and #a1 ~= 0 then
        return Dash.map(
            a1,
            function(a1) -- Line: 34; upvalues: u5 (val), Dash (upval)
                return Dash.joinDeep(
                    a1,
                    {
                        scale = 1 / u5,
                        textOverlayStyle = {
                            fontSize = a1.textOverlayStyle.fontSize * (a1.scale * u5),
                        },
                    }
                )
            end
        )
    end

    return {
        Dash.joinDeep(
            a2,
            {scale = 1 / u5}
        ),
    }
end