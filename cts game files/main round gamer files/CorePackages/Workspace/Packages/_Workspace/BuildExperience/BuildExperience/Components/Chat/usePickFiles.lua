-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.usePickFiles
-- Decompile time: 6.02 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local getFilePickerService = require(BuildExperience.FilePicker.getFilePickerService)
local FFlagBuildChatFilePickerErrorMessages = require(BuildExperience.Flags.FFlagBuildChatFilePickerErrorMessages)
local FFlagBuildChatCapturesMaxImagesMessage = require(BuildExperience.Flags.FFlagBuildChatCapturesMaxImagesMessage)
local FFlagBuildChatAttachmentTelemetry = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)

return function(a1)
    -- Line: 59
    -- upvalues: React (val), getFilePickerService (val), FFlagBuildChatCapturesMaxImagesMessage (val)
    -- upvalues: FFlagBuildChatFilePickerErrorMessages (val), FFlagBuildChatAttachmentTelemetry (val)
    -- types: a1: table
    local v1
    local pickerOptions = a1.pickerOptions
    local u6 = React.useMemo(
        getFilePickerService,
        {}
    )
    local v2 = {u6, pickerOptions}
    local v3 = React.useMemo(
        function() -- Line: 62; upvalues: u6 (val), pickerOptions (val)
            local v1 = false

            if u6 ~= nil then
                v1 = u6:IsSupported(pickerOptions)
            end

            return v1
        end,
        v2
    )
    local u17 = React.useRef(a1.onAddPickedFiles)
    u17.current = a1.onAddPickedFiles
    local u22 = React.useRef(false)

    React.useEffect(
        function() -- Line: 71; upvalues: u22 (val)
            return function() -- Line: 72; upvalues: u22 (upval)
                u22.current = true
            end
        end,
        {}
    )

    local remainingCount = a1.remainingCount
    local u31 = remainingCount > 0
    local v4 = nil
    local u42 = nil
    local v5 = nil

    if not FFlagBuildChatCapturesMaxImagesMessage then
        local u40
        v1, u40 = React.useState(nil)
        v4 = v1
        u42 = u40
        local v6 = {u31}

        React.useEffect(
            function() -- Line: 87; upvalues: u31 (val), u40 (val)
                if u31 then
                    u40(nil)
                end
            end,
            v6
        )

        v5 = React.useCallback(
            function() -- Line: 92; upvalues: u40 (val)
                u40(nil)
            end,
            {}
        )
    end

    v1 = nil
    local u66 = nil
    local v7 = nil

    if FFlagBuildChatFilePickerErrorMessages then
        local v8, u64 = React.useState(nil)
        v1 = v8
        u66 = u64
        v7 = React.useCallback(
            function() -- Line: 104; upvalues: u64 (val)
                u64(nil)
            end,
            {}
        )
    end

    return {
        pick = if u6 == nil then
            nil
        else
            if not v3 then
                nil
            else
                if a1.onAddPickedFiles == nil then
                    nil
                else
                    function()
                        -- Line: 112
                        -- upvalues: u31 (val), FFlagBuildChatAttachmentTelemetry (upval), a1 (val)
                        -- upvalues: FFlagBuildChatCapturesMaxImagesMessage (upval), u42 (ref), pickerOptions (val)
                        -- upvalues: remainingCount (val), u6 (val), u17 (val), u22 (val)
                        -- upvalues: FFlagBuildChatFilePickerErrorMessages (upval), u66 (ref)
                        if u31 then
                            local u17_2 = table.clone(pickerOptions)
                            u17_2.MaxCount = remainingCount

                            task.spawn(function()
                                -- Line: 130
                                -- upvalues: u6 (upval), u17_2 (val), u17 (upval)
                                -- upvalues: FFlagBuildChatAttachmentTelemetry (upval), a1 (upval), u22 (upval)
                                -- upvalues: FFlagBuildChatFilePickerErrorMessages (upval), u66 (upval)
                                local u4 = u6:PickFilesAsync(u17_2)
                                local current = u17.current

                                if FFlagBuildChatAttachmentTelemetry and a1.onPickFinished ~= nil then
                                    local current_2 = u22.current or current == nil
                                    a1.onPickFinished({
                                        status = u4.Status,
                                        addedCount = if not current_2 then #u4.Files else 0,
                                        truncated = u4.Truncated,
                                    })
                                end

                                if not u22.current and current ~= nil then
                                    if FFlagBuildChatFilePickerErrorMessages then
                                        local u42 = if u4.Status == "Success" then
                                            if not u4.Truncated then nil else "Truncated"
                                        else
                                            if u4.Status == "Cancelled" then
                                                if not u4.Truncated then nil else "Truncated"
                                            else
                                                "Failed"

                                        if u42 ~= nil then
                                            u66(function(a1)
                                                -- Line: 154
                                                -- upvalues: u42 (val), u4 (val)
                                                -- types: a1: table?
                                                return {reason = u42, count = (if not a1 then 0 else a1.count) + 1, addedCount = if u42 ~= "Truncated" then nil else #u4.Files}
                                            end)
                                        end
                                    end

                                    if #u4.Files > 0 then
                                        current(u4.Files)
                                    end

                                    return
                                end

                                for i, j in u4.Files do
                                    j:Destroy()
                                end
                            end)

                            return
                        end

                        if FFlagBuildChatAttachmentTelemetry and a1.onPickFinished ~= nil then
                            a1.onPickFinished({status = "AtLimit", addedCount = 0, truncated = false})
                        end

                        if FFlagBuildChatCapturesMaxImagesMessage then
                            a1.onPickAtLimit()
                            return
                        end

                        u42(function(a1) -- Line: 121; types: a1: number?
                            return (a1 or 0) + 1
                        end)
                    end,
        maxMessageCount = if not FFlagBuildChatCapturesMaxImagesMessage then if not u31 then v4 else nil else nil,
        dismissMaxMessage = v5,
        pickError = v1,
        dismissPickError = v7,
    }
end