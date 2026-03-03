# 🔮 AI Oracle for Luanti

**AI Oracle** è una mod per Luanti (Minetest) che introduce un blocco speciale capace di connettersi a un'Intelligenza Artificiale locale tramite **Ollama**. Interroga il "Grande Oracolo" direttamente nel gioco per ricevere risposte generate in tempo reale.

----------

## 🚀 Requisiti Preliminari

Questa mod non è "plug-and-play". Per funzionare, richiede un'istanza di **Ollama** attiva (preferibilmente in un container Docker) sullo stesso server o raggiungibile in rete.

### 1. Configurazione di Ollama (Docker)

Assicurati che Ollama sia in esecuzione e che abbia un modello (LLM) scaricato.

> **Nota sulla RAM:** L'esecuzione di LLM è dispendiosa. Si consiglia di utilizzare modelli leggeri (come `tinyllama` o `phi3`) per contenere il consumo di memoria sul server.

Esempio di avvio rapido:

Bash

```
docker run -d -v ollama:/root/.ollama -p 11434:11434 --name ollama ollama/ollama
docker exec -it ollama ollama run phi3

```

### 2. Networking (Docker IP)

Se Luanti e Ollama girano in container separati, la mod potrebbe non raggiungere `localhost`. In questo caso, dovrai utilizzare l'IP interno della rete Docker (es. `http://172.17.0.2:11434`).

----------

## 🛠 Installazione e Configurazione

### 1. Permessi di Sicurezza

Luanti blocca le richieste HTTP delle mod per sicurezza. Devi autorizzare esplicitamente **AI Oracle**. Apri il tuo file `minetest.conf` e aggiungi la seguente riga:

Snippet di codice

```
secure.http_mods = ai_oracle

```

### 2. Impostazioni della Mod

Puoi configurare l'indirizzo dell'API e il modello da utilizzare direttamente dal menu **Impostazioni Avanzate** di Luanti o aggiungendo queste righe al `minetest.conf`:

Snippet di codice

```
ai_oracle.url = http://172.17.0.2:11434  # Sostituisci con l'IP della tua rete Docker
ai_oracle.model = phi3                   # Il modello che hai scelto

```

----------

## 🎮 Come si usa

1.  **Crea il Blocco:** Trova il blocco "AI Oracle" nell'inventario (o usa il recipe se previsto).
    
2.  **Piazza il Blocco:** Posizionalo nel mondo.
    
3.  **Interagisci:** Clicca con il tasto destro sul blocco per aprire l'interfaccia, scrivi la tua domanda e attendi la risposta dell'IA.
    

----------

## 📸 Screenshot

<img src="ai_oracle_screenshot.png" width="600" alt="Anteprima AI Oracle">
----------


## 📄 Licenza Questo progetto è distribuito sotto licenza **GNU GPLv3**. 
Consulta il file `LICENSE` incluso nella repository per il testo completo della

----------

### Prossimo passo consigliato

Ti suggerisco di creare anche un file chiamato **`settingtypes.txt`** nella cartella della mod. Se incolli questo codice lì dentro, gli utenti vedranno i campi per l'IP e il Modello direttamente nell'interfaccia grafica di Luanti:

Plaintext

```
ai_oracle.url (URL API Ollama) string http://localhost:11434
ai_oracle.model (Modello LLM) string llama3
