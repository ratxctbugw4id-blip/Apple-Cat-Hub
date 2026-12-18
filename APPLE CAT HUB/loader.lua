local SEA_URLS = {
    [2753915549] = "loadstring(game:HttpGet("https://raw.githubusercontent.com/ratxctbugw4id-blip/Apple-Cat-Hub/refs/heads/main/APPLE%20CAT%20HUB/sea1.lua"))()",
    [4442272183] = "loadstring(game:HttpGet("https://raw.githubusercontent.com/ratxctbugw4id-blip/Apple-Cat-Hub/refs/heads/main/APPLE%20CAT%20HUB/sea2.lua"))()",
    [7449423635] = "loadstring(game:HttpGet("https://raw.githubusercontent.com/ratxctbugw4id-blip/Apple-Cat-Hub/refs/heads/main/APPLE%20CAT%20HUB/sea3.lua"))()",
}

local currentSea = nil

local function isPlaceholder(url)
    return url == "link-script-sea1" or url == "link-script-sea2" or url == "link-script-sea3"
end

local function loadSea(url)
    if not url or isPlaceholder(url) then
        warn("[Apple Cat Hub] URL belum diisi: " .. tostring(url))
        return
    end
    local ok, err = pcall(function()
        loadstring(game:HttpGet(url))()
    end)
    if not ok then
        warn("[Apple Cat Hub] Gagal load script: " .. tostring(err))
    end
end

local function checkAndLoad()
    local url = SEA_URLS[game.PlaceId]
    if url and url ~= currentSea then
        currentSea = url
        loadSea(url)
    end
end

checkAndLoad()

game:GetService("Workspace").ChildAdded:Connect(function()
    task.wait(1)
    local url = SEA_URLS[game.PlaceId]
    if url and url ~= currentSea then
        currentSea = url
        loadSea(url)
    end
end)

task.spawn(function()
    while task.wait(5) do
        local url = SEA_URLS[game.PlaceId]
        if url and url ~= currentSea then
            currentSea = url
            loadSea(url)
        end
    end
end)
