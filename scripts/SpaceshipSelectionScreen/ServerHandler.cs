using Godot;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using Websocket.Client;
using System.Threading;
using System.Reactive.Linq;

public partial class ServerHandler : Node
{
	// URL des Servers
	private const string SERVER_URL = "wss://softwaregrund.pro/jekt/ws/color";

	// WebSocketClient erstellen
	private WebsocketClient websocket;

	private Godot.Collections.Dictionary resultDict;
	private ManualResetEventSlim responseEvent;

	public Godot.Collections.Dictionary GetCodeAndColor()
	{
		resultDict = new Godot.Collections.Dictionary();
		responseEvent = new ManualResetEventSlim(false);

		var uri = new Uri(SERVER_URL);
		websocket = new WebsocketClient(uri);

		// Ereignisse abonnieren
		websocket.MessageReceived
			.Where(msg => msg.Text != null)
			.Subscribe(msg => OnMessageReceived(msg.Text));

		websocket.DisconnectionHappened.Subscribe(info => GD.Print("Verbindung getrennt: ", info.Type));

		websocket.ReconnectionHappened.Subscribe(info => GD.Print("Verbindung wiederhergestellt: ", info.Type));

		try
		{
			// WebSocket starten
			websocket.Start();

			GD.Print("Verbinden...");

			// Anfrage erstellen
			var request = new Dictionary<string, string>
			{
				{ "messageType", "COLOR_REQUEST" }
			};

			// Dictionary in JSON-String serialisieren
			string requestJson = JsonConvert.SerializeObject(request);

			// Nachricht senden
			websocket.Send(requestJson);

			GD.Print("Anfrage gesendet: ", requestJson);

			// Auf die Antwort warten (Blockiert den Hauptthread)
			responseEvent.Wait(5000); // Timeout nach 5 Sekunden

			// Verbindung schließen
			websocket.Stop(System.Net.WebSockets.WebSocketCloseStatus.NormalClosure, "Done");

			if (resultDict.Count == 0)
			{
				GD.PrintErr("Keine Antwort vom Server erhalten.");
				return null;
			}

			return resultDict;
		}
		catch (Exception ex)
		{
			GD.PrintErr("Fehler bei GetCodeAndColor: ", ex.Message);
			return null;
		}
	}

	private void OnMessageReceived(string message)
	{
		GD.Print("Nachricht erhalten: ", message);

		// JSON-String in Dictionary deserialisieren
		var parsedDictionary = JsonConvert.DeserializeObject<Dictionary<string, object>>(message);

		if (parsedDictionary != null)
		{
			// Variablen extrahieren
			int code = 0;
			string color = "";

			if (parsedDictionary.ContainsKey("code"))
			{
				code = Convert.ToInt32(parsedDictionary["code"]);
			}

			if (parsedDictionary.ContainsKey("color"))
			{
				color = parsedDictionary["color"].ToString();
			}

			// Variablen ausgeben
			GD.Print("Code: ", code);
			GD.Print("Color: ", color);

			// Ergebnis erstellen
			resultDict["code"] = code;
			resultDict["color"] = color;

			// Signal setzen, um den Wartemechanismus zu beenden
			responseEvent.Set();
		}
		else
		{
			GD.Print("Fehler beim Parsen der Antwort");

			// Signal setzen, um den Wartemechanismus zu beenden
			responseEvent.Set();
		}
	}

	private void OnConnectionClosed(DisconnectionInfo info)
	{
		GD.Print("WebSocket-Verbindung getrennt. Grund: ", info.CloseStatusDescription);
	}
}
