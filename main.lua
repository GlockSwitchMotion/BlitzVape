-- BlitzVape Main Entry
local workspaceFolder = "blitzvape"

print("BlitzVape initializing...")

-- Ensure library/module directories exist
local function verifyEnvironment()
    local requiredSubfolders = {"assets", "games", "guis", "libraries", "profiles"}
    for _, sub in ipairs(requiredSubfolders) do
        local path = workspaceFolder .. "/" .. sub
        if not isfolder(path) then
            makefolder(path)
        end
    end
end

verifyEnvironment()

-- Load GUI Library
local guilibPath = workspaceFolder .. "/libraries/guilib.lua"
if isfile(guilibPath) then
    local success, err = pcall(function()
        loadstring(readfile(guilibPath))()
    end)
    if not success then
        warn("Failed to execute GUI library: " .. tostring(err))
    end
else
    print("GUI library not found locally. Please add guilib.lua to libraries/")
end
