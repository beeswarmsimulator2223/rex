-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.System.processCollectionConfig
-- Decompile time: 3.14 ms

local Parent = (script:FindFirstAncestor("ServerDrivenUi")).Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiBuilder = SduiCoreSystem.SduiBuilder
local SduiErrors = SduiCoreSystem.SduiErrors
local v1 = game:DefineFastString("SduiEagerProcessCollectionIds", "400000000")
local u17 = {}

for i in v1:gmatch("(%w+)") do
    u17[i] = true
end

return function(a1, a2, a3) -- Line: 21; upvalues: u17 (val), SduiBuilder (val), SduiErrors (val); types: a2: string
    if a2 and u17[tostring(a2)] then
        local u13 = ("%*-%*"):format(a3.appPage, a2)
        local success, err = pcall(function()
            -- Line: 30
            -- upvalues: SduiBuilder (upval), a1 (val), a3 (val), u13 (val)
            local v1, v2 = SduiBuilder.tryCreateEagerProcessedComponentConfig(
                a1,
                a3,
                u13,
                {},
                true
            )

            if v1 then
                return v2
            end

            error(v2)
        end)

        if success and err then
            return err
        end

        a3.dependencies.logger.reportError(
            SduiErrors.SduiErrorType.FailedToEagerlyProcess,
            {
                name = u13,
                message = ("Failed to process collection config %*"):format(if typeof(err) ~= "string" then "" else err),
            },
            a3.appPage
        )

        return a1
    end

    return a1
end