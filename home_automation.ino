#include <ESP8266WiFi.h>
#include <DNSServer.h>
#include <ESP8266WebServer.h>
#include <WiFiManager.h>

const char* ssid = "devil";
const char* password = "03092004";

const int relay1Pin = D1;  // Define the GPIO pin for the first relay
bool relay1status = LOW;
const int relay2Pin = D2;  // Define the GPIO pin for the second relay
bool relay2status = LOW;
const int relay3Pin = D3;  // Define the GPIO pin for the third relay
bool relay3status = LOW;

ESP8266WebServer server(80);

void setup() {
  // Initialize serial communication
  Serial.begin(115200);
  delay(100);
  // Initialize relay pins as outputs
  pinMode(relay1Pin, OUTPUT);
  pinMode(relay2Pin, OUTPUT);
  pinMode(relay3Pin, OUTPUT);

  Serial.println("Connecting to ");
  Serial.println(ssid);

  //connect to your local wi-fi network
  WiFi.begin(ssid, password);

  //check wi-fi is connected to wi-fi network
  while (WiFi.status() != WL_CONNECTED) {
  delay(1000);
  Serial.print(".");
  }
  Serial.println("");
  Serial.println("WiFi connected..!");
  Serial.print("Got IP: ");
  Serial.println(WiFi.localIP());

  server.on("/", handle_OnConnect);
  server.on("/relay1on", handle_relay1on);
  server.on("/relay1off", handle_relay1off);
  server.on("/relay2on", handle_relay2on);
  server.on("/relay2off", handle_relay2off);
  server.on("/relay3on", handle_relay3on);
  server.on("/relay3off", handle_relay3off);
  server.onNotFound(handle_NotFound);

  server.begin();
  Serial.println("HTTP server started");
}
void loop() {
  server.handleClient();
  if(relay1status)
  {digitalWrite(relay1Pin, HIGH);}
  else
  {digitalWrite(relay1Pin, LOW);}
  
  if(relay2status)
  {digitalWrite(relay2Pin, HIGH);}
  else
  {digitalWrite(relay2Pin, LOW);}

  if(relay3status)
  {digitalWrite(relay3Pin, HIGH);}
  else
  {digitalWrite(relay3Pin, LOW);}
}

void handle_OnConnect() {
  relay1status = LOW;
  relay2status = LOW;
  relay3status = LOW;
  Serial.println("GPIO1 Status: OFF | GPIO2 Status: OFF | GPIO3 Status: OFF");
  server.send(200, "text/html", SendHTML(relay1status,relay2status,relay3status)); 
}

void handle_relay1on() {
  relay1status = HIGH;
  Serial.println("GPIO1 Status: ON");
  server.send(200, "text/html", SendHTML(true,relay2status,relay3status)); 
}

void handle_relay1off() {
  relay1status = LOW;
  Serial.println("GPIO1 Status: OFF");
  server.send(200, "text/html", SendHTML(false,relay2status,relay3status)); 
}

void handle_relay2on() {
  relay2status = HIGH;
  Serial.println("GPIO2 Status: ON");
  server.send(200, "text/html", SendHTML(relay1status,true,relay3status)); 
}

void handle_relay2off() {
  relay2status = LOW;
  Serial.println("GPIO2 Status: OFF");
  server.send(200, "text/html", SendHTML(relay1status,false,relay3status)); 
}

void handle_relay3on() {
  relay3status = HIGH;
  Serial.println("GPIO3 Status: ON");
  server.send(200, "text/html", SendHTML(relay1status,relay2status,true)); 
}

void handle_relay3off() {
  relay3status = LOW;
  Serial.println("GPIO3 Status: OFF");
  server.send(200, "text/html", SendHTML(relay1status,relay2status,false)); 
}

void handle_NotFound(){
  server.send(404, "text/plain", "Not found");
}

String SendHTML(uint8_t relay1stat,uint8_t relay2stat,uint8_t relay3stat){
  String ptr = "<!DOCTYPE html> <html>\n";
  ptr +="<head><meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0, user-scalable=no\">\n";
  ptr +="<title>LED Control</title>\n";
  ptr +="<style>html { font-family: Helvetica; display: inline-block; margin: 0px auto; text-align: center;}\n";
  ptr +="body{margin-top: 50px;} h1 {color: #444444;margin: 50px auto 30px;} h3 {color: #444444;margin-bottom: 50px;}\n";
  ptr +=".button {display: block;width: 80px;background-color: #1abc9c;border: none;color: white;padding: 13px 30px;text-decoration: none;font-size: 25px;margin: 0px auto 35px;cursor: pointer;border-radius: 4px;}\n";
  ptr +=".button-on {background-color: #1abc9c;}\n";
  ptr +=".button-on:active {background-color: #16a085;}\n";
  ptr +=".button-off {background-color: #34495e;}\n";
  ptr +=".button-off:active {background-color: #2c3e50;}\n";
  ptr +="p {font-size: 14px;color: #888;margin-bottom: 10px;}\n";
  ptr +="</style>\n";
  ptr +="</head>\n";
  ptr +="<body>\n";
  ptr +="<h1>Home Automation System</h1>\n";
    ptr +="<h3> Using NodeMCU and Relay Board </h3>\n";
  
   if(relay1stat)
  {ptr +="<p>Red Bulb: OFF</p><a class=\"button button-off\" href=\"/relay1off\">ON</a>\n";}
  else
  {ptr +="<p>Red Bulb: ON</p><a class=\"button button-on\" href=\"/relay1on\">OFF</a>\n";}

  if(relay2stat)
  {ptr +="<p>Green bulb: OFF</p><a class=\"button button-off\" href=\"/relay2off\">ON</a>\n";}
  else
  {ptr +="<p>Green bulb: ON</p><a class=\"button button-on\" href=\"/relay2on\">OFF</a>\n";}

  if(relay3stat)
  {ptr +="<p>Socket: OFF</p><a class=\"button button-off\" href=\"/relay3off\">ON</a>\n";}
  else
  {ptr +="<p>Socket: ON</p><a class=\"button button-on\" href=\"/relay3on\">OFF</a>\n";}

  ptr +="</body>\n";
  ptr +="</html>\n";
  return ptr;
}
