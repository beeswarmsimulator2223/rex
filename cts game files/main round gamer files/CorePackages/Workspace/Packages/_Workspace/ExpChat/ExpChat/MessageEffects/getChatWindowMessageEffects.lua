-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.MessageEffects.getChatWindowMessageEffects
-- Decompile time: 1.12 ms

local u5 = {(require(script.Parent.MessageEffect)).ChatWindowEnlarge}
return function(a1) -- Line: 14; upvalues: u5 (val); types: a1: table?
    local v1 = {}

    if a1 then
        for i, j in u5 do
            if table.find(a1, j) then
                table.insert(v1, j)
            end
        end
    end

    return v1
end