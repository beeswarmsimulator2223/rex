-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.createSduiErrorLogger
-- Decompile time: 3.18 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
require(SduiCoreSystem.SduiBuilderTypes)
require(SduiCoreSystem.SduiErrors)

local addSduiErrorContextFields = require(SduiCoreSystem.addSduiErrorContextFields)

return function(a1, a2, a3) -- Line: 17; upvalues: addSduiErrorContextFields (val); types: a3: string?
    local v1 = table.clone(a1)
    local __sduiReportError = v1.__sduiReportError

    if not __sduiReportError then
        __sduiReportError = a1.reportError
    end

    local __sduiErrorContext = a2

    if not __sduiErrorContext then
        __sduiErrorContext = v1.__sduiErrorContext
    end

    v1.__sduiReportError = __sduiReportError
    v1.__sduiErrorContext = __sduiErrorContext

    function v1.reportError(a1, a2, a3_2, ...)
        -- Line: 24
        -- upvalues: __sduiErrorContext (val), addSduiErrorContextFields (upval), a3 (val), __sduiReportError (val)
        -- types: a3_2: string
        local v1 = table.clone(a2)

        if not a2.fullName
            and not a2.rctPath
            and not a2.templateId
            and __sduiErrorContext then
            addSduiErrorContextFields(v1, __sduiErrorContext)
        end

        local name = v1.name or a3
        v1.name = name

        __sduiReportError(a1, v1, a3_2, ...)
    end

    return v1
end