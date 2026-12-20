-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.Panel.getCommentsPanelState
-- Decompile time: 10.11 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent

require(Parent.MomentsTypes)

local LoadStatus = require(Moments.Components.Comments.GetCommentCollectionStore.CommentCollectionTypes).LoadStatus
local u16 = {
    MomentUnavailable = true,
    MomentNotFound = true,
    MomentNotVisible = true,
    ViewerNotEligibleToRead = true,
}
local u17 = {
    CommentsDisabledByCreator = true,
    MomentUnavailable = true,
    MomentNotFound = true,
    MomentNotVisible = true,
    ViewerNotEligibleToRead = true,
    ViewerNotEligibleToWrite = true,
}

return function(a1, a2) -- Line: 38; upvalues: LoadStatus (val), u17 (val), u16 (val)
    local creatorEnabled, errorCode, v1, v2, v3, v4, v5
    local dispatch = 0

    while true do
        if dispatch < 23 then
            if dispatch < 11 then
                if dispatch < 5 then
                    if dispatch < 2 then
                        if dispatch < 1 then
                            errorCode = a2.errorCode
                            dispatch = if a1 == nil then 2 else 1
                        else
                            v1 = true
                            dispatch = if a1.viewerCanWrite == false then 5 else 2
                        end
                    elseif dispatch < 3 then
                        dispatch = if errorCode == "ViewerNotEligibleToWrite" then 4 else 3
                    else
                        v1 = not (dispatch < 4)
                        dispatch = 5
                    end
                elseif dispatch < 8 then
                    if dispatch < 6 then
                        dispatch = if a2.initialLoadStatus == LoadStatus.Success then 7 else 6
                    else
                        v2 = not (dispatch < 7)
                        dispatch = 8
                    end
                elseif dispatch < 9 then
                    creatorEnabled = not v1
                    dispatch = if not creatorEnabled then 16 else 9
                elseif dispatch < 10 then
                    dispatch = if a1 == nil then 12 else 10
                else
                    creatorEnabled = a1.creatorEnabled
                    dispatch = if not creatorEnabled then 16 else 11
                end
            elseif dispatch < 17 then
                if dispatch < 14 then
                    if dispatch < 12 then
                        creatorEnabled = a1.viewerCanRead
                        dispatch = if not creatorEnabled then 16 else 12
                    elseif dispatch < 13 then
                        creatorEnabled = true
                        dispatch = if errorCode == nil then 16 else 13
                    else
                        dispatch = if u17[errorCode] ~= true then 15 else 14
                    end
                elseif dispatch < 15 then
                    creatorEnabled = false
                    dispatch = 16
                elseif dispatch < 16 then
                    creatorEnabled = true
                    dispatch = 16
                else
                    v4 = false
                    v5 = false
                    dispatch = if v2 then 19 else 17
                end
            elseif dispatch < 20 then
                dispatch = if dispatch < 18 then
                    if a1 == nil then 19 else 18
                else
                    if dispatch < 19 then
                        if a1.viewerCanRead == false then 21 else 19
                    else
                        if errorCode == nil then 22 else 20
            elseif dispatch < 21 then
                dispatch = if u16[errorCode] ~= true then 22 else 21
            elseif dispatch < 22 then
                v3 = "unavailable"
                v4 = true
                dispatch = 45
            else
                dispatch = if errorCode ~= "CommentsDisabledByCreator" then 24 else 23
            end
        elseif dispatch < 34 then
            if dispatch < 28 then
                if dispatch < 25 then
                    if dispatch < 24 then
                        v3 = "disabled"
                        v1 = false
                        dispatch = 45
                    else
                        dispatch = if v2 then 28 else 25
                    end
                elseif dispatch < 26 then
                    dispatch = if a1 == nil then 28 else 26
                elseif dispatch < 27 then
                    dispatch = if a1.creatorEnabled ~= false then 28 else 27
                else
                    v3 = "disabled"
                    v1 = false
                    dispatch = 45
                end
            elseif dispatch < 31 then
                dispatch = if dispatch < 29 then
                    if a1 ~= nil then 32 else 29
                else
                    if dispatch < 30 then
                        if a2.initialLoadStatus == LoadStatus.Failed then 32 else 30
                    else
                        if v2 then 32 else 31
            elseif dispatch < 32 then
                v3 = "loading"
                dispatch = 45
            else
                dispatch = if dispatch < 33 then
                    if #a2.orderedCommentIds > 0 then 35 else 33
                else
                    if a2.pendingSubmission == nil then 36 else 34
            end
        elseif dispatch < 40 then
            if dispatch < 37 then
                if dispatch < 35 then
                    dispatch = if a2.initialLoadStatus == LoadStatus.Failed then 36 else 35
                elseif dispatch < 36 then
                    v3 = "list"
                    dispatch = 45
                else
                    dispatch = if a2.loadMoreStatus ~= LoadStatus.Failed then 38 else 37
                end
            elseif dispatch < 38 then
                v3 = "unavailable"
                v5 = true
                dispatch = 45
            else
                dispatch = if dispatch < 39 then
                    if not v2 then 42 else 39
                else
                    if not a2.hasMore then 41 else 40
            end
        elseif dispatch < 43 then
            if dispatch < 41 then
                v3 = "loading"
                dispatch = 45
            elseif dispatch < 42 then
                v3 = "empty"
                dispatch = 45
            else
                dispatch = if a2.initialLoadStatus ~= LoadStatus.Failed then 44 else 43
            end
        else
            if dispatch < 44 then
                v3 = "unavailable"
                v5 = true
            else
                if not (dispatch < 45) then
                    return {
                        contentState = v3,
                        isReadOnly = v1,
                        shouldClose = v4,
                        canRetryInitial = v5,
                        canCompose = creatorEnabled,
                    }
                end

                v3 = "loading"
            end

            dispatch = 45
        end
    end
end