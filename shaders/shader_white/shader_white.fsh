
varying vec2 v_vTexcoord;
varying vec4 v_vColour;
uniform float white_factor;

void main() {
    vec4 texColor = texture2D(gm_BaseTexture, v_vTexcoord);
    vec3 white = vec3(1.0, 1.0, 1.0);
    
    // Mistura a cor original com branco e mantém a transparência correta
    vec4 finalColor = mix(texColor, vec4(white, texColor.a), white_factor);
    
    // Multiplica pelo alpha do v_vColour para respeitar image_alpha
    gl_FragColor = finalColor * v_vColour;
}
