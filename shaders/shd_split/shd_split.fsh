varying vec2 v_vTexcoord;
varying vec2 v_vScreenPos;   // <-- novo

uniform vec2 u_linha_pos;
uniform vec2 u_normal;

void main() {
    // Usa screen pos ao invés de texcoord pra comparar com a linha
    vec2  delta = v_vScreenPos - u_linha_pos;
    float lado  = dot(delta, u_normal);

    if (lado < 0.0) discard;

    gl_FragColor = texture2D(gm_BaseTexture, v_vTexcoord);
}