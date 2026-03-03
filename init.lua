-- Ottieni l'accesso alle API HTTP (necessario per parlare con Docker)
local http = minetest.request_http_api()

-- Funzione per inviare la domanda a Ollama
local function chiedi_all_ia(player_name, domanda)
    if not http then
        minetest.chat_send_player(player_name, "Errore: Modulo HTTP non abilitato!")
        return
    end

    minetest.chat_send_player(player_name, "§7[Oracolo sta riflettendo...]")

    http.fetch({
        url = "http://localhost:11434/api/chat",
        method = "POST",
        timeout = 20,
        data = minetest.write_json({
            model = "llama3.2:1b", -- Assicurati di aver scaricato questo modello nel container
            messages = {
                {role = "system", content = "Sei un saggio oracolo nel mondo di Luanti. Rispondi in italiano in modo breve e mistico."},
                {role = "user", content = domanda}
            },
            stream = false
        }),
    }, function(res)
        if res.completed and res.code == 200 then
            local response = minetest.parse_json(res.data)
            if response and response.message then
                local testo = response.message.content
                minetest.chat_send_player(player_name, "§6[Oracolo]: §f" .. testo)
            end
        else
            minetest.chat_send_player(player_name, "L'Oracolo è rimasto in silenzio... (Errore connessione)")
        end
    end)
end

-- Registrazione del Blocco IA
minetest.register_node("ai_oracle:oracle_block", {
    description = "Blocco dell'Oracolo IA",
    tiles = {"default_obsidian.png^[colorize:#4b0082:50"}, -- Un blocco viola scuro
    groups = {cracky = 1},
    on_rightclick = function(pos, node, clicker, itemstack, pointed_thing)
        local name = clicker:get_player_name()
        minetest.show_formspec(name, "ai_oracle:form",
            "size[6,4]" ..
            "field[0.5,1;5,1;question;Cosa vuoi sapere?;]" ..
            "button_exit[2,3;2,1;ask;Interroga]")
    end,
})

-- Gestione dell'invio dal Formspec
minetest.register_on_player_receive_fields(function(player, formname, fields)
    if formname == "ai_oracle:form" and fields.ask and fields.question ~= "" then
        chiedi_all_ia(player:get_player_name(), fields.question)
    end
end)
