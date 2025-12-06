

-- Конфигурация мира
local rooms = {
    ["start"] = {
        desc = "Вы стоите в темной пещере. Виден свет на севере.",
        exits = { north = "hallway" },
        item = "torch"
    },
    ["hallway"] = {
        desc = "Длинный коридор. На востоке дверь, на юге выход.",
        exits = { south = "start", east = "treasure_room" },
        locked = false
    },
    ["treasure_room"] = {
        desc = "Комната, полная золота! Вы выиграли!",
        exits = { west = "hallway" },
        is_end = true
    }
}

local player = {
    room = "start",
    inventory = {},
    alive = true
}

-- Вспомогательные функции
local function print_state()
    local room = rooms[player.room]
    print("\n--------------------------------")
    print("Место: " .. player.room)
    print(room.desc)
    
    local items = ""
    if room.item then
        print("Вы видите здесь: " .. room.item)
    end
    
    io.write("Доступные выходы: ")
    for k, _ in pairs(room.exits) do
        io.write(k .. " ")
    end
    print("\n")
end

local function get_input()
    io.write("> ")
    return io.read()
end

-- Игровой цикл
print("Добро пожаловать в Lua Quest!")

while player.alive do
    print_state()
    local current_room = rooms[player.room]
    
    if current_room.is_end then
        print("Поздравляем! Вы нашли сокровище.")
        break
    end

    local command = get_input()
    
    if command == "take" then
        if current_room.item then
            table.insert(player.inventory, current_room.item)
            print("Вы взяли " .. current_room.item)
            current_room.item = nil
        else
            print("Здесь нечего брать.")
        end
        
    elseif command == "inv" then
        print("Инвентарь: " .. table.concat(player.inventory, ", "))
        
    elseif current_room.exits[command] then
        player.room = current_room.exits[command]
        
    elseif command == "quit" then
        break
    else
        print("Неизвестная команда или путь закрыт. (commands: n, s, e, w, take, inv, quit)")
    end
end
