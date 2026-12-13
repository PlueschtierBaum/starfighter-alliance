shader_type canvas_item;

uniform float blur_amount : hint_range(0.0, 10.0); // Stärke des Blur-Effekts

void vertex() {
    // Hintergrund vertikal bewegen
    UV.y -= TIME;
}

void fragment() {
    vec4 color = vec4(0.0);
    vec2 pixel_size = vec2(1.0) / vec2(textureSize(TEXTURE, 0)); // Pixelgröße basierend auf Textur

    // Blur durch Sample-Offsets
    for (int x = -2; x <= 2; x++) {
        for (int y = -2; y <= 2; y++) {
            vec2 offset = vec2(float(x), float(y)) * pixel_size * blur_amount;
            color += texture(TEXTURE, UV + offset);
        }
    }

    // Durchschnitt berechnen
    color /= 25.0; // 5x5 = 25 Samples

    // Setze die Farbe des Pixels
    COLOR = color;
}
