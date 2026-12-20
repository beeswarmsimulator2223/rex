-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppDebug.AppDebug
-- Decompile time: 1.91 ms

local function u0() -- Line: 26
end

local DevOnly = script:FindFirstChild("DevOnly")
local u6 = false
local u7 = nil

return {
    ["jest.config"] = script["jest.config"],
    dumpInstanceTree = require(script.dumpInstanceTree),
    idFor = require(script.idFor),
    littleTraceback = require(script.littleTraceback),
    logTreeGraphviz = require(script.logTreeGraphviz),
    LogTree = require(script.LogTree),
    register = function() -- Line: 33; upvalues: DevOnly (val), u0 (val), u6 (ref), u7 (ref)
        if _G.ENVIRONMENT ~= "PRODUCTION" and DevOnly ~= nil then
            if u6 then
                return u7 or u0
            end

            u6 = true
            local u8 = {}
            u8[1] = (require(DevOnly.TagAnnotation.TagAnnotationSection))

            function u7() -- Line: 47; upvalues: u8 (val), u6 (upval), u7 (upval)
                for i, j in u8 do
                    j()
                end

                u6 = false
                u7 = nil
            end

            return u7
        end

        return u0
    end,
}