-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Upload.classifyPostUploadError
-- Decompile time: 0.84 ms

local u0 = {
    {pattern = "failed with status 429", status = "UploadQuotaReached"},
    {pattern = "failed with status -1", status = "NetworkError"},
    {pattern = "failed with status 0", status = "NetworkError"},
    {pattern = "S3 upload failed for chunk", status = "NetworkError"},
    {pattern = "failed with status 5", status = "ServerError"},
    {pattern = "failed with status 4", status = "InvalidRequest"},
    {pattern = "failed to parse response", status = "ServerError"},
    {pattern = "S3 response missing ETag", status = "ServerError"},
    {pattern = "S3 chunk range exceeds", status = "InvalidRequest"},
    {pattern = "CreatePostParams", status = "InvalidRequest"},
    {pattern = "CreatePostAsync:", status = "InvalidRequest"},
    {pattern = "not uploadable", status = "InvalidRequest"},
    {pattern = "Capture data is empty", status = "InvalidRequest"},
    {pattern = "Invalid capture", status = "InvalidRequest"},
    {pattern = "multi-media posts are not yet supported", status = "InvalidRequest"},
    {pattern = "is not enabled", status = "InvalidRequest"},
}
return function(a1) -- Line: 27; upvalues: u0 (val)
    local v1 = tostring(a1)

    for i, j in u0 do
        if string.find(v1, j.pattern, 1, true) then
            return j.status
        end
    end

    return "GenericFailure"
end