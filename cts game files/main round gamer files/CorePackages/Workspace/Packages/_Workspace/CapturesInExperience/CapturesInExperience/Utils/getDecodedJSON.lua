-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Utils.getDecodedJSON
-- Decompile time: 0.86 ms

local HttpService = game:GetService("HttpService")
return function(a1) -- Line: 3; upvalues: HttpService (val); types: a1: string
    local success, err = pcall(function() -- Line: 4; upvalues: HttpService (upval), a1 (val)
        return HttpService:JSONDecode(a1)
    end)

    if success then
        return err
    end

    if not _G.__TEST_SUITE_PACKAGE__ and not _G.__TESTEZ_RUNNING_TEST__ then
        warn(debug.traceback("Failed to decode JSON: " .. a1))
        return nil
    end

    return nil
end