-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.addSduiErrorContextFields
-- Decompile time: 2.14 ms

require(script.Parent.SduiErrors)
return function(a1, a2) -- Line: 7
    if a2 then
        a1.fullName = a2.fullName
        a1.rctPath = a2.rctPath
        a1.templateId = a2.templateId
    end
end