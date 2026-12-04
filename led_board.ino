const int green_led = 18;
const int yellow_led = 19;
const int red_led = 21;

String command = "";

void setup() {
  
  Serial.begin(115200);

  pinMode(green_led, OUTPUT);
  pinMode(yellow_led, OUTPUT);
  pinMode(red_led, OUTPUT);

  Serial.println("READY TO RECEIVE COMMANDS");  
  
}

void blink(int pin, int ms, int times) {
  for (int i = 0; i < times; i++) {
    digitalWrite(pin, HIGH);
    delay(ms);
    digitalWrite(pin, LOW);
    delay(ms);
  }
}

void all_blink(int ms, int times) {
  for (int i = 0; i < times; i++) {
    digitalWrite(green_led, HIGH);
    digitalWrite(yellow_led, HIGH);
    digitalWrite(red_led, HIGH);
    delay(ms);
    digitalWrite(green_led, LOW);
    digitalWrite(yellow_led, LOW);
    digitalWrite(red_led, LOW);
    delay(ms);
  }
}

void toggle(int pin) {
  digitalWrite(pin, !digitalRead(pin));
}

void loop() {

  if (Serial.available() > 0) {

    command = Serial.readStringUntil('\n');
    command.trim();

    if (command == "green_led_on") {
      digitalWrite(green_led, HIGH);
      Serial.println("GREEN LED ON");
    }

    else if (command == "green_led_off") {
      digitalWrite(green_led, LOW);
      Serial.println("GREEN LED OFF");
    }

    else if (command == "green_led_toggle") {
      toggle(green_led);
      Serial.println("GREEN LED TOGGLED");
    }

    else if (command == "green_led_blink") {
      blink(green_led, 250, 5);
      Serial.println("GREEN LED BLINKING");
    }

    else if (command == "yellow_led_on") {
      digitalWrite(yellow_led, HIGH);
      Serial.println("YELLOW LED ON");
    }

    else if (command == "yellow_led_off") {
      digitalWrite(yellow_led, LOW);
      Serial.println("YELLOW LED OFF");
    }

    else if (command == "yellow_led_toggle") {
      toggle(yellow_led);
      Serial.println("YELLOW LED TOGGLED");
    }

    else if (command == "yellow_led_blink") {
      blink(yellow_led, 250, 5);
      Serial.println("YELLOW LED BLINKING");
    }

    else if (command == "red_led_on") {
      digitalWrite(red_led, HIGH);
      Serial.println("RED LED ON");
    }

    else if (command == "red_led_off") {
      digitalWrite(red_led, LOW);
      Serial.println("RED LED OFF");
    }

    else if (command == "red_led_toggle") {
      toggle(red_led);
      Serial.println("RED LED TOGGLED");
    }

    else if (command == "red_led_blink") {
      blink(red_led, 250, 5);
      Serial.println("RED LED BLINKING");
    }

    else if (command == "all_led_on") {
      digitalWrite(green_led, HIGH);
      digitalWrite(yellow_led, HIGH);
      digitalWrite(red_led, HIGH);
      Serial.println("ALL LED ON");
    }

    else if (command == "all_led_off") {
      digitalWrite(green_led, LOW);
      digitalWrite(yellow_led, LOW);
      digitalWrite(red_led, LOW);
      Serial.println("ALL LED ON");
    }

    else if (command == "all_led_toggle") {
      toggle(green_led);
      toggle(yellow_led);
      toggle(red_led);
      Serial.println("ALL LED TOGGLED");
    }

    else if (command == "all_led_blink") {
      all_blink(250, 5);
      Serial.println("ALL LED BLINKING");
    }

    else if (command == "000") {
      digitalWrite(green_led, LOW);
      digitalWrite(yellow_led, LOW);
      digitalWrite(red_led, LOW);
      Serial.println("000");
    }

    else if (command == "001") {
      digitalWrite(green_led, LOW);
      digitalWrite(yellow_led, LOW);
      digitalWrite(red_led, HIGH);
      Serial.println("001");
    }

    else if (command == "010") {
      digitalWrite(green_led, LOW);
      digitalWrite(yellow_led, HIGH);
      digitalWrite(red_led, LOW);
      Serial.println("010");
    }

    else if (command == "011") {
      digitalWrite(green_led, LOW);
      digitalWrite(yellow_led, HIGH);
      digitalWrite(red_led, HIGH);
      Serial.println("011");
    }

    else if (command == "100") {
      digitalWrite(green_led, HIGH);
      digitalWrite(yellow_led, LOW);
      digitalWrite(red_led, LOW);
      Serial.println("100");
    }

    else if (command == "101") {
      digitalWrite(green_led, HIGH);
      digitalWrite(yellow_led, LOW);
      digitalWrite(red_led, HIGH);
      Serial.println("101");
    }

    else if (command == "110") {
      digitalWrite(green_led, HIGH);
      digitalWrite(yellow_led, HIGH);
      digitalWrite(red_led, LOW);
      Serial.println("110");
    }

    else if (command == "111") {
      digitalWrite(green_led, HIGH);
      digitalWrite(yellow_led, HIGH);
      digitalWrite(red_led, HIGH);
      Serial.println("111");
    }

    else if (command.startsWith("delay ")) {
      int ms = command.substring(6).toInt();
      delay(ms);
      Serial.println("DELAY " + String(ms) + " ms");
    }

    else {
      Serial.println("UNKNOWN COMMAND");
    }
  }
}
