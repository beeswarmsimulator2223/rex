-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.useBuildPromptDraft
-- Decompile time: 9.80 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local FFlagBuildExperienceMonetizationNativeUI = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationNativeUI)
local FFlagBuildExperienceDeveloperProductContext = require(BuildExperience.Flags.FFlagBuildExperienceDeveloperProductContext)
local FFlagBuildChatAttachmentTelemetry = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)
local GetBuildPromptDraftStore = require(BuildExperience.Stores.GetBuildPromptDraftStore)
local chatTypes = require(script.Parent.chatTypes)

require(BuildExperience.Telemetry.attachmentTelemetry)

return function(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 21
    -- upvalues: GetBuildPromptDraftStore (val), SignalsReact (val), FFlagBuildExperienceDeveloperProductContext (val)
    -- upvalues: React (val), FFlagBuildExperienceMonetizationNativeUI (val), FFlagBuildChatAttachmentTelemetry (val)
    -- upvalues: chatTypes (val)
    -- types: a1: number?, a2: string?, a3: function, a4: function?, a5: boolean?, a6: table?
    local v1
    local u8 = GetBuildPromptDraftStore()
    local u12 = SignalsReact.useSignalState(u8.getPendingDraft)
    local u19 = nil

    if FFlagBuildExperienceDeveloperProductContext then
        local v2 = React.useRef(a6)
        v2.current = a6
        u19 = v2
    end

    local useEffect = React.useEffect

    local function v3()
        -- Line: 41
        -- upvalues: FFlagBuildExperienceMonetizationNativeUI (upval), a5 (val), u8 (val), u12 (val), a1 (val), a2 (val)
        -- upvalues: FFlagBuildExperienceDeveloperProductContext (upval), u19 (ref)
        -- upvalues: FFlagBuildChatAttachmentTelemetry (upval), chatTypes (upval), a7 (val), a3 (val), a4 (val)
        local addComposerResourceAttachment, current, v1, v2, v3, v4, v5

        if not FFlagBuildExperienceMonetizationNativeUI then
            if u12 ~= nil and u12.universeId == a1 then
                if u12.sessionId ~= nil and u12.sessionId ~= a2 then
                    return
                end

                if not FFlagBuildExperienceDeveloperProductContext and u12.resourceAttachments ~= nil then
                    return
                end

                if FFlagBuildExperienceDeveloperProductContext and u12.resourceAttachments ~= nil then
                    if (if u19 == nil then nil else u19.current) == nil then
                        return
                    end

                    v1 = if not FFlagBuildChatAttachmentTelemetry then nil else {}

                    if FFlagBuildChatAttachmentTelemetry then
                        for m, i5 in u12.resourceAttachments do
                            v5 = chatTypes.getResourceAttachmentUri(i5)

                            if current.findComposerResourceAttachmentIndexByUri(v5) ~= nil then
                                v1[v5] = true
                            end
                        end
                    end

                    current.clearComposerResourceAttachments()

                    v3 = nil
                    v4 = nil

                    for i6, i7 in u12.resourceAttachments, v3, v4 do
                        if current.findComposerResourceAttachmentIndexByUri(chatTypes.getResourceAttachmentUri(i7))
                            == nil then
                            if not FFlagBuildChatAttachmentTelemetry then
                                current.addComposerResourceAttachment(i7)
                            else
                                addComposerResourceAttachment = current.addComposerResourceAttachment
                                v2 = v1[chatTypes.getResourceAttachmentUri(i7)] == true

                                addComposerResourceAttachment(i7, a7, v2)
                            end
                        end
                    end
                end

                a3(u12.text)

                if u12.autoSend ~= true then
                    u8.consumeDraft(a1, a2)
                    return
                end

                if a4 ~= nil and a4() then
                    u8.consumeDraft(a1, a2)
                    return
                end

                return
            end

            return
        end

        if a5 ~= false and u8.getPendingDraft() == u12 then
            if u12 ~= nil and u12.universeId == a1 then
                if u12.sessionId ~= nil and u12.sessionId ~= a2 then
                    return
                end

                if not FFlagBuildExperienceDeveloperProductContext and u12.resourceAttachments ~= nil then
                    return
                end

                if FFlagBuildExperienceDeveloperProductContext and u12.resourceAttachments ~= nil then
                    if (if u19 == nil then nil else u19.current) == nil then
                        return
                    end

                    v1 = if not FFlagBuildChatAttachmentTelemetry then nil else {}

                    if FFlagBuildChatAttachmentTelemetry then
                        for i, j in u12.resourceAttachments do
                            v5 = chatTypes.getResourceAttachmentUri(j)

                            if current.findComposerResourceAttachmentIndexByUri(v5) ~= nil then
                                v1[v5] = true
                            end
                        end
                    end

                    current.clearComposerResourceAttachments()

                    v3 = nil
                    v4 = nil

                    for k, n in u12.resourceAttachments, v3, v4 do
                        if current.findComposerResourceAttachmentIndexByUri(chatTypes.getResourceAttachmentUri(n))
                            == nil then
                            if not FFlagBuildChatAttachmentTelemetry then
                                current.addComposerResourceAttachment(n)
                            else
                                addComposerResourceAttachment = current.addComposerResourceAttachment
                                v2 = v1[chatTypes.getResourceAttachmentUri(n)] == true

                                addComposerResourceAttachment(n, a7, v2)
                            end
                        end
                    end
                end

                a3(u12.text)

                if u12.autoSend ~= true then
                    u8.consumeDraft(a1, a2)
                    return
                end

                if a4 ~= nil and a4() then
                    u8.consumeDraft(a1, a2)
                end
            end
        end
    end

    if not FFlagBuildExperienceMonetizationNativeUI then
        v1 = {u12, u8, a1, a2, a3, a4}
    else
        v1 = {}
        local v4 = a5 ~= false
        v1[1] = u12 or false
        v1[2] = u8
        v1[3] = a1 or false
        v1[4] = a2 or false
        v1[5] = a3
        v1[6] = a4 or false
        v1[7] = v4
    end

    useEffect(v3, v1)
end