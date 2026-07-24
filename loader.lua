local workspaceFolder = "blitzvape"

-- 1. Create the folder structure mirroring your workspace layout
local folders = {
    workspaceFolder,
    workspaceFolder .. "/assets",
    workspaceFolder .. "/games",
    workspaceFolder .. "/guis",
    workspaceFolder .. "/libraries",
    workspaceFolder .. "/profiles"
}

for _, folder in ipairs(folders) do
    if not isfolder(folder) then
        makefolder(folder)
    end
end

-- 2. GitHub Raw Base Info
local repoOwner = "GlockSwitchMotion"
local repoName = "BlitzVape"
local branch = "main"
local baseUrl = string.format("https://raw.githubusercontent.com/%s/%s/%s/", repoOwner, repoName, branch)

-- 3. Helper function to download and save files locally
local function downloadFile(path, localPath)
    local success, response = pcall(function()
        return game:HttpGet(baseUrl .. path)
    end)
    if success and response then
        writefile(workspaceFolder .. "/" .. localPath, response)
    else
        warn("Failed to download: " .. path)
    end
end

-- 4. Automatically sync core components on load (uncomment as you add files)
task.spawn(function()
    print("Checking and syncing BlitzVape files...")
    -- downloadFile("libraries/guilib.lua", "libraries/guilib.lua")
    -- downloadFile("main.lua", "main.lua")
end)

-- 5. Execute the main script locally from your workspace folder
if isfile(workspaceFolder .. "/main.lua") then
    loadstring(readfile(workspaceFolder .. "/main.lua"))()
else
    print("Main file not found locally. Please upload main.lua to your GitHub repository.")
end
