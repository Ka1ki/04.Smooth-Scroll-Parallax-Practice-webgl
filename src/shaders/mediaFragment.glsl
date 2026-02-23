precision highp float;

varying vec2 vUv;

uniform sampler2D uTexture;
uniform vec2 uResolution;
uniform vec2 uImageResolution;
uniform float uParallax;

vec2 coverUv(vec2 uv, vec2 resolution, vec2 imageResolution) {
    vec2 ratio = vec2(min((resolution.x / resolution.y) / (imageResolution.x / imageResolution.y), 1.0), min((resolution.y / resolution.x) / (imageResolution.y / imageResolution.x), 1.0));

    return vec2(uv.x * ratio.x + (1.0 - ratio.x) * 0.5, uv.y * ratio.y + (1.0 - ratio.y) * 0.5);
}

void main() {
    vec2 uv = coverUv(vUv, uResolution, uImageResolution);

    // Apply parallax effect by shifting UVs horizontally
    uv.x += uParallax * 1.0;

    uv -= 0.5;
    uv *= 0.85;
    uv += 0.5;

    vec3 col = texture2D(uTexture, uv).rgb;
    gl_FragColor = vec4(col, 1.);
}